######################
### STAGE 1: Build ###
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS builder

WORKDIR /usr/src/app
COPY . /usr/src/app
RUN rm -rf ./node_modules && npm ci && npm run build


######################
### STAGE 2: Setup ###
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

WORKDIR /usr/src/app
COPY package.json package-lock.json /usr/src/app/
RUN npm ci --omit=dev
COPY --from=builder /usr/src/app/dist/ /usr/src/app/dist/

CMD ["npm", "start"]
