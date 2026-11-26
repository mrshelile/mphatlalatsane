create or replace function public.resign_game(p_game_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_game public.games%rowtype;
  v_user uuid;
  v_resigning_color text;
  v_winner text;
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

  if v_game.white_id = v_user then
    v_resigning_color := 'white';
    v_winner := 'black';
  elsif v_game.black_id = v_user then
    v_resigning_color := 'black';
    v_winner := 'white';
  else
    raise exception using errcode = '42501', message = 'Permission denied';
  end if;

  update public.games
  set status = 'finished',
      result = v_winner,
      termination = 'resignation',
      finished_at = now()
  where id = p_game_id
    and status = 'active';

  if not found then
    raise exception using errcode = 'P0001', message = 'Game is not active';
  end if;

  return jsonb_build_object(
    'accepted', true,
    'status', 'finished',
    'result', v_winner,
    'termination', 'resignation'
  );
end;
$$;

revoke all on function public.resign_game(uuid) from public;
grant execute on function public.resign_game(uuid) to authenticated;
