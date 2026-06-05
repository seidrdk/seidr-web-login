# Deployment Notes

Build or pull this repo on the VPS from GitHub.

Run the container bound to `127.0.0.1:8088`.

Apply `nginx/seidr.dk.conf` only when ready.

The current safe public route is only:

- `http://seidr.dk/login`

Do not expose `/app` or `/services/*` yet.

The container runs as `seidr-web-login` and binds to `127.0.0.1:8088:80`.

Docker network: `seidr_net`.

Optional VPS auto-update support is documented in `docs/vps_auto_update.md`.
