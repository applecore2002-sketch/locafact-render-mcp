FROM node:22-alpine
WORKDIR /app
COPY package.json index.mjs ./
ENV LOCAFACT_MCP_URL=https://locafact.com/mcp
ENTRYPOINT ["node", "/app/index.mjs"]
