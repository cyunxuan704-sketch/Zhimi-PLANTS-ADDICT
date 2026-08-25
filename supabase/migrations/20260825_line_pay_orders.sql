create table if not exists public.orders (
  id uuid primary key, order_number text unique not null, customer_name text not null, customer_email text not null, customer_phone text not null, shipping_address text not null, subtotal integer not null, shipping_fee integer not null default 0, total_amount integer not null, currency text not null default 'TWD', payment_method text not null default 'line_pay', payment_status text not null default 'pending', order_status text not null default 'pending', line_pay_transaction_id text unique, paid_at timestamptz, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(), order_id uuid not null references public.orders(id) on delete restrict, product_id text not null, product_name text not null, price integer not null, quantity integer not null check (quantity > 0), subtotal integer not null
);
create index if not exists order_items_order_id_idx on public.order_items(order_id);
