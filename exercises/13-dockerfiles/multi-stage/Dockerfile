# Stage 1: Build
FROM node:20-alpine AS builder
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
# If this were a real app with a build step:
# RUN npm run build

# Stage 2: Production — only copy what we need
FROM node:20-alpine
WORKDIR /app
# Copy only production dependencies and built files
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/server.js ./
COPY --from=builder /app/package.json ./
USER node
EXPOSE 3000
CMD ["node", "server.js"]

# Why multi-stage?
# - Stage 1 can have build tools, dev dependencies, source code
# - Stage 2 only has the runtime essentials
# - Final image is smaller and more secure
