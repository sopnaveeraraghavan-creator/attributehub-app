FROM node:20-alpine AS builder
WORKDIR /app
COPY . .
RUN npm run install:all
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/backend ./backend
COPY --from=builder /app/frontend/dist ./frontend/dist
COPY --from=builder /app/package.json .
ENV NODE_ENV=production
EXPOSE 3001
CMD ["node", "backend/server.js"]
