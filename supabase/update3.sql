-- Run AFTER update2.sql
alter table settings add column if not exists whatsapp text;

create or replace function add_staff(p_email text, p_name text, p_role text) returns void language plpgsql security definer set search_path = public as $$
begin
  if my_role() is distinct from 'Admin' then raise exception 'Admin only'; end if;
  if p_role not in ('Order Confirmer','Packer','Dispatch Rider') then raise exception 'Invalid role'; end if;
  insert into staff (user_id,full_name,role) select id,p_name,p_role from auth.users where lower(email)=lower(p_email)
  on conflict (user_id) do update set full_name=excluded.full_name, role=excluded.role where staff.role <> 'Admin';
  if not found then raise exception 'Could not add this account'; end if;
end $$;
create or replace function remove_staff(p_id uuid) returns void language plpgsql security definer set search_path = public as $$
begin
  if my_role() is distinct from 'Admin' then raise exception 'Admin only'; end if;
  delete from staff where user_id = p_id and role <> 'Admin';
end $$;
create or replace function cancel_order(p_id uuid) returns void language plpgsql security definer set search_path = public as $$
declare o orders; i jsonb;
begin
  if my_role() is distinct from 'Admin' then raise exception 'Admin only'; end if;
  update orders set status='cancelled' where id=p_id and status='pending' and not paid_verified returning * into o;
  if not found then raise exception 'Only unpaid pending orders can be cancelled'; end if;
  for i in select value from jsonb_array_elements(o.items) loop
    update cuts set stock_qty = stock_qty + (i->>'qty')::int where name = i->>'name';
  end loop;
end $$;
drop policy if exists admin_staff_list on staff;
create policy admin_staff_list on staff for select to authenticated using (my_role() = 'Admin');
grant execute on function add_staff, remove_staff, cancel_order to authenticated;
