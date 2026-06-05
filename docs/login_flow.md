# Login Flow

1. User opens `seidr.dk`.
2. User clicks Login.
3. User signs in at `seidr.dk/login`.
4. Supabase authenticates email/password.
5. On success, the browser redirects to `/app`.
6. `/app` is routed by VPS Nginx to the real app container.
7. This repo does not serve `/app`.
