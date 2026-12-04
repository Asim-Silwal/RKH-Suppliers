alter table public.parties
  add column if not exists pan_number text;

do $migration$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'parties_pan_number_format_check'
      and conrelid = 'public.parties'::regclass
  ) then
    alter table public.parties
      add constraint parties_pan_number_format_check
      check (pan_number is null or pan_number ~ '^[0-9]{9}$');
  end if;
end
$migration$;
