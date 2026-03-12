docker network create \
    --driver bridge \
    --subnet 172.124.10.0/24 \
    --gateway 172.124.10.1 \
    test-network-1

docker run -dti \
    --network test-network-1 \
    --name test1 \
    centos:7

docker run -dti \
    --network test-network-1 \
    --name test2 \
    centos:7

# docker inspect test2 | grep IPAddress
# docker exec test1 bash -c "ping 172.124.10.3"
# docker inspect test1 | grep IPAddress
# docker exec test2 bash -c "ping 172.124.10.2"
# docker exec test1 bash -c "ping test2"
# docker exec test2 bash -c "ping test1"