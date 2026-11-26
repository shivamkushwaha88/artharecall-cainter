-- =============================================================================
-- ArthaRecall seed — 004  |  Sections 134-197
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Sections 134..197
insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,
                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                       exam_priority, source_verified, item_type, mnemonic, sort_order,
                       bare_act_text, is_amended, amendment_note, created_at, updated_at) values
  (134, 82, 'SM-PORTFOLIO-MATRICES', 'Portfolio Analysis: BCG Matrix, Ansoff Matrix, ADL Matrix, and GE 9-Cell', 'Strategic Management Frameworks', 'May 2027', null, 'Portfolio models help multi-business conglomerates allocate corporate capital across diverse Strategic Business Units (SBUs). Cash cows fund Question Marks to turn them into Stars. Ansoff matrix guides corporate growth direction.', null, 'ICAI Trap: In the BCG matrix, the horizontal axis is RELATIVE market share (Firm''s share / Largest competitor''s share), NOT absolute market share!', 'HIGH', 'UNVERIFIED', 'FRAMEWORK', 'BCG: Star shines, Cow milks, Question puzzles, Dog sleeps! Ansoff: MP-MD-PD-DIV!', 1, 'Strategic Portfolio Analysis Frameworks:
1. BCG Growth-Share Matrix (Market Growth vs Relative Market Share):
   - Stars: High Growth, High Share (Require investment to maintain leadership).
   - Cash Cows: Low Growth, High Share (Generate surplus cash for other SBUs).
   - Question Marks / Problem Children: High Growth, Low Share (Require heavy cash or divestment).
   - Dogs: Low Growth, Low Share (Liquidate or harvest).
2. Ansoff''s Product-Market Matrix (Market Penetration vs Diversification):
   - Market Penetration: Existing Market, Existing Product (Lowest risk, increase market share).
   - Market Development: New Market, Existing Product (Geographic expansion, new segments).
   - Product Development: Existing Market, New Product (Line extensions, new features).
   - Diversification: New Market, New Product (Highest risk: Concentric or Conglomerate).
3. ADL Matrix (Arthur D. Little): 20 cells based on Stage of Industry Life Cycle (Embryonic, Growth, Mature, Aging) and Competitive Position (Dominant, Strong, Favourable, Tenable, Weak).
4. GE-McKinsey 9-Cell Matrix: 3x3 grid based on Industry Attractiveness (High, Medium, Low) and Business Unit Strength (Strong, Average, Weak).', false, null, '2026-11-21 10:36:18', '2026-11-21 10:36:18'),
  (135, 83, 'SM-LEWIN-CHANGE', 'Kurt Lewin''s Three-Stage Model of Strategic Change (Unfreezing, Changing, Refreezing)', 'Strategic Management Frameworks', 'May 2027', null, 'Strategic implementation fails most often at the ''Refreezing'' stage where staff gradually revert to comfortable legacy patterns. Refreezing requires continuous reinforcement, KPIs, and celebratory milestones.', null, 'ICAI Trap: Many candidates omit ''Refreezing'' or consider change complete after training. Without refreezing, organizational change is short-lived and will collapse back into old patterns.', 'MEDIUM', 'UNVERIFIED', 'FRAMEWORK', 'U-C-R: Unfreeze the ice, Change the shape, Refreeze into new mold!', 1, 'Kurt Lewin''s Change Model:
To implement strategic change effectively and overcome organizational inertia/resistance:
1. Unfreezing: Breaking down the existing mindset and comfort zone. Creating psychological safety and urgency. Recognizing the need for change and disconfirming past assumptions.
2. Changing / Moving: Transitioning to the new state. Developing new behaviors, values, attitudes, structures, and processes. Role modeling and hands-on coaching.
3. Refreezing: Institutionalizing and stabilizing the new state so that people do not revert to old habits. Integrating changes into organizational culture, policies, reward systems, and performance appraisal metrics.', false, null, '2026-11-21 10:36:18', '2026-11-21 10:36:18'),
  (136, 1, 'Sec 1', 'Short Title, Extent, Commencement and Application of Companies Act, 2013', 'Companies Act, 2013', '2026-27', null, '1. Extent: Extends to the whole of India (including Jammu & Kashmir).
2. Entities Governed (Sec 1(4)):
   - Standard companies incorporated under 2013 Act or previous laws.
   - Special sector companies: Banking, Insurance, Electricity, and Special Act companies.
3. Conflict Rule: For Insurance, Banking, and Electricity companies, the SPECIAL ACT PREVAILS over the Companies Act in case of any inconsistency.
4. Body Corporates: Central Govt has power to notify specific statutory corporations.', null, 'ICAI Exam Trap: Students often assume Companies Act overrules the Banking Regulation Act or Insurance Act. Remember: If there is an inconsistency, the SPECIAL ACT (Banking Regulation Act / Insurance Act / Electricity Act) prevails over the Companies Act!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'B-I-E-S-C: Banking, Insurance, Electricity, Special Act companies, and General Companies (Special Act prevails if inconsistent)!', 1, 'Section 1 of the Companies Act, 2013:
(1) This Act may be called the Companies Act, 2013.
(2) It extends to the whole of India.
(3) This section shall come into force at once and the remaining provisions of this Act shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint.
(4) The provisions of this Act shall apply to—
(a) companies incorporated under this Act or under any previous company law;
(b) insurance companies, except in so far as the said provisions are inconsistent with the provisions of the Insurance Act, 1938 or the Insurance Regulatory and Development Authority Act, 1999;
(c) banking companies, except in so far as the said provisions are inconsistent with the provisions of the Banking Regulation Act, 1949;
(d) companies engaged in the generation or supply of electricity, except in so far as the said provisions are inconsistent with the provisions of the Electricity Act, 2003;
(e) any other company governed by any special Act for the time being in force, except in so far as the said provisions are inconsistent with the provisions of such special Act; and
(f) such body corporate, incorporated by any Act for the time being in force, as the Central Government may, by notification, specify in this behalf, subject to such exceptions, modifications or adaptation, as may be specified in the notification.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (137, 1, 'Sec 2(6)', 'Definition of Associate Company & Significant Influence', 'Companies Act, 2013', '2026-27', null, '1. Two Cumulative Criteria:
   - Significant Influence: Control of at least 20% of ''Total Voting Power'' OR control of/participation in business decisions under an agreement.
   - Non-Subsidiary Status: The company must NOT be a subsidiary company of the investing company.
2. Joint Ventures Included: A joint venture arrangement having rights to net assets is explicitly treated as an associate company.
3. Total Voting Power Test: Evaluated based on voting power (poll votes), not mere paid-up capital or preference capital without voting rights.', null, 'ICAI Exam Trap: 1. Calculating 20% of ''Paid-up Equity Capital'' instead of ''Total Voting Power'' (post-amendment, the test is Total Voting Power). 2. If voting power exceeds 50%, it becomes a SUBSIDIARY, not an associate company!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ASSOCIATE = 20% Total Voting Power or Business Decision Control under agreement; Must NOT be a Subsidiary!', 2, 'Section 2(6) of the Companies Act, 2013:
''associate company'', in relation to another company, means a company in which that other company has a significant influence, but which is not a subsidiary company of the company having such influence and includes a joint venture company.

Explanation.—For the purposes of this clause:—
(a) the expression ''significant influence'' means control of at least twenty per cent. of total voting power, or control of or participation in business decisions under an agreement;
(b) the expression ''joint venture'' means a joint arrangement whereby the parties that have joint control of the arrangement have rights to the net assets of the arrangement.', true, 'Amended to define ''significant influence'' as control of at least 20% of total voting power (not total share capital) or control of/participation in business decisions under an agreement.', '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (138, 1, 'Sec 2(20)', 'Definition of Company', 'Companies Act, 2013', '2026-27', null, '1. Meaning: An artificial juridical person incorporated under the Companies Act, 2013 or any earlier Indian company statutes (1956, 1913, etc.).
2. Cardinal Characteristics:
   - Separate Legal Personality (Salomon v. Salomon & Co. Ltd., Lee v. Lee''s Air Farming Ltd.).
   - Perpetual Succession (Members may come and members may go, but company continues).
   - Limited Liability of members (limited by shares or guarantee).
   - Common Seal is optional (Companies Amendment Act 2015).
3. Foreign entities are NOT companies under Sec 2(20) unless incorporated under an Indian company enactment.', null, 'ICAI Exam Trap: An entity incorporated outside India is a ''Foreign Company'' under Sec 2(42) or a ''Body Corporate'' under Sec 2(11), but NOT a ''Company'' under Section 2(20)!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'C-P-S-L: Company = Creation of law, Perpetual succession, Separate entity, Limited liability!', 3, 'Section 2(20) of the Companies Act, 2013:
''company'' means a company incorporated under this Act or under any previous company law.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (139, 1, 'Sec 2(41)', 'Definition of Financial Year (Uniform 31st March & Alignment Exception)', 'Companies Act, 2013', '2026-27', null, '1. Uniform Year End: Every company must follow a financial year ending on 31st March.
2. First Financial Year Rule for New Incorporations:
   - Incorporated between 1st January and 31st March: First FY ends on 31st March of the FOLLOWING calendar year (can extend up to 15 months).
   - Incorporated on or before 31st December: First FY ends on 31st March of the SAME financial year.
3. Foreign Consolidation Exception: A company that is a holding, subsidiary, or associate of a foreign company may apply to the Central Government (Regional Director) to follow a different financial year (e.g., calendar year Jan-Dec) for consolidation.', null, 'ICAI Exam Trap: 1. If incorporated on 15th January 2026, first FY ends on 31st March 2027 (NOT 31st March 2026). 2. Post-amendment, the approval authority for an alternate financial year is the Central Government (Regional Director), NOT the NCLT (Tribunal)!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'FY Rule: Ends 31st March. Jan 1 to Mar 31 incorporation gets bonus year up to next 31st March! Foreign consolidation needs RD nod!', 4, 'Section 2(41) of the Companies Act, 2013:
''financial year'', in relation to any company or body corporate, means the period ending on the 31st day of March every year, and where it has been incorporated on or after the 1st day of January of a year, the period ending on the 31st day of March of the following year, in respect whereof financial statement of the company or body corporate is made up:

Provided that where a company or body corporate, which is a holding company or a subsidiary or associate company of a company incorporated outside India and is required to follow a different financial year for consolidation of its accounts outside India, the Central Government may, on an application made by that company or body corporate in such form and manner as may be prescribed, allow any period as its financial year, whether or not that period is a year.', true, 'Power to allow a different financial year for foreign consolidation shifted from NCLT (Tribunal) to Central Government (delegated to Regional Director).', '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (140, 1, 'Sec 2(42)', 'Definition of Foreign Company & Electronic Mode Activity', 'Companies Act, 2013', '2026-27', null, '1. Two Cumulative Tests:
   (a) Incorporated outside India; AND
   (b) Has a place of business in India (physically or electronically, directly or via agent) AND conducts any business activity in India.
2. Electronic Mode Scope (Companies Rules):
   - Telemarketing, B2B/B2C transactions, online data sharing, cloud computing, subscriptions, or electronic orders.
   - Servers do not need to be located inside India.
3. Mere ownership of shares in an Indian company or occasional overseas supplies does NOT make a foreign incorporated entity a ''Foreign Company'' under Sec 2(42).', null, 'ICAI Exam Trap: A foreign entity in Germany merely holding shares in an Indian company is NOT a ''foreign company'' under Sec 2(42) because it lacks a place of business and does not conduct business activity directly in India!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'FOREIGN CO = Incorporated Outside India + Place of Business (Physical/Electronic) + Active Business Conducted!', 5, 'Section 2(42) of the Companies Act, 2013:
''foreign company'' means any company or body corporate incorporated outside India which—
(a) has a place of business in India whether by itself or through an agent, physically or through electronic mode; and
(b) conducts any business activity in India in any other manner.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (141, 1, 'Sec 2(45)', 'Definition of Government Company & Downstream Subsidiaries', 'Companies Act, 2013', '2026-27', null, '1. Capital Benchmark: Not less than 51% (>= 51%) of Paid-up Share Capital held by:
   - Central Government alone; or
   - One or more State Governments alone; or
   - Partly by Central Govt and partly by one or more State Governments.
2. Downstream Subsidiary Rule: A subsidiary of a Government Company is AUTOMATICALLY deemed to be a Government Company, even if the government directly holds 0% in it!
3. Auditor Appointment: Statutory auditors of Government Companies and their subsidiaries are appointed by the Comptroller and Auditor-General of India (CAG) under Sec 139(5)/139(7).', null, 'ICAI Exam Trap: 1. Exactly 50% or 50.5% is NOT a government company; it must be ''NOT LESS THAN 51%''. 2. If Govt holds 51% in PSU Ltd, and PSU Ltd holds 60% in Sub Ltd, Sub Ltd is a 100% GOVERNMENT COMPANY subject to CAG audit!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'GOVT CO = 51% or more held by CG/SG/Combination + All subsidiaries automatically become Govt Cos!', 6, 'Section 2(45) of the Companies Act, 2013:
''Government company'' means any company in which not less than fifty-one per cent. of the paid-up share capital is held by the Central Government, or by any State Government or Governments, or partly by the Central Government and partly by one or more State Governments, and includes a company which is a subsidiary company of a Government company, as referred to in this clause.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (142, 1, 'Sec 2(46)', 'Definition of Holding Company', 'Companies Act, 2013', '2026-27', null, '1. Meaning: A company or body corporate that controls one or more subsidiary companies under Section 2(87).
2. Body Corporate Scope: Explanation explicitly provides that ''company'' includes any body corporate, meaning a foreign parent entity incorporated outside India can be a holding company of an Indian subsidiary.
3. Read With: Must be interpreted in conjunction with Section 2(87) (Subsidiary Company).', null, 'ICAI Exam Trap: A foreign company incorporated in USA can be a ''Holding Company'' of an Indian company because the explanation extends ''company'' to any ''body corporate''!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'HOLDING CO = Parent entity that owns or controls subsidiaries under Section 2(87)!', 7, 'Section 2(46) of the Companies Act, 2013:
''holding company'', in relation to one or more other companies, means a company of which such companies are subsidiary companies.

Explanation.—For the purposes of this clause, the expression ''company'' includes any body corporate.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (143, 1, 'Sec 2(52)', 'Definition of Listed Company & Exclusion of Debt-Listed Private Companies', 'Companies Act, 2013', '2026-27', null, '1. General Rule: Company having ANY security (equity, preference, debentures) listed on a recognized stock exchange.
2. Statutory Exclusion (Rule 2A - High ICAI Priority):
   - Private companies that have listed their Non-Convertible Debt Securities (NCDs) on private placement basis are NOT listed companies!
   - Public companies with only privately placed NCDs or preference shares listed are NOT listed companies.
3. Practical Benefit: Exempts private debt-issuing companies from rigorous listed company regulations (e.g., secretarial audit under Sec 204, independent directors, audit committees).', null, 'ICAI Exam Trap: ICAI often tests whether a private company issuing and listing debentures on BSE Debt Segment becomes a ''Listed Company''. The answer is NO! Under Rule 2A read with Sec 2(52) proviso, it is explicitly excluded from being a listed company!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'LISTED CO EXCLUSION: Private company with only listed private NCDs does NOT become a Listed Company!', 8, 'Section 2(52) of the Companies Act, 2013:
''listed company'' means a company which has any of its securities listed on any recognised stock exchange:
Provided that such class of classes of companies which have listed or intend to list such class of securities, as may be prescribed in consultation with the Securities and Exchange Board, shall not be considered as listed companies.

Companies (Specification of definitions details) Rules, 2014 - Rule 2A Exclusions:
(a) Public companies which have not listed their equity shares on a recognized stock exchange but have listed their: (i) non-convertible debt securities issued on private placement basis; or (ii) non-convertible redeemable preference shares;
(b) Private companies which have listed their non-convertible debt securities on private placement basis on a recognized stock exchange;
(c) Public companies which have not listed their equity shares on a recognized stock exchange but whose equity shares are listed on a stock exchange in a specified foreign jurisdiction.', true, 'Rule 2A inserted under Section 2(52) proviso: Private companies listing non-convertible debt securities (NCDs) on private placement basis are EXCLUDED and NOT treated as listed companies.', '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (144, 1, 'Sec 2(62)', 'Definition of One Person Company (OPC) & Eligibility Norms', 'Companies Act, 2013', '2026-27', null, '1. Definition: A private company with strictly one member.
2. Eligibility for Member & Nominee:
   - Natural person + Indian citizen.
   - Resident in India OR Non-Resident Indian (NRI).
   - Resident criterion: Stayed in India for >= 120 days during the immediately preceding FY (reduced from 182 days).
3. One OPC Rule: One person can form only 1 OPC and be nominee in 1 OPC. If becoming member in 2nd OPC via nomination, must rectify within 180 days.
4. Directors: Minimum 1 director, maximum 15 directors (one member can have multiple directors).
5. Prohibitions: Minor cannot be member/nominee; cannot convert into Section 8; cannot carry out NBFC activities.', null, 'ICAI Exam Trap: 1. Writing that NRIs cannot form an OPC (Rule 3 amended allows NRIs, subject to 120 days stay in preceding FY). 2. Believing an OPC can have only 1 director (OPC has 1 member, but can appoint up to 15 directors!). 3. Minors cannot be members or nominees under any circumstances.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'OPC = 1 Citizen, 120 Days Residency, 1 OPC at a time, Nominee in INC-3, No Section 8 or NBFC!', 9, 'Section 2(62) of the Companies Act, 2013:
''One Person Company'' means a company which has only one person as a member.

Rule 3 of Companies (Incorporation) Rules, 2014 (as amended):
(1) Only a natural person who is an Indian citizen, whether resident in India or otherwise, shall be eligible to incorporate a One Person Company or be a nominee for the sole member.
Explanation.—For the purposes of this rule, the term ''resident in India'' means a person who has stayed in India for a period of not less than one hundred and twenty days during the immediately preceding financial year.
(2) A natural person shall not be member of more than a One Person Company at any given time and the said person shall not be a nominee in more than one such company.
(3) Where a natural person, being member in One Person Company becomes a member in another such company by virtue of his being a nominee, he shall meet the eligibility criteria within a period of one hundred and eighty days.
(4) No minor shall become member or nominee of the One Person Company or can hold share with beneficial interest.
(5) Such company cannot be incorporated or converted into a company under section 8 of the Act or carry out non-banking financial investment activities.', true, 'Rule 3 amended: NRI allowed to incorporate OPC; residency threshold in India reduced from 182 days to 120 days in preceding FY; mandatory conversion caps removed.', '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (145, 1, 'Sec 2(68)', 'Definition of Private Company & The 200 Members Limit', 'Companies Act, 2013', '2026-27', null, '1. Three Mandatory Restrictions in Articles (R-L-P):
   (a) Restricts the right to transfer shares;
   (b) Limits members to 200 (except OPC);
   (c) Prohibits invitation to public to subscribe for any securities.
2. Member Counting Rules (Crucial ICAI Trap):
   - Joint holders are counted as 1 single member.
   - Current employees who are members are EXCLUDED from 200.
   - Former employees who were members during employment and continue as members are EXCLUDED from 200.
   - Debenture holders / deposit holders are NOT members (not counted).
3. Minimum Capital: No minimum paid-up capital prescribed (can be formed with ₹1).', null, 'ICAI Exam Trap: 1. Counting debenture holders towards the 200 limit (Debenture holders are creditors, NOT members!). 2. Counting joint holders separately (Always count joint shareholders as ONE). 3. If a past employee acquired shares AFTER leaving employment, they ARE counted in the 200!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PRIVATE CO (R-L-P): Restrict share transfer, Limit members to 200 (exclude employees/past employees; joint=1), Prohibit public invitation!', 10, 'Section 2(68) of the Companies Act, 2013:
''private company'' means a company having a minimum paid-up share capital as may be prescribed, and which by its articles,—
(i) restricts the right to transfer its shares;
(ii) except in case of One Person Company, limits the number of its members to two hundred:
Provided that where two or more persons hold one or more shares in a company jointly, they shall, for the purposes of this clause, be treated as a single member:
Provided further that—
(A) persons who are in the employment of the company; and
(B) persons who, having been formerly in the employment of the company, were members of the company while in that employment and have continued to be members after the employment ceased,
shall not be included in the number of members; and
(iii) prohibits any invitation to the public to subscribe for any securities of the company.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (146, 1, 'Sec 2(71)', 'Definition of Public Company & Deemed Public Company Rule', 'Companies Act, 2013', '2026-27', null, '1. Basic Elements:
   - Company which is NOT a private company.
   - Minimum 7 members, no maximum limit. Minimum 3 directors.
   - Shares are freely transferable.
2. DEEMED PUBLIC COMPANY (Sec 2(71) Proviso - ICAI Favorite):
   - A private company that is a subsidiary of a public company is DEEMED to be a public company for all purposes of the Act.
   - It loses private company exemptions (e.g. loans to directors, managerial remuneration ceilings, board committees), even if its Articles retain the private company clauses under Sec 2(68)!', null, 'ICAI Exam Trap: Company X is a private company by its articles. However, 60% of its shares are held by Company Y (a public company). Company X claims it can enjoy private company exemptions. INCORRECT! Under Sec 2(71) proviso, Company X is DEEMED to be a public company!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PUBLIC CO = 7 Members, 3 Directors, Free Transferability; Private Sub of Public is DEEMED PUBLIC!', 11, 'Section 2(71) of the Companies Act, 2013:
''public company'' means a company which—
(a) is not a private company; and
(b) has a minimum paid-up share capital as may be prescribed:
Provided that a company which is a subsidiary of a company, not being a private company, shall be deemed to be public company for the purposes of this Act even where such subsidiary company continues to be a private company in its articles.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (147, 1, 'Sec 2(76)', 'Definition of Related Party (Ingredients & Nine Categories)', 'Companies Act, 2013', '2026-27', null, '1. Purpose: Identifies entities and persons subject to scrutiny, audit committee approval, and Board/shareholder consent for transactions under Section 188.
2. Nine Categories:
   - Directors, KMP, and their relatives.
   - Partnership firms where director/manager/relative is a partner.
   - Private companies where director/manager/relative is member or director.
   - Public companies where director/manager is a director AND holds along with relatives > 2% of paid-up capital.
   - Holding, subsidiary, associate, and fellow subsidiaries.
3. Professional Capacity Carve-Out: Advice given by professionals (e.g. CAs, CSs, advocates) does NOT trigger related party status.', null, 'ICAI Exam Trap: 1. In a Public Company, mere directorship of a director does NOT make it a related party; the director/manager MUST also hold > 2% of paid-up share capital with relatives! 2. Advice given by an advocate or chartered accountant in a professional capacity is NOT a related party transaction.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'RELATED PARTY: D-K-F-P-P-B-P-G (Director, KMP, Firm, Pvt Co, Public Co >2%, Body Corporate accustomed, Person advice, Group Cos)!', 12, 'Section 2(76) of the Companies Act, 2013:
''related party'', with reference to a company, means—
(i) a director or his relative;
(ii) a key managerial personnel or his relative;
(iii) a firm, in which a director, manager or his relative is a partner;
(iv) a private company in which a director or manager or his relative is a member or director;
(v) a public company in which a director or manager is a director and holds along with his relatives, more than two per cent. of its paid-up share capital;
(vi) anybody corporate whose Board of Directors, managing director or manager is accustomed to act in accordance with the advice, directions or instructions of a director or manager;
(vii) any person on whose advice, directions or instructions a director or manager is accustomed to act:
Provided that nothing in sub-clauses (vi) and (vii) shall apply to the advice, directions or instructions given in a professional capacity;
(viii) any body corporate which is—
(A) a holding, subsidiary or an associate company of such company; or
(B) a subsidiary of a holding company to which it is also a subsidiary (fellow subsidiary); or
(C) an investing company or the venturer of the company;
(ix) such other person as may be prescribed.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (148, 1, 'Sec 2(87)', 'Definition of Subsidiary Company & Two-Layer Restriction', 'Companies Act, 2013', '2026-27', null, '1. Twin Tests for Subsidiary Status:
   (a) Control of Board Composition: Power to appoint or remove majority of directors; OR
   (b) Total Voting Power: Exercises or controls MORE THAN ONE-HALF (> 50%) of total voting power.
2. Direct or Indirect Control: Voting power can be held either directly OR together with one or more of its subsidiary companies.
3. Deemed / Chain Subsidiary: If H controls S1, and S1 controls S2, S2 is automatically a subsidiary of H.
4. Restriction on Layers: Holding companies cannot have more than TWO LAYERS of subsidiaries under Companies (Restriction on number of layers) Rules, 2017 (exemptions: banking, insurance, govt cos).', null, 'ICAI Exam Trap: 1. Testing paid-up capital instead of Total Voting Power. 2. Forgetting that S1 and S2 holding together in S3 counts toward H! 3. Exactly 50% is NOT a subsidiary; it must be MORE than one-half (> 50%).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'SUBSIDIARY = Control Majority of Board OR >50% Total Voting Power (Direct or via subsidiaries); Max 2 Layers permitted!', 14, 'Section 2(87) of the Companies Act, 2013:
''subsidiary company'' or ''subsidiary'', in relation to any other company (that is to say the holding company), means a company in which the holding company—
(i) controls the composition of the Board of Directors; or
(ii) exercises or controls more than one-half of the total voting power either at its own or together with one or more of its subsidiary companies:
Provided that such class or classes of holding companies as may be prescribed shall not have layers of subsidiaries beyond such numbers as may be prescribed.

Explanation.—For the purposes of this clause:—
(a) a company shall be deemed to be a subsidiary company of the holding company even if the control referred to in sub-clause (i) or sub-clause (ii) is of another subsidiary company of the holding company;
(b) the composition of a company''s Board of Directors shall be deemed to be controlled by another company if that other company by exercise of some power exercisable by it at its discretion can appoint or remove all or a majority of the directors.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (149, 1, 'Sec 2(91)', 'Definition of Turnover', 'Companies Act, 2013', '2026-27', null, '1. Scope: Aggregate value realised from sale/supply/distribution of goods and services rendered during a financial year.
2. Critical Threshold Benchmark across Companies Act, 2013:
   - Small Company under Sec 2(85): Turnover <= ₹100 Crore.
   - CSR applicability under Sec 135: Turnover >= ₹1,000 Crore.
   - Audit Committee requirement under Sec 177: Public company turnover >= ₹100 Crore.
   - Internal Audit under Sec 138: Unlisted public company turnover >= ₹200 Crore.
3. Realization Principle: Relates to operating business activity; other non-operating income (like sale of investments) is excluded.', null, 'ICAI Exam Trap: Confusing ''Turnover'' with ''Total Revenue'' (which includes other non-operating income like profit on sale of investments). Section 2(91) strictly refers to realization from sale/supply of goods or services!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'TURNOVER = Realisation from sale of goods + supply of services during FY (Determines Small Co, CSR, Audit Committee limits)!', 15, 'Section 2(91) of the Companies Act, 2013:
''turnover'' means the aggregate value of the realisation of amount made from the sale, supply or distribution of goods or on account of services rendered, or both, by a company during a financial year.', false, null, '2026-11-21 11:33:00', '2026-11-21 11:33:00'),
  (150, 30, 'Sec 3(2)', 'Definition of Affidavit', 'The General Clauses Act, 1897', '2026-27', null, '1. Scope: In legal proceedings, an affidavit is a written sworn statement of fact voluntarily made by an affiant under oath or affirmation.
2. Inclusions: Includes solemn affirmation and declarations by individuals who have conscientious religious objections to taking an oath or who are permitted by law to declare.
3. Evidentiary Nature: An affidavit is not evidence per se under Section 3 of Indian Evidence Act, 1872 unless specifically permitted by Code of Civil Procedure (Order XIX) or other enactments.', null, 'ICAI Trap: Assuming affidavits are substantive evidence under the Evidence Act. Affidavits become evidence only when specifically allowed by procedural rules or court orders.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'AFFIDAVIT = Oath + Affirmation + Legal Declaration where swearing is excused!', 1, 'Section 3(2) of the General Clauses Act, 1897:
''Affidavit'' shall include affirmation and declaration in the case of persons by law allowed to affirm or declare instead of swearing.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (151, 30, 'Sec 3(18)', 'Definition of Document', 'The General Clauses Act, 1897', '2026-27', null, '1. Three Inherent Ingredients:
   (a) Matter written, expressed, or described;
   (b) Upon any substance (paper, stone, wood, metal, cloth, or digital media);
   (c) By letters, figures, marks, or more than one of them, intended or usable for recording that matter.
2. Broad Scope: Includes maps, plans, caricatures, inscriptions on tombstones/trees, photographs, and electronic records.', null, 'ICAI Trap: Thinking documents are restricted to paper or formal writings. Inscriptions on stones, metallic plates, wood, caricatures, and maps are 100% documents under Section 3(18)!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'DOCUMENT = Matter + Any Substance + Letters/Figures/Marks intended to record information!', 2, 'Section 3(18) of the General Clauses Act, 1897:
''Document'' shall include any matter written, expressed or described upon any substance by means of letters, figures or marks, or by more than one of those means which is intended to be used, or which may be used, for the purpose of recording that matter.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (152, 30, 'Sec 3(23)', 'Definition of Financial Year', 'The General Clauses Act, 1897', '2026-27', null, '1. Statutory Definition: A period of 12 months commencing on 1st April and ending on 31st March of the following calendar year.
2. Default Application: Applies to all Central Acts and Regulations unless a specific Act defines financial year differently.
3. Comparison: Companies Act 2013 Section 2(41) specifies the period ending on 31st March (and allows up to 15 months for incorporations on/after 1st January).', null, 'ICAI Trap: Confusing Calendar Year (1st January to 31st December per British calendar) with Financial Year (1st April to 31st March per Section 3(23)).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'FINANCIAL YEAR (GCA) = Commences on 1st April!', 3, 'Section 3(23) of the General Clauses Act, 1897:
''Financial year'' shall mean the year commencing on the first day of April.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (153, 30, 'Sec 3(26)', 'Definition of Good Faith (The Negligence Distinction)', 'The General Clauses Act, 1897', '2026-27', null, '1. Sole Criterion - Honesty: Focuses strictly on subjective honesty in fact (''pure heart and an empty head'' doctrine).
2. Negligence is Excused: Even if an act is done carelessly or with gross negligence, it is still in ''good faith'' under GCA if it was done honestly without deceit.
3. Critical ICAI Comparison Trap:
   - GCA 1897 (Sec 3(26)): Honesty in fact, whether done negligently or not.
   - IPC 1860 (Sec 52) / Limitation Act 1963: Requires ''due care and attention''. An act done negligently is NOT in good faith under IPC, but IS in good faith under GCA!', null, 'ICAI Exam Favorite Trap: ICAI asks whether a person who bought stolen goods honestly without checking the seller''s title acted in ''good faith''. Under GCA Sec 3(26), YES (done honestly, negligence doesn''t invalidate good faith). Under IPC Sec 52, NO (due care and attention was missing).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'GOOD FAITH (GCA) = Honesty ONLY! Even if negligent, it is Good Faith! (IPC requires due care)!', 4, 'Section 3(26) of the General Clauses Act, 1897:
A thing shall be deemed to be done in ''good faith'' where it is in fact done honestly, whether it is done negligently or not.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (154, 30, 'Sec 3(36)', 'Definition of Immovable Property', 'The General Clauses Act, 1897', '2026-27', null, '1. Four Category Inclusions:
   (a) Land (surface, subsoil, minerals, buildings);
   (b) Benefits to arise out of land (profits a prendre, right to catch fish, right to collect rent/tolls, ferry rights);
   (c) Things attached to the earth (trees, shrubs, walls, buildings);
   (d) Things permanently fastened to anything attached to the earth (machinery embedded in foundation for permanent beneficial enjoyment).
2. Standing Timber vs Trees: Standing timber (grown to be severed for wood), growing crops, and grass are movable property, but fruit-bearing trees embedded in earth are immovable property.', null, 'ICAI Trap: 1. Right to collect market dues, ferry tolls, or fishery rights are IMMOVABLE property (benefits arising out of land). 2. Growing crops and standing timber to be cut down are MOVABLE property.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'IMMOVABLE = Land + Benefits from land (rent/fishery) + Attached to earth + Permanently fastened!', 5, 'Section 3(36) of the General Clauses Act, 1897:
''Immovable property'' shall include land, benefits to arise out of land, and things attached to the earth, or permanently fastened to anything attached to the earth.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (155, 30, 'Sec 3(42)', 'Definition of Person', 'The General Clauses Act, 1897', '2026-27', null, '1. Inclusions: Extends beyond natural individuals to include corporate and unincorporated bodies:
   - Companies (incorporated entities);
   - Associations and Clubs;
   - Bodies of individuals (unincorporated syndicates, trusts, partnership firms).
2. Firm as a Person: A partnership firm is not a separate legal entity, but under GCA it is a ''person'' for the purposes of statutory rights and duties.', null, 'ICAI Trap: Believing an unregistered firm or association is not a ''Person''. Under Sec 3(42), an association or body of individuals is a person ''WHETHER INCORPORATED OR NOT''!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PERSON = Natural Individuals + Companies + Associations + Unincorporated Bodies!', 6, 'Section 3(42) of the General Clauses Act, 1897:
''Person'' shall include any company or association or body of individuals, whether incorporated or not.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (156, 30, 'Sec 5', 'Coming into Operation of Enactments & Midnight Rule', 'The General Clauses Act, 1897', '2026-27', null, '1. Default Commencement Date: If no specific date is mentioned in the statute, the Act comes into operation on the date it receives the assent of the President of India.
2. The Midnight Rule (Sec 5(3)): An Act comes into operation immediately on the expiration of the day preceding its commencement (i.e. at 12:00 midnight at the start of that day).
3. Judicial Impact: An enactment is presumed to be in force for the whole day of its commencement. Any act done on that day after 12:00 AM is governed by the new Act.', null, 'ICAI Trap: If an Act receives President''s assent on 15th March, students assume it takes effect from the working hours. It is effective from 12:00 midnight (the very beginning) of 15th March!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 5: Assent of President = Effective Date; Starts at 12:00 Midnight of preceding day!', 7, 'Section 5 of the General Clauses Act, 1897:
(1) Where any Central Act is not expressed to come into operation on a particular day, then it shall come into operation on the day on which it receives the assent,—
(a) in the case of a Central Act made before the commencement of the Constitution, of the Governor-General, and
(b) in the case of an Act of Parliament, of the President.
(3) Unless the contrary is expressed, a Central Act or Regulation shall come into operation immediately on the expiration of the day preceding its commencement.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (157, 30, 'Sec 6', 'Effect of Repeal (Five Statutory Protections)', 'The General Clauses Act, 1897', '2026-27', null, '1. Core Doctrine: Repeal of an Act obliterates it from the statute book, but Section 6 saves vested rights and liabilities unless a contrary intention appears.
2. Five Pillars of Protection (Unless contrary intention appears):
   (a) Does not revive dead laws/customs;
   (b) Does not affect previous operation or past transactions;
   (c) Does not destroy acquired/accrued rights or incurred liabilities;
   (d) Does not wipe out past offences, penalties, or forfeitures;
   (e) Does not affect pending investigations or legal proceedings (proceedings continue as if the repealing Act had not been passed!).', null, 'ICAI Exam Favorite: An assessee commits tax fraud under an Act that is subsequently repealed. Assessee claims criminal case must stop because Act is dead. INCORRECT! Under Sec 6(d) & (e), investigation, prosecution, and punishment continue as if repealing Act had not been passed!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'EFFECT OF REPEAL (R-O-R-P-I): No Revival, Operation past valid, Rights accrued safe, Penalties remain, Investigations continue!', 8, 'Section 6 of the General Clauses Act, 1897:
Where this Act, or any Central Act or Regulation made after the commencement of this Act, repeals any enactment hitherto made or hereafter to be made, then, unless a different intention appears, the repeal shall not—
(a) revive anything not in force or existing at the time at which the repeal takes effect; or
(b) affect the previous operation of any enactment so repealed or anything duly done or suffered thereunder; or
(c) affect any right, privilege, obligation or liability acquired, accrued or incurred under any enactment so repealed; or
(d) affect any penalty, forfeiture or punishment incurred in respect of any offence committed against any enactment so repealed; or
(e) affect any investigation, legal proceeding or remedy in respect of any such right, privilege, obligation, liability, penalty, forfeiture or punishment as aforesaid;
and any such investigation, legal proceeding or remedy may be instituted, continued or enforced, and any such penalty, forfeiture or punishment may be imposed as if the repealing Act or Regulation had not been passed.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (158, 30, 'Sec 6A', 'Repeal of Act Making Textual Amendment in Enactment', 'The General Clauses Act, 1897', '2026-27', null, '1. Rationale: When an Amending Act inserts, omits, or substitutes words into a Principal Act, the amendment becomes part of the Principal Act.
2. Survival of Amendments: If Parliament subsequently repeals the Amending Act (e.g. through a Periodic Repealing and Amending Act), the textual changes in the Principal Act DO NOT DIE; they continue in full force.', null, 'ICAI Trap: Thinking that when the Companies (Amendment) Act 2020 is repealed, all its amendments disappear. Under Sec 6A, the textual changes already grafted into the Companies Act 2013 survive!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 6A: Once text is inserted into Principal Act, repealing the amending Act leaves the inserted text ALIVE!', 9, 'Section 6A of the General Clauses Act, 1897:
Where any Central Act or Regulation made after the commencement of this Act repeals any enactment by which the text of any Central Act or Regulation was amended by the express omission, insertion or substitution of any matter, then, unless a different intention appears, the repeal shall not affect the continuance of any such amendment made by the enactment so repealed and in operation at the time of such repeal.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (159, 30, 'Sec 9', 'Commencement and Termination of Time (''From'' and ''To'')', 'The General Clauses Act, 1897', '2026-27', null, '1. Word ''From'' $ightarrow$ EXCLUDES the First Day:
   - If a notice states ''within 30 days from 10th May'', 10th May is excluded; Day 1 is 11th May.
2. Word ''To'' $ightarrow$ INCLUDES the Last Day:
   - If an exemption runs ''from 1st April to 30th September'', 30th September is included.
3. Standard Drafting Rule: Solves statutory disputes regarding calculation of time limits and limitation periods.', null, 'ICAI Trap: If an order is passed on 1st June and appeal must be filed ''within 30 days from the date of order'', 1st June is EXCLUDED. The 30 days start counting from 2nd June!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'TIME COMPUTATION: ''FROM'' kicks out the first day; ''TO'' hugs and keeps the last day!', 10, 'Section 9 of the General Clauses Act, 1897:
(1) In any Central Act or Regulation made after the commencement of this Act, it shall be sufficient, for the purpose of excluding the first in a series of days or any other period of time, to use the word ''from'', and, for the purpose of including the last in a series of days or any other period of time, to use the word ''to''.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (160, 30, 'Sec 10', 'Computation of Time (Office Closed on Last Day)', 'The General Clauses Act, 1897', '2026-27', null, '1. General Maxim: Lex non cogit ad impossibilia (the law does not compel a man to do that which he cannot possibly perform).
2. Rule: If the last day of a limitation period falls on a Sunday, public holiday, or day when the court/registry is closed, the act done on the NEXT IMMEDIATELY FOLLOWING OPEN DAY is valid in law.
3. Entire Day Closed: Applies even if the office was closed for only part of the day during normal business hours.', null, 'ICAI Trap: The 30th day to file a charge under Companies Act falls on a national holiday (26th Jan). Filing done on 27th Jan is valid and within time under Section 10!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 10: Office shut on deadline day? Submit next opening day and you are 100% on time!', 11, 'Section 10 of the General Clauses Act, 1897:
(1) Where, by any Central Act or Regulation made after the commencement of this Act, any act or proceeding is directed or allowed to be done or taken in any Court or office on a certain day or within a prescribed period, then, if the Court or office is closed on that day or the last day of the prescribed period, the act or proceeding shall be considered as done or taken in due time if it is done or taken on the next day afterwards on which the Court or office is open:
Provided that nothing in this section shall apply to any act or proceeding to which the Indian Limitation Act, 1877 applies.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (161, 30, 'Sec 13', 'Gender and Number Interpretation', 'The General Clauses Act, 1897', '2026-27', null, '1. Masculine includes Feminine: References to ''he'', ''him'', or ''man'' automatically include women unless the context specifically restricts it.
2. Singular includes Plural (and Vice Versa): ''Person'' includes ''persons''; ''member'' includes ''members''.
3. Overriding Caveat: Applies UNLESS there is anything repugnant in the subject or context (e.g. rape laws under IPC or women director mandates).', null, 'ICAI Trap: Claiming a penal section saying ''any person who fails to pay shall be liable to fine... he shall'' does not apply to a female director. Under Sec 13(1), ''he'' includes females!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 13: ''He'' includes ''She''; ''One'' includes ''Many''; ''Many'' includes ''One''!', 12, 'Section 13 of the General Clauses Act, 1897:
In all Central Acts and Regulations, unless there is anything repugnant in the subject or context—
(1) words importing the masculine gender shall be taken to include females; and
(2) words in the singular shall include the plural, and words in the plural shall include the singular.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (162, 30, 'Sec 26', 'Offences Punishable Under Two or More Enactments (Double Jeopardy)', 'The General Clauses Act, 1897', '2026-27', null, '1. Statutory Codification of Double Jeopardy: Aligned with Article 20(2) of the Constitution of India and Section 300 of CrPC.
2. Prosecution Option: Prosecution may be initiated under either Act (e.g. Indian Penal Code and Companies Act / Prevention of Corruption Act).
3. Punishment Ban: The offender CANNOT be punished twice for the exact same criminal act/omission.
4. Distinct Ingredients Exception: If the two offences have different essential ingredients (e.g., criminal breach of trust under IPC vs dishonour of cheque under NI Act Sec 138), separate punishments do not violate Sec 26.', null, 'ICAI Trap: An accused is convicted under Section 409 IPC (Criminal breach of trust) and prosecuted under Companies Act for misapplication of funds. If the offences are identical in ingredients, he cannot be punished twice!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DOUBLE JEOPARDY (SEC 26): Prosecute under Act A or Act B, but PUNISH ONLY ONCE!', 13, 'Section 26 of the General Clauses Act, 1897:
Where an act or omission constitutes an offence under two or more enactments, then the offender shall be liable to be prosecuted and punished under either or any of those enactments, but shall not be liable to be punished twice for the same offence.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (163, 30, 'Sec 27', 'Meaning of Service by Post & Rebuttable Presumption', 'The General Clauses Act, 1897', '2026-27', null, '1. Three Mandatory Pre-requisites for Valid Service:
   (a) Properly addressing the letter;
   (b) Pre-paying the postage charges;
   (c) Posting by registered post.
2. Legal Effect - Statutory Fiction: Once all 3 pre-requisites are satisfied, service is DEEMED to have been effected in the ordinary course of post.
3. Rebuttable Presumption: It is a rebuttable presumption. The burden of proof shifts to the addressee to prove that the letter was never delivered or that postal endorsement was fraudulent.', null, 'ICAI Exam Favorite: Notice sent under Sec 27 is returned with endorsement ''Refused by Addressee''. Addressee claims notice was never served. WRONG! Deliberate refusal of a registered post letter is deemed to be valid service in law!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SERVICE BY POST (A-P-R): Correct Address + Pre-pay + Registered Post = Deemed Served!', 14, 'Section 27 of the General Clauses Act, 1897:
Where any Central Act or Regulation made after the commencement of this Act authorizes or requires any document to be served by post, whether the expression ''serve'' or either of the expressions ''give'' or ''send'' or any other expression is used, then, unless a different intention appears, the service shall be deemed to be effected by properly addressing, pre-paying and posting by registered post, a letter containing the document, and, unless the contrary is proved, to have been effected at the time at which the letter would be delivered in the ordinary course of post.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (164, 31, 'Rule 1', 'Primary Rule: Literal / Grammatical Construction', 'Interpretation of Statutes', '2026-27', null, '1. Fundamental Rule: Words of a statute are given their natural, plain, ordinary, and grammatical meaning.
2. Principle of Non-Interference: Judges are not allowed to guess the legislative intent when the statutory words are clear.
3. Hardship Irrelevant: Hardship, inconvenience, or anomaly cannot be a ground for departing from the literal language of an unambiguous statute.
4. Exact Maxim: ''Litera scripta manet'' & ''Absoluta sententia expositore non indiget''.', null, 'ICAI Trap: Arguing that literal interpretation causes hardship to a taxpayer and should be rewritten by court. Courts cannot supply a casus omissus under the guise of interpretation if statutory words are clear!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'LITERAL RULE = Plain, Ordinary, Natural meaning! No guessing if words are clear!', 1, 'Cardinal Principle of Statutory Construction:
''Absoluta sententia expositore non indiget'' (when the language of an enactment is clear, it needs no interpretation).

The words of a statute are first understood in their natural, ordinary, popular and grammatical meaning. If the words of the statute are plain and unambiguous, courts must give effect to that meaning regardless of consequences.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (165, 31, 'Rule 2', 'The Golden Rule (Modifying Grammatical Meaning to Avoid Absurdity)', 'Interpretation of Statutes', '2026-27', null, '1. Purpose: A modification of the Literal Rule used when literal interpretation leads to a manifest absurdity, injustice, or repugnance.
2. Landmark Authority: Formulated by Lord Wensleydale in Grey v. Pearson.
3. Scope of Modification: The court may modify the grammatical meaning only to the extent necessary to avoid absurdity, but no farther.
4. Classic Example: A law prohibiting ''carrying weapons on the street'' would absurdly punish an unarmed policeman escorting a prisoner with a seized rifle; Golden rule modifies literal meaning to avoid absurdity.', null, 'ICAI Trap: Confusing Golden Rule with Mischief Rule. The Golden Rule merely modifies grammatical words to avoid absurdity; the Mischief Rule looks at pre-existing common law defects and legislative remedies.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'GOLDEN RULE = Literal meaning modified ONLY when literal leads to ridiculous absurdity!', 2, 'The Golden Rule of Interpretation (Lord Wensleydale in Grey v. Pearson - 1857):
''The grammatical and ordinary sense of the words is to be adhered to, unless that would lead to some absurdity, or some repugnance or inconsistency with the rest of the instrument, in which case the grammatical and ordinary sense of the words may be modified, so as to avoid that absurdity and inconsistency, but no farther.''', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (166, 31, 'Rule 3', 'The Mischief Rule / Rule in Heydon''s Case (Purposive Construction)', 'Interpretation of Statutes', '2026-27', null, '1. Purposive Interpretation: Enables courts to look behind the statute to identify the problem Parliament sought to eliminate.
2. Four Cardinal Inquiries:
   (a) Law existing prior to enactment;
   (b) The mischief/defect not provided for;
   (c) The remedy enacted by legislature;
   (d) The true reason for that remedy.
3. Judicial Mandate: Judges must construct the statute to SUPPRESS the mischief and ADVANCE the remedy.', null, 'ICAI Trap: Forgetting to list all 4 questions from Heydon''s case. ICAI marking schemes award marks specifically for each of the 4 individual questions!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'MISCHIEF RULE (Heydon): 4 Questions -> Old Law? Mischief? Remedy? True Reason? -> Suppress Mischief, Advance Remedy!', 3, 'The Rule in Heydon''s Case (1584):
For the sure and true interpretation of all statutes in general, four things are to be discerned and considered:
1st. What was the common law before the making of the Act?
2nd. What was the mischief and defect for which the common law did not provide?
3rd. What remedy the Parliament hath resolved and appointed to cure the disease of the commonwealth?
4th. The true reason of the remedy;
And then the office of all the Judges is always to make such construction as shall suppress the mischief, and advance the remedy.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (167, 31, 'Rule 4', 'Rule of Harmonious Construction', 'Interpretation of Statutes', '2026-27', null, '1. Fundamental Premise: Legislature does not intend to contradict itself or enact redundant provisions.
2. Core Technique: Where two sections appear mutually contradictory, courts must harmonize them so both can survive together.
3. General vs Special Provision: If conflict cannot be reconciled, the SPECIAL provision prevails over the GENERAL provision (Generalia specialibus non derogant).', null, 'ICAI Trap: Declaring one section unconstitutional or void when two sections conflict. The first duty of the court is always to HARMONIZE and give life to both provisions!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'HARMONIOUS CONSTRUCTION: Reconcile conflict so BOTH sections survive; nothing is declared dead!', 4, 'Principle of Harmonious Construction:
''A statute must be read as a whole and one provision of the Act should be construed with reference to other provisions in the same Act so as to make a consistent enactment of the whole statute.''

When there is an apparent conflict between two statutory provisions, they should, if possible, be so interpreted that effect is given to both, and no provision is rendered redundant, nugatory, or dead letter.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (168, 31, 'Rule 8', 'Rule of Noscitur A Sociis (Associated Words)', 'Interpretation of Statutes', '2026-27', null, '1. Conceptual Meaning: ''It is known by its associates''. Words take their color and scope from the company they keep.
2. Application: Used when a word in a statute has multiple meanings; its intended meaning is derived from the adjacent surrounding words.
3. Distinction from Ejusdem Generis: Noscitur a Sociis is a broad rule of association between coupling words; Ejusdem Generis is a specific subset requiring a preceding class/genus followed by general words.', null, 'ICAI Trap: Confusing Noscitur a Sociis with Ejusdem Generis. Noscitur a Sociis applies to any associated words; Ejusdem Generis strictly requires specific words followed by a general term.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'NOSCITUR A SOCIIS = Word is judged by the company it keeps!', 5, 'Maxim: ''Noscitur a Sociis''
The meaning of a doubtful word may be ascertained by reference to the meaning of words associated with it.

When two or more words which are susceptible of analogous meaning are coupled together, they take colour from each other.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (169, 31, 'Rule 9', 'Rule of Ejusdem Generis (Of the Same Kind/Genus)', 'Interpretation of Statutes', '2026-27', null, '1. Five Mandatory Conditions for Application:
   (a) Statute contains an enumeration of specific words;
   (b) The subjects of enumeration constitute a distinct class, category or genus;
   (c) The genus is not exhausted by the enumeration;
   (d) The specific words are followed by general words (e.g., ''and other things'', ''or any other'');
   (e) There is no contrary legislative intention.
2. Classic Example: A statute mentioning ''arms, ammunition, gunpowder or other goods'' - the general words ''other goods'' are restricted to other military or explosive goods, not clothes or food!', null, 'ICAI Exam Favorite: If specific words do not form a single distinct genus (e.g. ''cows, tables, and other items''), Ejusdem Generis CANNOT apply. General words then receive their wide natural meaning!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'RULE', 'EJUSDEM GENERIS: Specific words (Cats, Dogs, Horses) + General words (and other animals) -> Means DOMESTIC animals only!', 6, 'Maxim: ''Ejusdem Generis'' (Of the same kind or nature)
Where particular words belonging to a distinct class, category or genus are followed by general words, the general words are to be construed as limited to things of the same kind or genus as those specified.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (170, 31, 'Aid 4', 'Internal Aid: Definitional Clauses (''Means'' vs ''Includes'')', 'Interpretation of Statutes', '2026-27', null, '1. ''Means'': Confines the term strictly to what is stated. No other meaning can be imported (e.g., Sec 2(20) ''Company means...'').
2. ''Includes'': Enlarges the ordinary meaning to cover additional items that might not otherwise fit (e.g., Sec 2(11) ''Body Corporate includes...'').
3. ''Means and Includes'': Used by parliamentary draftsmen to make an exhaustive list while removing all ambiguity about specific borderline items.', null, 'ICAI Trap: Treating a definition with ''includes'' as exhaustive. When ''includes'' is used, natural items outside the statutory list can also qualify if they satisfy the basic concept!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AID', 'MEANS = Hard Boundary (Exhaustive); INCLUDES = Open Door (Expansive)!', 7, 'Interpretation of Definitional / Interpretation Clauses in Statutes:
1. ''Means'' $ightarrow$ Exhaustive, restrictive and exclusive definition.
2. ''Includes'' $ightarrow$ Expansive, illustrative and non-exhaustive definition.
3. ''Means and Includes'' $ightarrow$ Exhaustive definition covering both the direct meaning and specific enumerated extensions.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (171, 31, 'Aid 5', 'Internal Aid: Provisos, Explanations and Non-Obstante Clauses', 'Interpretation of Statutes', '2026-27', null, '1. Proviso Limits: A proviso cannot be construed as enlarging the scope of the main enactment unless clearly intended.
2. Explanation: Added to clear up any vagueness in the main provision. Should not be read as adding a new cause of action.
3. Non-Obstante Clause: Super-clause that trumps any contrary law mentioned in it (''Notwithstanding anything contained in...'').', null, 'ICAI Trap: Treating a proviso as completely independent of the main section. A proviso must always be construed in relation to the principal matter to which it is appended!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AID', 'PROVISO = Carves Exception; EXPLANATION = Clears Doubts; NON-OBSTANTE = Overrides All!', 8, 'Function of Provisos, Explanations, and Non-Obstante Clauses:
1. Proviso (''Provided that...''): Qualifies, restricts, or carves out an exception from the general enactments preceding it.
2. Explanation: Clarifies ambiguity, explains meaning, or removes doubt without expanding the substantive scope.
3. Non-Obstante Clause (''Notwithstanding anything contained...''): Gives overriding effect to the provision over conflicting enactments.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (172, 32, 'Sec 2(e)', 'Definition of Capital Account Transaction', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Definitional Test (Two-Way Balance Sheet Alteration):
   (a) For Person Resident in India (PRII): Alters assets or liabilities (including contingent liabilities) OUTSIDE India;
   (b) For Person Resident Outside India (PROI): Alters assets or liabilities IN India.
2. Regulatory Regime: Permissible ONLY to the extent permitted by RBI / Central Government regulations under Section 6 (unlike current account transactions, which are free unless restricted).', null, 'ICAI Exam Favorite: Buying real estate in London by an Indian resident alters assets outside India $ightarrow$ 100% CAPITAL ACCOUNT transaction under Sec 2(e). Exporting goods on credit is a CURRENT account transaction, not capital!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CAPITAL ACCOUNT = Changes Balance Sheet assets/liabilities of PRII abroad OR of PROI in India!', 1, 'Section 2(e) of the Foreign Exchange Management Act, 1999:
''capital account transaction'' means a transaction which alters the assets or liabilities, including contingent liabilities, outside India of persons resident in India or assets or liabilities in India of persons resident outside India, and includes transactions referred to in sub-section (3) of section 6.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (173, 32, 'Sec 2(j)', 'Definition of Current Account Transaction', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Negative + Inclusive Definition: Any transaction that is NOT a capital account transaction.
2. Four Enumerated Categories:
   (a) Foreign trade, short-term banking credit in ordinary course;
   (b) Interest on loans and investment income (dividends);
   (c) Living expenses remittances for family abroad;
   (d) Foreign travel, medical treatment, and overseas education.
3. Freedom of Current Account (Sec 5): Any person may sell or draw foreign exchange for current account transactions unless restricted under Current Account Rules.', null, 'ICAI Trap: Confusing payment of loan principal with interest. Interest on overseas loan is a CURRENT account transaction under Sec 2(j)(ii); repayment of loan principal is a CAPITAL account transaction!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CURRENT ACCOUNT (T-I-L-E): Trade & services, Interest/dividends, Living expenses for family, Education/medical/travel!', 2, 'Section 2(j) of the Foreign Exchange Management Act, 1999:
''current account transaction'' means a transaction other than a capital account transaction and without prejudice to the generality of the foregoing such transaction includes:—
(i) payments due in connection with foreign trade, other current business, services, and short-term banking and credit facilities in the ordinary course of business,
(ii) payments due as interest on loans and as net income from investments,
(iii) payments by way of remittances for living expenses of parents, spouse and children residing abroad, and
(iv) expenses in connection with foreign travel, education and medical care of parents, spouse and children.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (174, 32, 'Sec 2(v)', 'Definition of Person Resident in India (PRII) - The 182 Days Rule', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Quantitative Gateway: Must reside in India for MORE THAN 182 DAYS (> 182 days) in the PRECEDING financial year.
2. Three Departure Disqualifications (Becomes PROI immediately on leaving):
   - Employment outside India;
   - Carrying on business/vocation outside India;
   - Uncertain period intention outside India.
3. Inward Coming Exception (Becomes PRII immediately on arrival):
   - Coming for employment in India;
   - Coming for business/vocation in India;
   - Coming with intention to stay for an uncertain period in India.
4. Corporate Entities: Any body corporate incorporated in India is AUTOMATICALLY a PRII.', null, 'ICAI Exam Favorite Trap: Mr. A lived in India for 365 days in FY 2024-25. On 10th May 2025, he leaves India for employment in Dubai. Assessee claims he is PRII for FY 2025-26 because of >182 days in preceding year. WRONG! Under Sec 2(v)(i)(A)(a), the moment he leaves for employment abroad, he ceases to be PRII and becomes PROI from the date of departure!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PRII = >182 Days in Preceding FY! BUT leaving for job/business/uncertain stay abroad makes you PROI immediately!', 3, 'Section 2(v) of the Foreign Exchange Management Act, 1999:
''person resident in India'' means—
(i) a person residing in India for more than one hundred and eighty-two days during the course of the preceding financial year but does not include—
(A) a person who has gone out of India or who stays outside India, in either case—
   (a) for or on taking up employment outside India, or
   (b) for carrying on outside India a business or vocation outside India, or
   (c) for any other purpose, in such circumstances as would indicate his intention to stay outside India for an uncertain period;
(B) a person who has come to or stays in India, in either case, otherwise than—
   (a) for or on taking up employment in India, or
   (b) for carrying on in India a business or vocation in India, or
   (c) for any other purpose, in such circumstances as would indicate his intention to stay in India for an uncertain period;
(ii) any person or body corporate incorporated or registered in India,
(iii) an office, branch or agency in India owned or controlled by a person resident outside India,
(iv) an office, branch or agency outside India owned or controlled by a person resident in India.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (175, 32, 'Sec 5', 'Current Account Transactions & The 3 Schedules', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. General Freedom: Drawal of foreign exchange for current account transactions is permitted unless specifically restricted.
2. Three Schedules under 2000 Rules:
   - Schedule I: Absolute Prohibitions (lottery, racing, sweepstakes, commission on Rupee State Credit Route).
   - Schedule II: Central Government Prior Approval (cultural tour, advertisement in foreign print media by state government or PSU, prize money/sponsorship exceeding USD 100,000).
   - Schedule III: RBI Prior Approval for remittances exceeding LRS USD 250,000 per financial year (private visits, gift/donation, employment abroad, emigration, maintenance of relatives, studies abroad).', null, 'ICAI Trap: 1. Remittance for overseas medical treatment or education can EXCEED USD 250,000 without RBI approval IF supported by an estimate from the doctor/university! 2. Remitting lottery winnings is 100% prohibited under Schedule I.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'CURRENT ACCOUNT RULES: Sched I = Banned (Lottery); Sched II = Govt Nod; Sched III = LRS USD 250,000 (RBI Nod if exceeded)!', 4, 'Section 5 of the Foreign Exchange Management Act, 1999 read with Current Account Transactions Rules, 2000:
Any person may sell or draw foreign exchange to or from an authorised person if such sale or drawal is a current account transaction:
Provided that the Central Government may, in public interest and in consultation with the Reserve Bank, impose reasonable restrictions.

Rule 3 & Schedule I: Fully PROHIBITED Transactions (Lottery winnings, racing/riding, sweepstakes, banned magazines, football pools).
Rule 4 & Schedule II: Prior APPROVAL OF CENTRAL GOVERNMENT Required (Cultural tours, foreign media ads by State Govt/PSUs, freight vessel).
Rule 5 & Schedule III: Prior APPROVAL OF RBI Required (Transactions exceeding Liberalised Remittance Scheme (LRS) limit of USD 250,000 per financial year).', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (176, 32, 'Sec 6', 'Capital Account Transactions & Permissible Regulations', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Regulatory Division (Amended):
   - Debt Instruments: Regulated by the Reserve Bank of India (RBI).
   - Non-Debt Instruments (Equity, Real Estate): Regulated by the Central Government.
2. Retaining Foreign Assets (Sec 6(4)): An Indian resident who acquired foreign property/currency while living abroad as a PROI (or inherited it) can freely retain, hold, own, transfer, or reinvest it outside India!
3. Retaining Indian Assets (Sec 6(5)): A non-resident who acquired Indian property while living in India can continue to hold it.', null, 'ICAI Trap: An NRI returns to India permanently with savings of \$100,000 in a US bank. ICAI asks if he must compulsorily bring the money to India. NO! Under Section 6(4), he can hold and reinvest it abroad because it was acquired when he was resident outside India!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'CAPITAL REGULATION: Debt = RBI; Non-Debt = Central Govt; Foreign assets acquired when NRI can be kept forever under 6(4)!', 5, 'Section 6 of the Foreign Exchange Management Act, 1999:
(1) Subject to the provisions of sub-section (2), any person may sell or draw foreign exchange to or from an authorised person for a capital account transaction.
(2) The Reserve Bank may, in consultation with the Central Government, specify any class or classes of capital account transactions involving debt instruments which are permissible.
(2A) The Central Government may, in consultation with the Reserve Bank, prescribe any class or classes of capital account transactions, not involving debt instruments, which are permissible.
(4) A person resident in India may hold, own, transfer or invest in foreign currency, foreign security or any immovable property situated outside India if such currency, security or property was acquired, held or owned by such person when he was resident outside India or inherited from a person who was resident outside India.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (177, 32, 'Sec 7 & 8', 'Export of Goods & Mandatory Realisation and Repatriation (9 Months Rule)', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Full Value Declaration: Exporter must declare full commercial value in EDPMS / export declaration form.
2. Standard Realisation Deadline: 9 MONTHS from the date of export.
3. Warehouse Exports: If goods are exported to a warehouse established outside India with RBI approval, period is 15 MONTHS.
4. Duty of Realisation: PRII holding foreign receivables must take all reasonable steps to realise and bring foreign exchange into India without delay.', null, 'ICAI Trap: Thinking the realization period is 6 months or 1 year. The statutory deadline under FEMA regulations is exactly 9 MONTHS from the date of export!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'EXPORT REALISATION: Realise & Repatriate within 9 Months! (15 Months for overseas warehouse)!', 6, 'Section 7 & 8 of FEMA, 1999 read with Export of Goods and Services Regulations:
Section 7: Every exporter of goods shall furnish to the Reserve Bank or specified authority a declaration containing true and correct material particulars including the full export value.
Section 8: Where any amount of foreign exchange is due to any person resident in India, such person shall take all reasonable steps to realise and repatriate to India such foreign exchange within such period and in such manner as may be specified by the Reserve Bank.

Prescribed Realisation Period: Full value of export of goods/services must be realised and repatriated to India within 9 months from the date of export (extendable for warehouse exports to 15 months).', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (178, 32, 'Sec 13', 'Penalties for Contravention of FEMA Provisions', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Quantifiable Contravention: Penalty up to THREE TIMES (3x) the sum involved.
2. Non-Quantifiable Contravention: Penalty up to ₹2,00,000 (Two Lakh Rupees).
3. Continuing Contravention: Further penalty up to ₹5,000 per day after the first day during which contravention continues.
4. Additional Confiscation: Adjudicating Authority may confiscate any currency, security or property in respect of which contravention took place.', null, 'ICAI Trap: Thinking FEMA is a criminal statute where you go to jail immediately. FEMA is civil in nature; initial punishment is monetary penalty (3x or 2 Lakhs). Imprisonment under Sec 14 happens ONLY if you fail to pay the penalty within 90 days!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'FEMA PENALTY: 3x the amount (or Rs. 2 Lakh if unquantifiable) + Rs. 5,000 per day continuing fine!', 7, 'Section 13 of the Foreign Exchange Management Act, 1999:
(1) If any person contravenes any provision of this Act, or any rule, regulation, notification, direction or order issued in exercise of the powers under this Act, or contravenes any condition subject to which an authorization is issued by the Reserve Bank, he shall, upon adjudication, be liable to a penalty up to thrice the sum involved in such contravention where such amount is quantifiable, or up to two lakh rupees where the amount is not quantifiable, and where such contravention is a continuing one, further penalty which may extend to five thousand rupees for every day after the first day during which the contravention continues.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (179, 32, 'Sec 14 & 15', 'Enforcement of Orders, Civil Imprisonment & Compounding', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Default Trigger for Arrest: Failure to pay penalty within 90 DAYS of demand notice.
2. Civil Imprisonment Ceilings:
   - Penalty $> ₹1	ext{ Crore}$: Detention up to 3 YEARS.
   - Penalty $\le ₹1	ext{ Crore}$: Detention up to 6 MONTHS.
3. Compounding under Section 15:
   - Done within 180 DAYS of application.
   - Complete settlement: once compounded and payment made, no prosecution or further inquiry can be held for that contravention.', null, 'ICAI Trap: Assuming compounding can be done at any time. A person who committed a contravention cannot apply for compounding for a similar contravention within 3 years from the date of previous compounding!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'FEMA ENFORCEMENT: 90 days to pay -> If unpaid: >1 Cr = up to 3 yrs civil prison, <=1 Cr = 6 months. Compounding done in 180 days!', 8, 'Section 14 & 15 of the Foreign Exchange Management Act, 1999:
Section 14 (Enforcement & Civil Imprisonment): If any person fails to pay full penalty within ninety days from date of notice of demand, he shall be liable to civil imprisonment in civil prison:
- where demand exceeds one crore rupees: detention for up to three years;
- in any other case: detention for up to six months.

Section 15 (Compounding of Contraventions): Any contravention under Section 13 may, on application made by the person, be compounded within one hundred and eighty days by the Reserve Bank / Central Government. Once compounded, no further proceedings shall be continued or initiated against such person.', false, null, '2026-11-21 12:33:31', '2026-11-21 12:33:31'),
  (180, 2, 'Sec 3', 'Formation of Company (Minimum Subscribers for Lawful Purpose)', 'Companies Act, 2013', '2026-27', null, '1. Minimum Subscribers: Public Company = 7 or more; Private Company = 2 or more; One Person Company = 1 person.
2. Lawful Purpose: The objective must be legal and not opposed to public policy.
3. Three Liability Types: Limited by shares, Limited by guarantee (with or without share capital), or Unlimited liability.', null, 'ICAI Trap: Thinking an OPC is a third category of company. An OPC is by definition a ''private company'' formed by one person!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'FORMATION (7-2-1): 7 for Public, 2 for Private, 1 for OPC!', 1, 'Section 3 of the Companies Act, 2013:
(1) A company may be formed for any lawful purpose by—
(a) seven or more persons, where the company to be formed is to be a public company;
(b) two or more persons, where the company to be formed is to be a private company; or
(c) one person, where the company to be formed is to be a One Person Company that is to say, a private company,
by subscribing their names or his name to a memorandum and complying with the requirements of this Act in respect of registration.
(2) A company formed under sub-section (1) may be either—
(a) a company limited by shares; or (b) a company limited by guarantee; or (c) an unlimited company.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (181, 2, 'Sec 4', 'Memorandum of Association (MOA Clauses & Name Reservation)', 'Companies Act, 2013', '2026-27', null, '1. Six Cardinal Clauses of MOA:
   - Name Clause (''Limited'' or ''Private Limited''; Sec 8 exempt);
   - Situation/Registered Office Clause (State only, not full address);
   - Objects Clause (Main objects + matters in furtherance);
   - Liability Clause (Limited by shares or guarantee);
   - Capital Clause (Authorized share capital and face value);
   - Nominee Clause (Mandatory for OPC only).
2. Doctrine of Ultra Vires: Any act beyond the objects clause of MOA is void ab initio and cannot be ratified even by unanimous consent of all shareholders (Ashbury Railway Carriage v. Riche).', null, 'ICAI Trap: 1. In the Situation Clause, only the STATE where registered office is situated is mentioned in MOA, NOT the exact street address! 2. Ultra vires acts can NEVER be ratified by shareholders.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'MOA CLAUSES (N-S-O-L-C-A): Name, Situation, Objects, Liability, Capital, Association! Nominee for OPC!', 2, 'Section 4 of the Companies Act, 2013:
(1) The memorandum of a company shall state—
(a) the name of the company with ''Limited'' in the case of a public limited company, or ''Private Limited'' in the case of a private limited company;
(b) the State in which the registered office of the company is to be situated;
(c) the objects for which the company is proposed to be incorporated and any matter considered necessary in furtherance thereof;
(d) the liability of members of the company, whether limited or unlimited;
(e) in the case of a company having a share capital, the amount of share capital with which the company is to be registered;
(f) in the case of a One Person Company, the name of the person who, in the event of death of the subscriber, shall become the member.
(2) The name shall not be identical with or resemble too nearly that of an existing company or constitute an offence.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (182, 2, 'Sec 5', 'Articles of Association (AOA) & Entrenchment Provisions', 'Companies Act, 2013', '2026-27', null, '1. Role: Internal regulations and bye-laws governing the management of the company.
2. Entrenchment Provisions: Allows articles to specify that certain clauses can be altered ONLY by following procedures more restrictive than a special resolution (e.g. 90% vote or unanimous consent).
3. Adoption Approval Norms:
   - Private Company: Unanimous consent (agreed to by ALL members);
   - Public Company: By Special Resolution (SR).
4. Notice: Mandatory intimation to Registrar in Form INC-32 (at incorporation) or Form MGT-14.', null, 'ICAI Exam Favorite: A private company amends its articles to insert an entrenchment clause by passing a special resolution with 80% majority. VALID? NO! For a private company, Section 5(4) mandates unanimous consent of ALL members!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'ENTRENCHMENT: Make alteration tougher than Special Resolution! Private = 100% Unanimous; Public = Special Resolution!', 3, 'Section 5 of the Companies Act, 2013:
(1) The articles of a company shall contain the regulations for management of the company.
(3) The articles may contain provisions for entrenchment to the effect that specified provisions of the articles may only be altered if conditions or procedures as that are more restrictive than those applicable in the case of a special resolution, are met or complied with.
(4) The provisions for entrenchment shall only be made either on formation of a company, or by an amendment in the articles agreed to by all the members of the company in the case of a private company, or by a special resolution in the case of a public company.
(5) Where the articles contain provisions for entrenchment, the company shall give notice to the Registrar.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (183, 2, 'Sec 13', 'Alteration of Memorandum of Association (Special Resolution & Approvals)', 'Companies Act, 2013', '2026-27', null, '1. General Rule: Alteration of MOA requires a SPECIAL RESOLUTION (SR) in all cases.
2. Specific Approvals by Clause:
   - Change of Name: Special Resolution + Central Government (ROC) approval in writing (Form INC-24). No CG approval needed if only adding/deleting ''Private''.
   - Shifting Registered Office within Same State (different ROC jurisdiction): RD approval in Form INC-23 (within 60 days).
   - Shifting Registered Office from ONE STATE TO ANOTHER: Special Resolution + Central Govt (Regional Director) approval + advertise in newspapers + consent of creditors.
   - Alteration of Objects: Special Resolution + Postal Ballot if company raised money from public and has unutilized funds.', null, 'ICAI Trap: 1. Converting Private to Public: Deleting the word ''Private'' does NOT require Central Government approval under Sec 13(2) proviso! 2. Shifting office from Mumbai to Pune (different ROC in same state) needs Regional Director approval, not just ordinary resolution.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'ALTERATION OF MOA: Special Resolution in ALL cases! Name change needs CG nod; Shifting State needs RD nod!', 4, 'Section 13 of the Companies Act, 2013:
(1) Save as provided in section 61, a company may, by special resolution and after complying with the procedure specified in this section, alter the provisions of its memorandum.
(2) Any change in the name of a company shall be effected only with the approval of the Central Government in writing (delegated to ROC):
Provided that no such approval shall be necessary where the only change in the name is the addition/deletion of the word ''Private''.
(4) The alteration of the memorandum relating to the place of the registered office from one State to another shall not have any effect unless it is approved by the Central Government [Regional Director] on an application in such form and manner as may be prescribed.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (184, 2, 'Sec 14', 'Alteration of Articles & Conversion of Companies', 'Companies Act, 2013', '2026-27', null, '1. Authority: Articles can be altered by passing a SPECIAL RESOLUTION.
2. Conversion Dynamics:
   - Private Company to Public Company: Pass Special Resolution. No Central Government approval required!
   - Public Company to Private Company: Pass Special Resolution AND obtain approval of Central Government (Regional Director in Form RD-1). Conversion is invalid without RD order!
3. ROC Filing Deadline: File altered articles and order with ROC within 15 DAYS in Form INC-27.', null, 'ICAI Exam Favorite Trap: ICAI asks whether converting a Private company into a Public company requires Central Government approval. Answer: NO! Only conversion from PUBLIC to PRIVATE requires Central Government / Regional Director approval!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'AOA ALTERATION: Private -> Public = Special Resolution only! Public -> Private = Special Resolution + Regional Director Approval!', 5, 'Section 14 of the Companies Act, 2013:
(1) Subject to the provisions of this Act and the conditions contained in its memorandum, if any, a company may, by a special resolution, alter its articles including alterations having the effect of conversion of—
(a) a private company into a public company; or
(b) a public company into a private company:
Provided that any alteration having the effect of conversion of a public company into a private company shall not be valid unless it is approved by an order of the Central Government [delegated to Regional Director] on an application made in such form and manner as may be prescribed.
(2) Every alteration of the articles shall be filed with the Registrar within fifteen days together with a printed copy of altered articles.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (185, 3, 'Sec 23', 'Public Offer and Private Placement (Methods of Issuing Securities)', 'Companies Act, 2013', '2026-27', null, '1. Public Company Options: Public offer (IPO/FPO/OFS), Private placement, Rights issue, or Bonus issue.
2. Private Company Options: Strictly prohibited from public offer. Can issue securities ONLY via Rights issue, Bonus issue, or Private placement under Section 42.
3. Public Offer Inclusions: Explicitly covers Offer for Sale (OFS) by existing shareholders.', null, 'ICAI Trap: Assuming Offer for Sale (OFS) by promoters is not governed by prospectus rules. Section 23 Explanation explicitly treats OFS as a ''public offer''!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 23: Public Co has 4 doors (Public, Private, Rights, Bonus); Private Co has only 3 doors (NO Public door)!', 1, 'Section 23 of the Companies Act, 2013:
(1) A public company may issue securities—
(a) to public through prospectus (''public offer''); or
(b) through private placement by complying with the provisions of Part II of this Chapter; or
(c) through a rights issue or a bonus issue in accordance with the provisions of this Act.
Explanation.—For the purposes of this Chapter, ''public offer'' includes initial public offer (IPO) or further public offer (FPO) or an offer for sale (OFS) of securities to the public by an existing shareholder.
(2) A private company may issue securities—
(a) by way of rights issue or bonus issue; or (b) through private placement.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (186, 3, 'Sec 25', 'Document Containing Offer of Securities for Sale Deemed Prospectus', 'Companies Act, 2013', '2026-27', null, '1. Concept of Deemed Prospectus: Prevents companies from avoiding prospectus disclosures by routing public issues through an intermediary (Issuing House).
2. Twin Statutory Presumptions of Intent to Offer to Public (Unless contrary proved):
   (a) Offer to public made within 6 MONTHS after allotment/agreement to allot; OR
   (b) At the date of offer, whole consideration had NOT been received by the company.
3. Liability: All enactments and rules regarding misstatements in prospectus apply to the deemed prospectus.', null, 'ICAI Trap: Thinking the issuing house document escapes civil/criminal liabilities of Section 34 & 35. Deemed prospectus carries exact same liabilities as a standard prospectus!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DEEMED PROSPECTUS (SEC 25): Intermediary route within 6 Months OR unpaid consideration = 100% Deemed Prospectus!', 2, 'Section 25 of the Companies Act, 2013:
(1) Where a company allots or agrees to allot any securities of the company with a view to all or any of those securities being offered for sale to the public, any document by which the offer for sale to the public is made shall, for all purposes, be deemed to be a prospectus issued by the company.
(2) Unless the contrary is proved, it shall be evidence that an allotment of, or an agreement to allot, securities was made with a view to the securities being offered for sale to the public if it is shown—
(a) that an offer of the securities or of any of them for sale to the public was made within six months after the allotment or agreement to allot; or
(b) that at the date when the offer was made, the whole consideration to be received by the company in respect of the securities had not been received by it.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (187, 3, 'Sec 27', 'Variation in Terms of Contract or Objects in Prospectus', 'Companies Act, 2013', '2026-27', null, '1. Resolution: Mandatory SPECIAL RESOLUTION (SR) passed through POSTAL BALLOT.
2. Newspaper Publication: Publish notice in Form PAS-1 in one English and one vernacular newspaper in the district of registered office.
3. Prohibition: Money raised from public cannot be used for buying, trading, or dealing in equity shares of any other listed company.
4. Exit Opportunity: Dissenting shareholders (who voted against the variation) MUST be given an exit offer at a price determined under SEBI regulations by promoters/controlling shareholders.', null, 'ICAI Trap: Promoters claim dissenting shareholders must accept the majority resolution. Under Section 27(2), promoters MUST provide an exit offer to buy back shares of dissenting shareholders!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 27 VARIATION: Special Resolution by Postal Ballot + Newspaper ad + Mandatory Exit Offer to dissenters!', 3, 'Section 27 of the Companies Act, 2013:
(1) A company shall not, at any time, vary the terms of a contract referred to in the prospectus or objects for which the prospectus was issued, except subject to the approval of, or except with the authority given by, the company in general meeting by way of special resolution:
Provided that the details of the notice in respect of such resolution to shareholders shall also be published in the newspapers in the city where the registered office is situated.
(2) The dissenting shareholders shall be given an exit offer by promoters or controlling shareholders at such exit price, and in such manner and conditions as may be specified by the Securities and Exchange Board by making regulations in this behalf.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (188, 3, 'Sec 34 & 35', 'Criminal and Civil Liabilities for Misstatements in Prospectus', 'Companies Act, 2013', '2026-27', null, '1. Criminal Liability (Sec 34): Punishable under Section 447 (Imprisonment 6 months to 10 years + Fine up to 3x fraud amount; min 3 years if public interest involved).
2. Civil Liability (Sec 35): Joint and several liability to compensate investors for damages/losses.
3. Defences Available to Director/Signatory:
   - Proves withdrew consent before issue and gave reasonable public notice;
   - Prospectus issued without knowledge or consent, and on becoming aware immediately gave public notice;
   - Statement made was a correct representation of expert statement or public official document.', null, 'ICAI Trap: An expert is liable under Sec 35 only for statements made by him in that capacity; an expert is NOT liable for the entire prospectus if he gave consent only to his specific report!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'MISSTATEMENTS: Sec 34 = Criminal (Jail under 447); Sec 35 = Civil (Compensate investor damages)!', 4, 'Section 34 & 35 of the Companies Act, 2013:
Section 34 (Criminal Liability): Where a prospectus includes any statement which is untrue or misleading in form or context or in which any matter is omitted, every person who authorises the issue of such prospectus shall be liable under section 447 (Fraud).
Defences: Proves statement was immaterial or had reasonable grounds to believe it was true up to time of issue.

Section 35 (Civil Liability): Where a person has subscribed for securities acting on any statement included in prospectus which is misleading, the company and every director, promoter, and expert who authorized the issue shall be liable to pay compensation to every person who has sustained loss or damage.
Defences: Withdrew consent before issue, issued without knowledge/consent, or relied on expert/official documents in good faith.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (189, 3, 'Sec 40', 'Securities to be Dealt with in Stock Exchanges & Separate Bank Account', 'Companies Act, 2013', '2026-27', null, '1. Mandatory Listing Application: Must apply to at least ONE recognized stock exchange before making public offer.
2. Separate Bank Account: ALL application money must be deposited in a separate bank account with a Scheduled Bank.
3. Permitted Utilisation: Application money can be used ONLY for (a) adjustment against allotment, or (b) refund to applicants.
4. Underwriting Commission: Permitted under Sec 40(6) read with Rule 13 (Max 5% on shares, max 2.5% on debentures, or rate authorized by AOA, whichever is less).', null, 'ICAI Trap: Utilizing application money to pay supplier bills before allotment. Strictly ILLEGAL under Sec 40(3); monies can be touched only after allotment or for refund!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 40: Apply to SE + Keep application money in Separate Scheduled Bank account until allotment! Underwriting max 5% shares / 2.5% debentures!', 5, 'Section 40 of the Companies Act, 2013:
(1) Every company making public offer shall, before making such offer, make an application to one or more recognised stock exchange or stock exchanges and have obtained permission for the securities to be dealt with in such stock exchange or exchanges.
(3) All monies received on application from the public for subscription to the securities shall be kept in a separate bank account in a scheduled bank and shall not be utilised for any purpose other than—
(a) for adjustment against allotment of securities; or
(b) for the repayment of monies within the time specified by the Securities and Exchange Board, where the company is unable to allot securities.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (190, 15, 'Sec 43', 'Kinds of Share Capital (Equity with DVR vs Preference Shares)', 'Companies Act, 2013', '2026-27', null, '1. Two Kinds of Capital: Equity and Preference.
2. Preference Share Criteria (Twin Priorities):
   - Preferential right to receive fixed dividend;
   - Preferential right to repayment of capital on winding up.
3. Differential Voting Rights (DVR - Rule 4):
   - Voting power of shares with DVR shall not exceed 74% of total post-issue paid-up equity share capital (amended from 26%);
   - Company must have track record of no defaults in financial statements/annual returns or dividend payments.', null, 'ICAI Trap: Thinking DVR limit is still 26%. Rule 4 was amended to allow shares with differential voting rights up to 74% of total post-issue voting power!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 43: Equity (Normal or DVR max 74%) + Preference (Priority on Dividend & Winding up)!', 1, 'Section 43 of the Companies Act, 2013:
The share capital of a company limited by shares shall be of two kinds, namely:—
(a) equity share capital—
   (i) with voting rights; or
   (ii) with differential rights as to dividend, voting or otherwise in accordance with prescribed rules;
(b) preference share capital:
Provided that nothing contained in this Act shall affect the rights of preference shareholders.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (191, 15, 'Sec 48', 'Variation of Shareholders'' Rights (The 3/4th Consent Rule)', 'Companies Act, 2013', '2026-27', null, '1. Approval Required: Consent in writing of at least 3/4th (75%) of issued shares of that class, OR Special Resolution passed at a separate class meeting.
2. Affected Other Class: If alteration affects rights of another class, separate 3/4th consent of that other class is mandatory.
3. Dissenters'' Right to Approach Tribunal (NCLT):
   - Minimum 10% of issued shares of that class who did NOT consent;
   - Application to Tribunal within 21 DAYS of date of consent/resolution;
   - Variation stays suspended until confirmed by Tribunal.', null, 'ICAI Trap: 1. Passing a general meeting resolution is not enough; Section 48 requires 3/4th consent of THAT SPECIFIC CLASS. 2. Dissenters must hold at least 10% of that class to apply to NCLT within 21 days.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'VARIATION OF RIGHTS: 3/4th Class Consent to alter; 10% Dissenters can challenge in NCLT within 21 Days!', 2, 'Section 48 of the Companies Act, 2013:
(1) Where a share capital of the company is divided into different classes of shares, the rights attached to the shares of any class may be varied with the consent in writing of the holders of not less than three-fourths of the issued shares of that class or by means of a special resolution passed at a separate meeting of the holders of the issued shares of that class:
Provided that if variation by one class of shareholders affects the rights of any other class of shareholders, the consent of three-fourths of such other class shall also be obtained.
(2) Where the holders of not less than ten per cent of the issued shares of a class did not consent to such variation, they may apply to the Tribunal to have the variation cancelled, and where any such application is made, the variation shall not have effect unless and until it is confirmed by the Tribunal.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (192, 15, 'Sec 53 & 54', 'Prohibition on Issue of Shares at Discount & Sweat Equity Exception', 'Companies Act, 2013', '2026-27', null, '1. General Rule (Sec 53): Issue of shares at a discount is ABSOLUTELY VOID. Penalty is amount raised or ₹5 lakh (whichever less) + refund at 12% interest.
2. Sole Corporate Exception (Sec 54): Sweat Equity Shares issued to directors or permanent employees for providing know-how or making available intellectual property rights.
3. Sweat Equity Conditions:
   - Special Resolution valid for 12 months;
   - Class of shares already issued;
   - Lock-in period of 3 YEARS (non-transferable during lock-in);
   - Maximum issue per year: Higher of 15% of existing paid-up equity or ₹5 Crore (overall cap 25%).', null, 'ICAI Trap: Thinking a company can issue normal equity shares at discount with Central Government approval. Post-2013 Act, CG has NO POWER to approve discount! Normal shares at discount are 100% void ab initio.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DISCOUNT PROHIBITION: Shares at discount are VOID (12% interest penalty)! Sweat Equity (Sec 54) is only exception (3-yr lock-in)!', 3, 'Section 53 & 54 of the Companies Act, 2013:
Section 53: Except as provided in section 54, a company shall not issue shares at a discount. Any share issued at a discount shall be void.
Penalty: Fine equal to amount raised through issue of shares at a discount or five lakh rupees, whichever is less, and refund all money at 12% p.a. interest.
Exception: Debt restructuring under RBI/IBC schemes.

Section 54 (Sweat Equity Shares): A company may issue sweat equity shares of a class of shares already issued, if authorized by special resolution:
- specifies number of shares, current market price, consideration, and directors/employees;
- locked in for a period of three years from date of allotment.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (193, 15, 'Sec 56', 'Transfer and Transmission of Securities & Timelines', 'Companies Act, 2013', '2026-27', null, '1. Transfer Form & Delivery: Form SH-4 duly stamped and executed, delivered to company within 60 DAYS of execution.
2. Transfer vs Transmission: Transfer is a voluntary act inter-vivos; Transmission takes place by operation of law (death, insolvency, lunacy) on basis of legal representation (will/succession certificate) without stamp duty.
3. Statutory Certificate Delivery Deadlines (Sec 56(4)):
   - Subscribers on Incorporation: Within 2 MONTHS;
   - Allotment of Shares: Within 2 MONTHS;
   - Transfer or Transmission: Within 1 MONTH;
   - Allotment of Debentures: Within 6 MONTHS.', null, 'ICAI Trap: Confusing transfer certificate delivery (1 month) with share allotment delivery (2 months) and debenture allotment (6 months). Keep the 1-2-6 month rule clear!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DELIVERY DEADLINES: Transfer instrument = 60 days. Certificates: Transfer = 1m, Shares = 2m, Debentures = 6m!', 4, 'Section 56 of the Companies Act, 2013:
(1) A company shall not register a transfer of securities unless a proper instrument of transfer, in such form as may be prescribed [Form SH-4], duly stamped, dated and executed by or on behalf of the transferor and the transferee, has been delivered to the company within a period of sixty days from the date of execution.
(4) Every company shall, unless prohibited by any provision of law or any order of Court, deliver the certificates of all securities allotted, transferred or transmitted:—
(a) within two months from the date of incorporation (subscribers to memorandum);
(b) within two months from the date of allotment of shares;
(c) within one month from the date of receipt of instrument of transfer or intimation of transmission;
(d) within six months from the date of allotment of debentures.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (194, 15, 'Sec 71', 'Debentures, Voting Rights Ban & Debenture Redemption Reserve (DRR)', 'Companies Act, 2013', '2026-27', null, '1. Voting Rights Ban: Absolute statutory prohibition: NO company can issue debentures carrying voting rights.
2. Convertible Debentures: Requires approval by SPECIAL RESOLUTION.
3. Debenture Trustee: Mandatory if offer/invitation made to MORE THAN 500 PERSONS.
4. Debenture Redemption Reserve (DRR - Rule 18):
   - Unlisted companies (other than AIFI/Banking/NBFC/HFC): DRR of 10% of outstanding debentures;
   - Listed companies, NBFCs, and HFCs: DRR requirement is NIL;
   - Debenture Investment/Deposit: 15% of debentures maturing during the year ending 31st March invested in specified bank/govt securities on or before 30th April.', null, 'ICAI Trap: 1. Issuing debentures with voting rights is void and criminal under Sec 71(2). 2. For listed companies, DRR requirement is NIL under Rule 18, but 15% liquidity investment by 30th April still applies!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DEBENTURES (SEC 71): Zero Voting Rights! Trustee if >500 members! 10% DRR for unlisted + 15% deposit by 30th April!', 5, 'Section 71 of the Companies Act, 2013:
(1) A company may issue debentures with an option to convert such debentures into shares, either wholly or partly at the time of redemption: Provided that the issue of debentures with an option to convert shall be approved by a special resolution passed at a general meeting.
(2) No company shall issue any debentures carrying voting rights.
(4) Where debentures are issued by a company under this section, the company shall create a debenture redemption reserve account out of the profits of the company available for payment of dividend and the amount credited to such account shall not be utilised by the company except for the redemption of debentures.
(5) No company shall issue a prospectus or make an offer to the public or to its members exceeding 500 for subscription of its debentures, unless the company has, before such issue or offer, appointed one or more debenture trustees.', false, null, '2026-11-21 12:35:52', '2026-11-21 12:35:52'),
  (195, 16, 'Sec 76A', 'Punishment for Contravention of Section 73 or 76 (Deposits Default)', 'Companies Act, 2013', '2026-27', null, '1. Company Sanction: In addition to full repayment of deposit and interest, fine of min ₹1 Crore or twice the deposit amount (whichever lower), up to ₹10 Crore.
2. Officer in Default Sanction: Imprisonment up to 7 YEARS AND fine of min ₹25 Lakh up to ₹2 Crore.
3. Fraud Intent: If contravention is proved intentional or wilful, the officer faces Section 447 fraud prosecution (cognizable and non-bailable).', null, 'ICAI Trap: Thinking the officer can get away with fine only. Section 76A mandates IMPRISONMENT (up to 7 years) AND FINE (min 25 lakh) cumulatively!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DEPOSIT CONTRAVENTION (SEC 76A): Company = 1 to 10 Cr fine; Officer = up to 7 yrs jail + 25 L to 2 Cr fine!', 3, 'Section 76A of the Companies Act, 2013:
Where a company accepts or invites or allows or causes any other person to accept or invite on its behalf any deposit in contravention of the manner or the conditions prescribed under section 73 or section 76 or rules made thereunder or fails to repay the deposit or part thereof or any interest due thereon within the time specified:—
(a) the company shall, in addition to the payment of the amount of deposit or part thereof and the interest due, be punishable with fine which shall not be less than one crore rupees or twice the amount of deposit accepted by the company, whichever is lower, which may extend to ten crore rupees; and
(b) every officer of the company who is in default shall be punishable with imprisonment which may extend to seven years and with fine which shall not be less than twenty-five lakh rupees which may extend to two crore rupees:
Provided that if it is proved that the officer of the company who is in default, has contravened knowingly or wilfully, he shall be liable for action under section 447.', false, null, '2026-11-21 12:38:04', '2026-11-21 12:38:04'),
  (196, 17, 'Sec 78', 'Application for Registration of Charge by Charge-Holder', 'Companies Act, 2013', '2026-27', null, '1. Trigger: Company fails to register charge within initial 30 days under Section 77.
2. Right of Charge-Holder: The lender/bank may apply directly to ROC in Form CHG-1 or CHG-9.
3. 14 Days Notice: Registrar gives 14 days notice to the company before registering the charge.
4. Cost Recovery: Charge-holder is entitled to recover all filing fees and additional fees from the borrowing company.', null, 'ICAI Trap: Assuming the lender has to pay the registration fees from its own pocket permanently. Section 78 proviso explicitly gives the lender the statutory right to RECOVER the fees from the company!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'CHARGE REGISTRATION BY LENDER: Company defaults in 30 days -> Lender applies -> ROC gives 14 days notice -> Lender recovers costs!', 2, 'Section 78 of the Companies Act, 2013:
Where a company fails to register the charge within the period of thirty days specified in sub-section (1) of section 77, the person in whose favour the charge is created may apply to the Registrar for registration of the charge along with the instrument created for the charge, accompanied by such form and manner, within such time as may be prescribed, and the Registrar may, on such application, within a period of fourteen days after giving notice to the company, unless the company itself registers the charge or shows sufficient cause why it should not be registered, allow such registration on payment of such fees as may be prescribed:
Provided that where registration is effected on application of the person in whose favour the charge is created, that person shall be entitled to recover from the company the amount of any fees or additional fees paid by him to the Registrar.', false, null, '2026-11-21 12:38:04', '2026-11-21 12:38:04'),
  (197, 17, 'Sec 82', 'Company to Report Satisfaction of Charge (Form CHG-4 Timelines)', 'Companies Act, 2013', '2026-27', null, '1. Statutory Deadline: Give intimation of full satisfaction of charge in Form CHG-4 within 30 DAYS of repayment.
2. Extended Period: Registrar may condone delay and allow filing within 300 DAYS on payment of additional fees.
3. Notice to Charge-Holder: Registrar sends 14 days show-cause notice to charge-holder before entering memorandum of satisfaction (unless signed by charge-holder).', null, 'ICAI Trap: Confusing charge creation extension (30 + 30 days) with satisfaction extension (30 + 270 = up to 300 days). Satisfaction can be filed within 300 days under Section 82!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SATISFACTION OF CHARGE: CHG-4 in 30 Days (extendable up to 300 days by ROC with extra fee)!', 3, 'Section 82 of the Companies Act, 2013:
(1) A company shall give intimation to the Registrar in the prescribed form [Form CHG-4], of the payment or satisfaction in full of any charge registered under this Chapter within a period of thirty days from the date of such payment or satisfaction.
Provided that the Registrar may, on an application by the company or the charge holder, allow such intimation of payment or satisfaction to be made within a period of three hundred days of such payment or satisfaction on payment of such additional fees as may be prescribed.', false, null, '2026-11-21 12:38:04', '2026-11-21 12:38:04');
select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));

commit;
