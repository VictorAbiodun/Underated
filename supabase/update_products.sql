-- Add editorial image for homepage hero
insert into editorial (url, sort)
values ('/editorial-streetwear.jpg', 0)
on conflict do nothing;
