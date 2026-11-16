# Mars Spoon For Craters

![](https://s3.amazonaws.com/files.open.nasa.gov/spaceapps/media/eb16b8c0-fdb1-4404-91cd-170bd4a566f8.png)

This Minecraft Plugin pulls Altimeter Data and Color Images from NASA's API to create the surface of Mars in Minecraft! The entire surface of Mars can be crossed in this Minecraft map, from the landing spot of the Curiosity Rover, to the towering Olympous Mons, and then on to the poles covered with dry ice. Kids and adults alike can explore the planet like never before, getting a neat perspective on areas previously viewable only from satellite imagery and rover-captured snapshots. The nature of Minecraft encourages exploration, and the ability for players to place themselves on Mars will inspire aspiring astronauts and scientists to follow their hopes into space.

Each block scales to around 463 meters. The colors are matched with a number of clay and ice blocks to find the most similar block based on color. Additionally, the height of the block is determined from the grayscale altimeter data. The combined effect is an immersive world, completely generated from real data captured from Mars.

## Build

There is a prebuilt jar file in the releases, you can [download MarsSpoon](https://github.com/janka102/mars-spoon-for-craters/releases/latest).

The plugin builds with Spigot API versions 1.9-1.12. Compatible servers have been tested to work for Spigot 1.9.2, 1.20.6, 1.21.11 and 26.3, and on Paper server 1.20.6.

**With Docker**

The Dockerfile will build the plugin automatically.

```bash
git clone git@github.com:janka102/mars-spoon-for-craters.git
cd mars-spoon-for-craters
docker build -o server/plugins .
```

To build against the lateset compatible Spigot API version instead, add `--build-arg SPIGOT_VERSION=1.12.2`.

**Without Docker**

Building requires Java 8 (for example [Temurin 8](https://adoptium.net/temurin/releases/?version=8)), Apache ant, curl, and ImageMagick.

- Download the Spigot 1.9.2 API, [`spigot-api-1.9.2-R0.1-20160507.064102-46-shaded.jar`](https://hub.spigotmc.org/nexus/content/repositories/snapshots/org/spigotmc/spigot-api/1.9.2-R0.1-SNAPSHOT/spigot-api-1.9.2-R0.1-20160507.064102-46-shaded.jar) from Spigot's Maven repository, and save it as `com.github.janka102.minecraft/lib/spigot.jar`. To build against the latest compatible Spigot API version instead, use the 1.12.2 API, [`spigot-api-1.12.2-R0.1-20180712.012057-156-shaded.jar`](https://hub.spigotmc.org/nexus/content/repositories/snapshots/org/spigotmc/spigot-api/1.12.2-R0.1-SNAPSHOT/spigot-api-1.12.2-R0.1-20180712.012057-156-shaded.jar).
- Download the image tiles from [NASA Mars Trek](https://trek.nasa.gov/mars/) with `./utils/fetch-images.sh`.

Then to build the plugin run this:

```bash
cd com.github.janka102.minecraft
ant
```

With or without Docker, this places `MarsSpoon.jar` in `server/plugins/`.

## Run

You need a Spigot compatible server.

[Paper](https://fill-ui.papermc.io/projects/paper) is one option. Download a server jar for 1.20.6 or older (1.20.6 needs Java 21) and save it as `server/server.jar`.

If you want to build a Spigot server instead, use their [BuildTools](https://www.spigotmc.org/wiki/buildtools/), since Spigot doesn't distribute server jars. Use the Java version that Minecraft version requires (Java 25 for 26.x):

```bash
java -jar BuildTools.jar --rev 26.3
cp spigot-26.3.jar server/server.jar
```

Then run the server.

*NOTE:* The start script it set to remove the world data after it shuts down so that the world is regenerated when it starts back up

```bash
cd server
./start.sh
```

## License

Copyright (C) 2016 Jesse Smick and Kyle Shankwiler

Licensed under the GNU Affero General Public License v3.0. See [LICENSE](LICENSE).
