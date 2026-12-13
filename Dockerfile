FROM eclipse-temurin:21-jre

WORKDIR /app

COPY velocity-3.5.1-615.jar velocity-3.5.1-615.jar
COPY velocity.toml velocity.toml
COPY forwarding.secret forwarding.secret
COPY start.sh start.sh

RUN chmod +x start.sh

EXPOSE 25565

CMD ["./start.sh"]