FROM node:20-alpine

RUN apk add --no-cache git

WORKDIR /app

# Copiar solo package.json para instalar dependencias en el build
COPY package.json package-lock.json* ./
RUN npm install

EXPOSE 3000

CMD ["npm", "run", "start", "--", "--host", "0.0.0.0"]