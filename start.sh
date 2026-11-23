#!/bin/sh


# run user service in background
cd /app/userservice
 node server.js &




# run order service in foreground
cd /app/orderservice
 node server.js
