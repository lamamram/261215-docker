#!/bin/bash

[[ -z $(docker ps -aq --filter name=app-php) ]] || docker rm -f $(docker ps -aq --filter name=app-php)

docker network ls | grep app-php > /dev/null
if [[ "$?" -eq 0 ]]; then
  docker network rm app-php
fi

docker network create \
              --driver=bridge \
              --subnet=172.18.0.0/16 \
              --gateway=172.18.0.1 \
              app-php


docker run \
      --name app-php-mariadb \
      --restart unless-stopped -d \
      --net app-php \
      --env-file .env \
      -v ./mariadb-init.sql:/docker-entrypoint-initdb.d/mariadb-init.sql \
      -v data:/var/lib/mysql \
      mariadb:10.11.19-jammy

# --env MARIADB_USER=test \
# --env MARIADB_PASSWORD=roottoor \
# --env MARIADB_DATABASE=test \
# --env MARIADB_ROOT_PASSWORD=roottoor \


docker run \
      --name app-php-fpm \
      --restart unless-stopped -d \
      --net app-php \
      -v ./index.php:/srv/index.php:ro \
      -v ./docker-php-entrypoint.sh:/usr/local/bin/docker-php-entrypoint.sh \
      --entrypoint "docker-php-entrypoint.sh" \
      php:8.6.0-fpm-trixie php-fpm

# docker cp ./index.php app-php-fpm:/srv


docker run \
       --name app-php-nginx \
       --restart unless-stopped -d \
       --net app-php \
       -p 8081:80 \
       -v ./vhost.conf:/etc/nginx/conf.d/vhost.conf:ro \
       nginx:stable-trixie-perl

# docker cp ./vhost.conf app-php-nginx:/etc/nginx/conf.d/vhost.conf
# docker restart app-php-nginx


## REMARQUE Générale
# ------------------------------------------------> entrypoint de l'image
# ------------------------------------------------------------------------> cmd de l'image OU la commande substituée dans le docker run
# lancer un conteneur exécute la commande générique: /path/to/entrypoint.sh cmd subcmd params ....
# l'entrypoint peut être vide, dans ce cas le cmd sera directement exécuté
# si l'entrypoint existe, il doit exécuter ses propres paramètres à la fin ==> exec "$@"

## REMARQUE incidente

# pour surcharger un entrypoint là où un simple -v n'est pas suffisant :
# 1/ copier l'entrypoint existant depuis l'image de base
# 2/ rajouter ce qui manque dans notre propre entrypoint
# 3/ le nouveau entrypoint doit être executable ET être inséré dans le PATH avec un -v
# 4/ expliquer à docker run qu'on va utiliser notre entryopint ==> --entrypoint
# 5/ IL FAUT AUSSI redemander le CMD : à droite de l'image dans le docher run