-- Correct retail prices for the current UNDERATED drop.
-- Safe to run more than once.

update products set price_ngn = 15000
where handle in (
  'underated-timeless-blue',
  'underated-timeless-black',
  'underated-armed',
  'underated-dangerous',
  'underated-highway-piece'
);

update products set price_ngn = 10000 where handle = 'underated-state';
update products set price_ngn = 25000 where handle = 'underated-street-swag';
update products set price_ngn = 20000 where handle = 'underated-cuffs';

-- Comic Burst was only in the app fallback; add it to the database.
insert into products (handle, title, price_ngn, details, collection, images, sizes)
values (
  'comic-burst-tee',
  'Comic Burst Graphic Tee',
  12000,
  'Heavyweight 250 GSM premium cotton tee featuring high-density explosive comic UNDERATED graphics on chest. Drop shoulder oversized streetwear fit with reinforced ribbed collar.',
  'tees',
  array['/slide-6.webp'],
  '{"XS":5,"S":5,"M":5,"L":5,"XL":5,"XXL":0}'::jsonb
)
on conflict (handle) do update set
  title = excluded.title,
  price_ngn = excluded.price_ngn,
  details = excluded.details,
  collection = excluded.collection,
  images = excluded.images,
  sizes = excluded.sizes;
