# Use node:22-alpine as the base image (lightweight)
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Install essential packages (only minimal packages needed)
RUN apk add --no-cache bash curl

# Copy only the package.json and yarn.lock first to install dependencies
COPY package.json yarn.lock ./

# Install dependencies using yarn
# RUN yarn install --frozen-lockfile
RUN yarn install

# Copy the rest of the application code
COPY . .

# Build the production version
# RUN yarn build

# Expose the application port
EXPOSE 7224

# Default command (runs entrypoint.sh)
CMD ["yarn", "dev"]
