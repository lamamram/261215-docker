## multistaging build
FROM shakefu/curl-static AS tools

## utiliser l'image (RUN ...)

## FROM scratch si on veut pas de distrubition
FROM httpd:2.4.72-trixie

LABEL author="matt"
LABEL created="2026-12-16"
LABEL stack="java"
LABEL stack.version="0.1"

## COPY . ... est utilisé pour  la logique serveur
## dans ce cas munissez le contexte de build d'un .dockerignore
## qui sait ce qu'on ne doit pas transférer
# COPY . /usr/local/apache2/conf

COPY ./httpd.conf /usr/local/apache2/conf

RUN mkdir /usr/local/apache2/conf/sites

COPY ./java_app.conf /usr/local/apache2/conf/sites

# ---------------> dans l'image tools, dans l'image httpd
COPY --from=tools /usr/local/bin/curl /usr/local/bin/curl

# CECI n'est rien qu'une déclaration, qui peut être vraie ou fausse
EXPOSE 80 443

# ENTRYPOINT [ "httpd" ]

CMD ["httpd", "-D", "FOREGROUND" ]


## healthcheck périodique
HEALTHCHECK \
            --interval=20s \
            --timeout=5s \
            --start-period=3s \
            CMD curl http://127.0.0.1