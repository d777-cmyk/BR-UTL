create table public.admins(user_id uuid primary key references auth.users(id) on delete cascade);
create table public.products(id uuid primary key default gen_random_uuid(), name text not null, category text not null, description text default '', image_url text default '', emoji text default '📦', retail numeric(12,2) not null check(retail>=0), wholesale numeric(12,2) not null check(wholesale>=0 and wholesale<=retail), stock integer not null default 0 check(stock>=0));
create table public.settings(id integer primary key check(id=1), whatsapp text default '', minimum numeric not null default 500 check(minimum>=0));
insert into public.settings(id) values(1);
alter table public.admins enable row level security;
alter table public.products enable row level security;
alter table public.settings enable row level security;
create policy own_admin on public.admins for select to authenticated using(user_id=auth.uid());
create policy read_products on public.products for select to anon,authenticated using(true);
create policy read_settings on public.settings for select to anon,authenticated using(true);
create policy manage_products on public.products for all to authenticated using(exists(select 1 from public.admins where user_id=auth.uid())) with check(exists(select 1 from public.admins where user_id=auth.uid()));
create policy manage_settings on public.settings for update to authenticated using(exists(select 1 from public.admins where user_id=auth.uid())) with check(exists(select 1 from public.admins where user_id=auth.uid()));
insert into public.products(name,category,retail,wholesale,stock,emoji,description) values ('Fone Bluetooth','Eletrônicos',79.90,49.90,30,'🎧','Produto demonstrativo'),('Copo térmico','Casa',59.90,39.90,30,'🥤','Produto demonstrativo'),('Kit ferramentas','Ferramentas',129.90,89.90,30,'🛠️','Produto demonstrativo'),('Mochila casual','Moda',89.90,59.90,30,'🎒','Produto demonstrativo'),('Bola de futebol','Esportes',69.90,44.90,30,'⚽','Produto demonstrativo'),('Mouse gamer','Games',99.90,69.90,30,'🖱️','Produto demonstrativo');
-- Após criar o usuário administrador em Authentication, execute separadamente:
-- insert into public.admins(user_id) values ('UUID-DO-USUARIO');
