#!/usr/bin/env bash
set -Eeuo pipefail
if [[ $EUID -ne 0 ]]; then echo "Bitte als root ausführen: sudo bash deploy.sh"; exit 1; fi

# Install Docker Engine from Docker's official Debian repository if it is missing.
if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  . /etc/os-release
  if [[ "$ID" != "debian" ]]; then echo "Dieses Skript ist für Debian 13 ausgelegt."; exit 1; fi
  apt-get update
  apt-get install -y ca-certificates curl
  install -m 0755 -d /etc/apt/keyrings
  if [[ ! -s /etc/apt/keyrings/docker.asc ]]; then
    curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
    chmod a+r /etc/apt/keyrings/docker.asc
  fi
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian ${VERSION_CODENAME} stable" > /etc/apt/sources.list.d/docker.list
  apt-get update
  apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
  systemctl enable --now docker
fi

# Shared private network lets Caddy reach the Pelican container without publishing its port.
if ! docker network inspect poisonpulse_proxy >/dev/null 2>&1; then
  docker network create --driver bridge --subnet 172.30.0.0/24 poisonpulse_proxy >/dev/null
fi

BASE="/opt/poisonpulse"
mkdir -p "$BASE/site"
cp -a index.html clan assets "$BASE/site/"
cp Caddyfile docker-compose.yml pelican-compose.yml "$BASE/"
cd "$BASE"
echo "Starte PoisonPulse-Webseite und Reverse Proxy …"
docker compose up -d
docker compose ps
echo
echo "Website bereit, sobald DNS auf diesen Server zeigt: https://poisonpulse.de"
echo "Panel/Wings werden separat eingerichtet; siehe pelican-compose.yml und README.md."
