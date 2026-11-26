-- =============================================================================
-- ArthaRecall seed — 007  |  Cross-links + verification
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Auto-generated cross-references between provisions.
insert into section_links (source_section_id, target_section_id, relation_type, note) values
  (17, 19, 'CROSS_REFERENCE', null),
  (49, 50, 'CROSS_REFERENCE', null),
  (53, 55, 'CROSS_REFERENCE', null),
  (59, 199, 'CROSS_REFERENCE', null),
  (61, 218, 'READ_WITH', null),
  (99, 17, 'CROSS_REFERENCE', null),
  (102, 51, 'CROSS_REFERENCE', null),
  (109, 61, 'CROSS_REFERENCE', null),
  (111, 9, 'READ_WITH', null),
  (111, 210, 'READ_WITH', null),
  (124, 5, 'READ_WITH', null),
  (141, 218, 'READ_WITH', null),
  (144, 50, 'CROSS_REFERENCE', null),
  (149, 14, 'CROSS_REFERENCE', null),
  (149, 108, 'CROSS_REFERENCE', null),
  (156, 211, 'READ_WITH', null),
  (162, 220, 'READ_WITH', null),
  (172, 176, 'CROSS_REFERENCE', null),
  (173, 175, 'CROSS_REFERENCE', null),
  (173, 211, 'READ_WITH', null),
  (179, 178, 'CROSS_REFERENCE', null),
  (181, 50, 'CROSS_REFERENCE', null),
  (185, 15, 'CROSS_REFERENCE', null),
  (192, 5, 'READ_WITH', null),
  (195, 106, 'CROSS_REFERENCE', null),
  (195, 107, 'CROSS_REFERENCE', null),
  (196, 56, 'CROSS_REFERENCE', null),
  (209, 61, 'CROSS_REFERENCE', null),
  (209, 218, 'READ_WITH', null),
  (214, 218, 'READ_WITH', null),
  (224, 13, 'CROSS_REFERENCE', null),
  (225, 223, 'READ_WITH', null),
  (229, 79, 'CROSS_REFERENCE', null),
  (229, 81, 'CROSS_REFERENCE', null),
  (229, 90, 'CROSS_REFERENCE', null),
  (229, 91, 'CROSS_REFERENCE', null),
  (232, 55, 'CROSS_REFERENCE', null),
  (234, 86, 'CROSS_REFERENCE', null),
  (246, 5, 'READ_WITH', null),
  (249, 114, 'CROSS_REFERENCE', null),
  (258, 47, 'CROSS_REFERENCE', null);

-- Verification: fails loudly if the load did not land as expected.
do $$
declare
  v_subject integer; v_chapter integer; v_section integer; v_template integer; v_link integer;
begin
  select count(*) into v_subject  from subjects;
  select count(*) into v_chapter from chapters;
  select count(*) into v_section from sections;
  select count(*) into v_template from recall_templates;
  select count(*) into v_link    from section_links;
  raise notice 'ArthaRecall load: % subjects, % chapters, % sections, % templates, % links',
    v_subject, v_chapter, v_section, v_template, v_link;
  if v_section <> 256 then
    raise exception 'EXPECTED 256 sections, got %', v_section;
  end if;
  if v_template <> 264 then
    raise exception 'EXPECTED 264 templates, got %', v_template;
  end if;
end $$;

commit;
