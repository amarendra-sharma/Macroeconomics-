-- ma_self_study: paid per-student self-study with Asha for Macroeconomics, generated from the Financial Derivatives originals (gen.py).
alter table public.ma_course add column if not exists is_self_study boolean not null default false;
create table if not exists public.ma_selfstudy_section (chapter int not null, sec int not null, title text not null, primary key (chapter, sec));
alter table public.ma_selfstudy_section enable row level security;
drop policy if exists ma_selfstudy_section_read on public.ma_selfstudy_section;
create policy ma_selfstudy_section_read on public.ma_selfstudy_section for select using (true);
revoke insert, update, delete, truncate on public.ma_selfstudy_section from anon, authenticated;
grant select on public.ma_selfstudy_section to anon, authenticated;
delete from public.ma_selfstudy_section;
delete from public.ma_selfstudy_section;
insert into public.ma_selfstudy_section (chapter, sec, title) values
(1, 1, 'Theme One: Scarcity Forces Choice — Including Choices About Choice'),
(1, 2, 'Theme Two: Incentives Matter — And Often Backfire'),
(1, 3, 'Theme Three: Trade and Specialization Create Wealth — But Not for Everyone'),
(1, 4, 'Theme Four: Markets Are Powerful — And Have Predictable Failure Modes'),
(1, 5, 'Theme Five: Macro Is Not Just Aggregated Micro'),
(1, 6, 'Theme Six: Institutions Are Where Economics and Politics Meet'),
(1, 7, 'Interactive: Six Themes Cross-Reference'),
(1, 8, 'Worked Examples'),
(2, 1, 'What Economists Actually Do'),
(2, 2, 'The Correlation-Causation Problem and Why It Matters'),
(2, 3, 'The Credibility Revolution: Four Methods That Changed Empirical Economics'),
(2, 4, 'Positive and Normative — But Less Cleanly Separated Than Is Commonly Supposed'),
(2, 5, 'Why Economists Disagree'),
(2, 6, 'Interactive: Evaluating Empirical Claims'),
(2, 7, 'Worked Examples'),
(3, 1, 'Absolute vs Comparative Advantage'),
(3, 2, 'The Sources of Comparative Advantage'),
(3, 3, 'The Distributional Question: Who Wins and Who Loses'),
(3, 4, 'Trade Policy Instruments'),
(3, 5, 'Interactive: Comparative Advantage Calculator'),
(3, 6, 'Worked Examples'),
(4, 1, 'What a Market Is and What It Is Not'),
(4, 2, 'Demand: How Quantity Demanded Varies with Price'),
(4, 3, 'Supply: How Quantity Supplied Varies with Price'),
(4, 4, 'Equilibrium: Where Supply Meets Demand'),
(4, 5, 'Information Failures: Where the Textbook Model Breaks Down'),
(4, 6, 'Search Frictions: When Finding Counterparties is Costly'),
(4, 7, 'Expectations: When the Future Drives the Present'),
(4, 8, 'Interactive: Market Equilibrium Simulator'),
(4, 9, 'Worked Examples'),
(5, 1, 'Price Elasticity of Demand'),
(5, 2, 'The Determinants of Elasticity'),
(5, 3, 'Elasticity and Total Revenue'),
(5, 4, 'Tax Incidence: Who Really Pays'),
(5, 5, 'Supply Elasticity'),
(5, 6, 'Cross-Price and Income Elasticities'),
(5, 7, 'Interactive: Elasticity Explorer'),
(5, 8, 'Worked Examples'),
(6, 1, 'Price Ceilings: Rent Control as the Textbook Case'),
(6, 2, 'Price Floors: The Minimum Wage Debate'),
(6, 3, 'Taxes: Beyond Pure Deadweight Loss'),
(6, 4, 'Subsidies: When the Government Wants More of Something'),
(6, 5, 'Externalities and Pigouvian Taxes'),
(6, 6, 'When Government Helps and When It Hurts: A Summary Framework'),
(6, 7, 'Interactive: Policy Instrument Comparison'),
(6, 8, 'Worked Examples'),
(7, 1, 'What "GDP" Actually Means: Six Words That Each Matter'),
(7, 2, 'The National Income Identity: One Number, Three Faces'),
(7, 3, 'What Counts, What Does not, and Why'),
(7, 4, 'Real vs. Nominal: Why the Distinction Decides Elections'),
(7, 5, 'GDP and Welfare: What the Number Cannot See'),
(8, 1, 'What the CPI Is, and What It Tries to Do'),
(8, 2, 'How the CPI Is Actually Calculated'),
(8, 3, 'Why the CPI Is Probably Wrong (and the BLS Knows It)'),
(8, 4, 'The CPI vs. the GDP Deflator: Two Inflation Numbers, Two Stories'),
(8, 5, 'Real Interest Rates: The Most Important Number Few Readers Have Heard Of'),
(8, 6, 'Comparing Prices Over Time: A Personally Relevant Example'),
(8, 7, 'When Inflation Goes Off the Rails: Hyperinflation'),
(9, 1, 'Why Growth Matters: The Tyranny of Compounding'),
(9, 2, 'The Production Function: How Inputs Become Output'),
(9, 3, 'The Solow Growth Model: Why Convergence Is Predicted but Not Always Observed'),
(9, 4, 'Growth Accounting: Decomposing GDP Growth Into Capital, Labor, and TFP'),
(9, 5, 'Why Are Some Countries Rich? Institutions, Geography, and the Limits of Theory'),
(9, 6, 'Convergence: A Prediction That Mostly Failed'),
(10, 1, 'The Two Sides of the Financial System'),
(10, 2, 'Financial Markets: Bonds and Stocks'),
(10, 3, 'Financial Intermediaries: Banks and Mutual Funds'),
(10, 4, 'The National Accounts: Why Saving Equals Investment'),
(10, 5, 'The Loanable Funds Market'),
(10, 6, 'The Norway Sovereign Wealth Fund: National Saving as Policy'),
(10, 7, 'Government Deficits and Crowding Out'),
(10, 8, 'Why Financial Development Matters for Growth'),
(11, 1, 'What Money Does: Three Functions'),
(11, 2, 'Kinds of Money: From Cowrie Shells to Cryptocurrency'),
(11, 3, 'Measuring the Money Supply: M1 and M2'),
(11, 4, 'Banks and the Creation of Money'),
(11, 5, 'The Federal Reserve: How Central Banks Control Money'),
(11, 6, 'The Real Plan: How Brazil Defeated 5,000% Inflation Without Printing Less'),
(11, 7, 'The Money Multiplier in Action: Interactive Calculator'),
(11, 8, 'Why Central Bank Independence Matters'),
(11, 9, 'The Fed''s Toolkit: Conventional and Unconventional'),
(11, 10, 'The Money Multiplier and the Quantity Theory'),
(11, 11, 'Worked Examples'),
(12, 1, 'The Classical Dichotomy: Real vs. Nominal Variables'),
(12, 2, 'The Quantity Theory of Money'),
(12, 3, 'Hungary 1946: The Worst Hyperinflation Ever Recorded'),
(12, 4, 'The U.S. 2020–2022 Episode: A Modern Test of the Theory'),
(12, 5, 'Inflation as a Tax: The Quiet Wealth Transfer'),
(12, 6, 'The Fisher Effect: Inflation and Nominal Interest Rates'),
(12, 7, 'The Costs of Inflation'),
(12, 8, 'Interactive: The Quantity Theory in Action'),
(12, 9, 'The Cross-Country Evidence'),
(13, 1, 'The Three Core Concepts: Trade, Capital, and Exchange Rates'),
(13, 2, 'The Balance of Payments: An Accounting Identity'),
(13, 3, 'How Exchange Rates Are Determined'),
(13, 4, 'The Switzerland 2015 Case: Every Concept in One Event'),
(13, 5, 'The Impossible Trinity (Trilemma): Three Things, Pick Two'),
(13, 6, 'Exchange Rate Regimes: A Spectrum of Choices'),
(13, 7, 'Why Trade Deficits Are Mostly Misunderstood'),
(14, 1, 'How We Measure Unemployment'),
(14, 2, 'The Three Types of Unemployment'),
(14, 3, 'The Beveridge Curve: The Most Important Diagram in Modern Labor Economics'),
(14, 4, 'The 2020-2024 U.S. Labor Market: Three Beveridge Curve Shifts in Four Years'),
(14, 5, 'Why Wages Do not Fully Adjust: Four Theories'),
(14, 6, 'Job Search Theory: A Simple Model'),
(14, 7, 'Unemployment Across Demographics and Time'),
(15, 1, 'The Aggregate Demand Curve'),
(15, 2, 'The Aggregate Supply Curve: Two Time Horizons'),
(15, 3, 'Putting It Together: Equilibrium and Shocks'),
(15, 4, 'Case Studies: Two Defining Supply Shocks'),
(15, 5, 'Interactive: The AD-AS Diagram'),
(15, 6, 'Worked Examples: Reading the AD-AS Diagram'),
(16, 1, 'The Goods Market and the IS Curve'),
(16, 2, 'The Money Market and the LM Curve'),
(16, 3, 'IS-LM Equilibrium: Where the Two Markets Clear Simultaneously'),
(16, 4, 'Fiscal and Monetary Policy in IS-LM'),
(16, 5, 'The Liquidity Trap and the Zero Lower Bound'),
(16, 6, 'The Modern Reformulation: From LM to MP'),
(16, 7, 'Interactive: The IS-LM Diagram'),
(16, 8, 'Worked Examples'),
(17, 1, 'The Central Bank''s Mandate'),
(17, 2, 'Who Decides? The FOMC and Its Counterparts'),
(17, 3, 'The Conventional Toolkit'),
(17, 4, 'The Unconventional Toolkit: What 2008 Forced the Fed to Invent'),
(17, 5, 'Central Bank Independence'),
(17, 6, 'The Fed''s Framework: FAIT and Its 2025 Reversal'),
(17, 7, 'The 2022-2024 Tightening Cycle: The Defining Episode'),
(17, 8, 'Rules vs. Discretion'),
(17, 9, 'Interactive: The Taylor Rule Calculator'),
(17, 10, 'Worked Examples'),
(18, 1, 'The Instruments of Fiscal Policy'),
(18, 2, 'Automatic Stabilizers'),
(18, 3, 'Crowding Out: The IS-LM Reminder'),
(18, 4, 'The Zero Lower Bound Exception'),
(18, 5, 'Three Case Studies'),
(18, 6, 'Deficits, Debt, and the Sustainability Question'),
(18, 7, 'The Cyclically-Adjusted Budget Balance'),
(18, 8, 'Interactive: The Fiscal Multiplier Calculator'),
(18, 9, 'Worked Examples');
create table if not exists public.ma_selfstudy_plan (
  course_id uuid primary key references public.ma_course(id) on delete cascade,
  student_id text not null unique,
  status text not null default 'awaiting_payment' check (status in ('awaiting_payment','awaiting_setup','active','completed','cancelled')),
  weeks int, days int[], start_local time, minutes int, tz text, starts_on date, ends_at timestamptz, classes int,
  midterm_id uuid, final_id uuid,
  created_at timestamptz not null default now(), paid_at timestamptz, configured_at timestamptz, paid_by text
);
alter table public.ma_selfstudy_plan enable row level security;
drop policy if exists ma_selfstudy_plan_read on public.ma_selfstudy_plan;
create policy ma_selfstudy_plan_read on public.ma_selfstudy_plan for select using (student_id = ma_uid() or ma_is_admin());
revoke insert, update, delete, truncate on public.ma_selfstudy_plan from anon, authenticated;
grant select on public.ma_selfstudy_plan to authenticated;
create or replace function public.ma_course_guard() returns trigger language plpgsql security definer set search_path = public as $$
declare v_caller text := nullif(current_setting('request.jwt.claim.sub', true), '');
begin
  if v_caller is null then
    begin v_caller := nullif((current_setting('request.jwt.claims', true)::jsonb ->> 'sub'), ''); exception when others then v_caller := null; end;
  end if;
  if v_caller is null or coalesce(current_setting('ma.selfstudy', true), '') = '1' then return new; end if;
  if not exists (select 1 from ma_person p where p.user_id = v_caller and p.role = 'admin') then
    if tg_op = 'INSERT' then new.is_self_study := false;
    elsif new.is_self_study is distinct from old.is_self_study then new.is_self_study := old.is_self_study; end if;
  end if;
  return new;
end $$;
drop trigger if exists ma_course_guard_t on public.ma_course;
create trigger ma_course_guard_t before insert or update on public.ma_course for each row execute function public.ma_course_guard();
create or replace function public.ma__selfstudy_owner() returns text language sql stable security definer set search_path = public as $$
  select p.user_id from ma_person p where p.role = 'admin' order by p.user_id limit 1
$$;
create or replace function public.ma__selfstudy_status(p_student text) returns jsonb language plpgsql stable security definer set search_path = public as $$
declare pl ma_selfstudy_plan; nxt record; enr text; ps ma_platform_setting;
begin
  select * into ps from ma_platform_setting order by (id = 1) desc, id limit 1;
  select * into pl from ma_selfstudy_plan where student_id = p_student;
  if not found then
    return jsonb_build_object('status', 'none', 'enabled', coalesce(ps.self_study_enabled, false), 'price_cents', ps.price_cents, 'currency', ps.currency);
  end if;
  select status::text into enr from ma_enrollment where course_id = pl.course_id and student_id = p_student;
  select s.title, s.starts_at, s.duration_min into nxt from ma_ai_class_session s
   where s.course_id = pl.course_id and s.status in ('planned','live') and s.starts_at + make_interval(mins => s.duration_min) > now() order by s.starts_at limit 1;
  return jsonb_build_object('status', pl.status, 'enabled', coalesce(ps.self_study_enabled, false), 'course_id', pl.course_id, 'enrollment', enr,
    'price_cents', ps.price_cents, 'currency', ps.currency, 'weeks', pl.weeks, 'days', to_jsonb(pl.days), 'start_local', to_char(pl.start_local, 'HH24:MI'),
    'minutes', pl.minutes, 'tz', pl.tz, 'starts_on', pl.starts_on, 'ends_at', pl.ends_at, 'classes', pl.classes,
    'next_title', nxt.title, 'next_at', nxt.starts_at, 'next_minutes', nxt.duration_min,
    'started', exists (select 1 from ma_ai_class_session s where s.course_id = pl.course_id and s.status <> 'planned'),
    'midterm', (select jsonb_build_object('opens', opens_at, 'closes', closes_at) from ma_exam where id = pl.midterm_id),
    'final', (select jsonb_build_object('opens', opens_at, 'closes', closes_at) from ma_exam where id = pl.final_id));
end $$;
create or replace function public.ma_selfstudy_status() returns jsonb language plpgsql stable security definer set search_path = public as $$
declare u text := ma_uid();
begin
  if u is null or u = '' then return jsonb_build_object('status', 'signed_out'); end if;
  return ma__selfstudy_status(u);
end $$;
create or replace function public.ma__selfstudy_activate(p_student text) returns boolean language plpgsql security definer set search_path = public as $$
declare pl ma_selfstudy_plan; e ma_enrollment; pay text;
begin
  select * into pl from ma_selfstudy_plan where student_id = p_student and status = 'awaiting_payment';
  if not found then return false; end if;
  select * into e from ma_enrollment where course_id = pl.course_id and student_id = p_student;
  if e.status in ('active', 'comped') then pay := 'admin';
  elsif exists (select 1 from ma_fee_waiver w where w.course_id = pl.course_id and (w.student_id is null or w.student_id = p_student)) then pay := 'waiver';
  else
    select m.id into pay from mp_payments m
     where m.client_reference_id = p_student || '__' || pl.course_id::text and m.amount_cents - coalesce(m.refunded_cents, 0) > 0
     order by m.created_at_stripe desc limit 1;
  end if;
  if pay is null then return false; end if;
  update ma_enrollment set status = 'active', started_at = coalesce(started_at, now()) where course_id = pl.course_id and student_id = p_student;
  update ma_selfstudy_plan set status = 'awaiting_setup', paid_at = now(), paid_by = pay where course_id = pl.course_id;
  return true;
end $$;
create or replace function public.ma_selfstudy_check_payment() returns jsonb language plpgsql security definer set search_path = public as $$
declare u text := ma_uid();
begin
  if u is null or u = '' then return jsonb_build_object('ok', false, 'reason', 'signed_out'); end if;
  perform ma__selfstudy_activate(u);
  return ma__selfstudy_status(u);
end $$;
create or replace function public.ma_selfstudy_start() returns jsonb language plpgsql security definer set search_path = public as $$
declare u text := ma_uid(); owner text; cid uuid; ps ma_platform_setting;
begin
  if u is null or u = '' then return jsonb_build_object('ok', false, 'reason', 'signed_out'); end if;
  if exists (select 1 from ma_selfstudy_plan where student_id = u) then return ma__selfstudy_status(u); end if;
  select * into ps from ma_platform_setting order by (id = 1) desc, id limit 1;
  if not coalesce(ps.self_study_enabled, false) then return jsonb_build_object('ok', false, 'reason', 'disabled'); end if;
  if exists (select 1 from ma_person p where p.user_id = u and p.role in ('professor', 'admin')) then return jsonb_build_object('ok', false, 'reason', 'staff'); end if;
  owner := ma__selfstudy_owner();
  if owner is null then return jsonb_build_object('ok', false, 'reason', 'no_admin'); end if;
  perform ma_ensure_person(u);
  perform set_config('ma.selfstudy', '1', true);
  insert into ma_course (title, term, description, owner_id, requires_payment, is_self_study, review_quizzes, review_arenas, review_exams,
                         weight_reading, weight_quizzes, weight_arenas, weight_midterm, weight_final, weight_attendance, weight_assignments, weight_capstone)
  values ('Macroeconomics — Self-Study', 'Self-study with Asha', 'A private self-study section taught by Asha, the AI professor, on the schedule the student chose.',
          owner, true, true, true, true, true, 0.05, 0.20, 0.20, 0.20, 0.30, 0.05, 0, 0)
  returning id into cid;
  perform set_config('ma.selfstudy', '', true);
  insert into ma_enrollment (course_id, student_id, user_id, status, source, set_by) values (cid, u, u, 'pending', 'self_study', 'self_study');
  insert into ma_selfstudy_plan (course_id, student_id) values (cid, u);
  update ma_ai_settings set enabled = true, professor_mode = true, prof_paused = true, payer = 'platform', review_enabled = true, course_monthly_usd = 10 where course_id = cid;
  perform ma__selfstudy_activate(u);
  return ma__selfstudy_status(u);
end $$;
create or replace function public.ma_selfstudy_configure(p_weeks int, p_start_date date, p_days int[], p_start text, p_minutes int, p_tz text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  u text := ma_uid(); pl ma_selfstudy_plan; owner text; st time; today date; term_end timestamptz; cutoff date; d date; ts timestamptz;
  slots timestamptz[] := '{}'; n int; rev int; l int; m int; total int; i int; j int; a int; b int; k int; cfirst int; clast int;
  srow record; secs_c int[] := '{}'; secs_s int[] := '{}'; secs_t text[] := '{}'; outl jsonb; ttl text; ctitle text; lec_end int[] := '{}'; lec_ts timestamptz[] := '{}';
  ch_done timestamptz[]; mid_ch int := 0; mid_open timestamptz; mid_close timestamptz; fin_open timestamptz; seq int := 0; slot int := 0;
  mid_items uuid[]; fin_items uuid[]; mid_id uuid; fin_id uuid; due timestamptz; arena record; dl timestamptz;
begin
  if u is null or u = '' then return jsonb_build_object('ok', false, 'reason', 'signed_out'); end if;
  select * into pl from ma_selfstudy_plan where student_id = u for update;
  if not found then return jsonb_build_object('ok', false, 'reason', 'no_plan'); end if;
  if pl.status = 'awaiting_payment' then return jsonb_build_object('ok', false, 'reason', 'not_paid'); end if;
  if pl.status not in ('awaiting_setup', 'active') then return jsonb_build_object('ok', false, 'reason', 'closed'); end if;
  if pl.status = 'active' and exists (select 1 from ma_ai_class_session s where s.course_id = pl.course_id and s.status <> 'planned') then
    return jsonb_build_object('ok', false, 'reason', 'already_started'); end if;
  if p_weeks not in (4, 6, 8, 10, 12, 16) then return jsonb_build_object('ok', false, 'reason', 'bad_weeks'); end if;
  if p_minutes is null or p_minutes not between 30 and 120 then return jsonb_build_object('ok', false, 'reason', 'bad_minutes'); end if;
  if p_tz is null or not exists (select 1 from pg_timezone_names where name = p_tz) then return jsonb_build_object('ok', false, 'reason', 'bad_tz'); end if;
  begin st := p_start::time; exception when others then return jsonb_build_object('ok', false, 'reason', 'bad_time'); end;
  if p_days is null or cardinality(p_days) not between 1 and 7 or exists (select 1 from unnest(p_days) x where x not between 0 and 6)
     or (select count(distinct x) from unnest(p_days) x) <> cardinality(p_days) then return jsonb_build_object('ok', false, 'reason', 'bad_days'); end if;
  today := (now() at time zone p_tz)::date;
  if p_start_date is null or p_start_date < today or p_start_date > today + 30 then return jsonb_build_object('ok', false, 'reason', 'bad_start'); end if;
  owner := (select owner_id from ma_course where id = pl.course_id);
  term_end := ((p_start_date + p_weeks * 7 - 1)::timestamp + time '23:59') at time zone p_tz;
  cutoff := p_start_date + p_weeks * 7 - 7;               -- the last week is kept for the final exam
  d := p_start_date;
  while d <= cutoff loop
    if extract(dow from d)::int = any (p_days) then
      ts := (d::timestamp + st) at time zone p_tz;
      if ts > now() + interval '15 minutes' then slots := slots || ts; end if;
    end if;
    d := d + 1;
  end loop;
  n := coalesce(cardinality(slots), 0);
  if n < 12 then return jsonb_build_object('ok', false, 'reason', 'too_few_classes', 'classes', n, 'needed', 12); end if;
  if n > 120 then return jsonb_build_object('ok', false, 'reason', 'too_many_classes', 'classes', n); end if;
  for srow in select z.chapter as zc, z.sec as zs, z.title as zt from ma_selfstudy_section z order by z.chapter, z.sec loop
    secs_c := secs_c || srow.zc; secs_s := secs_s || srow.zs; secs_t := secs_t || srow.zt;
  end loop;
  total := cardinality(secs_c);
  rev := case when n >= 24 then 2 else 0 end;
  l := n - rev; m := ceil(l / 2.0)::int;
  delete from ma_ai_class_session where course_id = pl.course_id and status = 'planned';
  if pl.midterm_id is not null and not exists (select 1 from ma_exam_attempt where exam_id = pl.midterm_id) then delete from ma_exam where id = pl.midterm_id; end if;
  if pl.final_id is not null and not exists (select 1 from ma_exam_attempt where exam_id = pl.final_id) then delete from ma_exam where id = pl.final_id; end if;
  ch_done := array_fill(null::timestamptz, array[18]);
  for i in 1 .. l loop
    a := floor((i - 1) * total / l::numeric)::int + 1;
    b := floor(i * total / l::numeric)::int;
    slot := slot + 1;
    outl := '[]'::jsonb;
    for j in a .. b loop
      outl := outl || jsonb_build_array(jsonb_build_object('title', secs_c[j] || '.' || secs_s[j] || ' ' || secs_t[j]));
    end loop;
    cfirst := secs_c[a]; clast := secs_c[b];
    select title into ctitle from ma_chapter where number = cfirst;
    if cfirst = clast then
      ttl := 'Chapter ' || cfirst || ': ' || coalesce(ctitle, '');
      if (a > 1 and secs_c[a - 1] = cfirst) or (b < total and secs_c[b + 1] = cfirst) then
        ttl := ttl || ' (' || secs_c[a] || '.' || secs_s[a] || '–' || secs_c[b] || '.' || secs_s[b] || ')';
      end if;
    else
      ttl := 'Chapters ' || cfirst || '–' || clast || ': ' || coalesce(ctitle, '') || ' to ' || coalesce((select title from ma_chapter where number = clast), '');
    end if;
    seq := seq + 1;
    insert into ma_ai_class_session (course_id, seq, title, outline, starts_at, duration_min) values (pl.course_id, seq, left(ttl, 160), outl, slots[slot], p_minutes);
    for k in cfirst .. clast loop
      if b = total or secs_c[b + 1] > k then ch_done[k] := slots[slot]; end if;
    end loop;
    if i = m then
      mid_ch := case when b = total or secs_c[b + 1] > secs_c[b] then secs_c[b] else secs_c[b] - 1 end;
      if rev = 2 then
        slot := slot + 1; seq := seq + 1;
        insert into ma_ai_class_session (course_id, seq, title, outline, starts_at, duration_min)
        values (pl.course_id, seq, 'Midterm review: chapters 1–' || mid_ch,
          jsonb_build_array(jsonb_build_object('title', 'The main results of chapters 1–' || mid_ch), jsonb_build_object('title', 'Worked problems in the style of the midterm'),
                            jsonb_build_object('title', 'Your questions'), jsonb_build_object('title', 'How the midterm works and when it opens')), slots[slot], p_minutes);
      end if;
      mid_open := slots[slot] + make_interval(mins => p_minutes);
    end if;
  end loop;
  if rev = 2 then
    slot := slot + 1; seq := seq + 1;
    insert into ma_ai_class_session (course_id, seq, title, outline, starts_at, duration_min)
    values (pl.course_id, seq, 'Final review: the whole course',
      jsonb_build_array(jsonb_build_object('title', 'The structure of the course in one picture'), jsonb_build_object('title', 'The long run: growth, saving and investment, money and inflation'),
                        jsonb_build_object('title', 'The short run: AD–AS, IS–LM, and monetary and fiscal policy'), jsonb_build_object('title', 'Worked problems in the style of the final'),
                        jsonb_build_object('title', 'Your questions')), slots[slot], p_minutes);
  end if;
  fin_open := slots[n] + make_interval(mins => p_minutes);
  mid_close := least(mid_open + interval '4 days', fin_open);
  if mid_ch < 1 then mid_ch := 1; end if;
  for k in 1 .. 18 loop
    due := least(((((ch_done[k] at time zone p_tz)::date + 3)::timestamp + time '23:59') at time zone p_tz), term_end);
    insert into ma_quiz_deadline (course_id, chapter, closes_at, updated_at) values (pl.course_id, k, due, now())
      on conflict (course_id, chapter) do update set closes_at = excluded.closes_at, updated_at = now();
  end loop;
  for arena in select * from (values ('trade-arena', 3), ('market-sandbox', 4), ('elasticity-explorer', 5), ('policy-lab', 6), ('gdp-builder', 7), ('cpi-lab', 8), ('growth-lab', 9), ('loanable-funds-lab', 10), ('bank-lab', 11), ('inflation-lab', 12), ('fx-arena', 13), ('labor-market-lab', 14), ('adas-lab', 15), ('islm-lab', 16), ('policy-mix-arena', 17), ('fiscal-lab', 18)) v(slug, ch) loop
    dl := least(((((ch_done[arena.ch] at time zone p_tz)::date + 3)::timestamp + time '23:59') at time zone p_tz), term_end);
    insert into ma_arena_deadline (course_id, arena_slug, closes_at, updated_at) values (pl.course_id, arena.slug, dl, now())
      on conflict (course_id, arena_slug) do update set closes_at = excluded.closes_at, updated_at = now();
  end loop;
  select array_agg(q.iid) into mid_items from (
    select x.iid from generate_series(1, mid_ch) gc(cn), lateral (
      select ai.id as iid from ma_assessment_item ai where ai.course_id is null and ai.is_active and ai.chapter = gc.cn and ai.item_type = 'multiple_choice'
       order by md5(pl.course_id::text || ai.id::text) limit 2) x) q;
  select array_agg(q.iid) into fin_items from (
    select x.iid from generate_series(1, 18) gc(cn), lateral (
      select ai.id as iid from ma_assessment_item ai where ai.course_id is null and ai.is_active and ai.chapter = gc.cn and ai.item_type = 'multiple_choice'
         and ai.id <> all (coalesce(mid_items, '{}'::uuid[]))
       order by md5(pl.course_id::text || 'f' || ai.id::text) limit 2) x) q;
  insert into ma_exam (course_id, kind, title, instructions, item_ids, total_points, time_limit_minutes, max_attempts, attempt_scoring, shuffle_questions,
                       is_published, opens_at, closes_at, proctored, camera_mode, created_by)
  values (pl.course_id, 'midterm', 'Midterm exam (chapters 1–' || mid_ch || ')', 'One attempt, ' || greatest(45, cardinality(mid_items) * 3) || ' minutes. Each question has its own numbers. Asha will review it with you after the window closes.',
          mid_items, cardinality(mid_items), greatest(45, cardinality(mid_items) * 3), 1, 'best', true, true, mid_open, mid_close, true, 'block', owner)
  returning id into mid_id;
  insert into ma_exam (course_id, kind, title, instructions, item_ids, total_points, time_limit_minutes, max_attempts, attempt_scoring, shuffle_questions,
                       is_published, opens_at, closes_at, proctored, camera_mode, created_by)
  values (pl.course_id, 'final', 'Final exam (chapters 1–18)', 'One attempt, ' || (cardinality(fin_items) * 3) || ' minutes, covering the whole course. Each question has its own numbers.',
          fin_items, cardinality(fin_items), cardinality(fin_items) * 3, 1, 'best', true, true, fin_open, term_end, true, 'block', owner)
  returning id into fin_id;
  insert into ma_ai_term (course_id, ends_at, hold_hours, auto_final, final_queued_at, late_pct_per_day, late_max_days)
  values (pl.course_id, term_end + interval '1 day', 24, true, null, 10, 3)
  on conflict (course_id) do update set ends_at = excluded.ends_at, hold_hours = 24, auto_final = true, final_queued_at = null;
  update ma_course set access_starts = least(today, current_date) - 1, access_ends = (term_end + interval '30 days')::date,
         term = 'Self-study · ' || to_char(p_start_date, 'Mon DD') || ' – ' || to_char((term_end at time zone p_tz)::date, 'Mon DD, YYYY') where id = pl.course_id;
  update ma_enrollment set expires_at = term_end + interval '30 days' where course_id = pl.course_id and student_id = u;
  update ma_ai_settings set enabled = true, professor_mode = true, prof_paused = false, payer = 'platform', review_enabled = true,
         prof_actions = '{"class": true, "announce": true, "deadline": true, "feedback": true, "finalize": true, "standing": true, "assignment": true, "exam_window": true, "grade_final": true, "office_hours": true}'::jsonb,
         autopilot = '{"remind": true, "remind_hours": 24, "finalize_exams": true, "grade_delay_min": 60, "answer_questions": true, "grade_assignments": true, "finalize_delay_min": 60}'::jsonb,
         updated_at = now()
   where course_id = pl.course_id;
  insert into ma_ai_syllabus (course_id, title, body, updated_at) values (pl.course_id, 'Macroeconomics — Self-Study',
    'This is a private self-study section of Macroeconomics taught entirely by Asha, the AI professor, for one student. ' ||
    'The student chose a ' || p_weeks || '-week course starting ' || to_char(p_start_date, 'FMMonth DD, YYYY') || ', with live classes of ' || p_minutes || ' minutes at ' || to_char(st, 'HH24:MI') || ' (' || p_tz || ') on ' ||
    (select string_agg((array['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'])[x + 1], ', ' order by x) from unnest(p_days) x) || '. ' ||
    'There are ' || n || ' live classes covering all 18 chapters in order' || case when rev = 2 then ', including a midterm review and a final review' else '' end || '. ' ||
    'Each chapter quiz and arena is due three days after the class that finishes the chapter. The midterm (chapters 1–' || mid_ch || ') is open from ' ||
    to_char(mid_open at time zone p_tz, 'Mon DD HH24:MI') || ' to ' || to_char(mid_close at time zone p_tz, 'Mon DD HH24:MI') || '; the final (all chapters) from ' ||
    to_char(fin_open at time zone p_tz, 'Mon DD HH24:MI') || ' to ' || to_char(term_end at time zone p_tz, 'Mon DD HH24:MI') || ' (' || p_tz || '). ' ||
    'Grade weights: reading 5%, chapter quizzes 20%, arenas 20%, midterm 20%, final 30%, live-class attendance 5%. Late work loses 10% per day for up to 3 days. ' ||
    'Teach at the pace of the schedule, encourage the student to read each chapter before its class, and keep answers within macroeconomics.', now())
  on conflict (course_id) do update set title = excluded.title, body = excluded.body, updated_at = now();
  delete from ma_announcement where course_id = pl.course_id and title = 'Welcome to your self-study course';
  insert into ma_announcement (course_id, title, body, created_by) values (pl.course_id, 'Welcome to your self-study course',
    'Your course is set: ' || n || ' live classes with Asha from ' || to_char(slots[1] at time zone p_tz, 'FMDay, Mon DD at HH24:MI') || ' (' || p_tz || ') to ' ||
    to_char(slots[n] at time zone p_tz, 'Mon DD') || '. The final exam closes on ' || to_char(term_end at time zone p_tz, 'Mon DD') || '. Read the chapter before each class; quizzes and arenas are due three days after each chapter is finished. Ask Asha anything, any time.', owner);
  update ma_selfstudy_plan set status = 'active', weeks = p_weeks, days = p_days, start_local = st, minutes = p_minutes, tz = p_tz, starts_on = p_start_date,
         ends_at = term_end, classes = n, midterm_id = mid_id, final_id = fin_id, configured_at = now() where course_id = pl.course_id;
  perform ma__selfstudy_post_syllabus(pl.course_id);
  return jsonb_build_object('ok', true) || ma__selfstudy_status(u);
end $$;
create or replace function public.ma_selfstudy_tick() returns jsonb language plpgsql security definer set search_path = public as $$
declare r record; act int := 0; done int := 0;
begin
  for r in select student_id from ma_selfstudy_plan where status = 'awaiting_payment' loop
    if ma__selfstudy_activate(r.student_id) then act := act + 1; end if;
  end loop;
  update ma_selfstudy_plan set status = 'completed' where status = 'active' and ends_at + interval '30 days' < now();
  get diagnostics done = row_count;
  return jsonb_build_object('activated', act, 'completed', done);
end $$;
create or replace function public.ma_selfstudy_admin_list() returns jsonb language plpgsql stable security definer set search_path = public as $$
begin
  if not ma_is_admin() then raise exception 'not allowed'; end if;
  return coalesce((select jsonb_agg(jsonb_build_object('course_id', p.course_id, 'student_id', p.student_id, 'name', pe.full_name, 'email', pe.email,
      'status', p.status, 'weeks', p.weeks, 'classes', p.classes, 'starts_on', p.starts_on, 'ends_at', p.ends_at, 'tz', p.tz, 'paid_by', p.paid_by, 'created_at', p.created_at,
      'held', (select count(*) from ma_ai_class_session s where s.course_id = p.course_id and s.status in ('done','live')),
      'next_at', (select min(s.starts_at) from ma_ai_class_session s where s.course_id = p.course_id and s.status = 'planned')) order by p.created_at desc)
    from ma_selfstudy_plan p left join ma_person pe on pe.user_id = p.student_id), '[]'::jsonb);
end $$;
create or replace function public.ma_selfstudy_admin_comp(p_course uuid) returns jsonb language plpgsql security definer set search_path = public as $$
declare s text;
begin
  if not ma_is_admin() then raise exception 'not allowed'; end if;
  select student_id into s from ma_selfstudy_plan where course_id = p_course and status = 'awaiting_payment';
  if s is null then return jsonb_build_object('ok', false, 'reason', 'not_waiting'); end if;
  update ma_enrollment set status = 'comped', set_by = ma_uid() where course_id = p_course and student_id = s;
  perform ma__selfstudy_activate(s);
  return jsonb_build_object('ok', true);
end $$;
create or replace function public.ma_selfstudy_admin_reset(p_course uuid) returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if not ma_is_admin() then raise exception 'not allowed'; end if;
  if exists (select 1 from ma_ai_class_session where course_id = p_course and status <> 'planned') then return jsonb_build_object('ok', false, 'reason', 'already_started'); end if;
  update ma_selfstudy_plan set status = 'awaiting_setup' where course_id = p_course and status = 'active';
  return jsonb_build_object('ok', true);
end $$;
alter table public.ma_platform_setting add column if not exists ai_key_owner text;
create or replace function public.ma_selfstudy_key_owner_get() returns jsonb language plpgsql stable security definer set search_path = public as $$
declare o text;
begin
  if not ma_is_admin() then raise exception 'not allowed'; end if;
  select ai_key_owner into o from ma_platform_setting order by id limit 1;
  return jsonb_build_object('owner', o, 'email', (select email from ma_person where user_id = o),
    'has_key', exists (select 1 from it_ai_keys k where k.owner_id::text = o));
end $$;
create or replace function public.ma_selfstudy_key_owner_set(p_email text) returns jsonb language plpgsql security definer set search_path = public as $$
declare o text;
begin
  if not ma_is_admin() then raise exception 'not allowed'; end if;
  select p.user_id into o from ma_person p where lower(p.email) = lower(trim(p_email)) limit 1;
  if o is null then select u.id::text into o from auth.users u where lower(u.email) = lower(trim(p_email)) limit 1; end if;
  if o is null then return jsonb_build_object('ok', false, 'reason', 'no_account'); end if;
  if not exists (select 1 from it_ai_keys k where k.owner_id::text = o) then return jsonb_build_object('ok', false, 'reason', 'no_key'); end if;
  update ma_platform_setting set ai_key_owner = o;
  return jsonb_build_object('ok', true) || ma_selfstudy_key_owner_get();
end $$;
revoke all on function public.ma_selfstudy_key_owner_get(), public.ma_selfstudy_key_owner_set(text) from public, anon;
grant execute on function public.ma_selfstudy_key_owner_get(), public.ma_selfstudy_key_owner_set(text) to authenticated;
drop policy if exists ma_attendance_checkin_admin_read on public.ma_attendance_checkin;
create policy ma_attendance_checkin_admin_read on public.ma_attendance_checkin for select using (ma_is_admin());
alter table public.ma_material add column if not exists body text;
create or replace function public.ma_exam_course_of(p_name text) returns uuid
language sql stable security definer set search_path to 'public', 'storage' as $$
  select coalesce(
    (select e.course_id from ma_exam e where e.id = ma_try_uuid((storage.foldername(p_name))[1])),
    (select c.id from ma_course c
      where (storage.foldername(p_name))[1] ~ '^quiz-ch[0-9]+-'
        and c.id = ma_try_uuid(regexp_replace((storage.foldername(p_name))[1], '^quiz-ch[0-9]+-', ''))
        and c.is_self_study))
$$;
create or replace function public.ma__h(t text) returns text language sql immutable as $$
  select replace(replace(replace(coalesce(t, ''), '&', '&amp;'), '<', '&lt;'), '>', '&gt;')
$$;
create or replace function public.ma__selfstudy_post_syllabus(p_course uuid) returns void
language plpgsql security definer set search_path = public as $$
declare
  pl ma_selfstudy_plan; owner text; tz text; html text; rows text := ''; r record; ex record; dn text;
begin
  select * into pl from ma_selfstudy_plan where course_id = p_course;
  if not found or pl.status <> 'active' then return; end if;
  tz := coalesce(pl.tz, 'UTC');
  owner := (select owner_id from ma_course where id = p_course);
  dn := (select string_agg((array['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'])[x + 1], ', ' order by x) from unnest(pl.days) x);
  html := '<h1>Macroeconomics &mdash; Self-Study Syllabus</h1>'
    || '<p><b>Instructor:</b> Asha, AI professor &nbsp;&middot;&nbsp; <b>Term:</b> '
    || to_char(pl.starts_on, 'FMMonth DD, YYYY') || ' &ndash; ' || to_char(pl.ends_at at time zone tz, 'FMMonth DD, YYYY')
    || ' (' || pl.weeks || ' weeks)</p>'
    || '<p><b>Live classes:</b> ' || pl.classes || ' classes, ' || dn || ' at ' || to_char(pl.start_local, 'HH24:MI') || ' (' || ma__h(tz) || '), '
    || pl.minutes || ' minutes each. All times in this syllabus are ' || ma__h(tz) || '.</p>'
    || '<h2>About the course</h2>'
    || '<p>This course is a full introduction to macroeconomics: how economists reason and argue, markets and the role of government, measuring national income and the cost of living, long-run growth, the financial system, money and inflation, the open economy, unemployment, and short-run fluctuations through aggregate demand and supply, the IS-LM model, and monetary and fiscal policy. It follows chapters 1&ndash;18 of the course textbook in order.</p>'
    || '<h2>How the course works</h2><ul>'
    || '<li>Read the chapter before its class. Asha teaches each class live at the scheduled time; open the <i>AI Instructor</i> at class time to join.</li>'
    || '<li>Ask Asha questions at any time between classes.</li>'
    || '<li>Each chapter has a graded quiz and most have an arena. Both are due three days after the class that finishes the chapter.</li>'
    || '<li>There is a midterm and a final exam, each open for a window of several days. You take each once.</li></ul>';
  for r in select seq, title, starts_at, duration_min from ma_ai_class_session where course_id = p_course order by seq loop
    rows := rows || '<tr><td>' || r.seq || '</td><td>' || to_char(r.starts_at at time zone tz, 'Dy Mon DD, HH24:MI') || '</td><td>' || ma__h(r.title) || '</td></tr>';
  end loop;
  html := html || '<h2>Class schedule</h2><table><thead><tr><th>#</th><th>When</th><th>Topic</th></tr></thead><tbody>' || rows || '</tbody></table>';
  rows := '';
  for r in
    select c.number, c.title, q.closes_at as qdue,
           (select string_agg(v.nm || ' (' || to_char(a.closes_at at time zone tz, 'Mon DD') || ')', ', ')
              from ma_arena_deadline a
              join (values ('trade-arena', 3, 'Trade Arena'), ('market-sandbox', 4, 'Market Sandbox'), ('elasticity-explorer', 5, 'Elasticity Explorer'), ('policy-lab', 6, 'Policy Lab'), ('gdp-builder', 7, 'GDP Builder'), ('cpi-lab', 8, 'CPI Lab'), ('growth-lab', 9, 'Growth Lab'), ('loanable-funds-lab', 10, 'Loanable Funds Lab'), ('bank-lab', 11, 'Bank Lab'), ('inflation-lab', 12, 'Inflation Lab'), ('fx-arena', 13, 'FX Arena'), ('labor-market-lab', 14, 'Labor Market Lab'), ('adas-lab', 15, 'Stabilization Lab'), ('islm-lab', 16, 'IS-LM Lab'), ('policy-mix-arena', 17, 'Policy Mix Arena'), ('fiscal-lab', 18, 'Fiscal Policy Lab')) v(slug, ch, nm) on v.slug = a.arena_slug
             where a.course_id = p_course and v.ch = c.number) as arenas
      from ma_chapter c left join ma_quiz_deadline q on q.course_id = p_course and q.chapter = c.number
     where c.number between 1 and 18 order by c.number loop
    rows := rows || '<tr><td>' || r.number || '</td><td>' || ma__h(r.title) || '</td><td>'
         || coalesce(to_char(r.qdue at time zone tz, 'Mon DD, HH24:MI'), '&mdash;') || '</td><td>' || coalesce(nullif(ma__h(r.arenas), ''), '&mdash;') || '</td></tr>';
  end loop;
  html := html || '<h2>Quiz and arena deadlines</h2><table><thead><tr><th>Ch.</th><th>Chapter</th><th>Quiz due</th><th>Arena due</th></tr></thead><tbody>' || rows || '</tbody></table>';
  html := html || '<h2>Exams</h2><ul>';
  for ex in select kind, title, opens_at, closes_at, time_limit_minutes, cardinality(item_ids) as nq from ma_exam
             where id in (pl.midterm_id, pl.final_id) order by opens_at loop
    html := html || '<li><b>' || ma__h(ex.title) || '</b>: open ' || to_char(ex.opens_at at time zone tz, 'Dy Mon DD, HH24:MI') || ' to '
         || to_char(ex.closes_at at time zone tz, 'Dy Mon DD, HH24:MI') || '; ' || ex.nq || ' questions, ' || ex.time_limit_minutes || ' minutes, one attempt.</li>';
  end loop;
  html := html || '</ul>'
    || '<h2>Grading</h2><table><tbody>'
    || '<tr><td>Reading</td><td>5%</td></tr><tr><td>Chapter quizzes</td><td>20%</td></tr><tr><td>Arenas</td><td>20%</td></tr>'
    || '<tr><td>Midterm exam</td><td>20%</td></tr><tr><td>Final exam</td><td>30%</td></tr><tr><td>Live-class attendance</td><td>5%</td></tr></tbody></table>'
    || '<p>Late quizzes and arenas lose 10% per day for up to 3 days, after which they close.</p>'
    || '<h2>Academic integrity and proctoring</h2><ul>'
    || '<li>All graded chapter quizzes and both exams are proctored on camera. You need a working webcam and microphone; a quiz or exam will not start without the camera.</li>'
    || '<li>Before each quiz or exam you show your photo ID to the camera. The session runs in fullscreen; leaving the window, switching tabs, copying or pasting is recorded.</li>'
    || '<li>A photo is saved when a rule is broken, and a short clip is recorded if talking is detected. Repeated violations submit the quiz or exam automatically. Recordings are deleted after 30 days.</li>'
    || '<li>A calculator and one blank sheet of scratch paper are allowed; show both to the camera before you begin.</li></ul>';
  delete from ma_material where course_id = p_course and kind = 'syllabus';
  insert into ma_material (course_id, title, url, kind, position, created_by, body)
  values (p_course, 'Course syllabus', null, 'syllabus', -1, owner, html);
end $$;
revoke all on function public.ma__selfstudy_post_syllabus(uuid) from public, anon, authenticated;
create table if not exists public.ma_platform_private (
  id int primary key default 1 check (id = 1),
  notify_email text,
  updated_at timestamptz not null default now(),
  updated_by text
);
alter table public.ma_platform_private enable row level security;
drop policy if exists ma_platform_private_admin on public.ma_platform_private;
create policy ma_platform_private_admin on public.ma_platform_private for all
  using (ma_is_admin()) with check (ma_is_admin());
revoke all on public.ma_platform_private from anon;
insert into public.ma_platform_private (id, notify_email)
select 1, notify_email from public.ma_platform_setting where notify_email is not null and notify_email <> ''
order by (id = 1) desc, id limit 1
on conflict (id) do update set notify_email = excluded.notify_email, updated_at = now();
create or replace function public.ma__platform_setting_hide_email() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.notify_email is not null then
    if new.notify_email <> '' then
      insert into ma_platform_private (id, notify_email, updated_at, updated_by) values (1, new.notify_email, now(), new.updated_by)
      on conflict (id) do update set notify_email = excluded.notify_email, updated_at = now(), updated_by = excluded.updated_by;
    end if;
    new.notify_email := null;
  end if;
  return new;
end $$;
drop trigger if exists ma_platform_setting_hide_email on public.ma_platform_setting;
create trigger ma_platform_setting_hide_email before insert or update on public.ma_platform_setting
  for each row execute function public.ma__platform_setting_hide_email();
update public.ma_platform_setting set notify_email = null where notify_email is not null;
revoke all on function public.ma__selfstudy_status(text), public.ma__selfstudy_activate(text), public.ma__selfstudy_owner(), public.ma_selfstudy_tick() from public, anon, authenticated;
revoke all on function public.ma_selfstudy_status(), public.ma_selfstudy_check_payment(), public.ma_selfstudy_start(), public.ma_selfstudy_configure(int, date, int[], text, int, text),
  public.ma_selfstudy_admin_list(), public.ma_selfstudy_admin_comp(uuid), public.ma_selfstudy_admin_reset(uuid) from public, anon;
grant execute on function public.ma_selfstudy_status(), public.ma_selfstudy_check_payment(), public.ma_selfstudy_start(), public.ma_selfstudy_configure(int, date, int[], text, int, text),
  public.ma_selfstudy_admin_list(), public.ma_selfstudy_admin_comp(uuid), public.ma_selfstudy_admin_reset(uuid) to authenticated;
select cron.unschedule('ma-selfstudy-tick') where exists (select 1 from cron.job where jobname = 'ma-selfstudy-tick');
select cron.schedule('ma-selfstudy-tick', '*/10 * * * *', 'select public.ma_selfstudy_tick()');
