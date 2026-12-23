-- Catalog detail and pricing carried over from kornfieldonline.com (WooCommerce + wp2print).
-- Money is integer cents.

alter table categories
  add column if not exists woo_id integer unique,
  add column if not exists description text,
  add column if not exists sort_order integer not null default 0;

alter table products
  add column if not exists woo_type text not null default 'simple', -- simple | variable | fixed (wp2print by quantity) | area (wp2print by size)
  add column if not exists regular_price_cents integer,
  add column if not exists sale_price_cents integer,
  add column if not exists short_description text,
  add column if not exists description_html text,
  add column if not exists image_alts text[] not null default '{}',
  add column if not exists in_stock boolean not null default true,
  add column if not exists woo_url text,
  add column if not exists updated_at timestamptz not null default now();

-- A product can sit in several categories (WooCommerce allows it).
create table if not exists product_categories (
  product_id integer references products on delete cascade,
  category_id integer references categories on delete cascade,
  primary key (product_id, category_id)
);

-- Variations of variable products: one row per option combination.
create table if not exists product_variants (
  id serial primary key,
  product_id integer not null references products on delete cascade,
  woo_id integer unique,
  options jsonb not null,          -- {"Size": "22.6 in x 24 in", "Turnaround Time": "Regular (24-48hrs)"}
  price_cents integer,
  sku text
);
create index if not exists product_variants_product on product_variants (product_id);

-- Print products: total price for an exact option combination at a quantity break.
create table if not exists print_prices (
  id serial primary key,
  product_id integer not null references products on delete cascade,
  quantity integer not null,
  options jsonb not null,          -- {"Size": "...", "Color": "...", "Paper Type": "..."}
  total_cents integer not null,
  unique (product_id, quantity, options)
);

-- Finishing add-ons for print products (coating, die-cut, folding...), added on top of print_prices.
create table if not exists finishing_prices (
  id serial primary key,
  product_id integer not null references products on delete cascade,
  quantity integer not null,
  options jsonb not null,          -- {"Size": "4in x 9in", "Coating": "UV 2-Sides"}
  total_cents integer not null,
  unique (product_id, quantity, options)
);

-- Option-form add-ons for signs and banners (size, material, grommets...).
create table if not exists product_addons (
  id serial primary key,
  product_id integer not null references products on delete cascade,
  field text not null,
  option text not null,
  price_cents integer,             -- null = no surcharge listed
  pricing text,                    -- fixed | custom
  sort_order integer not null default 0
);
create index if not exists product_addons_product on product_addons (product_id);

alter table product_categories enable row level security;
alter table product_variants enable row level security;
alter table print_prices enable row level security;
alter table finishing_prices enable row level security;
alter table product_addons enable row level security;

create policy product_categories_read on product_categories for select using (true);
create policy product_variants_read on product_variants for select using (true);
create policy print_prices_read on print_prices for select using (true);
create policy finishing_prices_read on finishing_prices for select using (true);
create policy product_addons_read on product_addons for select using (true);

create policy product_categories_write on product_categories for all using (my_role() in ('owner', 'front_desk'));
create policy product_variants_write on product_variants for all using (my_role() in ('owner', 'front_desk'));
create policy print_prices_write on print_prices for all using (my_role() in ('owner', 'front_desk'));
create policy finishing_prices_write on finishing_prices for all using (my_role() in ('owner', 'front_desk'));
create policy product_addons_write on product_addons for all using (my_role() in ('owner', 'front_desk'));

-- Called by supabase/seed/import-catalog.mjs after inserting rows with explicit (WooCommerce) ids.
create or replace function sync_catalog_sequences() returns void language sql security definer as $$
  select setval(pg_get_serial_sequence('categories', 'id'), greatest((select max(id) from categories), 1));
  select setval(pg_get_serial_sequence('products', 'id'), greatest((select max(id) from products), 1));
$$;
revoke execute on function sync_catalog_sequences() from public, anon, authenticated;
