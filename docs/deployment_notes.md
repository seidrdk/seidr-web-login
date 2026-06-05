# Deployment Notes

This repo builds a static Docker container.

The container runs on the VPS as `seidr-web-login`.

The container binds to `127.0.0.1:8088:80`.

## Host Nginx Routes

- `seidr.dk/` -> `127.0.0.1:8088`
- `seidr.dk/login` -> `127.0.0.1:8088/login.html`
- `seidr.dk/app` -> real app container, not this repo

Existing `aipmohub.cloud` setup remains untouched.

Hostinger may remain DNS manager.

VPS is the runtime.
