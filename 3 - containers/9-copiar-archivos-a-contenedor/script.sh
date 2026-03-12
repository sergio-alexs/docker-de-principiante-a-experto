docker run -d -p 80:80 --name apache httpd

# copiar al contenedor desde mi equipo
docker cp ./index.html apache:/usr/local/apache2/htdocs/index.html

# copiar a mi equipo desde el contenedor
docker cp apache:/var/log/dpkg.log .