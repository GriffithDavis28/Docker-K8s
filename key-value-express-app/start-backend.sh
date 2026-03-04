CONTAINER_NAME="key-value-backend"
IMAGE_NAME="key-val-backend"
#Root creds
ROOT_USER="root-user"
ROOT_PASSWORD="root-pwd"


#DB Creds
DB_NAME="keyValueDB"
DB_USER="keyValueUser"
DB_PWD="keyValuePwd"


#Connections
source .env.network
LOCALHOST_PORT=4000
CONTAINER_PORT=4000


#Volumes
source .env.volume
VOLUME_CONTAINER_PATH="/data/db"

source setup.sh

docker build -t $IMAGE_NAME  -f backend/Dockerfile.dev  backend


if [ "$(docker ps -q -f name=$CONTAINER_NAME )" ]; then
    echo "Container is running...."
    docker ps -a | grep $CONTAINER_NAME
else
    echo "Runnig backend container..."
    docker run --rm -d --name  $CONTAINER_NAME \
        -e DB_NAME=$DB_NAME -e DB_USER=$DB_USER -e DB_PWD=$DB_PWD \
        -e PORT=$CONTAINER_PORT \
        -p $LOCALHOST_PORT:$CONTAINER_PORT \
        -v ./backend/src:/app/src:ro \
        --network $NETWORK_NAME \
        $IMAGE_NAME
fi