-- Léon Hotel : autoriser l'Appartement F3 dans les réservations
alter table public.reservations drop constraint if exists reservations_chambre_check;
alter table public.reservations add constraint reservations_chambre_check
  check (chambre in ('standard','semi-luxe','semi-grand-luxe','grand-luxe','f3'));
