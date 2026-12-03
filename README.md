# Платформа для обмена фотографиями – запуск в Docker

Лабораторная работа № 8 (ветка `28`).

Приложение состоит из четырёх контейнеров:

| Сервис     | Образ / сборка      | Назначение                                                     |
|------------|---------------------|----------------------------------------------------------------|
| `frontend` | сборка `photo-client` | React (многоэтапная сборка) + Nginx: статика и reverse proxy |
| `backend`  | сборка `project`    | Node.js, Express, Socket.IO, миграции Sequelize                |
| `db`       | `postgres:16-alpine`| Пользователи, фото, лайки, комментарии (том `pgdata`)          |
| `mongo`    | `mongo:7`           | История сообщений чата (том `mongodata`)                       |

## Требования

- Docker Desktop (Windows/macOS) или Docker Engine + Compose v2 (Linux).
- Проверка: `docker --version` и `docker compose version`.
- Если Docker Hub недоступен (РБ) – настройте зеркала (см. ниже).

## Запуск

```bash
# 1. Создайте файл с настройками и задайте свои значения
cp .env.example .env          # Windows PowerShell: Copy-Item .env.example .env

# 2. Соберите образы и запустите всё приложение
docker compose up --build
```

Первый запуск занимает несколько минут (скачивание образов, сборка).
Остановить: `Ctrl+C`, затем `docker compose down`.

## Проверка

- Приложение: http://localhost
- Backend напрямую: http://localhost:5000 и http://localhost:5000/health
- Контейнеры: `docker ps` или `docker compose ps` (у backend, db и mongo должно быть `healthy`)

Демонстрационные фотографии (по желанию):

```bash
docker compose exec backend npx sequelize-cli db:seed:all
```

## Данные и тома

Данные баз хранятся в томах `pgdata` и `mongodata` и переживают перезапуск:

```bash
docker compose down        # контейнеры удалены, данные сохранены
docker compose up -d       # данные на месте
docker compose down -v     # ВНИМАНИЕ: удаляет и тома (все данные)
```

## Зеркала Docker Hub (для Беларуси)

Вариант 1 – зеркала демона Docker. Добавьте в `/etc/docker/daemon.json`
(Docker Desktop: Settings → Docker Engine) и перезапустите Docker:

```json
{
  "registry-mirrors": ["https://mirror.gcr.io", "https://dockerhub.timeweb.cloud"]
}
```

Проверка: `docker info` – в списке `Registry Mirrors` должны быть зеркала.

Вариант 2 – явный реестр. В файле `.env` раскомментируйте строку
`REGISTRY=mirror.gcr.io/library/`, и все базовые образы будут скачиваться через зеркало.

## Дополнительные требования

- Переменные окружения в `.env` (пароли БД, `JWT_SECRET`, `REGISTRY`).
- Healthcheck backend (`/health`) и баз данных, `depends_on` с `condition: service_healthy`.
- Изоляция сетей: базы данных только во внутренней сети `backend-net`.
- Reverse proxy на Nginx: браузер работает с одним адресом, `/api` и `/socket.io` проксируются на backend.
