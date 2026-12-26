-- Run LAST, after update3.sql
create or replace function advance_order(p_id uuid, p_pin text default null) returns void language plpgsql security definer set search_path = public as $$
declare o orders; r text := my_role(); n text;
begin
  select full_name into n from staff where user_id = auth.uid();
  select * into o from orders where id = p_id and paid_verified for update;
  if not found then raise exception 'Order not ready'; end if;
  if r = 'Order Confirmer' and o.status = 'pending' then update orders set status='confirmed', confirmed_by=n where id=p_id;
  elsif r = 'Packer' and o.status = 'confirmed' then update orders set status='packaged', packaged_by=n where id=p_id;
  elsif r = 'Dispatch Rider' and o.status = 'packaged' then update orders set status='dispatched', dispatched_by=n where id=p_id;
  elsif r = 'Dispatch Rider' and o.status = 'dispatched' then
    if p_pin is distinct from o.pin then raise exception 'Wrong PIN'; end if;
    update orders set status='delivered', delivered_by=n where id=p_id;
  else raise exception 'Not your step';
  end if;
end $$;
revoke execute on function advance_order from public, anon;
grant execute on function advance_order to authenticated;
