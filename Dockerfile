FROM maven:3.9-eclipse-temurin-21-alpine

ENV TZ=America/Lima

WORKDIR /app

RUN apk add --no-cache tzdata \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
    && echo $TZ > /etc/timezone \
    && addgroup -S app && adduser -S -G app app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN mvn package -DskipTests -B \
    && mv target/helloworld-*.jar app.jar \
    && chown app:app app.jar

USER app

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
