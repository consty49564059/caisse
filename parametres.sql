-- Informations de paiement affichées aux membres (numéro WhatsApp du caissier, moyens de paiement)
begin;
create table if not exists public.parametres (
  cle text primary key check (cle in ('tel_caissier','moyens_paiement')),
  valeur text not null check (char_length(valeur) between 1 and 300));
alter table public.parametres enable row level security;
revoke all on public.parametres from anon, authenticated;
grant select, insert, update, delete on public.parametres to authenticated;
drop policy if exists caissier on public.parametres;
drop policy if exists lire_parametres on public.parametres;
create policy caissier on public.parametres for all to authenticated using (public.est_caissier()) with check (public.est_caissier());
create policy lire_parametres on public.parametres for select to authenticated using (public.mon_id() is not null);
commit;
