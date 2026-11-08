FROM node:24-alpine

ENV NODE_ENV=production

WORKDIR /app

COPY --chown=node:node package.json LICENSE ./
COPY --chown=node:node build/ ./build/

USER node

ENTRYPOINT ["node", "build/index.js"]
