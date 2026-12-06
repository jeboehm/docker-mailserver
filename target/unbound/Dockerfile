FROM alpinelinux/unbound:latest@sha256:2f775b890329cffcae608cb5ee882faed4acf30fb3e29ada032c366d0d97dfb9

LABEL maintainer="https://github.com/jeboehm/docker-mailserver"
LABEL vendor="https://github.com/jeboehm/docker-mailserver"
LABEL de.ressourcenkonflikt.docker-mailserver.autoheal="true"

RUN apk add --no-cache bind-tools
COPY rootfs/ /
USER 100:101

EXPOSE 5353/tcp 5353/udp
HEALTHCHECK CMD ["/usr/local/bin/healthcheck.sh"]

ENTRYPOINT ["/entrypoint.sh"]
CMD []
