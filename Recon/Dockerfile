# Build golang
FROM golang:1.24-alpine AS build-golang
RUN apk add build-base

## Build subfinder
COPY ./subfinder /app
WORKDIR /app/subfinder
RUN go mod download
RUN go build /app/cmd/subfinder

## Build httpx
COPY ./httpx /app
WORKDIR /app/httpx
RUN go mod download
RUN go build /app/cmd/httpx

# Build python
FROM python:3-alpine AS build-python
# RUN apk add build-base

## Build recon
COPY ./main /app
WORKDIR /app/
RUN pip install rich==14.2.0 alive_progress

# Release
FROM python:3-alpine
RUN apk upgrade --no-cache \
    && apk add --no-cache bind-tools \
        ca-certificates \
        chromium \
        bash \
        ca-certificates \
        libgcc libstdc++ \
        libcrypto3 libssl3 \
        libpcap \
        libssh2 \
        lua5.4-libs \
        zlib \
        && rm -rf /var/cache/apk/*

RUN apk add --update --no-cache nmap

COPY --from=build-golang /app/subfinder /usr/local/bin/
COPY --from=build-golang /app/httpx /usr/local/bin/ 
COPY --from=build-python /usr/local/lib/python3.14/site-packages /usr/local/lib/python3.14/site-packages
COPY --from=build-python /app/ /app/

WORKDIR /app/
ENTRYPOINT ["python", "recon.py"]
# ENTRYPOINT ["ls", "/usr/local/lib/", "-R"]
