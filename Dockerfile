FROM node:18-alpine

WORKDIR /app

COPY index.js .

RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001

RUN chown -R nextjs:nodejs /app
USER nextjs

CMD ["node", "index.js"]