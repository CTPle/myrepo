FROM quay.io/centos/centos:stream10
RUN yum -q -y install httpd && yum clean all
COPY . /var/www/html
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]
EXPOSE 80
