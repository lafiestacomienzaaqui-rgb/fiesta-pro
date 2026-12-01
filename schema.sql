-- Tabla de la nube para Fiesta Pro (Supabase)
create table if not exists public.eventos (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  data jsonb,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false
);
create index if not exists eventos_user_updated on public.eventos (user_id, updated_at);
alter table public.eventos enable row level security;

-- Cada decoradora ve y cambia solo sus propios eventos
drop policy if exists "ver propios" on public.eventos;
drop policy if exists "crear propios" on public.eventos;
drop policy if exists "cambiar propios" on public.eventos;
create policy "ver propios" on public.eventos for select using (auth.uid() = user_id);
create policy "crear propios" on public.eventos for insert with check (auth.uid() = user_id);
create policy "cambiar propios" on public.eventos for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
