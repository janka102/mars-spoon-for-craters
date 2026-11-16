#!/bin/bash
cd "$( dirname "$0" )"
java -Xmx1024M -jar server.jar
rm -rf world
