# Dockerfile for NestJS + TypeScript
FROM node:20-alpine

WORKDIR /app

# Update system packages to reduce vulnerabilities
RUN apk update && apk upgrade

COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "run", "start"]
