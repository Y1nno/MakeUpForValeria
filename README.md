# Petal Cabinet

A PHP-hosted makeup library backed by Supabase Postgres and Supabase Storage, with editable categories, searchable shade cards, real product photos, and digital swatches.

## Quick start

1. Create a Supabase project.
2. Run `supabase.sql` in the Supabase SQL Editor.
3. Copy the project URL and anon key into `supabase-config.js`.
4. Upload the contents of this folder to the hosting account's public web directory.

The PHP host is only serving the frontend shell. Supabase stores categories and shades in Postgres and stores product photos in a public Storage bucket. There is no app login or Auth dependency; use the hosting provider's privacy/password protection if the site must not be public.

## Upload notes

- Supported photo types: JPG, PNG, and WEBP.
- Maximum photo size: 5 MB.
- The app intentionally keeps both a photo and a manually selected digital swatch because photos are more faithful to the actual product while swatches make quick browsing easier.
