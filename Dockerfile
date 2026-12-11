FROM node:24-slim

WORKDIR /ride-roulette

# Copy src files
COPY package.json ./
COPY pnpm-lock.yaml ./
COPY pnpm-workspace.yaml ./
COPY eslint.config.mjs ./
COPY .oxlintrc.json ./.oxlintrc.json
COPY tsconfig.json ./
COPY tsconfig.node.json ./
COPY vite.config.ts ./
COPY index.html ./

# Create output directory
RUN mkdir -p /output

# Install it
RUN corepack enable && pnpm install

COPY public ./public
COPY src ./src

# Build project
RUN pnpm run build

# Copy to export directory by default
CMD [ "cp", "-r", "dist", "/output" ]
