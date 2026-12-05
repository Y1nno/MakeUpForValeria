# Petal Cabinet

A static GitHub Pages makeup library backed by Supabase Auth, Postgres, and Storage, with editable categories, searchable shade cards, real product photos, and digital swatches.

## Quick start

1. Create a Supabase project.
2. Run `supabase.sql` in the Supabase SQL Editor.
3. Create one Supabase Auth user with email `owner@petalcabinet.local`, your chosen password, and automatic email confirmation enabled.
4. Copy the project URL, anon key, and owner email into `supabase-config.js`.
5. Replace every `OWNER_UUID` in `seed.sql` with the Auth user's UUID, then run it in the SQL Editor.
6. Publish this folder with GitHub Pages. The entry point is `index.html`.

If you previously ran an older no-auth SQL script, review the existing tables before rerunning this one. This script removes the old public policies, but an old schema may need a fresh project or a small migration to add `owner_id`.

GitHub Pages serves only the static frontend. Supabase Auth handles the simple password login, Postgres stores categories and shades, and private Storage stores product photos through temporary signed URLs. Only the authenticated owner can access the data under the RLS policies.

## Upload notes

- Supported photo types: JPG, PNG, and WEBP.
- Maximum photo size: 5 MB.
- The app intentionally keeps both a photo and a manually selected digital swatch because photos are more faithful to the actual product while swatches make quick browsing easier.
