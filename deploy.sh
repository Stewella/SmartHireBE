#!/bin/bash

#
# /**
# *@Author Akbar Riyan Nugroho
# */
#


echo "Deploy Run .."
cp /home/dockerfile/conf/dev_application.properties /home/apps/dev/catra-diglett/src/main/resources/application.properties
# mvn clean install -DskipTests
docker build -t siska/dev_diglett .
docker stop dev_diglett
docker rm dev_diglett
docker run -d --name=dev_diglett --net postgress-network --ip 172.19.0.6 siska/dev_diglett
