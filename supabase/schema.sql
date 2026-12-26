-- Run FIRST, once, on a new Supabase project
create table cuts (id uuid primary key default gen_random_uuid(), slug text unique not null, name text not null, category text not null,
  is_package boolean not null default false, weight_kg numeric not null default 1, price int not null default 0 check (price >= 0),
  note text, stock_qty int not null default 0 check (stock_qty >= 0), in_stock boolean generated always as (stock_qty > 0) stored);
create table delivery_zones (id uuid primary key default gen_random_uuid(), name text not null, fee int not null default 0, min_order int not null default 0, delivery_window text);
create table settings (id int primary key default 1, next_slaughter_date date, bank_name text, account_name text, account_number text);
create table staff (user_id uuid primary key references auth.users on delete cascade, full_name text not null, role text not null);
create table orders (id uuid primary key default gen_random_uuid(),
  order_code text unique not null default 'CW-' || upper(substr(replace(gen_random_uuid()::text,'-',''),1,8)),
  pin text not null default lpad(floor(random()*10000)::text,4,'0'), customer_name text not null, customer_phone text not null, customer_email text,
  fulfillment_mode text not null, delivery_address text, delivery_zone_name text, items jsonb not null, total int not null,
  status text not null default 'pending', receipt_path text, paid_claimed_at timestamptz, paid_verified boolean not null default false,
  confirmed_by text, packaged_by text, dispatched_by text, delivered_by text, created_at timestamptz not null default now());

create function my_role() returns text language sql stable security definer set search_path = public as
$$ select role from staff where user_id = auth.uid() $$;

alter table cuts enable row level security;
alter table delivery_zones enable row level security;
alter table settings enable row level security;
alter table staff enable row level security;
alter table orders enable row level security;
create policy read_cuts on cuts for select using (true);
create policy read_zones on delivery_zones for select using (true);
create policy read_settings on settings for select using (true);
create policy admin_cuts on cuts for all to authenticated using (my_role()='Admin') with check (my_role()='Admin');
create policy admin_zones on delivery_zones for all to authenticated using (my_role()='Admin') with check (my_role()='Admin');
create policy admin_settings on settings for all to authenticated using (my_role()='Admin') with check (my_role()='Admin');
create policy own_staff on staff for select to authenticated using (user_id = auth.uid());
create policy staff_orders on orders for select to authenticated using (my_role() is not null);
-- staff can never read the delivery PIN
revoke select on orders from anon, authenticated;
grant select (id,order_code,delivery_zone_name,receipt_path,paid_claimed_at,paid_verified,customer_name,customer_phone,fulfillment_mode,delivery_address,items,total,status,confirmed_by,packaged_by,dispatched_by,delivered_by,created_at) on orders to authenticated;

create function place_order(p_items jsonb, p_name text, p_phone text, p_email text, p_mode text, p_address text, p_zone uuid)
returns json language plpgsql security definer set search_path = public as $$
declare i jsonb; c cuts; z delivery_zones; lines jsonb := '[]'; sum int := 0; q int; o orders;
begin
  if p_mode not in ('delivery','pickup') then raise exception 'Invalid order type'; end if;
  if coalesce(jsonb_array_length(p_items),0) = 0 then raise exception 'Your order is empty'; end if;
  for i in select value from jsonb_array_elements(p_items) loop
    q := (i->>'qty')::int;
    if q is null or q < 1 then raise exception 'Invalid quantity'; end if;
    update cuts set stock_qty = stock_qty - q where slug = i->>'slug' and stock_qty >= q returning * into c;
    if not found then raise exception 'Not enough stock'; end if;
    sum := sum + c.price * q;
    lines := lines || jsonb_build_object('name', c.name, 'qty', q);
  end loop;
  if p_mode = 'delivery' then
    select * into z from delivery_zones where id = p_zone;
    if not found then raise exception 'Choose a delivery region'; end if;
    if sum < z.min_order then raise exception 'Below the minimum order for this region'; end if;
    sum := sum + z.fee;
  end if;
  insert into orders (customer_name,customer_phone,customer_email,fulfillment_mode,delivery_address,delivery_zone_name,items,total)
  values (p_name,p_phone,p_email,p_mode,p_address,z.name,lines,sum) returning * into o;
  return json_build_object('code',o.order_code,'pin',o.pin,'total',o.total);
end $$;

create function attach_receipt(p_code text, p_pin text, p_path text) returns void language plpgsql security definer set search_path = public as $$
begin
  update orders set receipt_path=p_path, paid_claimed_at=now() where order_code=p_code and pin=p_pin and not paid_verified;
  if not found then raise exception 'Order not found'; end if;
end $$;
create function verify_payment(p_id uuid) returns void language plpgsql security definer set search_path = public as $$
begin
  if my_role() is distinct from 'Admin' then raise exception 'Admin only'; end if;
  update orders set paid_verified=true where id=p_id and status <> 'cancelled';
end $$;

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('receipts','receipts',false,5242880,array['image/jpeg','image/png','image/webp','application/pdf']);
create policy upload_receipt on storage.objects for insert to anon, authenticated with check (bucket_id='receipts');
create policy admin_read_receipt on storage.objects for select to authenticated using (bucket_id='receipts' and public.my_role()='Admin');

insert into settings (id) values (1);
insert into delivery_zones (name,fee) values ('Ikeja',2500),('Yaba / Surulere',2500),('Lekki Phase 1',2500),('Ikorodu',2500);
insert into cuts (slug,name,category,is_package,weight_kg,price,stock_qty) values
('beef-steak','Beef steak','Muscle Cuts',false,1,7500,20),('ribs','Ribs','Bones & Tail',false,1,6800,20),
('oxtail','Oxtail','Bones & Tail',false,1,9500,10),('shaki','Shaki (tripe)','Assorted / Offal',false,1,6000,20),
('pkg-25k','Starter Mix Package','Special Packages',true,4,25000,10),('pkg-50k','Family Feast Package','Special Packages',true,8,50000,10),
('pkg-100k','Jumbo House Package','Special Packages',true,16,100000,5),('pkg-200k','Mega / Event Package','Special Packages',true,32,200000,3);
