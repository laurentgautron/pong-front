FROM node:22-alpine

ARG VITE_API_URL
ENV VITE_API_URL=$VITE_API_URL

WORKDIR /app

COPY package.*json .

RUN npm install

COPY . .

RUN npm i -g serve

RUN npm run build

CMD [ "serve", "-s", "dist" ]