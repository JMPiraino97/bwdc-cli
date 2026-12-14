# Using Ubuntu image
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
# Installing libraries and dependencies
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
curl \
unzip \
libsecret-1-0 \
libatomic1 \
dbus-x11 \
ca-certificates \
&& rm -rf /var/lib/apt/lists/*

ENV BW_APP_DATA=/home/ubuntu/.config/'Bitwarden Directory Connector'/
RUN mkdir -p ${BW_APP_DATA} \
    && chown -R ubuntu:ubuntu /home/ubuntu

RUN chown -R ubuntu:ubuntu /etc/ssl/certs \
    && chmod 755 /etc/ssl/certs

ENV BWDC_VERSION=2026.9.0
# Using curl to download the CLI and placing it in usr/local/bin. Also giving the CLI executable permissions
RUN curl -L -o /tmp/bwdc.zip "https://github.com/bitwarden/directory-connector/releases/download/v${BWDC_VERSION}/bwdc-linux-${BWDC_VERSION}.zip" \
    && unzip /tmp/bwdc.zip -d /usr/local/bin/ \
    && chmod 755 /usr/local/bin/bwdc \
    && rm /tmp/bwdc.zip

# Set working directory for the data file
USER ubuntu:ubuntu
WORKDIR /home/ubuntu/.config/'Bitwarden Directory Connector'/
ENTRYPOINT ["bwdc"]