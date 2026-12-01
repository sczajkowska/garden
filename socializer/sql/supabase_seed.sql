insert into public.socializer_venues (id, name, description, votes, icon, voted) values
  ('venue-lakeside-house', 'Dom nad jeziorem', 'Całodniowy wynajem · 8 km', 5, '🏡', false),
  ('venue-green-camp', 'Pole namiotowe Zielony Gaj', 'Camping · kajaki w cenie', 3, '⛺', false),
  ('venue-lakeside-cafe', 'Kawiarnia nad wodą', 'Obiad i rejs żaglówką', 2, '☕', false)
on conflict (id) do update set
  name = excluded.name,
  description = excluded.description,
  votes = excluded.votes,
  icon = excluded.icon,
  voted = excluded.voted;

insert into public.socializer_expenses (id, name, detail, amount) values
  ('expense-cottage', 'Wynajem domku', 'Dwa dni', 1800),
  ('expense-food', 'Grill i jedzenie', 'Szacunkowo', 420),
  ('expense-kayaks', 'Kajaki', '2 × 120 zł', 240)
on conflict (id) do update set
  name = excluded.name,
  detail = excluded.detail,
  amount = excluded.amount;

insert into public.socializer_people (id, name, initials, status, color) values
  ('person-marta', 'Marta Kowalska', 'MK', 'Potwierdzono', '#d9b9aa'),
  ('person-kamil', 'Kamil Nowak', 'KN', 'Potwierdzono', '#b8ccd1'),
  ('person-julia', 'Julia Wiśniewska', 'JW', 'Potwierdzono', '#d7c5a3'),
  ('person-piotr', 'Piotr Lewandowski', 'PL', 'Oczekuje', '#c0c8ad'),
  ('person-ola', 'Ola Majewska', 'OM', 'Potwierdzono', '#d9b3bd')
on conflict (id) do update set
  name = excluded.name,
  initials = excluded.initials,
  status = excluded.status,
  color = excluded.color;
