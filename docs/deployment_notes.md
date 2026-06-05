# Deployment Notes

Build this repo as the `seidr-web-login` Docker image.

Run it on the VPS bound to `127.0.0.1:8088`.

## Host Nginx Routes

- `seidr.dk/` -> `127.0.0.1:8088`
- `seidr.dk/login` -> `127.0.0.1:8088/login.html`
- `seidr.dk/app` -> real app container, not this repo

Existing `aipmohub.cloud` setup remains untouched.

Hostinger may remain DNS manager.

VPS is the runtime.
