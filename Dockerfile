# Node.js Chat UI Application Dockerfile

# Use the official Node.js 14 image as a parent image
FROM node:14 AS builder

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json for installing dependencies
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application
COPY . .

# Build the application
RUN npm run build

# Start a new stage from the official Node.js 14 image
FROM node:14

# Set the working directory
WORKDIR /app

# Copy the built application and dependencies from the builder stage
COPY --from=builder /app .

# Expose the application port
EXPOSE 3000

# Command to run the application
CMD [ "npm", "start" ]