FROM --platform=linux/arm/v7 arm32v7/ubuntu:26.04
LABEL version="1.0" maintainer="Chad Hutchins <chadhutchins182@users.noreply.github.com>"

ARG VERSION
ARG PLATFORM

RUN apt-get -q update && apt-get -q -y install --no-install-recommends \
    ca-certificates \
    wget \
    g++ \
    libmp3lame-dev \
    libshout-dev \
    libconfig-dev \
    libconfig++-dev \
    fftw3-dev \
    make \
    librtlsdr-dev && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir /build && \
    wget https://github.com/szpajder/RTLSDR-Airband/archive/$VERSION.tar.gz -O - \
    | tar -xzC /build && \
    cd /build/RTLSDR-Airband-* && \
    make PLATFORM=$PLATFORM && \
    make install && \
    rm -rf /build

ENV LD_LIBRARY_PATH="/opt/vc/lib"
CMD ["rtl_airband", "-Fec", "/rtl_airband.conf"]
