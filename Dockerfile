# Downloads the Mars tiles and builds MarsSpoon.jar against the Spigot API.
#   docker build -o server/plugins .
# Build against another API version (1.9 to 1.12) with:
#   docker build --build-arg SPIGOT_VERSION=1.12.2 -o server/plugins .

ARG JAVA_VERSION=8

FROM docker.io/library/eclipse-temurin:${JAVA_VERSION}-jdk AS build
RUN apt-get update && apt-get install -y --no-install-recommends ant curl imagemagick && rm -rf /var/lib/apt/lists/*
WORKDIR /src

COPY utils/ utils/
RUN ./utils/fetch-images.sh

ARG SPIGOT_VERSION=1.9.2
RUN base="https://hub.spigotmc.org/nexus/content/repositories/snapshots/org/spigotmc/spigot-api/${SPIGOT_VERSION}-R0.1-SNAPSHOT" && \
    snapshot=$(curl -fsS "$base/maven-metadata.xml" | grep -m1 -oP '(?<=<value>)[^<]+') && \
    curl -fsS -o com.github.janka102.minecraft/lib/spigot.jar "$base/spigot-api-$snapshot-shaded.jar"

COPY com.github.janka102.minecraft/build.xml com.github.janka102.minecraft/plugin.yml com.github.janka102.minecraft/
COPY com.github.janka102.minecraft/src com.github.janka102.minecraft/src
RUN cd com.github.janka102.minecraft && ant

FROM scratch
COPY --from=build /src/server/plugins/MarsSpoon.jar /
