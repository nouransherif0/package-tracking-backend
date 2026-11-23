# backend dockerfile (same as containerfile)
FROM node:20-alpine

WORKDIR /app


# install dependencies for userservice
COPY userservice/package*.json ./userservice/
RUN cd userservice && npm install --omit=dev


# install dependencies for orderservice
COPY orderservice/package*.json ./orderservice/
RUN cd orderservice && npm install --omit=dev


# copy backend source files
COPY . .


# make start script executable
RUN chmod +x ./start.sh


# expose microservices ports
EXPOSE 5001
EXPOSE 5002


CMD ["./start.sh"]
