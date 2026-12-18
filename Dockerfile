FROM node:22-alpine
WORKDIR /app
COPY package.json index.mjs ./
ENV LOCAFACT_API_BASE=https://locafact.com
ENTRYPOINT ["node", "index.mjs"]