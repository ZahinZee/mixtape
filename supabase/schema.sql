-- mixtapes

create table public.mixtapes (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  message text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);


create table public.tracks (
  id uuid primary key default gen_random_uuid(),
  mixtape_id uuid not null references public.mixtapes(id) on delete cascade,
  youtube_url text not null,
  youtube_id text not null,
  title text not null,
  thumbnail_url text,
  author_name text,
  position int not null,
  created_at timestamptz not null default now()
);


create table public.recipients (
  id uuid primary key default gen_random_uuid(),
  mixtape_id uuid not null references public.mixtapes(id) on delete cascade,
  email text not null,
  sent_at timestamptz not null default now(),
  opened_at timestamptz
);

-- Row-level security (optional but recommended for Supabase)
alter table mixtapes enable row level security;
alter table tracks    enable row level security;
alter table recipients enable row level security;

create index idx_mixtapes_user_id on public.mixtapes(user_id);
create index idx_tracks_mixtape_id on public.tracks(mixtape_id);
create index idx_recipients_mixtape_id on public.recipients(mixtape_id);