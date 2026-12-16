FROM httpd:2.4.72-trixie

LABEL author="matt"
LABEL created="2026-12-16"
LABEL stack="java"
LABEL stack.version="0.1"

## COPY . ... est utilisé pour  la logique serveur
## dans ce cas munissez le contexte de build d'un .dockerignore
## qui sait ce qu'on ne doit pas transféré
# COPY . /usr/local/apache2/conf

COPY ./httpd.conf /usr/local/apache2/conf

RUN mkdir /usr/local/apache2/conf/sites

# CECI n'est rien qu'une déclaration, qui peut être vraie ou fausse
EXPOSE 80 443

# ENTRYPOINT [ "httpd" ]

CMD ["httpd", "-D", "FOREGROUND" ]