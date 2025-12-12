#!/bin/bash

apt update -y
apt upgrade -y

apt install -y docker.io

systemctl start docker
systemctl enable docker

usermod -aG docker ubuntu

mkdir -p /etc/systemd/system/docker.service.d
cat <<EOF > /etc/systemd/system/docker.service.d/override.conf
[Service]
ExecStart=
ExecStart=/usr/bin/dockerd -H fd:// -H tcp://127.0.0.1:2375
EOF

systemctl daemon-reload
systemctl restart docker

docker --version >> /home/ubuntu/docker-setup.log 2>&1
echo "Docker setup completed" >> /home/ubuntu/docker-setup.log