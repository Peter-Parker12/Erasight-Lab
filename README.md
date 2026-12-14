# Erasight Lab website

Static site (HTML, CSS, images) served by nginx in Docker. It is exposed to the internet through a Cloudflare Tunnel that runs outside this repo.

## Structure
- `index.html`, `styles.css`: home page and shared styles
- `pilots/`: one page per pilot
- `images/`: logos and other small assets
- `Dockerfile`: builds the nginx image
- `docker-compose.yml`: runs the web container on host port **3920**

## Deploy

1. On the server:
   ```bash
   docker compose up -d --build
   ```
2. Check locally: `curl -I http://127.0.0.1:3920` should return `200 OK`.
3. Point the Cloudflare Tunnel at the site. In Cloudflare Zero Trust (Networks > Tunnels), add a public hostname such as `lab.example.com` with service `HTTP` and URL `127.0.0.1:3920`. The tunnel connector (`cloudflared`) runs separately, with its own token. The token is not stored in this repo.
4. Open the public hostname to confirm.

## Operations
- Logs: `docker compose logs -f`
- Update after changing the site: `git pull && docker compose up -d --build`
- Stop: `docker compose down`

## Notes
- Port 3920 is bound to `127.0.0.1` only, so the site is reachable from the server itself and through the tunnel, not directly from the network.
