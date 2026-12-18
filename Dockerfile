FROM node:26-alpine3.25

# Following https://snyk.io/blog/10-best-practices-to-containerize-nodejs-web-applications-with-docker
RUN apk add --no-cache dumb-init
RUN apk update \
    && apk upgrade \
    && apk add --no-cache dumb-init \
    && rm -rf /var/cache/apk/*
ENV NODE_ENV=production

# where available (npm@5+)
COPY --chown=node:node package*.json ./
RUN npm ci --only=production && npm cache clean --force

# Bundle app source
COPY --chown=node:node . .

EXPOSE 8080

USER node
CMD ["dumb-init", "node", "app.js" ]
