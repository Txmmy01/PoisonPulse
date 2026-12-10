#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $EUID -ne 0 ]]; then echo "Bitte als root ausführen: sudo bash deploy.sh"; exit 1; fi
command -v docker >/dev/null || { echo "Docker fehlt. Installiere Docker Engine + Compose Plugin zuerst: https://docs.docker.com/engine/install/debian/"; exit 1; }
docker compose version >/dev/null || { echo "Docker Compose Plugin fehlt."; exit 1; }
BASE="/opt/poisonpulse"
mkdir -p "$BASE/site"
cp -a index.html clan assets "$BASE/site/"
cp Caddyfile docker-compose.yml "$BASE/"
cd "$BASE"
echo "Starte PoisonPulse-Webseite …"
docker compose up -d
sleep 3
docker compose ps
echo
echo "Fertig. Prüfe https://poisonpulse.de und https://www.poisonpulse.de (DNS muss vorher auf diesen Server zeigen)."
echo "Pelican wird bewusst nicht automatisch installiert: Panel/Wings benötigen eigene Datenbank-, Admin- und Node-Konfiguration."
