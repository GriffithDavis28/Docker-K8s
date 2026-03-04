MONGODB_IMAGE="mongodb/mongodb-community-server"
MONGODB_TAG="7.0-ubuntu2204"
CONTAINER_NAME="mongodb"

#Root creds
ROOT_USER="root-user"
ROOT_PASSWORD="root-pwd"


#DB Creds
DB_NAME="keyValueDB"
DB_USER="keyValueUser"
DB_PWD="keyValuePwd"


#Connections
source .env.network
LOCALHOST_PORT=27017
CONTAINER_PORT=27017


#Volumes
source .env.volume
VOLUME_CONTAINER_PATH="/data/db"

source setup.sh

if [ "$(docker ps -q -f name=$CONTAINER_NAME )" ]; then
    echo "Container is running...."
    docker ps -a | grep $CONTAINER_NAME
else
    echo "Creating mongo container..."
    docker run --rm -d --name  $CONTAINER_NAME \
        -e MONGODB_INITDB_ROOT_USERNAME=$ROOT_USER \
        -e MONGODB_INITDB_ROOT_PASSWORD=$ROOT_PASSWORD \
        -e DB_NAME=$DB_NAME -e DB_USER=$DB_USER -e DB_PWD=$DB_PWD \
        -p $LOCALHOST_PORT:$CONTAINER_PORT \
        -v $VOLUME_NAME:$VOLUME_CONTAINER_PATH \
        -v ./db-config/mongo_init.js:/docker-entrypoint-initdb.d/mongo_init.js:ro \
        --network $NETWORK_NAME \
        $MONGODB_IMAGE:$MONGODB_TAG
fi

echo "Mongo Container is up and running. Container will be removed once stopped....."