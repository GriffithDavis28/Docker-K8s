CONTAINER_NAME="mongodb"

if [ "$(docker ps -q -f name=$CONTAINER_NAME )" ]; then
    echo "Container is running...."
    docker kill $CONTAINER_NAME
    echo "Killed container.."
else
    echo "No mongo container running..."
fi

source .env.volume
source .env.network

if [ "$(docker volume ls -q -f name=$VOLUME_NAME)" ]; then
    docker volume rm $VOLUME_NAME
    echo "deleted volume.."
else
    echo "A volume with name $VOLUME_NAME does not exist"
fi

if [ "$(docker network ls -q -f name=$NETWORK_NAME)" ]; then
    docker network rm $NETWORK_NAME
    echo "deleted netwrok.."
else
    echo "A network with name $NETWORK_NAME does not exist"
fi