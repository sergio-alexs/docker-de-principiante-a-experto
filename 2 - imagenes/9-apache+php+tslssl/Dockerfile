# Dockerfile para apache+php+tslssl
# Igual que el anterior, pero añade soporte SSL con certificado.
FROM centos:7

LABEL version "1.0.0"

WORKDIR /var/www/html

# instalar httpd, php y dependencias SSL
RUN \
    yum -y install httpd \
    php \
    php-cli \
    php-common \
    mod_ssl \
    openssl

RUN echo "<?php phpinfo(); ?>" > info.php

# copiar configuración SSL y certificados
COPY ./ssl.conf /etc/httpd/conf.d/default.conf
COPY ./docker.crt /docker.crt
COPY ./docker.key /docker.key

COPY ./startbootstrap-sb-admin-2 ./app

EXPOSE 443

CMD apachectl -DFOREGROUND