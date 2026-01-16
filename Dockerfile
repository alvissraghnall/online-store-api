# Check out https://hub.docker.com/_/node to select a new base image
FROM node:16-slim

# Enable Corepack to get Yarn (Node 16+)
RUN corepack enable

# Set to a non-root built-in user `node`
USER node

# Create app directory (with user `node`)
RUN mkdir -p /home/node/app

WORKDIR /home/node/app

# Copy dependency files
COPY --chown=node package.json yarn.lock ./

# Install dependencies
RUN yarn install --frozen-lockfile

# Bundle app source code
COPY --chown=node . .

# Build the app
RUN yarn build

# Bind to all network interfaces so that it can be mapped to the host OS
ENV HOST=0.0.0.0 PORT=4000

EXPOSE ${PORT}

CMD ["node", "."]
