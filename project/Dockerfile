ARG REGISTRY=

FROM ${REGISTRY}node:22-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

USER node

EXPOSE 5000

CMD ["sh", "-c", "exec node server.js"]
