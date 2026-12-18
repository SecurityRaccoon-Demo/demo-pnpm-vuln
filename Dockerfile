FROM node:16.13.0-alpine
WORKDIR /app
COPY package.json ./
COPY index.js ./
HEALTHCHECK CMD node -e "process.kill(1, 0)"
CMD ["node", "index.js"]
