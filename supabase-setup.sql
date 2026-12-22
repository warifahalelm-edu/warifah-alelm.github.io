-- ============================================================
--  وَصْل / بوابة تسجيل بيانات الطلاب — إعداد قاعدة البيانات
--  شغّل هذا الملف مرة واحدة كاملة في:
--    Supabase Dashboard → SQL Editor → New query → Run
-- ============================================================

-- 1) جدول التسجيلات (نفس الحقول التي يجمعها النموذج)
create table if not exists public.registrations (
  id            uuid primary key default gen_random_uuid(),
  account_name  text not null,
  account_email text not null unique,
  student       jsonb not null,
  guardian      jsonb not null,
  provider      text not null default 'نموذج التسجيل',
  created_at    timestamptz not null default now()
);

-- 2) صلاحيات الوصول للجدول (مطلوبة حتى تعمل سياسات RLS أدناه)
grant usage on schema public to anon, authenticated;
grant insert on public.registrations to anon;
grant select, delete on public.registrations to authenticated;

-- 3) تفعيل أمن الصفوف (RLS) — بدونه يصبح الجدول مكشوفًا للعامة
alter table public.registrations enable row level security;

-- 3) القواعد (نحذف القديم أولًا ليكون التشغيل قابلًا للتكرار بأمان)
drop policy if exists "public insert registrations" on public.registrations;
drop policy if exists "admin read registrations"    on public.registrations;
drop policy if exists "admin delete registrations"  on public.registrations;

-- السماح لأي زائر بإضافة تسجيل جديد من النموذج فقط (لا قراءة)
create policy "public insert registrations"
  on public.registrations
  for insert
  to anon
  with check (true);

-- القراءة والحذف لحساب الإدارة المُصادق عليه فقط
create policy "admin read registrations"
  on public.registrations
  for select
  to authenticated
  using (true);

create policy "admin delete registrations"
  on public.registrations
  for delete
  to authenticated
  using (true);

-- ============================================================
--  بعد تشغيل هذا الملف:
--  1) Authentication → Users → Add user
--       البريد: hanan@wasl.app  (أو أي بريد تختاره وتضعه في config.js)
--       كلمة المرور: اختر كلمة قوية ثم استخدمها في شاشة دخول الإدارة
--       فعّل «Auto Confirm User»
--  2) Project Settings → API → انسخ Project URL و anon key
--     وضعهما في config.js
-- ============================================================
