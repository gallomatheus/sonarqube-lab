#!/bin/bash

apt update

apt install -y \
  docker.io \
  docker-compose-v2 \
  git \
  curl \
  wget \
  unzip \
  openjdk-17-jdk

systemctl enable docker
systemctl start docker

usermod -aG docker vagrant

mkdir -p /opt/sonarqube

cp /vagrant/docker-compose.yml /opt/sonarqube/docker-compose.yml

cd /opt/sonarqube

docker compose up -d

# instalar sonar scanner
wget https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-4.8.0.2856-linux.zip
unzip sonar-scanner-cli-4.8.0.2856-linux.zip -d /opt/sonar-scanner
rm sonar-scanner-cli-4.8.0.2856-linux.zip
chown -R vagrant:vagrant /opt/sonar-scanner
echo "export PATH=$PATH:/opt/sonar-scanner/bin" | sudo tee -a /etc/profile

# instalar nodejs y npm
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo bash -
apt install -y nodejs

# token
# node sqp_e44e484a185d9221f41e3326e8956e3b95f007af
# html sqp_e147b943c30e020814b010a88740521b2ac5a5cd
