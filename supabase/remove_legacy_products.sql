-- Remove retired placeholder products from the shop.
-- Safe to run more than once.
delete from products
where handle in ('star-burn-tee', 'core-logo-tee', 'cargo-pants');
