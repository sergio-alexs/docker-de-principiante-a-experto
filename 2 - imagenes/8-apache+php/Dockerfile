# Dockerfile para apache+php
# Instala Apache y PHP; expone puertos y copia aplicación.
FROM centos:7

LABEL version "1.0.0"

WORKDIR /var/www/html

# instalar servidor web y PHP
RUN \
    yum -y install httpd php php-cli php-common

RUN echo "<?php phpinfo(); ?>" > info.php

COPY ./startbootstrap-sb-admin-2 ./app

# comando de inicio
CMD apachectl -DFOREGROUND