FROM node:22-bookworm-slim AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN npm run build

FROM alpine:3.22 AS runtime
WORKDIR /app
COPY --from=build /app/build ./build
CMD ["sh", "-c", "cp -R build/. /static/"]
