-- ① listings テーブル作成
create table public.listings (
  id         bigint generated always as identity primary key,
  name       text not null,
  give       text[] not null default '{}',
  want       text[] not null default '{}',
  comment    text default '',
  give_imgs  text[] default '{}',
  want_imgs  text[] default '{}',
  created_at timestamptz default now()
);

-- ② 誰でも読み書きできるようにRLSポリシーを設定
alter table public.listings enable row level security;

create policy "誰でも閲覧可能" on public.listings
  for select using (true);

create policy "誰でも投稿可能" on public.listings
  for insert with check (true);

create policy "誰でも更新可能" on public.listings
  for update using (true);

create policy "誰でも削除可能" on public.listings
  for delete using (true);
