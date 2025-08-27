# Use Node.js 18 as base image
FROM node:18

# Set working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json (if available)
# We copy these first to take advantage of Docker's layer caching
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of our application code
COPY . .

# Generate Prisma client
RUN npx prisma generate

# Expose the port our app runs on
EXPOSE 3000

# Command to run our application
CMD ["npm", "start"]