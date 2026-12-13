-- Secret-link admin access. Replace REPLACE_WITH_SHA256_HEX with sha256(hex) of your secret token
-- (printf '%s' "$TOKEN" | shasum -a 256). Never commit the token itself.
create or replace function public.get_responses(p_token text)
returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if encode(sha256(convert_to(p_token, 'utf8')), 'hex') <> 'REPLACE_WITH_SHA256_HEX' then
    raise exception 'invalid link';
  end if;
  return coalesce((select jsonb_agg(to_jsonb(r) order by r.submitted_at) from public.responses r), '[]'::jsonb);
end $$;

revoke all on function public.get_responses(text) from public;
grant execute on function public.get_responses(text) to anon, authenticated;
