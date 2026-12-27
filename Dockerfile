
# Stage 1: Install dependencies
FROM node:24-bookworm-slim AS deps

WORKDIR /app

RUN npm install -g pnpm@8.14.0

COPY package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile


# Stage 2: Build application
FROM deps AS builder

COPY . .

RUN pnpm build


# Stage 3: Production runtime
FROM node:24-bookworm-slim AS runner

WORKDIR /app

# Remove unnecessary runtime package managers
RUN rm -rf /usr/local/lib/node_modules/npm \
    && rm -f /usr/local/bin/npm /usr/local/bin/npx

ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

COPY --from=builder --chown=node:node /app/public ./public
COPY --from=builder --chown=node:node /app/.next/standalone ./
COPY --from=builder --chown=node:node /app/.next/static ./.next/static

USER node

EXPOSE 3000

CMD ["node", "server.js"]
