# Use Node.js official image
FROM node:18

# Set working directory in container
WORKDIR /app

# Copy package.json and package-lock.json first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all source files
COPY . .

# Expose port for React dev server
EXPOSE 3000

# Start the React app
CMD ["npm", "start"]