FROM node:22-alpine AS builder
WORKDIR /app
COPY package.json .

RUN npm install

COPY . .

RUN npm run build

#stage 2: serving using nginx
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html



EXPOSE 80

# CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "3000"]

CMD ["nginx", "-g", "daemon off;"]
