FROM ubuntu:22.04

ARG USER_UID=1000
ARG USER_GID=1000

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        alien \
        build-essential \
        ca-certificates \
        curl \
        rpm \
        sudo \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd -g "${USER_GID}" makerpm \
    && useradd -m -u "${USER_UID}" -g "${USER_GID}" -s /bin/bash makerpm \
    && usermod -aG sudo makerpm \
    && printf 'makerpm ALL=(ALL) NOPASSWD: ALL\n' > /etc/sudoers.d/makerpm \
    && chmod 0440 /etc/sudoers.d/makerpm

USER makerpm
WORKDIR /home/makerpm

RUN mkdir -p rpmbuild/{BUILD,RPMS,SOURCES,SPECS,SRPMS} \
    && echo '%_topdir %(echo $HOME)/rpmbuild' > .rpmmacros

COPY --chown=makerpm:makerpm download_and_convert_script.sh ./
RUN chmod +x download_and_convert_script.sh

WORKDIR /output
CMD ["bash", "-c", "printf 'container\\n' | /home/makerpm/download_and_convert_script.sh"]
