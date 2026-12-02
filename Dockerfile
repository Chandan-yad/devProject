
FROM node:26-alpine

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY app/package*.json ./

RUN npm ci --omit=dev

COPY --chown=node:node app/src ./src

USER node

EXPOSE 3000

CMD ["node", "src/server.js"]
