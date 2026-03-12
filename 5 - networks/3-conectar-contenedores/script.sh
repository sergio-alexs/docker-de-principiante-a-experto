docker network create \
    --driver bridge \
    --subnet 172.124.10.0/24 \
    --gateway 172.124.10.1 \
    test-network-1

docker network create \
    --driver bridge \
    --subnet 172.124.11.0/24 \
    --gateway 172.124.11.1 \
    test-network-2

docker run -dti \
    --network test-network-1 \
    --name cont1 \
    centos:7

docker run -dti \
    --network test-network-2 \
    --name cont2 \
    centos:7

docker network connect test-network-1 cont2

# docker inspect cont2
# docker exec cont1 bash -c "ping cont2"
# docker exec cont2 bash -c "ping cont1"
# docker network disconnect test-network-1 cont2
# docker exec cont1 bash -c "ping cont2"
# docker exec cont2 bash -c "ping cont1"