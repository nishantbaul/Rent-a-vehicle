
FROM node:20-alpine AS build

WORKDIR /app

COPY client/package.json client/package-lock.json ./

RUN npm ci --include=optional

COPY client/ .

RUN npm run build

FROM nginx:alpine

COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
