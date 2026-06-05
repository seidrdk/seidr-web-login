# Login Flow

1. User opens `http://seidr.dk/login`.
2. `login.html` loads CSS and JS assets.
3. User enters email/password.
4. Supabase authenticates.
5. On success, browser redirects to `/app`.
6. `/app` is intentionally blocked/not active until the real app route is enabled.
