FROM arm32v7/ubuntu:26.04
LABEL version="2.0" maintainer="Chad Hutchins <chadhutchins182@https://github.com>"

ARG VERSION=v7.0.0

RUN apt-get -q update && apt-get -q -y install --no-install-recommends \
    ca-certificates \
    wget \
    build-essential \
    cmake \
    pkg-config \
    libmp3lame-dev \
    libshout3-dev \
    libconfig++-dev \
    libfftw3-dev \
    librtlsdr-dev && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /build && \
    wget -qO- "https://github.com{VERSION}.tar.gz" \
    | tar -xzC /build && \
    cd /build/RTLSDR-Airband-* && \
    mkdir build && cd build && \
    cmake -DNFM=ON -DPLATFORM=generic ../ && \
    make -j"$(nproc)" && \
    make install && \
    ldconfig && \
    rm -rf /build

CMD ["rtl_airband", "-Fec", "/rtl_airband.conf"]
