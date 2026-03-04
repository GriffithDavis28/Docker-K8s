FROM node:alpine AS build

WORKDIR /app

COPY package.json  .

COPY package-lock.json  .

RUN npm ci

COPY . . 

RUN npm run build

FROM nginx:1.27.0

EXPOSE 80

COPY --from=build /app/build /usr/share/nginx/html
