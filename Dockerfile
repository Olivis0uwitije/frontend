# Use Node.js version compatible with Vite
FROM node:20-alpine

WORKDIR /app

# Kopi package.json na package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Kopi code yose
COPY . .

# Expose port ya Vite dev server
EXPOSE 3000

# Start Vite dev server kumva kuri 0.0.0.0
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
