/* ============================================================
   إعدادات قاعدة البيانات — Supabase
   ------------------------------------------------------------
   املأ القيمتين أدناه من لوحة Supabase الخاصة بك:
     Project Settings → API
       • Project URL        ←  ضع قيمته في (url)
       • anon / public key  ←  ضع قيمته في (anonKey)

   ملاحظة الأمان: المفتاح (anonKey) آمن للنشر داخل المتصفح
   لأن قواعد RLS في supabase-setup.sql تمنع القراءة تمامًا
   إلا لحساب الإدارة المسجّل. لا تشارك أبدًا مفتاح
   (service_role) — فهو يتجاوز كل القواعد.

   بينما تبقى القيمتان فارغتين يعمل الموقع بالوضع المحلي
   التجريبي الحالي (localStorage) دون أي تغيير في السلوك.
   ============================================================ */
window.WASL_SUPABASE = {
  url: 'https://ywjucepzoqkekpnfdbcz.supabase.co',
  anonKey: 'sb_publishable_Eir8fHXOqYGJpt3PEAwG0w_ZJ-whuAg',
  /* البريد الذي ستنشئه في Supabase: Authentication → Users → Add user
     (مع خيار Auto Confirm). اسم المستخدم في شاشة الدخول يبقى
     «hanan elbahai» ويُترجم داخليًا إلى هذا البريد. */
  adminEmail: 'hanan@wasl.app',
};
