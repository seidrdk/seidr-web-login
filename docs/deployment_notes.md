# Deployment Notes

This repo builds a static Docker container.

The container runs on the VPS as `seidr-web-login`.

The container binds to `127.0.0.1:8088:80`.

## Host Nginx Routes

- `seidr.dk/login` -> `127.0.0.1:8088/login.html`

The current temporary production target exposes only:

- `http://seidr.dk/login`

These are not public yet:

- `http://seidr.dk/`
- `http://seidr.dk/app`
- `http://seidr.dk/services/*`

The Nginx example exposes only `/login` and the static assets required by the login page.

Existing `aipmohub.cloud` setup remains untouched.

Hostinger may remain DNS manager.

VPS is the runtime.
