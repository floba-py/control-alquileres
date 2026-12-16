-- Control de Alquileres: tabla para sincronizar los datos entre equipos.
-- Copiar todo y ejecutar una sola vez en Supabase > SQL Editor > New query > Run.

create table if not exists public.elementos (
  clave       text primary key,          -- por ejemplo 'pago:1797356476083'
  tipo        text not null,             -- config, dpto, inquilino, pago, fila
  padre       text,                      -- a qué departamento o inquilino pertenece
  datos       jsonb,                     -- los datos del elemento
  mod         timestamptz,               -- cuándo se modificó en el equipo
  eq          text,                      -- en qué equipo
  borrado     boolean not null default false,
  actualizado timestamptz not null default now()  -- cuándo llegó al servidor
);
create index if not exists elementos_actualizado on public.elementos (actualizado);

create or replace function public.elementos_tocar() returns trigger
language plpgsql as $$
begin
  new.actualizado := clock_timestamp();
  return new;
end $$;

drop trigger if exists elementos_tocar on public.elementos;
create trigger elementos_tocar before insert or update on public.elementos
for each row execute function public.elementos_tocar();

-- Solo los usuarios que inician sesión pueden leer y escribir.
alter table public.elementos enable row level security;
drop policy if exists "leer con sesion" on public.elementos;
drop policy if exists "agregar con sesion" on public.elementos;
drop policy if exists "modificar con sesion" on public.elementos;
create policy "leer con sesion"      on public.elementos for select to authenticated using (true);
create policy "agregar con sesion"   on public.elementos for insert to authenticated with check (true);
create policy "modificar con sesion" on public.elementos for update to authenticated using (true) with check (true);
revoke all on public.elementos from anon;

-- Permiso para los usuarios con sesión (en proyectos nuevos de Supabase hay que darlo aparte).
grant usage on schema public to authenticated;
grant select, insert, update on table public.elementos to authenticated;
