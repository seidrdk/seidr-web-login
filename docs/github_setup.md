# GitHub Setup

Repo URL:

https://github.com/seidrdk/seidr-web-login

## HTTPS Remote

```sh
cd path/to/seidr-web-login

git init
git branch -M main
git remote add origin https://github.com/seidrdk/seidr-web-login.git
git add .
git status
git commit -m "Initial SEIDR web login shell"
git push -u origin main
```

## SSH Alternative

```sh
git remote remove origin
git remote add origin git@github.com:seidrdk/seidr-web-login.git
git push -u origin main
```

## Before Pushing

- Do not commit `.env`.
- Do not commit real Supabase secrets.
- Confirm `public/app.html` does not exist.
- Confirm no `admin.seidr.dk` references exist.
- Confirm no `seidr_internal` references exist.
