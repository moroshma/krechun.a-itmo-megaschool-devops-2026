from python:3.12-slim

run apt-get update && apt-get install -y openssh-client && pip install ansible-core


workdir /ansible