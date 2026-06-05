# SEIDR Web Login

This repository is only the outbound public login shell for seidr.dk.

It owns:

- seidr.dk/
- seidr.dk/login

It does not own:

- seidr.dk/app
- AI PMO Hub
- n8n
- Data Harmonizer
- Agent Gateway
- local LLM/model gateway
- metrics
- calculation software
- backend authentication gateway

Current temporary production target:

- http://seidr.dk/login

The following are not public yet:

- http://seidr.dk/
- http://seidr.dk/app
- http://seidr.dk/services/*

After successful Supabase login, browser redirects to /app.

The /app route is handled by another Docker container on the VPS through host Nginx.

This repo must not proxy /app or /services/*.

Runtime target:

- container name: seidr-web-login
- local VPS binding: 127.0.0.1:8088:80
- Docker network: seidr_net

Security:

Browser-side Supabase login only handles login UI.

Backend route protection is handled outside this repo.

GitHub repo:

https://github.com/seidrdk/seidr-web-login
