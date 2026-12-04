-- =============================================================================
-- ArthaRecall / SutraVault — Supabase schema  v2
-- Target: CA Intermediate (May 2027) • Project: heyartha (oppehigniwyvwdszejdi)
--
-- Apply order:  this file  ->  002_seed.sql
-- This script is IDEMPOTENT: it can be run repeatedly with no side effects.
--
-- v2 fixes over v1:
--   * search_sections() used `ts_rank(sections_fts_idx, ...)` — ts_rank takes a
--     tsvector, not an index name. Now uses a STORED generated column
--     `search_vector` plus a GIN index on it.
--   * match_sections() took a `vector` argument, which PostgREST cannot accept
--     from JSON. It now takes the embedding as TEXT and casts internally.
--   * due_queue() was SECURITY DEFINER, which would have let a caller read
--     another user's queue by passing their uuid. It is now invoker (so RLS
--     applies) with an explicit auth.uid() guard.
--   * Explicit GRANT/REVOKE so the `anon` role cannot read user-scoped tables
--     even if Supabase's default privileges are broad.
--   * Trigram indexes are wrapped in exception handlers: they can never break
--     the load.
-- =============================================================================

-- Extensions -----------------------------------------------------------------
create schema if not exists extensions;

do $$
begin
  create extension if not exists vector with schema extensions;
exception when others then
  raise notice 'vector extension not created: %', sqlerrm;
end $$;

do $$
begin
  create extension if not exists pg_trgm with schema extensions;
exception when others then
  raise notice 'pg_trgm extension not created (trigram search will be skipped): %', sqlerrm;
end $$;

-- =============================================================================
-- 1. REFERENCE CONTENT  (public, world-readable — this is also the SEO corpus)
-- =============================================================================

create table if not exists subjects (
  id            serial primary key,
  paper_code    text not null unique,
  name          text not null,
  paper_group   text not null default 'GROUP_1'
                check (paper_group in ('GROUP_1','GROUP_2')),
  sort_order    integer not null default 0,
  created_at    timestamptz not null default now()
);

create table if not exists chapters (
  id              serial primary key,
  subject_id      integer not null references subjects(id) on delete cascade,
  chapter_number  integer not null,
  title           text not null,
  created_at      timestamptz not null default now(),
  unique (subject_id, chapter_number)
);

create table if not exists sections (
  id                serial primary key,
  chapter_id        integer not null references chapters(id) on delete cascade,
  section_code      text not null,
  title             text not null,
  applicable_act    text not null,
  tax_year          text default '2026-27',
  legacy_1961_ref   text,
  key_provisions    text not null,
  thresholds_json   jsonb,
  common_mistakes   text,
  exam_priority     text not null default 'MEDIUM'
                    check (exam_priority in ('HIGH','MEDIUM','LOW')),
  source_verified   text not null default 'UNVERIFIED'
                    check (source_verified in ('UNVERIFIED','LECTURE_DUMP','ICAI_MODULE_VERIFIED')),
  item_type         text not null default 'SECTION',
  mnemonic          text,
  sort_order        integer not null default 0,
  bare_act_text     text,
  is_amended        boolean not null default false,
  amendment_note    text,
  embedding         extensions.vector(768),
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now(),
  unique (applicable_act, section_code)
);

-- Cross-references between provisions (Sec 43CA <-> 50C <-> 56(2)(x) style).
create table if not exists section_links (
  id                serial primary key,
  source_section_id integer not null references sections(id) on delete cascade,
  target_section_id integer not null references sections(id) on delete cascade,
  relation_type     text not null
                    check (relation_type in ('CROSS_REFERENCE','SUB_PROVISION','OVERRULES','READ_WITH','AMENDS')),
  note              text,
  created_at        timestamptz not null default now(),
  unique (source_section_id, target_section_id, relation_type)
);

-- =============================================================================
-- 2. RECALL  (canonical templates are public; per-user progress is private)
-- =============================================================================
-- A template holds the CONTENT of a question: the ICAI-style scenario, the
-- model answer and the mandatory keywords. user_id IS NULL => canonical
-- (shipped with the vault, readable by everyone). user_id SET => created by
-- that student from their own voice intake.
create table if not exists recall_templates (
  id                 bigserial primary key,
  section_id         integer not null references sections(id) on delete cascade,
  user_id            uuid references auth.users(id) on delete cascade,
  scenario_question  text not null,
  model_answer       text not null,
  required_keywords  text not null,
  is_canonical       boolean not null default false,
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now()
);

-- Per-student scheduling state for a template (Leitner bucket 1-4).
create table if not exists user_recall_state (
  id               bigserial primary key,
  user_id          uuid not null references auth.users(id) on delete cascade,
  template_id      bigint not null references recall_templates(id) on delete cascade,
  current_bucket   integer not null default 1 check (current_bucket between 1 and 4),
  next_review_date date not null default current_date,
  last_score       integer not null default 0,
  total_reviews    integer not null default 0,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  unique (user_id, template_id)
);

create table if not exists review_history (
  id                 bigserial primary key,
  user_id            uuid not null references auth.users(id) on delete cascade,
  template_id        bigint not null references recall_templates(id) on delete cascade,
  student_response   text not null,
  deterministic_score integer not null default 0,
  llm_score          integer not null default 0,
  total_score        integer not null default 0,
  missing_keywords   text,
  examiner_feedback  text,
  reviewed_at        timestamptz not null default now()
);

-- Raw voice transcripts from the Brain Dump intake (never discarded).
create table if not exists study_notes (
  id                 bigserial primary key,
  user_id            uuid not null references auth.users(id) on delete cascade,
  section_id         integer references sections(id) on delete set null,
  audio_source       text not null default 'STREAMLIT_MIC'
                     check (audio_source in ('STREAMLIT_MIC','PHONE_VOICE_MEMO','MANUAL_TEXT','FILE_UPLOAD')),
  raw_transcript     text not null,
  structured_summary text not null,
  created_at         timestamptz not null default now()
);

-- Student profile (display name, target attempt, per-user settings).
create table if not exists profiles (
  id            uuid primary key references auth.users(id) on delete cascade,
  display_name  text,
  exam_attempt  text not null default 'May 2027',
  daily_limit   integer not null default 20 check (daily_limit between 5 and 200),
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

-- =============================================================================
-- 3. COLUMNS ADDED AFTER THE FIRST RELEASE
--    (kept separate so an existing database converges on the same shape)
-- =============================================================================
do $$
begin
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='bare_act_text') then
    alter table sections add column bare_act_text text;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='mnemonic') then
    alter table sections add column mnemonic text;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='item_type') then
    alter table sections add column item_type text not null default 'SECTION';
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='sort_order') then
    alter table sections add column sort_order integer not null default 0;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='is_amended') then
    alter table sections add column is_amended boolean not null default false;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='amendment_note') then
    alter table sections add column amendment_note text;
  end if;
  -- Decoder layer: the plain-English reading of each provision, the worked
  -- examples that apply it, and the angle ICAI usually questions it from.
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='decoder_text') then
    alter table sections add column decoder_text text;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='examples_text') then
    alter table sections add column examples_text text;
  end if;
  if not exists (select 1 from information_schema.columns
                 where table_schema='public' and table_name='sections'
                   and column_name='exam_angle') then
    alter table sections add column exam_angle text;
  end if;
end $$;

-- =============================================================================
-- 4. GENERATED SEARCH COLUMN
--    A STORED generated column is the only way to have ts_rank() work AND let
--    the GIN index be used. v1 passed the index name to ts_rank(), which is
--    why it failed with: column "sections_fts_idx" does not exist.
-- =============================================================================
do $$
begin
  -- The decoder text is part of what a student searches for, so the generated
  -- column is rebuilt (a generated column's expression cannot be ALTERed).
  if exists (select 1 from information_schema.columns
             where table_schema='public' and table_name='sections'
               and column_name='search_vector') then
    alter table sections drop column search_vector;
  end if;
  alter table sections add column search_vector tsvector
    generated always as (
      to_tsvector('english'::regconfig,
        coalesce(section_code,'') || ' ' || coalesce(title,'') || ' ' ||
        coalesce(applicable_act,'') || ' ' || coalesce(key_provisions,'') || ' ' ||
        coalesce(bare_act_text,'') || ' ' || coalesce(common_mistakes,'') || ' ' ||
        coalesce(mnemonic,'') || ' ' || coalesce(legacy_1961_ref,'') || ' ' ||
        coalesce(decoder_text,'') || ' ' || coalesce(examples_text,'') || ' ' ||
        coalesce(exam_angle,''))
    ) stored;
end $$;

-- =============================================================================
-- 5. INDEXES
-- =============================================================================

create index if not exists sections_fts_idx on sections using gin (search_vector);

-- Semantic search (pgvector HNSW).
create index if not exists sections_embedding_idx on sections using hnsw (embedding extensions.vector_cosine_ops);

do $$
begin
  execute 'create index if not exists sections_code_trgm_idx on sections using gin (section_code extensions.gin_trgm_ops)';
exception when others then
  raise notice 'trigram index skipped: %', sqlerrm;
end $$;

do $$
begin
  execute 'create index if not exists sections_title_trgm_idx on sections using gin (title extensions.gin_trgm_ops)';
exception when others then
  raise notice 'trigram title index skipped: %', sqlerrm;
end $$;

create index if not exists chapters_subject_idx on chapters (subject_id, chapter_number);
create index if not exists sections_chapter_idx on sections (chapter_id, sort_order);
create index if not exists sections_act_idx on sections (applicable_act);
create index if not exists sections_priority_idx on sections (exam_priority);
create index if not exists sections_amended_idx on sections (is_amended) where is_amended;

create index if not exists recall_templates_section_idx on recall_templates (section_id);
create index if not exists recall_templates_user_idx on recall_templates (user_id) where user_id is not null;
create index if not exists user_recall_state_due_idx on user_recall_state (user_id, next_review_date, current_bucket);
create index if not exists user_recall_state_template_idx on user_recall_state (template_id);
create index if not exists review_history_user_idx on review_history (user_id, reviewed_at desc);
create index if not exists review_history_template_idx on review_history (template_id);
create index if not exists study_notes_user_idx on study_notes (user_id, created_at desc);

-- =============================================================================
-- 6. ROW LEVEL SECURITY
-- =============================================================================
-- The whole point of moving off SQLite: a global Leitner queue was impossible
-- to scope per student. RLS makes per-student isolation the default, not
-- something each query has to remember.

alter table subjects            enable row level security;
alter table chapters            enable row level security;
alter table sections            enable row level security;
alter table section_links       enable row level security;
alter table recall_templates    enable row level security;
alter table user_recall_state   enable row level security;
alter table review_history      enable row level security;
alter table study_notes         enable row level security;
alter table profiles            enable row level security;

-- Reference content: readable by everyone (anon = crawlers, authenticated = students).
drop policy if exists "subjects public read" on subjects;
create policy "subjects public read" on subjects for select using (true);

drop policy if exists "chapters public read" on chapters;
create policy "chapters public read" on chapters for select using (true);

drop policy if exists "sections public read" on sections;
create policy "sections public read" on sections for select using (true);

drop policy if exists "section_links public read" on section_links;
create policy "section_links public read" on section_links for select using (true);

-- Templates: canonical ones are public; a student's own templates are private.
drop policy if exists "templates public read" on recall_templates;
create policy "templates public read" on recall_templates for select
  using (user_id is null or auth.uid() = user_id);

drop policy if exists "templates own insert" on recall_templates;
create policy "templates own insert" on recall_templates for insert
  with check (auth.uid() = user_id);

drop policy if exists "templates own update" on recall_templates;
create policy "templates own update" on recall_templates for update
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "templates own delete" on recall_templates;
create policy "templates own delete" on recall_templates for delete
  using (auth.uid() = user_id);

-- Per-student scheduling state: strictly private.
drop policy if exists "state own all" on user_recall_state;
create policy "state own all" on user_recall_state for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "history own all" on review_history;
create policy "history own all" on review_history for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "notes own all" on study_notes;
create policy "notes own all" on study_notes for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "profiles own all" on profiles;
create policy "profiles own all" on profiles for all
  using (auth.uid() = id) with check (auth.uid() = id);

-- =============================================================================
-- 7. EXPLICIT GRANTS
--    Supabase's default privileges grant ALL on new public tables to
--    anon/authenticated. We narrow that: the reference corpus stays world
--    readable, everything student-specific is revoked from anon entirely.
-- =============================================================================

revoke all on table subjects, chapters, sections, section_links from anon, authenticated;
grant select on table subjects, chapters, sections, section_links to anon, authenticated;

revoke all on table recall_templates, user_recall_state, review_history, study_notes, profiles from anon;
revoke all on table user_recall_state, review_history, study_notes, profiles from authenticated;

grant select, insert, update, delete on table recall_templates to authenticated;
grant select, insert, update, delete on table user_recall_state to authenticated;
grant select, insert, update, delete on table review_history to authenticated;
grant select, insert, update, delete on table study_notes to authenticated;
grant select, insert, update on table profiles to authenticated;

-- =============================================================================
-- 8. FUNCTIONS
-- =============================================================================

-- Keep updated_at honest.
create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end $$;

drop trigger if exists sections_touch on sections;
create trigger sections_touch before update on sections
  for each row execute function public.touch_updated_at();

drop trigger if exists recall_templates_touch on recall_templates;
create trigger recall_templates_touch before update on recall_templates
  for each row execute function public.touch_updated_at();

drop trigger if exists user_recall_state_touch on user_recall_state;
create trigger user_recall_state_touch before update on user_recall_state
  for each row execute function public.touch_updated_at();

-- Keyword search that does NOT collapse multi-word queries into one token
-- (the bug that made 'capital gains' return zero hits in the SQLite app).
--
-- Every token becomes a prefix term and the terms are ANDed, so
-- 'capital gains' means "contains both words". The reserved tsquery
-- operators are excluded, and any failure falls back to plainto_tsquery.
drop function if exists public.search_sections(text, integer, text);
create or replace function public.search_sections(
  q text,
  match_count integer default 20,
  filter_act text default null
)
returns table (
  id integer,
  section_code text,
  title text,
  applicable_act text,
  key_provisions text,
  bare_act_text text,
  common_mistakes text,
  mnemonic text,
  decoder_text text,
  examples_text text,
  exam_angle text,
  exam_priority text,
  relevance real
)
language plpgsql stable
as $$
declare
  v_tokens text[];
  v_tsquery tsquery;
begin
  v_tokens := array(
    select distinct t.token
    from regexp_split_to_table(lower(coalesce(q, '')), '[^a-z0-9]+') as t(token)
    where t.token <> '' and t.token not in ('and', 'or', 'not')
  );

  if coalesce(array_length(v_tokens, 1), 0) = 0 then
    return;
  end if;

  begin
    v_tsquery := to_tsquery(
      'english',
      array_to_string(array(select u.token || ':*' from unnest(v_tokens) as u(token)), ' & ')
    );
  exception when others then
    v_tsquery := plainto_tsquery('english', coalesce(q, ''));
  end;

  return query
    select
      s.id, s.section_code, s.title, s.applicable_act, s.key_provisions,
      s.bare_act_text, s.common_mistakes, s.mnemonic,
      s.decoder_text, s.examples_text, s.exam_angle, s.exam_priority,
      ts_rank(s.search_vector, v_tsquery)::real
    from sections s
    where s.search_vector @@ v_tsquery
      and (filter_act is null or s.applicable_act = filter_act)
    order by ts_rank(s.search_vector, v_tsquery) desc, s.exam_priority desc
    limit greatest(1, least(coalesce(match_count, 20), 200));
end;
$$;

-- Semantic search over the vault.
-- The embedding arrives as TEXT (a JSON array string) because PostgREST
-- cannot pass a `vector` value from JSON.
drop function if exists public.match_sections(text, integer, text, text);
create or replace function public.match_sections(
  query_embedding text,
  match_count integer default 10,
  filter_act text default null,
  filter_paper text default null
)
returns table (
  id integer,
  section_code text,
  title text,
  applicable_act text,
  key_provisions text,
  similarity double precision
)
language sql stable
as $$
  select
    s.id, s.section_code, s.title, s.applicable_act, s.key_provisions,
    1 - (s.embedding <=> (query_embedding::extensions.vector)) as similarity
  from sections s
  join chapters c on c.id = s.chapter_id
  join subjects sub on sub.id = c.subject_id
  where s.embedding is not null
    and (filter_act is null or s.applicable_act = filter_act)
    and (filter_paper is null or sub.paper_code = filter_paper)
  order by s.embedding <=> (query_embedding::extensions.vector)
  limit greatest(1, least(coalesce(match_count, 10), 100));
$$;

-- Today's due queue for one student (capped by their daily_limit).
-- SECURITY INVOKER on purpose: the RLS policies on user_recall_state and
-- review_history then apply. The explicit auth.uid() guard is belt and
-- braces — a SECURITY DEFINER version would let a caller read another
-- student's queue by passing their uuid.
drop function if exists public.due_queue(uuid, integer);
create or replace function public.due_queue(
  p_user_id uuid,
  p_limit integer default 20
)
returns table (
  template_id bigint,
  section_id integer,
  section_code text,
  title text,
  applicable_act text,
  scenario_question text,
  model_answer text,
  required_keywords text,
  thresholds_json jsonb,
  current_bucket integer,
  next_review_date date
)
language plpgsql stable
as $$
begin
  if p_user_id is null or p_user_id is distinct from auth.uid() then
    raise exception 'not permitted: p_user_id must match the authenticated user'
      using errcode = '42501';
  end if;

  return query
    select
      t.id, s.id, s.section_code, s.title, s.applicable_act,
      t.scenario_question, t.model_answer, t.required_keywords,
      s.thresholds_json, u.current_bucket, u.next_review_date
    from user_recall_state u
    join recall_templates t on t.id = u.template_id
    join sections s on s.id = t.section_id
    where u.user_id = p_user_id
      and u.next_review_date <= current_date
      and (t.user_id is null or t.user_id = p_user_id)
    order by u.current_bucket asc, u.next_review_date asc, u.id asc
    limit greatest(1, least(coalesce(p_limit, 20), 200));
end;
$$;

-- Function execution privileges.
-- search_sections / match_sections are security invoker and only read the
-- public corpus, so they are safe to expose to anon (which is what lets
-- crawlers and the public site use them).
revoke all on function public.due_queue(uuid, integer) from public;
revoke all on function public.due_queue(uuid, integer) from anon;
grant execute on function public.due_queue(uuid, integer) to authenticated;

-- =============================================================================
-- 9. VIEW  (public, indexable — the surface static pages can be generated from)
-- =============================================================================
create or replace view public.vault_catalog as
select
  s.id                as section_id,
  sub.paper_code,
  sub.name            as paper_name,
  sub.paper_group,
  c.chapter_number,
  c.title             as chapter_title,
  s.section_code,
  s.title,
  s.applicable_act,
  s.tax_year,
  s.legacy_1961_ref,
  s.key_provisions,
  s.thresholds_json,
  s.common_mistakes,
  s.mnemonic,
  s.bare_act_text,
  s.decoder_text,
  s.examples_text,
  s.exam_angle,
  s.exam_priority,
  s.source_verified,
  s.is_amended,
  s.amendment_note,
  s.updated_at
from sections s
join chapters c on c.id = s.chapter_id
join subjects sub on sub.id = c.subject_id;

grant select on public.vault_catalog to anon, authenticated;

-- =============================================================================
-- 10. VERIFICATION
-- =============================================================================
do $$
declare
  v_sections integer;
begin
  select count(*) into v_sections from sections;
  raise notice 'ArthaRecall schema ready. sections currently: %', v_sections;
end $$;
