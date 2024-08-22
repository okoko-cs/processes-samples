# Copyright 2024 CS GROUP - France, http://www.c-s.fr
# All rights reserved

FROM ubuntu:22.04
LABEL maintainer="CS GROUP"

COPY resources/layer-cleanup.sh /usr/local/bin
RUN chmod +x /usr/local/bin/layer-cleanup.sh
COPY resources/entrypoint.sh /usr/local/bin
RUN chmod +x /usr/local/bin/entrypoint.sh

RUN apt-get update --quiet && \
    apt-get install --quiet --yes --no-install-recommends \
        gdal-bin \
        && \
    layer-cleanup.sh

ENTRYPOINT ["entrypoint.sh"]
