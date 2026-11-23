#!/bin/sh

# start script for running both microservices

# start user service in background
cd /app/userservice
node server.js &


# start order service in foreground
cd /app/orderservice
node server.js
