FROM node:20-alpine

WORKDIR /app

# Clone FreeLLMAPI
RUN apk add --no-cache git && \
    git clone https://github.com/tashfeenahmed/freellmapi.git . && \
    npm ci --only=production && \
    npm run build && \
    apk del git

ENV NODE_ENV=production
ENV PORT=3001
ENV HOST_BIND=0.0.0.0

EXPOSE 3001

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:3001/health || exit 1

CMD ["node", "server/dist/index.js"]
