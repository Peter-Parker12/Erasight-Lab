# Erasight Lab website

Static site (HTML, CSS, images) served by nginx in Docker, and exposed to the internet through a Cloudflare Tunnel.

## Structure
- `index.html`, `styles.css`: home page and shared styles
- `pilots/`: one page per pilot
- `images/`: logos and other small assets
- `Dockerfile`: builds the nginx image
- `docker-compose.yml`: runs the web container on host port **3920** and the `cloudflared` tunnel

## Deploy

1. Create the tunnel in Cloudflare Zero Trust (Networks > Tunnels > Create a tunnel) and copy its token.
2. Add a public hostname to the tunnel, for example `lab.example.com`:
   - Service type: `HTTP`
   - URL: `web:80`
   The `web` name works because both containers share the compose network.
3. On the server:
   ```bash
   cp .env.example .env          # then paste the token into CLOUDFLARE_TUNNEL_TOKEN
   docker compose up -d --build
   ```
4. Check locally: `curl -I http://127.0.0.1:3920` should return `200 OK`.
5. Check through the tunnel: open the public hostname from step 2.

## Operations
- Logs: `docker compose logs -f`
- Update after changing the site: `git pull && docker compose up -d --build`
- Stop: `docker compose down`

## Notes
- Port 3920 is bound to `127.0.0.1` only, so the site is reachable from the server itself and through the tunnel, not directly from the network.
- Keep `.env` out of git. It holds the tunnel token.
