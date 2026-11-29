# Flutter migration structure

- lib/core: shared configuration, theme and services
- lib/features/auth: authentication screens and flow
- lib/features/dashboard: owner/employee dashboard entry points
- lib/features/sites, tasks, materials, tools, boq, attendance, tracking: feature modules
- Supabase: use only client-safe URL and anon key; policies must enforce access.

No credentials are committed. Configure Supabase using compile-time environment variables.
