FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install --no-install-recommends -y \
    build-essential \
    ca-certificates \
    cmake \
    git \
    libfftw3-dev \
    libusb-1.0-0-dev \
    pkg-config \
    python3 \
    python3-pip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/osmocom/rtl-sdr.git \
    && cd rtl-sdr \
    && mkdir build && cd build \
    && cmake ../ -DINSTALL_UDEV_RULES=ON \
    && make && make install \
    && ldconfig

RUN git clone https://github.com/EliasOenal/multimon-ng.git \
    && cd multimon-ng \
    && mkdir build && cd build \
    && cmake ../ \
    && make && make install

RUN pip install "psycopg[binary,pool]"

WORKDIR /app

CMD ["python3", "./sdr.py"]