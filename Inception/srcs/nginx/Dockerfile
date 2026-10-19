FROM debian:12 #debian:bookworm aka version 12
RUN apt-get update
RUN apt-get install nginx
RUN apt-get install openssl

RUN mkdir /etc/nginx/ssl
RUN openssl reg -x509 -nodes -newkey 2048 \ #auto-signature, clef pas chiffrée avec une phrase, crée une clef de 2048 bits (plus légère que 4096), dure 365 jours
-keyout /etc/nginx/ssl/afons.key \ #crée la clef
-out /etc/nginx/ssl/afons.ctr \ #crée le certificat
-subj "CN/AmyFons"

COPY /conf/server.conf /etc/nginx/conf.d/server.conf

CMD nginx -g daemon off
EXPOSE 443
