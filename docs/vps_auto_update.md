# VPS Auto Update

Purpose:

The VPS automatically checks the GitHub repo for new commits, pulls the latest version, rebuilds the Docker image, and restarts the `seidr-web-login` container.

## VPS Paths

- Repo path: `/opt/seidr/seidr-web-login`
- Update script: `/opt/seidr/update-seidr-web-login.sh`
- Container: `seidr-web-login`
- Image: `seidr-web-login:latest`
- Network: `seidr_net`
- Binding: `127.0.0.1:8088:80`

## Install Commands On VPS

```sh
sudo cp ops/update-seidr-web-login.sh /opt/seidr/update-seidr-web-login.sh
sudo chmod +x /opt/seidr/update-seidr-web-login.sh

sudo cp ops/seidr-web-login-update.service /etc/systemd/system/seidr-web-login-update.service
sudo cp ops/seidr-web-login-update.timer /etc/systemd/system/seidr-web-login-update.timer

sudo systemctl daemon-reload
sudo systemctl enable --now seidr-web-login-update.timer
```

## Manual Run

```sh
sudo /opt/seidr/update-seidr-web-login.sh
```

## Check Timer

```sh
systemctl list-timers | grep seidr-web-login
```

## Check Logs

```sh
journalctl -u seidr-web-login-update.service -n 80 --no-pager
journalctl -u seidr-web-login-update.service -f
```

## Normal Workflow

1. Edit code locally.
2. Commit and push to GitHub.
3. VPS detects new commit within 2 minutes.
4. VPS pulls, builds, and restarts the container.

## Important

- Existing `aipmohub.cloud` setup remains untouched.
- Existing n8n container remains untouched.
- This repo only updates `seidr-web-login`.
