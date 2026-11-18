#!/bin/bash
docker network create tplb

docker build -t im-nginx-lb ./tp-A

mkdir -p shared1 

mkdir -p shared2

echo '<h1>Hello 1<h1>' > shared1/index.html

echo '<h1>Hello 2<h1>' > shared2/index.html

docker run \
	--name nginx1 \
	--network=tplb \
	--rm \
	-d \
	-p 81:80\
	--mount type=bind,source="$(pwd)/shared1",target=/usr/share/nginx/html \
	nginx

docker run \
	--name nginx2 \
	--network=tplb \
	--rm \
	-d \
	-p 82:80 \
	--mount type=bind,source="$(pwd)/shared2",target=/usr/share/nginx/html \
	nginx

docker run \
	--name lb \
	--network=tplb \
	--rm \
	-d \
	-p 83:80 \
	im-nginx-lb

