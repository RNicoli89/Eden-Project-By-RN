alter table public.payments
  add column if not exists academic_year_id bigint
  references public.academic_years(id) on delete set null;

create index if not exists payments_academic_year_id_idx
  on public.payments (academic_year_id);

with linked_years as (
  select pa.payment_id,
         min(c.academic_year_id) as academic_year_id,
         count(distinct c.academic_year_id) as year_count
  from public.payment_allocations pa
  join public.charges c on c.id = pa.charge_id
  where c.academic_year_id is not null
  group by pa.payment_id
)
update public.payments p
set academic_year_id = ly.academic_year_id
from linked_years ly
where p.id = ly.payment_id
  and ly.year_count = 1
  and p.academic_year_id is null;

update public.payments p
set academic_year_id = ay.id
from public.academic_years ay
where p.academic_year_id is null
  and ay.label = extract(year from p.payment_date)::integer::text;

