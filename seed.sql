-- Replace OWNER_UUID with the id from Supabase Authentication → Users,
-- then run this after supabase.sql.
do $$ declare eyes uuid; lips uuid; begin
  insert into public.categories(owner_id,name,description,sort_order) values('OWNER_UUID','Eyeshadow','Single shades from palettes and singles',0) returning id into eyes;
  insert into public.categories(owner_id,name,description,sort_order) values('OWNER_UUID','Lips','Lipsticks, glosses, liners, and more',1) returning id into lips;
  insert into public.makeup_items(owner_id,category_id,name,brand,collection_name,shade,product_type,finish,hex_color,notes) values
    ('OWNER_UUID',eyes,'Rosewater','ColourPop','Blush Crush Palette','Rosewater','Eyeshadow','Shimmer','#E9A3B2','Soft rosy pink with a luminous finish'),
    ('OWNER_UUID',eyes,'Peach Please','Morphe','35O3 Fierce By Nature','Peach Please','Eyeshadow','Matte','#EFA98C','Warm peach transition shade'),
    ('OWNER_UUID',eyes,'Mauve It','Natasha Denona','Mini Retro Palette','Mauve It','Eyeshadow','Matte','#A96779','Muted mauve for an easy everyday look'),
    ('OWNER_UUID',eyes,'Champagne Pop','Anastasia Beverly Hills','Soft Glam Palette','Champagne Pop','Eyeshadow','Metallic','#EBCB9C','Bright golden champagne lid shade'),
    ('OWNER_UUID',lips,'Petal Pink','Maybelline','Color Sensational','660 Petal Pink','Lipstick','Cream','#D9899B','A comfortable everyday pink'),
    ('OWNER_UUID',lips,'Clear Gloss','Fenty Beauty','Gloss Bomb','Fu$$y','Gloss','Glossy','#D89BA8','Sheer pink gloss'),
    ('OWNER_UUID',lips,'Pink Nude','NYX','Suede Matte Lip Liner','Pink Nude','Lip Liner','Matte','#B96F7E','Defines the lip shape before lipstick');
end $$;
