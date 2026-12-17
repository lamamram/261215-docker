ARG NODE_VERSION=22

#### stage BASE ##########################
FROM node:${NODE_VERSION}-alpine AS base

WORKDIR /app
COPY ./package*.json ./
EXPOSE 3000

###### stage DEV #########################
FROM base AS dev
ENV NODE_ENV=developement APP_ENV=dev
RUN npm install
COPY . .
CMD ["npm", "run", "dev"]

###### stage BUILDER : tests + build ############ (pas un environnement, mais une section de compilation)
FROM base AS builder
ENV NODE_ENV=development
RUN npm ci
COPY . .
RUN npm test && npm run build

####### stage PROD : image minimale (staging et prod) ----------
FROM base AS prod
ARG APP_ENV=prod
ENV NODE_ENV=production APP_ENV=${APP_ENV}
RUN npm ci --omit=dev && npm cache clean --force
COPY --from=builder /app/dist ./src
USER node
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://127.0.0.1:3000/health || exit 1
CMD ["node", "src/server.js"]