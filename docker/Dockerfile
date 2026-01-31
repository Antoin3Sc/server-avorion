FROM cm2network/steamcmd:steam as build

USER steam

RUN mkdir -p /home/steam/avorion-dedicated

RUN ./steamcmd.sh +quit && sleep 10
RUN ./steamcmd.sh +force_install_dir /home/steam/avorion-dedicated +login anonymous +app_update 565060 validate +quit

FROM debian:stable-slim

LABEL org.opencontainers.image.title="Avorion Dedicated Server"
LABEL org.opencontainers.image.url="https://www.avorion.net/"

ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends --no-install-suggests \
        ca-certificates libsdl2-2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m steam \
    && mkdir -p /home/steam/.avorion/galaxies/avorion_galaxy \
    && chown -R steam:steam /home/steam


WORKDIR /home/steam/avorion-dedicated

COPY --from=build --chown=steam /home/steam/avorion-dedicated .

USER steam
VOLUME /home/steam/.avorion/galaxies/avorion_galaxy

EXPOSE 27000/tcp
EXPOSE 27000/udp
EXPOSE 27003/udp
EXPOSE 27020/udp
EXPOSE 27021/udp

# env from server.sh
ENV LD_LIBRARY_PATH="/home/steam/avorion-dedicated:/home/steam/avorion-dedicated/linux64"
# extra arguments can be supplied with the run command of your container runtime (equals the $@ of server.sh)
ENTRYPOINT ["./bin/AvorionServer", "--galaxy-name", "avorion_galaxy", "--use-steam-networking", "1"]

