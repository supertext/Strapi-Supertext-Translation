# Demo image: builds the plugin, installs it into the demo Strapi app, runs it.
# Railway builds this automatically; locally: docker build -t supertext-strapi . && docker run -p 1337:1337 --env-file demo/.env supertext-strapi

FROM node:26-bookworm-slim@sha256:0042e17d232a87a2cd485be1da7900fca4d10a4ad11b29e9285da1d2e54798c9 AS build
WORKDIR /src
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN npm run build \
 && npm pack --pack-destination demo \
 && mv demo/strapi-plugin-supertext-translation-*.tgz demo/plugin.tgz
WORKDIR /src/demo
# Installing the tarball explicitly refreshes the plugin even if the lockfile has an older one.
RUN npm install ./plugin.tgz --no-audit --no-fund \
 && NODE_ENV=production npm run build

FROM node:26-bookworm-slim@sha256:0042e17d232a87a2cd485be1da7900fca4d10a4ad11b29e9285da1d2e54798c9
ENV NODE_ENV=production
WORKDIR /app
COPY --from=build /src/demo ./
RUN mkdir -p public/uploads
EXPOSE 1337
# Strapi directly, not through npm: on a redeploy Railway stops the old container with SIGTERM;
# Strapi shuts down cleanly (exit 0), npm would report the signal as a failed command and Railway
# would send a "Deploy Crashed" email for every deploy.
# nosemgrep: missing-user -- demo image only: the entrypoint prepares the Railway volume, which is owned by root
CMD ["./node_modules/.bin/strapi", "start"]
