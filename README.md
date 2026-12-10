# POISONPULSE Website

Responsive creator website for poisonpulse.de with a POISN clan page, Twitch/YouTube/Discord links, dark/light theme and Caddy-managed HTTPS.

## Deploy on Debian 13

1. Point DNS A records for `@` and `www` to this server's public IPv4. Add AAAA only if IPv6 is configured and reachable.
2. Allow inbound TCP 80/443 (and optionally UDP 443) in the VPS firewall/provider firewall.
3. Install Docker Engine and the Compose plugin using Docker's official Debian instructions: https://docs.docker.com/engine/install/debian/
4. Clone and deploy:

```bash
git clone https://github.com/Txmmy01/PoisonPulse.git
cd PoisonPulse
sudo bash deploy.sh
```

Caddy automatically obtains and renews Let's Encrypt certificates. Do not run another web server on ports 80/443 at the same time.

## Logo

Place the supplied Minecraft logo at `assets/logo.png` and redeploy. The site has a text fallback if the image is not present.

## DNS records

| Type | Name | Value |
|---|---|---|
| A | @ | YOUR_SERVER_IPV4 |
| A | www | YOUR_SERVER_IPV4 |
| A | panel | YOUR_SERVER_IPV4 (once Pelican is installed) |
| A | node | YOUR_SERVER_IPV4 (if Wings uses this hostname) |

Use DNS-only initially if using Cloudflare proxy while issuing certificates; Caddy supports Cloudflare proxy too, but HTTP/TLS mode must be Full (strict). Create AAAA records only when the server has working public IPv6.

## Pelican / Wings

This repository deploys the public website only. Pelican Panel and Wings are separate services and need a database, panel encryption key, admin account, Wings configuration and firewall ports. Do not expose the Wings API without TLS or configure a proxy to an uninstalled service. After Pelican is installed and bound to localhost:8081, uncomment the panel site in Caddyfile and run `docker compose restart caddy`.

## Twitch live status

The Twitch profile link is active. Automatic live status and an embedded player require Twitch Developer application credentials and a small server-side API endpoint; never put the Twitch client secret in browser JavaScript.
