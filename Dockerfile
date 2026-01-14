# Stage 1: Build the React application
FROM node:18 AS build

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Build the React application
RUN npm run build

# Stage 2: Serve the application using 'serve'
FROM node:18

# Set the working directory
WORKDIR /app

# Copy the build artifacts from the build stage
COPY --from=build /app/build /app/build

# Install 'serve' globally
RUN npm install -g serve

# Expose the port the app will run on
EXPOSE 5000

# Command to run 'serve'
CMD ["serve", "-s", "build", "-l", "5000"]
