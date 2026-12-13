-- Çeyiz Defteri: tablo, RLS, fotoğraf deposu ve izinler
-- Supabase > SQL Editor'de çalıştır (tekrar çalıştırılabilir)

create table if not exists public.ceyiz (
  id         bigint generated always as identity primary key,
  esya       text not null check (char_length(esya) between 1 and 80),
  kategori   text not null check (kategori in ('Mutfak','Yatak Odası','Banyo','Salon','El Emeği','Diğer')),
  adet       int  not null default 1 check (adet between 1 and 99),
  notu       text check (char_length(notu) <= 200),
  ekleyen    text check (char_length(ekleyen) <= 40),
  created_at timestamptz not null default now()
);

-- Fotoğraf dosya adı (yalnızca küçük harf, rakam, tire ve .jpg)
alter table public.ceyiz
  add column if not exists foto text check (foto ~ '^[a-z0-9-]+\.jpg$');

alter table public.ceyiz enable row level security;

-- Yalnızca okuma ve ekleme; güncelleme/silme policy'si yok
drop policy if exists "herkes okuyabilir" on public.ceyiz;
create policy "herkes okuyabilir" on public.ceyiz
  for select to anon using (true);

drop policy if exists "herkes ekleyebilir" on public.ceyiz;
create policy "herkes ekleyebilir" on public.ceyiz
  for insert to anon with check (true);

grant select, insert on public.ceyiz to anon;
grant usage, select on all sequences in schema public to anon;

-- Fotoğraf deposu: herkese açık okuma, 2 MB sınır, yalnızca JPEG
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ceyiz-foto', 'ceyiz-foto', true, 2097152, array['image/jpeg'])
on conflict (id) do update
  set public = true, file_size_limit = 2097152, allowed_mime_types = array['image/jpeg'];

-- Anon yalnızca bu depoya dosya ekleyebilir (silme ve güncelleme yok)
drop policy if exists "foto yukleme" on storage.objects;
create policy "foto yukleme" on storage.objects
  for insert to anon with check (bucket_id = 'ceyiz-foto');
