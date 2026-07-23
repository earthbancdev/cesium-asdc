FROM node:22-bookworm
ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /app
COPY package.json /app
RUN npm install

COPY . /app

WORKDIR /app/ept-tools-mod
RUN npm install
RUN npm run build

WORKDIR /app
RUN node ./node_modules/webpack/bin/webpack.js --mode production
EXPOSE 8080
EXPOSE 3000
CMD  node --max_old_space_size=2048 ./ept-tools-mod/lib/app/index.js serve & node --max_old_space_size=2048 server.cjs --production
