# VPS Auto Update

This repo includes optional automation for updating only the `seidr-web-login` container.

It does not deploy `/app`, service proxies, auth-gateway code, n8n, Harmonizer, AI PMO Hub, Agent Gateway, model/LLM code, metrics, or calculation code.

## Files

- `ops/update-seidr-web-login.sh`
- `ops/seidr-web-login-update.service`
- `ops/seidr-web-login-update.timer`

## Expected VPS Location

By default, the systemd unit expects this repository at:

```sh
/opt/seidr-web-login
```

Override `SEIDR_WEB_LOGIN_REPO_DIR` in the service if the repo lives elsewhere.

## What The Script Does

1. Pulls the latest repo changes with `git pull --ff-only`.
2. Builds `seidr-web-login:latest`.
3. Ensures Docker network `seidr_net` exists.
4. Removes the old `seidr-web-login` container if present.
5. Starts a new `seidr-web-login` container bound to `127.0.0.1:8088:80`.

## Install Timer

Copy the service and timer units to `/etc/systemd/system/`, then run:

```sh
sudo systemctl daemon-reload
sudo systemctl enable --now seidr-web-login-update.timer
```

Run an immediate update:

```sh
sudo systemctl start seidr-web-login-update.service
```

Check status:

```sh
systemctl status seidr-web-login-update.service
systemctl status seidr-web-login-update.timer
```
