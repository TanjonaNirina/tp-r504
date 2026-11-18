#!/bin/bash
sudo docker stop nginx1 nginx2 lb
sudo docker network rm tplb
