
FROM ubuntu:26.04

WORKDIR /wisecow

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/usr/games:/usr/bin:${PATH}"

RUN apt-get update && \
    apt-get install -y fortune-mod cowsay netcat-openbsd && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY ./wisecow.sh .

RUN chmod +x wisecow.sh

EXPOSE 4499

CMD ["./wisecow.sh"]

