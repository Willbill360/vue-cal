FROM node:22-alpine

WORKDIR /app

# Enable pnpm via corepack
RUN corepack enable

# Copy package files first for caching
COPY package.json pnpm-lock.yaml ./

# Install dependencies
RUN pnpm install --frozen-lockfile

# Copy the rest of the application
COPY . .

# Expose Vite default port
EXPOSE 5173
