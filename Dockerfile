# Use the latest LTS version of Node.js (20+ for Vite 7)
FROM node:20-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of your application files
COPY . .

# Build the Vite app for production
RUN npm run build

# Install a lightweight web server to serve the built app
RUN npm install -g serve

# Expose the port
EXPOSE 3000

# Serve the production build
CMD ["serve", "-s", "dist", "-l", "3000"]
