# Build stage — install dependencies
FROM node:20-alpine

# Create app directory
WORKDIR /app

# Copy package files first (better caching)
COPY package.json ./

# Install dependencies
RUN npm install --production

# Copy application source
COPY server.js ./

# Don't run as root
USER node

# Document the port (informational)
EXPOSE 3000

# Start the app
CMD ["node", "server.js"]
