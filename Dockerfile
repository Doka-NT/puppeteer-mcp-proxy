FROM node:20-bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
  ca-certificates wget gnupg dumb-init \
  libasound2 libatk-bridge2.0-0 libatk1.0-0 libc6 libcairo2 libcups2 \
  libdbus-1-3 libdrm2 libexpat1 libgbm1 libglib2.0-0 libgtk-3-0 \
  libnss3 libnspr4 libx11-6 libx11-xcb1 libxcb1 libxcomposite1 \
  libxcursor1 libxdamage1 libxext6 libxfixes3 libxi6 libxrandr2 \
  libxrender1 libxss1 libxtst6 fonts-liberation libu2f-udev libvulkan1 \
  && rm -rf /var/lib/apt/lists/*

# Рабочая директория
WORKDIR /app

# Установка только необходимых пакетов без package.json
RUN npm install -g @modelcontextprotocol/server-puppeteer mcp-proxy

# Копируем entrypoint
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Переменные окружения по умолчанию
ENV PORT=8080 \
    DOCKER_CONTAINER=true \
    NODE_ENV=production \
    PUPPETEER_LAUNCH_OPTIONS={"headless":true,"args":["--no-sandbox","--disable-dev-shm-usage"]}

EXPOSE 8080

ENTRYPOINT ["/usr/bin/dumb-init","--"]
CMD ["/app/entrypoint.sh"]

