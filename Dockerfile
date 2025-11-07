FROM maven:3.8.2-openjdk-11-slim AS MAVEN_BUILD
# RUN addgroup -S springapps && adduser -S springapps -G springapps
# RUN apk add ttf-dejavu
# USER springapps:springapps
MAINTAINER Akbar Riyan Nugroho
COPY pom.xml /build/
COPY src /build/src/
WORKDIR /build/
RUN mvn package
FROM openjdk:11-jdk-slim
WORKDIR /app
COPY --from=MAVEN_BUILD /build/target/diglett-0.0.1-SNAPSHOT.jar /app/
ENTRYPOINT ["java","-XX:+UnlockExperimentalVMOptions", "-XX:+UseZGC", "-jar","diglett-0.0.1-SNAPSHOT.jar"]


