# GitHub Setup

## Local Push

```sh
git init
git branch -M main
git remote add origin git@github-seidr-web-login:seidrdk/seidr-web-login.git
git add .
git status
git commit -m "Initial SEIDR web login shell"
git push -u origin main
```

Use SSH alias `github-seidr-web-login` if using a repo deploy key.

Do not commit `.env`.

Do not commit real Supabase credentials.
