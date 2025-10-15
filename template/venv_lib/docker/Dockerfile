
# Docker: https://hub.docker.com/_/node
# Github: https://github.com/nodejs/docker-node


# Standard versions
# PHP 8.4 => php:8.4-{trixie,bookworm}

# Slim versions
# PHP 8.4 => php:8.4-{trixie-slim,bookworm-slim}

# Debian versions
# Debian 13 = trixie
# Debian 12 = bookworm


#ARG BASE_IMAGE=php:8.4-trixie-slim
ARG BASE_IMAGE=php:8.4-trixie-slim


FROM $BASE_IMAGE


# Installer les dépendances système nécessaires
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    build-essential \
    python3-tk \
    tk-dev \
    && rm -rf /var/lib/apt/lists/*


# Installer composer
RUN wget -qO /tmp/composer-setup.php https://getcomposer.org/installer && \
    php /tmp/composer-setup.php --install-dir=/usr/local/bin --filename=composer



RUN useradd -ms /bin/bash php
USER php


# npm config & shell aliases
ENV PATH=/home/php/.local/bin:$PATH


RUN echo 'alias l="ls -l --color=auto"' >> /home/php/.bashrc && \
    echo 'alias ll="ls -la --color=auto"' >> /home/php/.bashrc


CMD ["tail", "-f", "/dev/null"]

