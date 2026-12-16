-- GHAMZA CHAT initial schema (Supabase / PostgreSQL)
-- Business rules live in app_settings so admins can configure them; nothing
-- financial is hardcoded in clients, and balances change only via server code.
create extension if not exists pgcrypto;

create table public.app_settings (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);
insert into public.app_settings (key, value) values
  ('coin_packages', '[{"usd":0.99,"coins":9000},{"usd":2.99,"coins":30000},{"usd":4.99,"coins":52000},{"usd":9.99,"coins":100000},{"usd":19.99,"coins":220000},{"usd":49.99,"coins":600000}]'),
  ('vip_monthly_usd', '4.99'),
  ('level_diamond_reward', '2500'),
  ('gift_revenue_split', '{"host":40,"agent":30,"app":30}'),
  ('agency_ad_cost_coins', '100'),
  ('agency_ad_duration_hours', '24'),
  ('agency_join_cooldown_hours', '1')
on conflict (key) do nothing;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  public_id bigint unique not null,               -- unique account ID (admin-editable)
  display_name text not null,
  avatar_url text,
  country_code text,
  birth_date date,
  gender text check (gender in ('male','female')),
  bio text,
  level int not null default 1 check (level between 1 and 100),
  xp bigint not null default 0,
  vip_level int not null default 0,
  vip_until timestamptz,
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);

-- Exactly ONE room per account; room name/cover are independent of the profile.
create table public.rooms (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid unique not null references public.profiles(id) on delete cascade,
  name text not null,
  cover_url text,
  background_url text,                             -- agency background lives here
  created_at timestamptz not null default now()
);
create table public.room_roles (
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  role text not null check (role in ('owner','agency_owner','assistant','supervisor','member')),
  permissions jsonb not null default '{}',
  primary key (room_id, user_id)
);
create table public.room_followers (
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  primary key (room_id, user_id)
);

create table public.follows (
  follower_id uuid references public.profiles(id) on delete cascade,
  following_id uuid references public.profiles(id) on delete cascade,
  primary key (follower_id, following_id),
  check (follower_id <> following_id)
);
create table public.posts (                        -- community: images only, no video
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.profiles(id) on delete cascade,
  image_url text not null,
  caption text,
  created_at timestamptz not null default now()
);
create table public.post_likes (
  post_id uuid references public.posts(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  primary key (post_id, user_id)
);
create table public.post_comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  author_id uuid not null references public.profiles(id) on delete cascade,
  parent_id uuid references public.post_comments(id) on delete cascade,
  body text not null,
  created_at timestamptz not null default now()
);

create table public.message_requests (
  id uuid primary key default gen_random_uuid(),
  from_id uuid not null references public.profiles(id) on delete cascade,
  to_id uuid not null references public.profiles(id) on delete cascade,
  status text not null default 'pending' check (status in ('pending','accepted','rejected')),
  created_at timestamptz not null default now(),
  unique (from_id, to_id)
);
create table public.messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid not null references public.profiles(id) on delete cascade,
  receiver_id uuid not null references public.profiles(id) on delete cascade,
  body text,
  image_url text,
  created_at timestamptz not null default now(),
  check (body is not null or image_url is not null)
);
create table public.blocks (
  blocker_id uuid references public.profiles(id) on delete cascade,
  blocked_id uuid references public.profiles(id) on delete cascade,
  primary key (blocker_id, blocked_id)
);
create table public.reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references public.profiles(id),
  reported_id uuid not null references public.profiles(id),
  reason text not null,
  status text not null default 'open',
  created_at timestamptz not null default now()
);

create table public.wallets (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  coins bigint not null default 0 check (coins >= 0),
  diamonds bigint not null default 0 check (diamonds >= 0)
);
create table public.wallet_transactions (          -- append-only ledger, server-written
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id),
  kind text not null,                              -- recharge, gift_send, gift_receive, vip, store, reward, payout...
  coins_delta bigint not null default 0,
  diamonds_delta bigint not null default 0,
  ref_id uuid,
  created_at timestamptz not null default now()
);
create table public.gifts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null check (category in ('normal','premium','animated','rare','seasonal','limited')),
  image_url text,
  animation_url text,
  coin_price bigint not null check (coin_price > 0),
  active boolean not null default true
);
create table public.gift_sends (
  id uuid primary key default gen_random_uuid(),
  gift_id uuid not null references public.gifts(id),
  sender_id uuid not null references public.profiles(id),
  receiver_id uuid not null references public.profiles(id),
  room_id uuid references public.rooms(id),
  coin_price bigint not null,
  created_at timestamptz not null default now()
);

create table public.agencies (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid unique not null references public.profiles(id),
  room_id uuid unique not null references public.rooms(id),  -- existing room, never a second one
  name text not null,
  logo_url text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  identity_info jsonb,
  phone text,
  created_at timestamptz not null default now()
);
create table public.agency_members (
  agency_id uuid references public.agencies(id) on delete cascade,
  user_id uuid unique references public.profiles(id) on delete cascade,  -- one agency at a time
  role text not null default 'host' check (role in ('owner','assistant','supervisor','host','member')),
  status text not null default 'invited' check (status in ('invited','active','left')),
  joined_at timestamptz,
  left_at timestamptz,
  primary key (agency_id, user_id)
);
create table public.agency_ads (
  id uuid primary key default gen_random_uuid(),
  agency_id uuid not null references public.agencies(id) on delete cascade,
  advertiser_id uuid not null references public.profiles(id),
  body text not null,                              -- text-only ads
  cost_coins bigint not null,
  starts_at timestamptz not null default now(),
  ends_at timestamptz not null
);

create table public.store_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,                          -- frame, entrance, animated_name, id_card, room_background, badge, mic_effect, limited, royal_set, seasonal_gift
  preview_url text,
  description text,
  coin_price bigint not null check (coin_price >= 0),
  active boolean not null default true
);
create table public.user_items (
  user_id uuid references public.profiles(id) on delete cascade,
  item_id uuid references public.store_items(id) on delete cascade,
  expires_at timestamptz,
  primary key (user_id, item_id)
);
create table public.games (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  active boolean not null default true
);
create table public.game_results (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references public.games(id),
  user_id uuid not null references public.profiles(id),
  winnings bigint not null default 0,
  created_at timestamptz not null default now()
);
create table public.banners (                      -- events/announcements, admin-approved
  id uuid primary key default gen_random_uuid(),
  image_url text not null,
  title text,
  body text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now()
);
create table public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  kind text not null,
  payload jsonb not null default '{}',
  read_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references public.profiles(id),
  action text not null,
  target text,
  details jsonb not null default '{}',
  created_at timestamptz not null default now()
);

-- Row Level Security on everything; detailed policies land with each phase.
-- Financial tables get no client write policies at all (server-only).
alter table public.app_settings enable row level security;
alter table public.profiles enable row level security;
alter table public.rooms enable row level security;
alter table public.room_roles enable row level security;
alter table public.room_followers enable row level security;
alter table public.follows enable row level security;
alter table public.posts enable row level security;
alter table public.post_likes enable row level security;
alter table public.post_comments enable row level security;
alter table public.message_requests enable row level security;
alter table public.messages enable row level security;
alter table public.blocks enable row level security;
alter table public.reports enable row level security;
alter table public.wallets enable row level security;
alter table public.wallet_transactions enable row level security;
alter table public.gifts enable row level security;
alter table public.gift_sends enable row level security;
alter table public.agencies enable row level security;
alter table public.agency_members enable row level security;
alter table public.agency_ads enable row level security;
alter table public.store_items enable row level security;
alter table public.user_items enable row level security;
alter table public.games enable row level security;
alter table public.game_results enable row level security;
alter table public.banners enable row level security;
alter table public.notifications enable row level security;
alter table public.audit_logs enable row level security;
