# Dockerfile para nginx+php
# Configura repositorios, instala Nginx y PHP-FPM.
FROM centos:7

# agregar repo de nginx
COPY ./conf/nginx.repo /etc/yum.repos.d/nginx.repo

# instalar paquetes necesarios, limpiar cache
RUN \
    yum -y install nginx --enablerepo=nginx && \
    yum -y install https://repo.ius.io/ius-release-el7.rpm && \
    yum -y install \
        php71u-fpm \
        php71u-cli \
        php71u-mysqlnd \
        php71u-soap \
        php71u-xml \
        php71u-zip \
        php71u-json \
        php71u-mcrypt \
        php71u-mbstring \
        php71u-gd \
         --enablerepo=ius-archive && \
    yum clean all

# puertos expuestos para HTTP/HTTPS
EXPOSE 80 443

# volúmenes para datos y logs
VOLUME /var/www/html /var/log/nginx /var/log/php-fpm /var/lib/php-fpm

# configuración y aplicación
COPY ./conf/nginx.conf /etc/nginx/conf.d/default.conf
COPY ./index.php /var/www/html/index.php
COPY ./bin/start.sh /start.sh
RUN chmod +x /start.sh

CMD /start.sh