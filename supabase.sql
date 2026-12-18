-- Lista de chequeo Eje Cafetero · 26 al 29 dic
-- Pegar todo en Supabase > SQL Editor > New query > Run

create table if not exists public.listas (
  persona    text primary key check (persona in ('Cristian', 'Yaneth', 'Eliana')),
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.listas enable row level security;

drop policy if exists "leer listas" on public.listas;
drop policy if exists "crear lista" on public.listas;
drop policy if exists "editar lista" on public.listas;

-- Todos pueden ver las tres listas
create policy "leer listas" on public.listas
  for select to anon using (true);

-- Solo se pueden crear o editar las listas de estas tres personas (nadie puede borrar)
create policy "crear lista" on public.listas
  for insert to anon
  with check (persona in ('Cristian', 'Yaneth', 'Eliana'));

create policy "editar lista" on public.listas
  for update to anon
  using (persona in ('Cristian', 'Yaneth', 'Eliana'))
  with check (persona in ('Cristian', 'Yaneth', 'Eliana'));
