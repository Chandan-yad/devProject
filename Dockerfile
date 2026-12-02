
# Stage 1: Install production dependencies
FROM node:26-alpine AS deps

WORKDIR /app

COPY app/package*.json ./

RUN npm ci --omit=dev

# Stage 2: Final runtime image
FROM node:26-alpine AS runtime

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY --from=deps --chown=node:node /app/node_modules ./node_modules

COPY --chown=node:node app/src ./src

USER node

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:3000/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

CMD ["node", "src/server.js"]
