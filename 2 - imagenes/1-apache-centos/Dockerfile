# Dockerfile para el ejemplo 1-apache-centos
# Base CentOS, instala Apache y arranca en primer plano.
# Instrucciones:
#   FROM: imagen base
#   RUN: instala httpd
#   CMD: arranca apache en primer plano para mantener vivo el contenedor

FROM centos:7

RUN yum install httpd -y

CMD ["apachectl", "-DFOREGROUND"]