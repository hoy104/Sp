-- BOOK SP schema.sql
-- Supabase SQL Editor에 전체를 붙여 넣고 실행하세요.

create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  name text not null,
  price_krw integer not null check (price_krw >= 0),
  description text default '',
  image_url text default '',
  is_available boolean not null default true,
  rank_no integer not null default 999,
  source_label text default '',
  created_at timestamptz not null default now(),
  unique (category, rank_no)
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  phone text not null,
  items jsonb not null check (jsonb_typeof(items) = 'array'),
  total_amount integer not null check (total_amount >= 0),
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.orders enable row level security;

drop policy if exists "상품 공개 조회" on public.products;
drop policy if exists "주문 추가 허용" on public.orders;

create policy "상품 공개 조회"
on public.products for select to anon, authenticated
using (true);

create policy "주문 추가 허용"
on public.orders for insert to anon, authenticated
with check (
  char_length(customer_name) between 1 and 50
  and char_length(phone) between 7 and 20
  and jsonb_typeof(items) = 'array'
  and jsonb_array_length(items) > 0
);

grant select on public.products to anon, authenticated;
grant insert on public.orders to anon, authenticated;

-- 예시 상품 6권. 표지는 assets/covers 안의 자체 제작 임시 표지입니다.
insert into public.products
(category, name, price_krw, description, image_url, is_available, rank_no, source_label)
values
('소설', '프로젝트 헤일메리', 19800, '앤디 위어의 SF 소설.', 'assets/covers/project-hail-mary.svg', true, 1, '예시 상품 - 가격·순위 확인 필요'),
('소설', '싯다르타', 7200, '헤르만 헤세의 대표작.', 'assets/covers/siddhartha.svg', true, 2, '예시 상품 - 가격·순위 확인 필요'),
('소설', '모순', 11700, '양귀자의 장편소설.', 'assets/covers/moseun.svg', true, 3, '예시 상품 - 가격·순위 확인 필요'),
('소설', '괴테는 모든 것을 말했다', 15300, '문학 작품.', 'assets/covers/goethe.svg', true, 4, '예시 상품 - 가격·순위 확인 필요'),
('에세이', '행복할 거야 이래도 되나 싶을 정도로', 16200, '따뜻한 일상을 돌아보는 에세이.', 'assets/covers/happy.svg', true, 1, '예시 상품 - 가격·순위 확인 필요'),
('경제 경영', '돈의 심리학', 22320, '돈과 투자에 관한 심리학 책.', 'assets/covers/psychology-of-money.svg', true, 1, '예시 상품 - 가격·순위 확인 필요')
on conflict (category, rank_no) do update set
  name = excluded.name,
  price_krw = excluded.price_krw,
  description = excluded.description,
  image_url = excluded.image_url,
  is_available = excluded.is_available,
  source_label = excluded.source_label;
