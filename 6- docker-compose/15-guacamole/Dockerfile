# Dockerfile para Guacamole base
# instala ssh y crea usuario guacamole, arranca sshd
FROM centos:7

RUN \
  yum -y install openssh-server sudo

RUN \
  useradd guacamole && \
  /usr/bin/ssh-keygen -A

WORKDIR /home/guacamole

CMD /usr/sbin/sshd -D

