import { io } from "socket.io-client";

// Абсолютный адрес API (режим разработки) – подключаемся к нему напрямую.
// Относительный (/api в Docker, за Nginx) – подключаемся к тому же origin:
// Nginx проксирует путь /socket.io/ на backend.
const apiUrl = import.meta.env.VITE_API_URL ?? "";
const url = /^https?:\/\//.test(apiUrl) ? apiUrl : undefined;

export const socket = io(url, {
  autoConnect: false,
});
