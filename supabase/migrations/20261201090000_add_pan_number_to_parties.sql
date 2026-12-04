alter table public.parties
  add column pan_number text;

alter table public.parties
  add constraint parties_pan_number_format_check
  check (pan_number is null or pan_number ~ '^[0-9]{9}$');
