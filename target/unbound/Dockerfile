FROM alpinelinux/unbound:latest@sha256:ed48b281389f46e909104dd3f2622d26b9a91131203d94a9b3c50b40b404373d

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
