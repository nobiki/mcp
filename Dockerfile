# Dockerfile
FROM node:20-slim

WORKDIR /app

RUN npm install -g drawio-mcp-server

EXPOSE 3000
EXPOSE 3333

CMD ["npx", "-y", "drawio-mcp-server", \
     "--transport", "http", \
     "--http-port", "3000", \
     "--extension-port", "3333"]
