#!/bin/bash
docker build -t recon .

if [ $? -eq 0 ]; then
    docker run -it --rm recon "$@"
fi

docker image prune
