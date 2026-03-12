docker-compose -f ./docker-compose.restart.no.yml up -d
docker-compose -f ./docker-compose.restart.always.yml up -d
docker-compose -f ./docker-compose.restart.unless-stopped.yml up -d
docker-compose -f ./docker-compose.restart.on-failure.yml up -d