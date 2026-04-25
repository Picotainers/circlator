# syntax=docker/dockerfile:1

FROM python:3.11-slim-bookworm AS builder

ARG DEBIAN_FRONTEND=noninteractive
ARG CIRCLATOR_VERSION=v1.5.5
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    git \
    gcc \
    g++ \
    make \
    zlib1g-dev \
    libbz2-dev \
    liblzma-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build
RUN git clone --depth 1 --branch "${CIRCLATOR_VERSION}" https://github.com/sanger-pathogens/circlator.git circlator
WORKDIR /build/circlator
RUN pip install --no-cache-dir --prefix=/install .

FROM python:3.11-slim-bookworm

ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    perl \
    samtools \
    bwa \
    prodigal \
    mummer \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /install /usr/local

WORKDIR /data
CMD ["circlator", "--help"]
