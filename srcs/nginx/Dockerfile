FROM debian:12

RUN apt-get update && apt-get install nginx -y && apt-get install openssl -y

RUN mkdir -p /etc/nginx/ssl && openssl req -x509 -nodes -newkey 2048 -keyout /etc/nginx/ssl/afons.key -out /etc/nginx/ssl/afons.crt -subj "/C=FR/ST=NA/L=Angouleme/O=Inception/CN=afons.42.fr"

COPY /conf/server.conf /etc/nginx/conf.d/server.conf

RUN chown -R www-data:www-data /var/www/html

EXPOSE 443
CMD ["nginx", "-g", "daemon off;"]
