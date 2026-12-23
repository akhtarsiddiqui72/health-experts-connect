-- Run in Supabase SQL Editor. Prototype only: public submissions require production anti-spam and privacy review.
create extension if not exists pgcrypto;
create table public.experts(user_id uuid primary key references auth.users(id) on delete cascade,display_name text not null,specialty text not null,approved boolean not null default false);
create table public.questions(id uuid primary key default gen_random_uuid(),title text not null check(length(title) between 8 and 120),body text not null check(length(body) between 20 and 2000),category text not null,status text not null default 'pending' check(status in ('pending','published','rejected')),created_at timestamptz not null default now());
create table public.answers(id uuid primary key default gen_random_uuid(),question_id uuid not null references public.questions(id) on delete cascade,expert_id uuid not null references public.experts(user_id),body text not null check(length(body) between 30 and 5000),created_at timestamptz not null default now());
alter table public.experts enable row level security;alter table public.questions enable row level security;alter table public.answers enable row level security;
create policy "approved expert profiles visible" on public.experts for select to anon,authenticated using (approved=true);
create policy "published questions visible" on public.questions for select to anon,authenticated using(status='published');
create policy "public can submit pending questions" on public.questions for insert to anon,authenticated with check(status='pending');
create policy "answers on published questions visible" on public.answers for select to anon,authenticated using(exists(select 1 from public.questions q where q.id=question_id and q.status='published'));
create policy "approved experts can publish own answers" on public.answers for insert to authenticated with check(expert_id=(select auth.uid()) and exists(select 1 from public.experts e where e.user_id=(select auth.uid()) and e.approved=true) and exists(select 1 from public.questions q where q.id=question_id and q.status='published'));
-- Admin operations intentionally restricted to Supabase dashboard/service-side trusted operations.
-- To approve a verified expert: first invite user via Auth dashboard, obtain user UUID, then INSERT into experts with approved=true in SQL Editor.
-- To publish a screened question: UPDATE public.questions SET status='published' WHERE id='UUID';
