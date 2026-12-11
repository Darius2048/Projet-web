# syntax=docker/dockerfile:1
# React SPA image. Build context: repo root.
# Targets: dev (compose) and prod (static files on Apache).

# ---- deps: install npm packages ----
# Vite 8 needs Node 20.19+ or 22.12+.
FROM node:22 AS deps
WORKDIR /app

# Copy manifests first to cache the install layer.
COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci \
    && cp package-lock.json node_modules/.package-lock.stamp

# ---- dev: used by compose, code is bind-mounted ----
FROM deps AS dev
EXPOSE 5173

# Reinstall only if the lockfile changed, then start Vite.
CMD ["sh", "-c", "cmp -s package-lock.json node_modules/.package-lock.stamp || (npm ci && cp package-lock.json node_modules/.package-lock.stamp); exec npm run dev -- --host 0.0.0.0 --port 5173"]

# ---- build: type-check and bundle ----
FROM deps AS build

# API URL baked into the bundle at build time.
ARG VITE_API_URL=/api
ENV VITE_API_URL=$VITE_API_URL

COPY frontend/ ./
RUN npm run build

# ---- prod: Apache serving dist/ ----
FROM httpd:2.4-alpine AS prod

# Send unknown paths to index.html for client-side routing.
RUN echo 'FallbackResource /index.html' >> /usr/local/apache2/conf/httpd.conf

COPY --from=build /app/dist /usr/local/apache2/htdocs/

EXPOSE 80
