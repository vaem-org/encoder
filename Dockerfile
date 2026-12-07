FROM node:26.14.0-alpine AS base

WORKDIR /app

RUN npm i -g corepack && corepack enable

ADD ./package.json ./pnpm-lock.yaml ./pnpm-workspace.yaml /app/

ENV NODE_ENV=production

RUN pnpm install --production

ADD . /app

USER 1000

CMD ["node", "src/index.js"]
