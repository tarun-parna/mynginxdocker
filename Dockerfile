# Use the official Tomcat image as the base
FROM ubuntu:resolute-20260106.1

# Maintainer label (optional)
LABEL Author="Tarun Royal"

RUN apt update

RUN apt install nginx -y

EXPOSE 80

COPY index_files/index.nginx-debian.html /var/www/html/index.nginx-debian.html

COPY nginx-start.sh /root/nginx-start.sh

RUN chmod 775 /root/nginx-start.sh

#RUN /etc/init.d/nginx start

#CMD ["/bin/bash"]

ENTRYPOINT ["/root/nginx-start.sh"]


#ENTRYPOINT ["/bin/bash"]


