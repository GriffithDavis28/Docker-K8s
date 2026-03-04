# Responsible for creating volumes and networks

source .env.volume
source .env.network

if [ "$(docker volume ls -q -f name=$VOLUME_NAME)" ]; then
    echo "A volume with name $VOLUME_NAME exists"
else
    docker volume create $VOLUME_NAME
fi

if [ "$(docker network ls -q -f name=$NETWORK_NAME)" ]; then
    echo "A network with name $NETWORK_NAME exists"
else
    docker network create $NETWORK_NAME
fi