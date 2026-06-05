# Login Flow

1. User opens `seidr.dk`.
2. During the temporary production phase, the public entry point is `seidr.dk/login`.
3. User signs in at `seidr.dk/login`.
4. Supabase authenticates email/password.
5. On success, the browser redirects to `/app`.
6. `/app` is handled by another Docker container on the VPS through host Nginx.
7. This repo does not serve or proxy `/app`.
