# LAKSHMIDYECHEM Billing

GST billing app with login. Bills are stored online (Supabase).

## 1. Supabase setup
1. supabase.com > New project (region: Mumbai).
2. Authentication > sign-in settings: "Allow new users to sign up" OFF.
3. Authentication > Users > Add user (apna email + password, "Auto confirm" ON).
4. SQL Editor: setup.sql paste karein, OWNER-EMAIL ki jagah apna email likhein, Run.
5. Project URL aur publishable (anon) key config.js me daalein.

Secret / service_role key aur database password kahin upload na karein.

## 2. GitHub Pages
1. New repository "ldc-billing" (Public).
2. Is folder ki saari files upload karein > Commit changes.
3. Settings > Pages > Deploy from a branch > main, / (root) > Save.
4. Link: https://YOUR-USERNAME.github.io/ldc-billing/

## 3. Staff access
Do kaam: Supabase me "Add user", aur SQL Editor me:
    insert into public.allowed_users (email) values ('staff@example.com');
Access band karna:
    delete from public.allowed_users where email = 'staff@example.com';

Staff: bill bana, dekh aur edit kar sakta hai. Owner: delete aur backup bhi.
