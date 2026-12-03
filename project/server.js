require("dotenv").config();

const http = require("http");
const mongoose = require("mongoose");
const express = require("express");
const { Op } = require("sequelize");
const db = require("./models");

const authRoutes = require("./routes/auth");
const { authenticate, isAdmin } = require("./middleware/auth");

const connectMongo = require("./mongo/db");
const mongoPhotoRoutes = require("./mongo/routes/photos");
const initSocket = require("./socket");
const photoSocialRoutes = require("./routes/photoSocial");

const app = express();
const server = http.createServer(app);
initSocket(server);
const PORT = process.env.PORT || 3000;

app.use((req, res, next) => {
  res.header("Access-Control-Allow-Origin", process.env.CLIENT_ORIGIN || "*");
  res.header("Access-Control-Allow-Headers", "Content-Type, Authorization");
  res.header(
    "Access-Control-Allow-Methods",
    "GET, POST, PUT, PATCH, DELETE, OPTIONS",
  );
  if (req.method === "OPTIONS") return res.sendStatus(204);
  next();
});

app.use(express.json());
app.get("/", (req, res) => {
  res.send("Сервер работает успешно!");
});

app.get("/health", async (req, res) => {
  try {
    await db.sequelize.authenticate();
    res.json({
      status: "ok",
      postgres: "up",
      mongo: mongoose.connection.readyState === 1 ? "up" : "down",
    });
  } catch (err) {
    res.status(503).json({ status: "error", postgres: "down" });
  }
});

app.use("/auth", authRoutes);
app.use("/mongo/photos", mongoPhotoRoutes);
app.use("/photos", photoSocialRoutes);

const connectPostgres = async () => {
  try {
    await db.sequelize.authenticate();
    console.log("Подключение к PostgreSQL успешно");
  } catch (err) {
    console.error("Ошибка подключения к PostgreSQL:", err.message);
    throw err;
  }
};

app.get("/photos", async (req, res) => {
  try {
    const where = {};
    const search =
      typeof req.query.search === "string" ? req.query.search.trim() : "";

    if (search) {
      const pattern = `%${search.replace(/[\\%_]/g, "\\$&")}%`;
      where[Op.or] = [
        { title: { [Op.iLike]: pattern } },
        { album: { [Op.iLike]: pattern } },
      ];
    }

    const photos = await db.Photo.findAll({
      where,
      order: [["id", "ASC"]],
    });
    res.json(photos);
  } catch (error) {
    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.get("/photos/:id", async (req, res) => {
  try {
    const id = parseInt(req.params.id);

    if (isNaN(id)) {
      return res.status(400).json({ error: "Неверный формат id" });
    }

    const photo = await db.Photo.findByPk(id);

    if (!photo) {
      return res.status(404).json({ error: "Фотография не найдена" });
    }

    res.json(photo);
  } catch (error) {
    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.get("/profile", authenticate, async (req, res) => {
  try {
    const user = await db.User.findByPk(req.user.id, {
      attributes: ["id", "email", "role", "createdAt"],
    });

    if (!user) {
      return res.status(404).json({ error: "Пользователь не найден" });
    }

    res.json(user);
  } catch (error) {
    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.post("/photos", async (req, res) => {
  try {
    const { title, imageUrl, filter, album, likes } = req.body;

    if (!title || !imageUrl || !filter || !album) {
      return res.status(400).json({
        error: "Обязательные поля: title, imageUrl, filter, album",
      });
    }

    const allowedFilters = [
      "none",
      "sepia",
      "grayscale",
      "vintage",
      "warm",
      "cool",
    ];

    if (!allowedFilters.includes(filter)) {
      return res.status(400).json({
        error: `Недопустимый фильтр. Разрешены: ${allowedFilters.join(", ")}`,
      });
    }

    const newPhoto = await db.Photo.create({
      title,
      imageUrl,
      filter,
      album,
      likes: likes ?? 0,
    });

    res.status(201).json(newPhoto);
  } catch (error) {
    if (error.name === "SequelizeValidationError") {
      return res.status(400).json({
        error: error.errors.map((e) => e.message),
      });
    }

    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.put("/photos/:id", async (req, res) => {
  try {
    const id = parseInt(req.params.id);

    if (isNaN(id)) {
      return res.status(400).json({ error: "Неверный формат id" });
    }

    const photo = await db.Photo.findByPk(id);

    if (!photo) {
      return res.status(404).json({ error: "Фотография не найдена" });
    }

    const { title, imageUrl, filter, album, likes } = req.body;

    if (!title || !imageUrl || !filter || !album) {
      return res.status(400).json({
        error: "Обязательные поля: title, imageUrl, filter, album",
      });
    }

    const allowedFilters = [
      "none",
      "sepia",
      "grayscale",
      "vintage",
      "warm",
      "cool",
    ];

    if (!allowedFilters.includes(filter)) {
      return res.status(400).json({
        error: `Недопустимый фильтр. Разрешены: ${allowedFilters.join(", ")}`,
      });
    }

    await photo.update({
      title,
      imageUrl,
      filter,
      album,
      likes: likes !== undefined ? likes : photo.likes,
    });

    res.json(photo);
  } catch (error) {
    if (error.name === "SequelizeValidationError") {
      return res.status(400).json({
        error: error.errors.map((e) => e.message),
      });
    }

    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.delete("/photos/:id", authenticate, isAdmin, async (req, res) => {
  try {
    const id = parseInt(req.params.id);

    if (isNaN(id)) {
      return res.status(400).json({ error: "Неверный формат id" });
    }

    const photo = await db.Photo.findByPk(id);

    if (!photo) {
      return res.status(404).json({ error: "Фотография не найдена" });
    }

    await photo.destroy();

    res.json({
      message: "Фотография удалена",
      deleted: photo,
    });
  } catch (error) {
    res.status(500).json({
      error: "Ошибка сервера",
      details: error.message,
    });
  }
});

app.use((err, req, res, next) => {
  console.error(err.stack);

  res.status(500).json({
    error: "Внутренняя ошибка сервера",
  });
});

const start = async () => {
  try {
    await connectPostgres();
    await connectMongo();

    server.listen(PORT, () => {
      console.log(`Server running on http://localhost:${PORT}`);
    });
  } catch (error) {
    console.error("Не удалось запустить сервер:", error.message);
    process.exit(1);
  }
};

start();
