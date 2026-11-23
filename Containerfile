# backend containerfile
from node:20-alpine

workdir /app




# install userservice
copy userservice/package*.json ./userservice/
 run cd userservice && npm install --omit=dev



# install orderservice
copy orderservice/package*.json ./orderservice/
run cd orderservice && npm install --omit=dev





# copy files
copy . .



run chmod +x ./start.sh




expose 5001
 expose 5002



cmd ["./start.sh"]
