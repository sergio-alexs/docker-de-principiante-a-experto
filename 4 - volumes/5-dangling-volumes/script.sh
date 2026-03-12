

# listar volumenes dangling
docker volume rm $(docker volume ls -f "dangling=true" -q)
# borrar  volumenes dangling
docker volume ls -f "dangling=true" -q | xargs docker volume rm