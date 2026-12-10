-- ShiftBrief Live schema (sb_* prefix for shared Supabase Postgres).

create extension if not exists pgcrypto;

create table if not exists sb_shift_rooms (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  title text not null,
  team_type text not null,
  status text not null default 'open',
  admin_pin_hash text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists sb_worker_updates (
  id uuid primary key default gen_random_uuid(),
  shift_id uuid not null references sb_shift_rooms(id) on delete cascade,
  worker_name text not null,
  role text not null,
  transcript text not null,
  audio_data_url text,
  source text not null default 'paste',
  created_at timestamptz not null default now()
);

create table if not exists sb_combined_briefs (
  id uuid primary key default gen_random_uuid(),
  shift_id uuid not null references sb_shift_rooms(id) on delete cascade,
  brief_title text not null,
  summary text not null,
  risk_level text not null,
  follow_up_message text not null,
  ai_result_json jsonb not null,
  confidence numeric not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists sb_shift_tasks (
  id uuid primary key default gen_random_uuid(),
  shift_id uuid not null references sb_shift_rooms(id) on delete cascade,
  title text not null,
  priority text not null default 'medium',
  owner text,
  status text not null default 'todo',
  reason text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_sb_shift_rooms_code on sb_shift_rooms (code);
create index if not exists idx_sb_worker_updates_shift_id on sb_worker_updates (shift_id);
create index if not exists idx_sb_combined_briefs_shift_id on sb_combined_briefs (shift_id);
create index if not exists idx_sb_shift_tasks_shift_id on sb_shift_tasks (shift_id);
