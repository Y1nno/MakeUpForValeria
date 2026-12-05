create extension if not exists pgcrypto;
create table if not exists public.categories(id uuid primary key default gen_random_uuid(),name text not null,description text default '',sort_order integer not null default 0,created_at timestamptz not null default now());
create table if not exists public.makeup_items(id uuid primary key default gen_random_uuid(),category_id uuid not null references public.categories(id) on delete cascade,name text not null,brand text default '',collection_name text default '',shade text default '',product_type text not null,finish text default '',hex_color text not null default '#D9A0B0' check(hex_color ~ '^#[0-9A-Fa-f]{6}$'),notes text default '',image_path text,created_at timestamptz not null default now());
alter table public.categories enable row level security;alter table public.makeup_items enable row level security;
create policy "Public can manage categories" on public.categories for all to anon,authenticated using(true) with check(true);
create policy "Public can manage makeup items" on public.makeup_items for all to anon,authenticated using(true) with check(true);
insert into storage.buckets(id,name,public) values('makeup-photos','makeup-photos',true) on conflict(id) do update set public=true;
create policy "Public can manage makeup photos" on storage.objects for all to anon,authenticated using(bucket_id='makeup-photos') with check(bucket_id='makeup-photos');
do $$ declare eyes uuid; lips uuid; begin
  insert into public.categories(name,description,sort_order) values('Eyeshadow','Single shades from palettes and singles',0) returning id into eyes;
  insert into public.categories(name,description,sort_order) values('Lips','Lipsticks, glosses, liners, and more',1) returning id into lips;
  insert into public.makeup_items(category_id,name,brand,collection_name,shade,product_type,finish,hex_color,notes) values
    (eyes,'Rosewater','ColourPop','Blush Crush Palette','Rosewater','Eyeshadow','Shimmer','#E9A3B2','Soft rosy pink with a luminous finish'),
    (eyes,'Peach Please','Morphe','35O3 Fierce By Nature','Peach Please','Eyeshadow','Matte','#EFA98C','Warm peach transition shade'),
    (eyes,'Mauve It','Natasha Denona','Mini Retro Palette','Mauve It','Eyeshadow','Matte','#A96779','Muted mauve for an easy everyday look'),
    (eyes,'Champagne Pop','Anastasia Beverly Hills','Soft Glam Palette','Champagne Pop','Eyeshadow','Metallic','#EBCB9C','Bright golden champagne lid shade'),
    (lips,'Petal Pink','Maybelline','Color Sensational','660 Petal Pink','Lipstick','Cream','#D9899B','A comfortable everyday pink'),
    (lips,'Clear Gloss','Fenty Beauty','Gloss Bomb','Fu$$y','Gloss','Glossy','#D89BA8','Sheer pink gloss'),
    (lips,'Pink Nude','NYX','Suede Matte Lip Liner','Pink Nude','Lip Liner','Matte','#B96F7E','Defines the lip shape before lipstick');
end $$;
