FROM fedora:latest
USER root
RUN dnf -y install httpd nano && dnf clean all
RUN mkdir -p /var/www/html
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]