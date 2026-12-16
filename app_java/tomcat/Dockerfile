FROM debian:12-slim

LABEL author="matt"
LABEL created="2026-12-16"
LABEL stack="java"
LABEL stack.version="0.1"

ARG TOMCAT_VERSION_MAJOR=9
ARG TOMCAT_VERSION_FULL

############################### ZONE pour Root ###############################""

RUN apt-get update && apt-get install -yq openjdk-17-jre-headless curl && \
    rm -rf /var/lib/apt/cache/lists/*


RUN mkdir /opt/tomcat
# ADD https://downloads.apache.org/tomcat/tomcat-9/v9.0.125/bin/apache-tomcat-9.0.125.tar.gz /opt/tomcat
# RUN curl https://downloads.apache.org/tomcat/tomcat-9/v9.0.125/bin/apache-tomcat-9.0.125.tar.gz -o /opt/tomcat/apache-tomcat-9.0.125.tar.gz
# RUN tar -xzvf /opt/tomcat/apache-tomcat-9.0.125.tar.gz -C /opt/tomcat --strip-components=1
# RUN rm -f /opt/tomcat/apache-tomcat-9.0.125.tar.g
RUN curl https://downloads.apache.org/tomcat/tomcat-${TOMCAT_VERSION_MAJOR}/v${TOMCAT_VERSION_FULL}/bin/apache-tomcat-${TOMCAT_VERSION_FULL}.tar.gz | \
    tar -xzv -C /opt/tomcat --strip-components=1

RUN curl https://tomcat.apache.org/tomcat-10.1-doc/appdev/sample/sample.war -o /opt/tomcat/webapps/sample.war

######### Resserrer les droits
RUN useradd -M -d /opt/tomcat -U tomcat
RUN chown -R tomcat:tomcat /opt/tomcat
WORKDIR /opt/tomcat
USER tomcat

ENV USER=tomcat

EXPOSE 8080


## déclaration de volumes persistants anonymes (hash) quand au moins un conteneur est crée à partir de cette image
## exploitations possibles
# 1/ docker run --volumes-from app-java-tomcat ... <image>
#   un conteneur qui monte  automatiquement les volumes nommés et/ou anonymes du premier
#   ici le conteneur voit le chemin /opt/tomcat/webapps
# 2/ utiliser le hash comme nom de volume comme data:... à la place ab56f78:
#    difficile de discerner quel hash désigne quel volume de quelle image !
VOLUME [ "/opt/tomcat/webapps" ]

##lancement en avant plan, dans le shell courants
CMD [ "/opt/tomcat/bin/catalina.sh", "run"]

# quand le docker run est lancé
# le CMD ci dessus est lancé
# 1. on attent <start-period>
# 2. le CMD du HEALTHCHECK est lancé
# 3.1. le // termine avant le <timeout> avec le code 0 => SUCESS => (healthy) dans le STATUS du docker ps
# 3.2. le // termine avant le <timeout> avec un code non-zero => ERROR (unhealthy)
# 3.3. le // ne termine pas avant le <timeout>
# si 3.2 ou 3.3 => on reessaye <retries> fois
# si 3.2 ou 3.3 => avant de réessayer on attend <interval>s
## REM: le CMD doit être écrit sans JSON
HEALTHCHECK \
            --start-period=3s \
            --timeout=5s \
            --retries=3 \
            --interval=3s \
            CMD grep "Server startup" /opt/tomcat/logs/catalina.*.log


