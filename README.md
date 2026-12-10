# POISONPULSE

Creator website for poisonpulse.de: homepage, POISN clan page, Twitch/YouTube/Discord links, dark/light theme and Caddy-managed HTTPS.

## DNS (same server IPv4)
Create these records at your DNS provider:

| Type | Name | Value |
|---|---|---|
| A | @ | YOUR_SERVER_IPV4 |
| A | www | YOUR_SERVER_IPV4 |
| A | panel | YOUR_SERVER_IPV4 |
| A | node | YOUR_SERVER_IPV4 |

Only add AAAA records if public IPv6 is configured and reachable. With Cloudflare, set records to DNS-only (grey cloud) while Caddy obtains Let's Encrypt certificates. Open inbound TCP 80 and 443; UDP 443 is optional for HTTP/3.

## One-command website setup (Debian 13)
After DNS points to this server and ports 80/443 are free:

```bash
git clone https://github.com/Txmmy01/PoisonPulse.git
cd PoisonPulse
sudo bash deploy.sh
```

The script installs Docker Engine + Compose from Docker's official Debian repository if missing, creates the shared private Docker network, and starts the website/reverse proxy. Caddy automatically issues and renews HTTPS certificates. It needs exclusive control of host ports 80/443.

## Logo
Upload the supplied Minecraft logo as `assets/logo.png` in this repository. The website has a text fallback until the image is added.

## Pelican Panel and Wings on the same KVM
The public website's Caddy proxy already has routes for `panel.poisonpulse.de` and `node.poisonpulse.de`. Use the included `pelican-compose.yml` for the Panel behind Caddy. Do NOT use Pelican's all-in-one installer with Traefik on this host: it also claims ports 80/443 and would conflict with Caddy.

```bash
cd PoisonPulse
sudo docker compose -f pelican-compose.yml up -d
```

Then complete the Panel setup at https://panel.poisonpulse.de/installer and create the administrator. Install Wings following https://pelican.dev/docs/wings/install/. In the Panel create a node with FQDN `node.poisonpulse.de`, scheme HTTPS, Behind Proxy enabled, proxy port 443 and Wings listen port 8080. Configure Wings API TLS as disabled (Caddy terminates HTTPS), then start Wings. Allow TCP 2022 for SFTP and the game allocation ports you choose; block public TCP 8080 because it is only the Caddy-to-Wings upstream.

Keep the Docker network `poisonpulse_proxy` and Panel service name `pelican-panel` unchanged unless you also update Caddyfile. The Panel compose file uses a private shared Docker network and does not publish its HTTP port publicly.

## Twitch
The Twitch channel link is active. The stream area is ready for an embedded player; an automatic live/offline badge requires Twitch Developer API credentials and a server-side endpoint. Never put the Twitch client secret in frontend JavaScript.
