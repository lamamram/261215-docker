#!/bin/bash

# [[ -z $(docker ps -aq --filter name=app-php) ]] || docker rm -f $(docker ps -aq --filter name=app-php)

# docker network ls | grep app-php > /dev/null
# if [[ "$?" -eq 0 ]]; then
  # docker network rm app-php
# fi



## REMARQUE Générale
# ------------------------------------------------> entrypoint de l'image
# ------------------------------------------------------------------------> cmd de l'image OU la commande substituée dans le docker run
# lancer un conteneur exécute la commande générique: /path/to/entrypoint.sh cmd subcmd params ....