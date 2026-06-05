# SEIDR Web Login

This repo provides the public login page for `seidr.dk/login`.

This repo does not own `/app`.

This repo does not own `/services/*`.

Temporary Nginx config exposes only `/login` and required static assets.

`/`, `/app`, and `/services/*` are blocked for now.

After successful Supabase login, browser redirects to `/app`.

Runtime target:

- container name: `seidr-web-login`
- local VPS binding: `127.0.0.1:8088:80`
- Docker network: `seidr_net`

Security:

Browser-side Supabase login only handles login UI.

Backend route protection is handled outside this repo.

GitHub repo:

https://github.com/seidrdk/seidr-web-login

Optional VPS auto-update support is documented in `docs/vps_auto_update.md`.
