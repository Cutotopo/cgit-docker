FROM debian:trixie-slim

RUN apt update && \
    DEBIAN_FRONTEND=noninteractive apt install apache2 cgit python3-pygments python3-markdown -y --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

RUN a2enmod cgid && \
    a2enconf cgit

RUN ln -sf /dev/stdout /var/log/apache2/access.log && \
    ln -sf /dev/stderr /var/log/apache2/error.log

EXPOSE 80

CMD ["apache2ctl", "-D", "FOREGROUND"]