create table public.draw_offers (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references public.games(id) on delete cascade,
  offered_by uuid not null references auth.users(id),
  status text not null default 'pending'
    check (status in ('pending', 'accepted', 'declined', 'invalidated')),
  created_at timestamptz not null default now(),
  resolved_at timestamptz,
  constraint draw_offers_resolution_consistency
    check ((status = 'pending') = (resolved_at is null))
);

create unique index draw_offers_one_pending_per_game
  on public.draw_offers (game_id)
  where status = 'pending';

alter table public.draw_offers enable row level security;
revoke all on table public.draw_offers from public, anon, authenticated;
grant select on table public.draw_offers to authenticated;

create policy "Game participants can view draw offers"
  on public.draw_offers
  for select
  to authenticated
  using (
    exists (
      select 1
      from public.games as game
      where game.id = draw_offers.game_id
        and (game.white_id = auth.uid() or game.black_id = auth.uid())
    )
  );

create or replace function public.offer_draw(p_game_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_game public.games%rowtype;
  v_user uuid;
  v_offer public.draw_offers%rowtype;
begin
  v_user := auth.uid();
  if v_user is null then
    raise exception using errcode = '28000', message = 'Authentication required';
  end if;

  select *
  into v_game
  from public.games
  where id = p_game_id
  for update;

  if not found then
    raise exception using errcode = 'P0002', message = 'Game not found';
  end if;
  if v_game.status <> 'active' then
    raise exception using errcode = 'P0001', message = 'Game is not active';
  end if;
  if v_user is distinct from v_game.white_id
      and v_user is distinct from v_game.black_id then
    raise exception using errcode = '42501', message = 'Permission denied';
  end if;

  insert into public.draw_offers (game_id, offered_by)
  values (p_game_id, v_user)
  returning * into v_offer;

  return jsonb_build_object(
    'id', v_offer.id,
    'game_id', v_offer.game_id,
    'offered_by', v_offer.offered_by,
    'status', v_offer.status,
    'created_at', v_offer.created_at,
    'resolved_at', v_offer.resolved_at
  );
end;
$$;

create or replace function public.respond_draw_offer(
  p_offer_id uuid,
  p_accept boolean
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
  v_offer public.draw_offers%rowtype;
  v_game public.games%rowtype;
  v_status text;
begin
  v_user := auth.uid();
  if v_user is null then
    raise exception using errcode = '28000', message = 'Authentication required';
  end if;
  if p_accept is null then
    raise exception using errcode = '22023', message = 'A response is required';
  end if;

  select game.*
  into v_game
  from public.games as game
  join public.draw_offers as offer on offer.game_id = game.id
  where offer.id = p_offer_id
  for update of game;

  if not found then
    raise exception using errcode = 'P0002', message = 'Draw offer not found';
  end if;
  if v_game.status <> 'active' then
    raise exception using errcode = 'P0001', message = 'Game is not active';
  end if;
  if v_user is distinct from v_game.white_id
      and v_user is distinct from v_game.black_id then
    raise exception using errcode = '42501', message = 'Permission denied';
  end if;

  select *
  into v_offer
  from public.draw_offers
  where id = p_offer_id
    and game_id = v_game.id
  for update;

  if not found or v_offer.status <> 'pending' then
    raise exception using errcode = 'P0001', message = 'Draw offer is no longer pending';
  end if;
  if v_offer.offered_by = v_user then
    raise exception using errcode = '42501', message = 'Cannot accept your own draw offer';
  end if;

  v_status := case when p_accept then 'accepted' else 'declined' end;
  update public.draw_offers
  set status = v_status,
      resolved_at = pg_catalog.now()
  where id = p_offer_id
    and status = 'pending';

  if not found then
    raise exception using errcode = 'P0001', message = 'Draw offer is no longer pending';
  end if;

  if p_accept then
    update public.games
    set status = 'finished',
        result = 'draw',
        termination = 'agreement',
        finished_at = pg_catalog.now()
    where id = v_game.id
      and status = 'active';

    if not found then
      raise exception using errcode = 'P0001', message = 'Game is not active';
    end if;
  end if;

  return jsonb_build_object(
    'accepted', true,
    'status', case when p_accept then 'finished' else 'active' end,
    'result', case when p_accept then 'draw' else null end,
    'termination', case when p_accept then 'agreement' else null end
  );
end;
$$;

create or replace function public.lock_active_game_before_move()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_status text;
begin
  select status
  into v_status
  from public.games
  where id = new.game_id
  for update;

  if not found or v_status <> 'active' then
    raise exception using errcode = 'P0001', message = 'Game is not active';
  end if;

  return new;
end;
$$;

create or replace function public.invalidate_draw_offer_after_move()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.draw_offers
  set status = 'invalidated',
      resolved_at = pg_catalog.now()
  where game_id = new.game_id
    and status = 'pending';

  return new;
end;
$$;

create or replace function public.resolve_draw_offer_on_game_end()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.status in ('finished', 'aborted') and old.status = 'active' then
    update public.draw_offers
    set status = 'invalidated',
        resolved_at = pg_catalog.now()
    where game_id = new.id
      and status = 'pending';
  end if;

  return new;
end;
$$;

create trigger lock_active_game_before_move
  before insert on public.moves
  for each row execute function public.lock_active_game_before_move();

create trigger invalidate_draw_offer_after_move
  after insert on public.moves
  for each row execute function public.invalidate_draw_offer_after_move();

create trigger resolve_draw_offer_on_game_end
  after update of status on public.games
  for each row execute function public.resolve_draw_offer_on_game_end();

revoke all on function public.offer_draw(uuid)
  from public, anon, authenticated;
revoke all on function public.respond_draw_offer(uuid, boolean)
  from public, anon, authenticated;
revoke all on function public.lock_active_game_before_move()
  from public, anon, authenticated;
revoke all on function public.invalidate_draw_offer_after_move()
  from public, anon, authenticated;
revoke all on function public.resolve_draw_offer_on_game_end()
  from public, anon, authenticated;
grant execute on function public.offer_draw(uuid) to authenticated;
grant execute on function public.respond_draw_offer(uuid, boolean) to authenticated;

do $$
begin
  if exists (
    select 1 from pg_catalog.pg_publication
    where pubname = 'supabase_realtime'
  ) and not exists (
    select 1 from pg_catalog.pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'draw_offers'
  ) then
    execute 'alter publication supabase_realtime add table public.draw_offers';
  end if;
end;
$$;
