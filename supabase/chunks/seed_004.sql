-- =============================================================================
-- ArthaRecall seed — 004  |  Sections 366-555
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Sections 366..555
insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,
                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                       exam_priority, source_verified, item_type, mnemonic, sort_order,
                       bare_act_text, is_amended, amendment_note, decoder_text,
                       examples_text, exam_angle, created_at, updated_at) values
  (366, 88, 'Sec 379', 'Application of Act to Foreign Companies (50% Indian Holding Rule)', 'Companies Act, 2013', '2026-27', null, '1. Foreign Company (Sec 2(42)): Incorporated outside India + (a) has a place of business in India (physical/electronic mode, directly or via agent) AND (b) conducts any business activity in India.
2. Sec 379(1): Sec 380-386 and Sec 392-393 apply to ALL foreign companies (CG may exempt any class).
3. Sec 379(2) 50%+ Indian Holding Rule: If >= 50% of paid-up share capital (equity/preference/mixed) is held by Indian citizens and/or Indian companies/bodies corporate (singly or aggregate), it must ALSO comply with prescribed provisions of the Act for its Indian business as if incorporated in India.', null, 'Calling a foreign company with ONLY Board meetings in India or ONLY Indian citizens owning it a ''foreign company'' without a place of business AND business activity in India (Red Stone Ltd case).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Foreign Co (2(42)) = Outside India + Place in India (Physical/E-mode) + Business Activity | >=50% Indian Holding (379(2)) -> Treated Like Indian Co for Indian Business!', 1, '379. Application of Act to foreign companies.—(1) Sections 380 to 386 (both inclusive) and sections 392 and 393 shall apply to all foreign companies:
Provided that the Central Government may, by Order published in the Official Gazette, exempt any class of foreign companies, specified in the Order, from any of the provisions of sections 380 to 386 and sections 392 and 393 and a copy of every such Order shall, as soon as may be after it is made, be laid before both Houses of Parliament.
(2) Where not less than fifty per cent. of the paid-up share capital, whether equity or preference or partly equity and partly preference, of a foreign company is held by one or more citizens of India or by one or more companies or bodies corporate incorporated in India, or by one or more citizens of India and one or more companies or bodies corporate incorporated in India, whether singly or in the aggregate, such company shall comply with the provisions of this Chapter and such other provisions of this Act as may be prescribed with regard to the business carried on by it in India as if it were a company incorporated in India.', true, 'Companies (Amendment) Act, 2017 inserted Sec 379(1) explicitly applying Sec 380-386, 392, 393 to all foreign companies (with CG exemption power).', 'Section 379 defines how the Companies Act, 2013 reaches companies incorporated outside India. First, under Section 2(42), an entity qualifies as a ''foreign company'' only if it meets two cumulative tests: it is incorporated outside India, AND it both has a place of business in India (physically or via electronic mode like cloud computing or telemedicine, directly or through an agent) and conducts business activity in India (mere Board meetings do not suffice). Section 379(1) (inserted in 2017) applies Sections 380–386 and 392–393 to all foreign companies. Additionally, under Section 379(2), if at least 50% of its paid-up share capital (equity, preference, or combined) is held by Indian citizens or Indian bodies corporate, it must comply with prescribed Indian-company provisions for its Indian business as if incorporated in India.', 'Example 1 — 50%+ Indian holding: Dubai LLC (branch in India) is owned 26% by Hinduja Ltd and 25% by Vaishali Ltd (51% aggregate >= 50%). It must comply with Chapter XXII plus prescribed Indian-company provisions u/s 379(2).
Example 2 — Electronic mode: Xen LLC (Dubai) runs cloud software for Indian clients from a Dubai server. Covered as a foreign company under electronic mode (unlike mere Board meetings in India).', 'High-yield question on Sec 2(42) dual test (place of business + business activity, electronic mode) and Sec 379(2) 50% Indian-holding rule.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (367, 88, 'Sec 380', 'Documents to be Delivered to Registrar by Foreign Companies (FC-1 & FC-2)', 'Companies Act, 2013', '2026-27', null, '1. Within 30 DAYS of establishing a place of business in India, deliver to Registrar (CRC / ROC New Delhi, Rule 8) in Form FC-1 (+ attested RBI/regulator approval or declaration):
2. (a) Certified copy of charter/statutes/MOA/AOA (with certified English translation if not in English); (b) Full address of registered/principal office; (c) List of directors & secretary (14 particulars in Rule 3); (d) Name/address of >= 1 resident in India authorised to accept service of process; (e) Full address of principal place of business in India; (f) Earlier opening/closing of Indian places of business; (g) Declaration of non-conviction/non-debarment.
3. Sec 380(3) + Rule 3(4): Any alteration in delivered documents -> file Form FC-2 within 30 DAYS of alteration. Ceasing Indian place of business -> forthwith notice to ROC.', null, 'Filing FC-1 with the local state ROC (e.g., Kolkata/Mumbai) instead of ROC New Delhi / Central Registration Centre (Rule 8!), or filing untranslated German/Japanese charters.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Establish -> 30d Form FC-1 to CRC/ROC New Delhi (English Translation + Resident Service Agent) | Alteration -> 30d Form FC-2.', 2, '380. Documents, etc., to be delivered to Registrar by foreign companies.— (1) Every foreign
company shall, within thirty days of the establishment of its place of business in India, deliver to the
Registrar for registration—
(a) a certified copy of the charter, statutes or memorandum and articles, of the company or other
instrument constituting or defining the constitution of the company and, if the instrument is not in the
English language, a certified translation thereof in the English language;
(b) the full address of the registered or principal office of the company;
(c) a list of the directors and secretary of the company containing such particulars as may be
prescribed;
(d) the name and address or the names and addresses of one or more persons resident in India
authorised to accept on behalf of the company service of process and any notices or other documents
required to be served on the company;
(e) the full address of the office of the company in India which is deemed to be its principal place
of business in India;
(f) particulars of opening and closing of a place of business in India on earlier occasion or
occasions;
(g) declaration that none of the directors of the company or the authorised representative in India
has ever been convicted or debarred from formation of companies and management in India or
abroad; and
(h) any other information as may be prescribed.
(2) Every foreign company existing at the commencement of this Act shall, if it has not delivered to
the Registrar before such commencement, the documents and particulars specified in sub-section (1) of
section 592 of the Companies Act, 1956 (1 of 1956), continue to be subject to the obligation to deliver
those documents and particulars in accordance with that Act.
(3) Where any alteration is made or occurs in the documents delivered to the Registrar under this
section, the foreign company shall, within thirty days of such alteration, deliver to the Registrar for
registration, a return containing the particulars of the alteration in the prescribed form.', false, '', 'Section 380 read with Rules 3 and 8 sets the entry-level registration for every foreign company establishing an Indian place of business. Within 30 days of establishment, it must file Form FC-1 with the Central Registration Centre / ROC New Delhi (regardless of where the Indian branch sits), accompanied by RBI/regulatory approval (or declaration) and seven statutory items: certified charter/MOA/AOA (with certified English translation if non-English), foreign principal office address, 14-point director/secretary list, at least one Indian-resident authorised to accept notices, principal Indian office address, prior Indian office history, and a non-debarment declaration. Any subsequent change in those particulars (including shifting the overseas principal office) requires filing Form FC-2 within 30 days.', 'Example 1 — Jurisdiction & translation: Jackson LLC (Germany) opens a Mumbai branch with German-language charter documents; it must file certified English translations in Form FC-1 with CRC / ROC New Delhi within 30 days.
Example 2 — Shifting overseas office: Swift Pharma shifts its Singapore headquarters; it must file Form FC-2 within 30 days u/s 380(3).', 'High-yield question on the 30-day FC-1/FC-2 timelines, ROC New Delhi jurisdiction, English translation, and 7 statutory deliverables.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (368, 88, 'Sec 381', 'Accounts of Foreign Company (Form FC-3 & 6-Month Filing)', 'Companies Act, 2013', '2026-27', null, '1. Every foreign company must prepare financial statements of its Indian business operations per Schedule III (Rule 4) + latest consolidated FS of parent foreign company (with certified English translation if needed).
2. Mandatory attachments (Rule 4): (1) Statement of Related Party Transactions; (2) Statement of Repatriation of Profits; (3) Statement of Transfer of Funds (incl. dividends); PLUS Form FC-3 (list of all Indian places of business as on Balance Sheet date, Rule 6).
3. Filing timeline (Rule 4(4)): Deliver to ROC within 6 MONTHS of the close of the financial year (ROC may extend by up to 3 MONTHS on written application for special reasons).
4. Audit (Rule 5): Indian accounts must be audited by a practising Chartered Accountant in India (or CA firm/LLP).', null, 'Using 30 days from AGM (Sec 137) instead of 6 MONTHS from FY close (extendable by 3 months) for foreign company accounts!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Schedule III Indian FS + Parent CFS + 3 Statements (RPT, Repatriation, Fund Transfer) + FC-3 | File in 6m (+3m ROC Ext) | Indian CA Audit.', 3, '381. Accounts of foreign company.— (1) Every foreign company shall, in every calendar year,—
(a) make out a balance sheet and profit and loss account in such form, containing such particulars
and including or having annexed or attached thereto such documents as may be prescribed; and
(b) deliver a copy of those documents to the Registrar:
Provided that the Central Government may, by notification, direct that, in the case of any foreign
company or class of foreign companies, the requirements of clause (a) shall not apply, or shall apply
subject to such exceptions and modifications as may be specified in that notification.

(2) If any such document as is mentioned in sub-section (1) is not in the English language, there shall
be annexed to it a certified translation thereof in the English language.
(3) Every foreign company shall send to the Registrar along with the documents required to be
delivered to him under sub-section (1), a copy of a list in the prescribed form of all places of business
established by the company in India as at the date with reference to which the balance sheet referred to in
sub-section (1) is made out.', false, '', 'Section 381 read with Rules 4–6 requires every foreign company to prepare annual financial statements of its Indian operations in Schedule III format (with audit by an Indian practising CA or CA firm/LLP), accompanied by the parent foreign company''s latest consolidated statements (with certified English translation where needed). Three special statements must also be attached: Related Party Transactions, Repatriation of Profits, and Transfer of Funds (including dividends), alongside Form FC-3 listing all Indian places of business. Unlike Indian companies'' 30-day post-AGM clock, foreign companies deliver these accounts within 6 months of financial-year close, extendable by ROC up to 3 months for special reasons.', 'Example 1 — 6-month + 3-month extension: Zen Tech Ltd (Singapore) closes its FY on 31 March 2026 -> normal filing deadline is 30 September 2026 (6 months); due to parent audit delay, ROC may grant up to 3 months'' extension (until 31 Dec 2026).', 'High-yield question on the 6-month (+3m) deadline, Form FC-3, the 3 mandatory statements (RPT, repatriation, transfer of funds), and Indian CA audit.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (369, 88, 'Sec 382', 'Display of Name, Country & Limited Liability of Foreign Company', 'Companies Act, 2013', '2026-27', null, '1. (a) Outside every Indian office/place of business: conspicuously exhibit company name + country of incorporation in legible English AND local language characters.
2. (b) On all business letters, billheads, notices, official publications: state name + country in legible English characters.
3. (c) If members'' liability is limited: state that fact in legible English on every prospectus, business letter, billhead, notice, ad, and official publication, AND exhibit it outside every Indian office in English + local language.', null, 'Forgetting the LOCAL language requirement on outside-office signboards (business letters need English only, outside signboards need English AND local language!).', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Outside Office = Name + Country + Limited Liability (English + Local) | Letters/Prospectus = English Only.', 4, '382. Display of name, etc., of foreign company.— Every foreign company shall—
(a) conspicuously exhibit on the outside of every office or place where it carries on business in
India, the name of the company and the country in which it is incorporated, in letters easily legible in
English characters, and also in the characters of the language or one of the languages in general use in
the locality in which the office or place is situate;
(b) cause the name of the company and of the country in which the company is incorporated, to
be stated in legible English characters in all business letters, billheads and letter paper, and in all
notices, and other official publications of the company; and
(c) if the liability of the members of the company is limited, cause notice of that fact—
(i) to be stated in every such prospectus issued and in all business letters, bill-heads, letter
paper, notices, advertisements and other official publications of the company, in legible English
characters; and
(ii) to be conspicuously exhibited on the outside of every office or place where it carries on
business in India, in legible English characters and also in legible characters of the language or
one of the languages in general use in the locality in which the office or place is situate.', false, '', 'Section 382 protects Indian stakeholders dealing with foreign entities by mandating clear identity and limited-liability disclosures. Outside every Indian office, the foreign company must conspicuously display its name, country of incorporation, and limited-liability status (if applicable) in both legible English and a local language; on prospectuses, business letters, billheads, notices, and advertisements, legible English suffices.', 'Example 1 — Chennai branch signboard: A Japanese limited-liability foreign company opening a Chennai office must display its name, Japan incorporation, and limited liability outside in both English and Tamil.', 'MCQ testing English + local language outside office vs English on official stationery/prospectus.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (370, 88, 'Sec 383', 'Service on Foreign Company', 'Companies Act, 2013', '2026-27', null, '1. Any process, notice, or other document required to be served on a foreign company is deemed sufficiently served if addressed to any person whose name and address were delivered to ROC u/s 380 AND left at, or sent by post to, that delivered address, OR sent by electronic mode.', null, 'Thinking legal notices must be served at the foreign company''s overseas headquarters — service on the Indian resident notified u/s 380 (or electronically) is valid!', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 383 Service = Authorised Resident u/s 380 (Left at address / Post / Electronic Mode).', 5, '383. Service on foreign company.— Any process, notice, or other document required to be served
on a foreign company shall be deemed to be sufficiently served, if addressed to any person whose name
and address have been delivered to the Registrar under section 380 and left at, or sent by post to, the
address which has been so delivered to the Registrar or by electronic mode.', false, '', 'Section 383 ensures Indian courts, regulators, and counterparties can validly serve legal process or notices on a foreign company without overseas service hurdles. Service is legally complete if addressed to any Indian-resident authorised person notified under Section 380 and left at or posted to that delivered address, or transmitted electronically.', 'Example 1 — Valid notice delivery: A tax notice addressed to the authorised representative notified in Form FC-1 and delivered to his registered Delhi address is valid service u/s 383.', 'MCQ on valid modes of serving process/notices on a foreign company u/s 383.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (371, 88, 'Sec 384', 'Debentures, Annual Return (FC-4), Charges, Books & Inspection', 'Companies Act, 2013', '2026-27', null, '1. Sec 384(1): Sec 71 (Debentures) applies mutatis mutandis.
2. Sec 384(2) + Rule 7: Sec 92 (Annual Return) applies — foreign company must file Annual Return in Form FC-4 with ROC within 60 DAYS from the last day of its financial year!
3. Sec 384(3): Sec 128 (Books of Account) applies — keep books at principal place of business in India for Indian monies received/spent, sales/purchases, and assets/liabilities.
4. Sec 384(4): Chapter VI (Sec 77–87 Registration of Charges) applies mutatis mutandis to charges on properties created/acquired by foreign company in India.
5. Sec 384(5): Chapter XIV (Inspection, Inquiry & Investigation) applies mutatis mutandis to Indian business. (Note: CSR u/s 135 also applies per CSR Rule 3 if net worth/turnover/profit criteria met!)', null, 'Using 60 days from AGM for Form FC-4 — foreign companies don''t hold Indian AGMs, so Rule 7 runs 60 days from the LAST DAY OF THE FINANCIAL YEAR!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 384 Applies: 71 (Debentures) | 92 -> FC-4 in 60d of FY Close | 128 (Indian Books) | Ch VI (Charges) | Ch XIV (Investigation) [+ CSR 135].', 6, '384. Debentures, annual return, registration of charges, books of account and their
inspection.— (1) The provisions of section 71 shall apply mutatis mutandis to a foreign company.
(2) The provisions of section 92 shall, subject to such exceptions, modifications and adaptations as
may be made therein by rules made under this Act, apply to a foreign company as they apply to a
company incorporated in India.
(3) The provisions of section 128 shall apply to a foreign company to the extent of requiring it to keep
at its principal place of business in India, the books of account referred to in that section, with respect to
monies received and spent, sales and purchases made, and assets and liabilities, in the course of or in
relation to its business in India.
(4) The provisions of Chapter VI shall apply mutatis mutandis to charges on properties which are
created or acquired by any foreign company.
(5) The provisions of Chapter XIV shall apply mutatis mutandis to the Indian business of a foreign
company as they apply to a company incorporated in India.', false, 'Rule 7 prescribes Form FC-4 within 60 days from FY close; CSR Rules Rule 3 also applies Sec 135 to qualifying foreign companies.', 'Section 384 extends five core Indian corporate compliance regimes to foreign companies'' Indian operations: Section 71 on debentures, Section 92 on Annual Returns — filed under Rule 7 in Form FC-4 within 60 days from the CLOSE OF THE FINANCIAL YEAR (not AGM) — Section 128 on keeping books of account at the principal Indian office for Indian transactions/assets/liabilities, Chapter VI on registering charges over Indian properties, and Chapter XIV on inspections and investigations. In addition, CSR Rule 3 applies Section 135 to foreign companies meeting CSR thresholds in India.', 'Example 1 — FC-4 vs FC-3 timelines: For FY ending 31 March 2026, a foreign company files Annual Return in Form FC-4 within 60 days (by 30 May 2026) u/s 384, and Financial Statements + FC-3 within 6 months (by 30 Sep 2026) u/s 381.', 'Tested on Form FC-4 (60 days from FY close) and the five Chapters/Sections imported by Sec 384.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (372, 88, 'Sec 385', 'Fee for Registration of Documents', 'Companies Act, 2013', '2026-27', null, '1. Prescribed fee (per Companies (Registration Offices and Fees) Rules, 2014) must be paid to the Registrar for registering any document required under Chapter XXII.', null, 'Assuming foreign companies pay a flat exempt fee — fees are slabbed under Registration Offices & Fees Rules, 2014.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 385 = Prescribed Fee under Registration Offices & Fees Rules for Chapter XXII Filings.', 7, '385. Fee for registration of documents.— There shall be paid to the Registrar for registering any
document required by the provisions of this Chapter to be registered by him, such fee, as may be
prescribed.', false, '', 'Section 385 mandates payment of prescribed registration fees to the Registrar (ROC New Delhi / CRC) for every Chapter XXII filing (such as FC-1, FC-2, FC-3, FC-4, and charge forms), as specified in the Companies (Registration Offices and Fees) Rules, 2014.', 'Example 1 — Filing fee: While filing Form FC-1 or Form FC-4, a foreign company pays the fee prescribed under the Registration Offices and Fees Rules, 2014.', 'Short MCQ linking Sec 385 to the Registration Offices and Fees Rules, 2014.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (373, 88, 'Sec 386', 'Interpretation (Certified, Director & Place of Business)', 'Companies Act, 2013', '2026-27', null, '1. (a) ''Certified'' = certified in prescribed manner to be a true copy or correct translation.
2. (b) ''Director'' = includes any person in accordance with whose directions or instructions the Board of Directors of the company is accustomed to act (shadow director).
3. (c) ''Place of business'' = INCLUDES a share transfer or registration office.', null, 'Thinking a share transfer/registration office in Mumbai is not a ''place of business'' — Sec 386(c) expressly includes it!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 386 = Certified | Director (incl. Shadow Director) | Place of Business (incl. Share Transfer/Registration Office).', 8, '386. Interpretation.— For the purposes of the foregoing provisions of this Chapter,—
(a) the expression "certified" means certified in the prescribed manner to be a true copy or a
correct translation;
(b) the expression "director", in relation to a foreign company, includes any person in accordance
with whose directions or instructions the Board of Directors of the company is accustomed to act; and

(c) the expression "place of business" includes a share transfer or registration office.', false, '', 'Section 386 defines three key terms for Chapter XXII: ''certified'' (certified as a true copy or correct translation per Rules), ''director'' (expanded to include shadow directors whose instructions the Board is accustomed to follow), and ''place of business'' — which expressly includes a share transfer or share registration office in India.', 'Example 1 — Share registration office: A UK company has only a share registration office in Mumbai and conducts business activity in India. Because Sec 386(c) deems a share registration office a ''place of business'', it is a foreign company.', 'Tested in caselets asking whether a share transfer/registration office in Mumbai counts as a ''place of business''.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (374, 88, 'Sec 387', 'Dating of Prospectus & Particulars to be Contained Therein', 'Companies Act, 2013', '2026-27', null, '1. Applies to any prospectus issued/circulated/distributed in India for securities of a company incorporated (or to be incorporated) outside India — WHETHER OR NOT it has/will establish a place of business in India!
2. Prospectus must be DATED & SIGNED, state Sec 26 matters, plus 5 foreign particulars: (1) constitution instrument, (2) incorporation enactment, (3) Indian address to inspect them (+ English translation), (4) incorporation date & country, (5) whether Indian place of business exists + principal Indian address.
3. 2-Year Relaxation (Proviso to Sec 387(1)): Items (1), (2), and (3) are NOT required if prospectus is issued > 2 YEARS after date company was entitled to commence business.
4. No waiver condition allowed (void u/s 387(2)). Application form must accompany compliant prospectus (except bona fide underwriting invitation). Exempts existing members/debenture-holders and uniform listed securities (except dating requirement!).', null, 'Thinking Sec 387–389 apply only to foreign companies WITH a place of business in India — they explicitly apply EVEN IF the overseas company has NO place of business in India!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 387 (Even WITHOUT Indian Place of Business!) = Dated & Signed + Sec 26 + 5 Foreign Items (Skip 1-3 if >2y since commencement) | No Waiver.', 9, '387. Dating of prospectus and particulars to be contained therein.— (1) No person shall issue,
circulate or distribute in India any prospectus offering to subscribe for securities of a company
incorporated or to be incorporated outside India, whether the company has or has not established, or when
formed will or will not establish, a place of business in India, unless the prospectus is dated and signed,
and—
(a) contains particulars with respect to the following matters, namely:—
(i) the instrument constituting or defining the constitution of the company;
(ii) the enactments or provisions by or under which the incorporation of the company was
effected;
(iii) address in India where the said instrument, enactments or provisions, or copies thereof,
and if the same are not in the English language, a certified translation thereof in the English
language can be inspected;
(iv) the date on which and the country in which the company would be or was incorporated;
and
(v) whether the company has established a place of business in India and, if so, the address of
its principal office in India; and
(b) states the matters specified under section 26:
Provided that sub-clauses (i), (ii) and (iii) of clause (a) of this sub-section shall not apply in the case
of a prospectus issued more than two years after the date at which the company is entitled to commence
business.
(2) Any condition requiring or binding an applicant for securities to waive compliance with any
requirement imposed by virtue of sub-section (1), or purporting to impute him with notice of any contract,
documents or matter not specifically referred to in the prospectus, shall be void.
(3) No person shall issue to any person in India a form of application for securities of such a company
or intended company as is mentioned in sub-section (1), unless the form is issued with a prospectus which
complies with the provisions of this Chapter and such issue does not contravene the provisions of section
388:
Provided that this sub-section shall not apply if it is shown that the form of application was issued in
connection with a bona fide invitation to a person to enter into an underwriting agreement with respect to
securities.
(4) This section —
(a) shall not apply to the issue to existing members or debenture holders of a company of a
prospectus or form of application relating to securities of the company, whether an applicant for
securities will or will not have the right to renounce in favour of other persons; and
(b) except in so far as it requires a prospectus to be dated, to the issue of a prospectus relating to
securities which are or are to be in all respects uniform with securities previously issued and for the
time being dealt in or quoted on a recognised stock exchange,
but, subject as aforesaid, this section shall apply to a prospectus or form of application whether issued on
or with reference to the formation of a company or subsequently.
(5) Nothing in this section shall limit or diminish any liability which any person may incur under any
law for the time being in force in India or under this Act apart from this section.', false, '', 'Section 387 regulates every prospectus distributed in India offering securities of a company incorporated outside India — crucially, even if that company has never established a place of business in India. The prospectus must be dated, signed, include Section 26 disclosures, and state five foreign particulars: constitution instrument, incorporation law, an Indian inspection address (with English translation), incorporation date and country, and Indian principal office details — though the first three items are waived if issued more than 2 years after business commencement. Any waiver clause is void, application forms must accompany the prospectus (barring underwriting invitations), and issues to existing members/debenture-holders or uniform listed securities remain exempt (save for dating).', 'Example 1 — 2-year exemption: Mir LLC (incorporated in Dubai in 2019) issues a prospectus in India in 2025 (>2 years after commencing business). It can omit its constitution instrument, incorporation statute, and inspection address u/s 387(1) proviso.
Example 2 — Uniform listed issue: Still requires the prospectus to be DATED u/s 387(4)(b).', 'High-yield question on the 2-year commencement relaxation, applicability without an Indian place of business, and dating requirement.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (375, 88, 'Sec 388', 'Provisions as to Expert''s Consent and Allotment', 'Companies Act, 2013', '2026-27', null, '1. No person shall issue/circulate in India a foreign company''s prospectus if: (a) an expert''s statement is included without his written consent OR he withdrew consent before delivery of prospectus for registration (and prospectus must state consent was given and not withdrawn); OR (b) prospectus fails to bind all concerned persons by Sec 33 (abridged prospectus/application forms) and Sec 40 (stock exchange permission/bank a/c).', null, 'Forgetting that Sec 388 imports BOTH Sec 33 (application forms) AND Sec 40 (stock exchange listing) into foreign-company prospectuses.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 388 = Expert Unwithdrawn Written Consent + Binding Effect of Sec 33 & Sec 40.', 10, '388. Provisions as to expert''s consent and allotment.— (1) No person shall issue, circulate or
distribute in India any prospectus offering for subscription in securities of a company incorporated or to
be incorporated outside India, whether the company has or has not been established, or when formed will
or will not establish, a place of business in India,—

(a) if, where the prospectus includes a statement purporting to be made by an expert, he has not
given, or has before delivery of the prospectus for registration withdrawn, his written consent to the
issue of the prospectus with the statement included in the form and context in which it is included, or
there does not appear in the prospectus a statement that he has given and has not withdrawn his
consent as aforesaid; or
(b) if the prospectus does not have the effect, where an application is made in pursuance thereof,
of rendering all persons concerned bound by all the provisions of sections 33 and 40, so far as
applicable.
(2) For the purposes of this section, a statement shall be deemed to be included in a prospectus, if it is
contained in any report or memorandum appearing on the face thereof or by reference incorporated
therein or issued therewith.', false, '', 'Section 388 parallels Section 26(5) and Section 40 for foreign-company prospectuses circulated in India. A prospectus cannot include an expert''s statement (including in any attached/referenced report) unless the expert gave written consent, has not withdrawn it before ROC delivery, and the prospectus expressly states so; moreover, the prospectus must bind all parties to Sections 33 and 40.', 'Example 1 — Missing expert consent statement: Even if an engineer gave written consent for a foreign company''s Indian prospectus, failing to state on the prospectus that consent was given and not withdrawn violates Sec 388(1)(a).', 'MCQ on expert consent + Sec 33/40 applicability u/s 388.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (376, 88, 'Sec 389', 'Registration of Prospectus of Foreign Company (Rule 11)', 'Companies Act, 2013', '2026-27', null, '1. Before issuing/circulating/distributing in India a foreign-company prospectus (with or without Indian place of business):
2. (1) Deliver copy to ROC certified by CHAIRPERSON AND 2 OTHER DIRECTORS as approved by managing body resolution; (2) Prospectus must state on its face that copy was delivered; (3) Attach expert consent (Sec 388) + 5 Rule 11 documents: expert consent, MD/manager appointment contracts, material contracts within preceding 2 years (non-ordinary course), underwriting agreement, and power of attorney (if signed by agent).', null, 'Stating ''every director'' signs like Sec 26(4) — under Sec 389, the foreign prospectus copy delivered to ROC is certified by the CHAIRPERSON AND TWO OTHER DIRECTORS!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 389 = Chair + 2 Directors Certify -> Deliver ROC -> State on Face -> Attach Rule 11 (5 Docs: Consent, MD Contract, 2y Material Contracts, Underwriting, PoA).', 11, '389. Registration of prospectus.— No person shall issue, circulate or distribute in India any
prospectus offering for subscription in securities of a company incorporated or to be incorporated outside
India, whether the company has or has not established, or when formed will or will not establish, a place
of business in India, unless before the issue, circulation or distribution of the prospectus in India, a copy
thereof certified by the chairperson of the company and two other directors of the company as having
been approved by resolution of the managing body has been delivered for registration to the Registrar and
the prospectus states on the face of it that a copy has been so delivered, and there is endorsed on or
attached to the copy, any consent to the issue of the prospectus required by section 388 and such
documents as may be prescribed.', false, '', 'Section 389 governs pre-issue filing of any foreign company''s prospectus in India (even if it has no Indian place of business, as in Abroad Ltd). Before circulation, a copy certified by the Chairperson AND two other directors as approved by a managing-body resolution must be delivered to the Registrar (ROC New Delhi). The prospectus must state this delivery on its face and carry Rule 11 attachments: expert consents, MD/manager contracts, non-ordinary-course material contracts from the preceding 2 years, underwriting agreements, and any power of attorney.', 'Example 1 — No Indian branch prospectus: Abroad Ltd has no Indian office and wants to raise funds in India via prospectus; it must file the prospectus certified by its Chairperson + 2 directors with ROC New Delhi along with the 5 Rule 11 attachments u/s 389.', 'High-yield question on Chairperson + 2 directors certification and the 5 Rule 11 attachments.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (377, 88, 'Sec 390', 'Offer of Indian Depository Receipts (IDR — Rule 13)', 'Companies Act, 2013', '2026-27', null, '1. IDR (Rule 13): Instrument in the form of a depository receipt created by a Domestic Depository in India and authorised by a company incorporated outside India.
2. Central Govt may make rules for: offer of IDRs, prospectus/offer-letter disclosures, depository/custodian/underwriter handling, and sale/transfer/transmission of IDRs (alongside SEBI ICDR & RBI directions).', null, 'Confusing Sec 41 GDR (Indian company issuing receipts abroad) with Sec 390 IDR (foreign company issuing receipts in India via Domestic Depository).', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 390 IDR = Domestic Depository in India + Overseas Issuer + CG Rules (Rule 13) + SEBI/RBI.', 12, '390. Offer of Indian Depository Receipts.— Notwithstanding anything contained in any other law
for the time being in force, the Central Government may make rules applicable for—
(a) the offer of Indian Depository Receipts;
(b) the requirement of disclosures in prospectus or letter of offer issued in connection with Indian
Depository Receipts;
(c) the manner in which the Indian Depository Receipts shall be dealt with in a depository mode
and by custodian and underwriters; and
(d) the manner of sale, transfer or transmission of Indian Depository Receipts,
by a company incorporated or to be incorporated outside India, whether the company has or has not
established, or will or will not establish, any place of business in India.', false, '', 'Section 390 read with Rule 13 enables foreign companies to raise Indian rupee capital by issuing Indian Depository Receipts (IDRs) through a Domestic Depository in India, subject to Central Government rules, SEBI ICDR regulations, and RBI directions (as famously used by Standard Chartered PLC in 2010).', 'Example 1 — Foreign issuer in India: A UK bank issues IDRs listed on BSE/NSE through an Indian Domestic Depository under Sec 390 and Rule 13 (contrast Sec 41 GDR, where an Indian company issues abroad).', 'MCQ distinguishing IDR (Sec 390, foreign company in India) from GDR (Sec 41, Indian company abroad).', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (378, 88, 'Sec 391', 'Application of Sections 34 to 36 and Chapter XX (Winding Up)', 'Companies Act, 2013', '2026-27', null, '1. Sec 391(1): Sections 34 (Criminal misstatement), 35 (Civil misstatement), and 36 (Fraudulent inducement) apply to: (i) foreign-company prospectuses u/s 389, and (ii) IDR issues u/s 390.
2. Sec 391(2) (2017 Amendment): Subject to Sec 376, Chapter XX (Winding Up) applies mutatis mutandis to closure of an Indian place of business ONLY if the foreign company raised monies through offer/issue of securities under Chapter XXII that remain UNPAID or UNREDEEMED.', null, 'Applying Chapter XX winding-up to EVERY foreign company closing an Indian branch — since 2017, Sec 391(2) triggers ONLY if securities raised under Chapter XXII remain unpaid/unredeemed!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 391(1) = Sec 34-36 apply to Foreign Prospectus & IDR | Sec 391(2) = Chapter XX Winding-Up on Closure ONLY if Unpaid/Unredeemed Securities!', 13, '391. Application of sections 34 to 36 and Chapter XX.— (1) The provisions of sections 34 to 36
(both inclusive) shall apply to—
(i) the issue of a prospectus by a company incorporated outside India under section 389 as they
apply to prospectus issued by an Indian company;
(ii) the issue of Indian Depository Receipts by a foreign company.
(2) Subject to the provisions of section 376, the provisions of Chapter XX shall apply mutatis mutandis for closure of the place of business of a foreign company in India as if it were a company incorporated in India in case such foreign company has raised monies through offer or issue of securities under this Chapter which have not been repaid or redeemed.', true, 'Companies (Amendment) Act, 2017 substituted Sec 391(2) limiting Chapter XX (Winding Up) applicability on closure of Indian place of business to cases where the foreign company raised monies under Chapter XXII which remain unpaid/unredeemed.', 'Section 391 closes two critical investor-protection loops for foreign-company capital raises in India. First, Section 391(1) applies full prospectus misstatement and fraud-inducement liability (Sections 34, 35, and 36) to both foreign-company prospectuses (Section 389) and IDR issues (Section 390). Second, under the 2017-amended Section 391(2), Chapter XX winding-up provisions apply when closing an Indian place of business only if the foreign company still has unpaid or unredeemed securities raised under Chapter XXII.', 'Example 1 — Winding-up on branch closure: A foreign company that issued IDRs in India closes its Mumbai office before redeeming/repaying investors; Chapter XX winding-up applies u/s 391(2).', 'Tested on Sec 34–36 applicability to IDRs/prospectuses and the 2017 unpaid-securities condition in Sec 391(2).', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (379, 88, 'Sec 392', 'Punishment for Contravention (Chapter XXII)', 'Companies Act, 2013', '2026-27', null, '1. Without prejudice to Sec 391, if a foreign company contravenes Chapter XXII:
2. Foreign company: Fine Rs 1,00,000 to Rs 3,00,000 + continuing offence fine up to Rs 50,000 per day after the first.
3. Every officer of the foreign company in default: Fine Rs 25,000 to Rs 5,00,000 (imprisonment omitted by 2020 Amendment!).', null, 'Including 6 months'' imprisonment for officers u/s 392 (omitted by Companies Amendment Act, 2020!), or picking 5L max for the company (company max is 3L; officer max is 5L!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 392 = Foreign Co: 1L-3L + 50k/day | Officer: 25k-5L (No Jail).', 14, '392. Punishment for contravention.— Without prejudice to the provisions of section 391, if a
foreign company contravenes the provisions of this Chapter, the foreign company shall be punishable
with fine which shall not be less than one lakh rupees but which may extend to three lakh rupees and in
the case of a continuing offence, with an additional fine which may extend to fifty thousand rupees for
every day after the first during which the contravention continues and every officer of the foreign
company who is in default shall be punishable with imprisonment for a term which may extend to six
months or with fine which shall not be less than twenty-five thousand rupees but which may extend to
five lakh rupees, or with both.', false, '', 'Section 392 prescribes the general penalty whenever a foreign company breaches Chapter XXII (such as failing to file FC-1, FC-2, FC-3, FC-4, or prospectus documents). The foreign company faces a fine of Rs 1,00,000 to Rs 3,00,000 plus up to Rs 50,000 per day for continuing defaults, while every defaulting officer faces a fine of Rs 25,000 to Rs 5,00,000 (imprisonment was removed in 2020).', 'Example 1 — Late FC-1 filing: Morgen GmbH delays filing FC-1 beyond 30 days; punishable with Rs 1L–3L fine plus up to Rs 50,000/day, and officer fine Rs 25,000–5L u/s 392.', 'Very frequent MCQ testing the exact Rs 1L–3L (+ Rs 50k/day) company fine and Rs 25k–5L officer fine.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (380, 88, 'Sec 393', 'Company''s Failure to Comply Not to Affect Validity of Contracts', 'Companies Act, 2013', '2026-27', null, '1. Non-compliance with Chapter XXII does NOT affect the validity of any contract, dealing, or transaction entered into by the foreign company, NOR its liability to be sued thereon.
2. Disability: The defaulting foreign company CANNOT bring any suit, claim set-off, make counter-claim, or institute legal proceedings on that contract UNTIL it complies with Chapter XXII.', null, 'Calling contracts of an unregistered foreign company void — contracts are VALID and enforceable AGAINST the foreign company, only the company itself cannot sue until it complies!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 393 = Contract Valid & Can Be Sued; Foreign Co CANNOT Sue / Set-off / Counter-claim Until Complied!', 15, '393. Company''s failure to comply with provisions of this Chapter not to affect validity of
contracts, etc.— Any failure by a company to comply with the provisions of this Chapter shall not affect
the validity of any contract, dealing or transaction entered into by the company or its liability to be sued in

respect thereof, but the company shall not be entitled to bring any suit, claim any set-off, make any
counter-claim or institute any legal proceeding in respect of any such contract, dealing or transaction,
until the company has complied with the provisions of this Act applicable to it.', false, '', 'Section 393 prevents a non-compliant foreign company from escaping Indian contractual liabilities while simultaneously blocking it from using Indian courts until it regularises compliance. Failure to comply with Chapter XXII never invalidates any contract or shields the company from being sued; however, the company cannot file a suit, claim set-off, or raise a counter-claim until it complies.', 'Example 1 — One-way bar: An unregistered foreign company defaults on an Indian supplier''s invoice and sues a customer for receivables. The supplier CAN sue the foreign company, but the foreign company CANNOT sue the customer until it files FC-1 and complies u/s 393.', 'Tested via short case studies on whether an unregistered foreign company can be sued or sue in India.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (381, 88, 'Sec 393A', 'Exemptions Under Chapter XXII (IFSC)', 'Companies Act, 2013', '2026-27', null, '1. Central Government may by notification exempt any class of: (a) foreign companies, or (b) companies incorporated/to be incorporated outside India (with or without Indian place of business), from securities-offering, prospectus, and incidental requirements in International Financial Services Centres (IFSCs) under Sec 18 of the SEZ Act, 2005.', null, 'Thinking Sec 393A exempts foreign companies across all of India — it is specifically for offerings/prospectuses in IFSCs set up u/s 18 SEZ Act, 2005.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 393A = CG Exemption for Foreign Entities'' Securities/Prospectus in IFSC (GIFT City).', 16, '393A. Exemptions under this Chapter.—The Central Government may, by notification, exempt any class of—
(a) foreign companies;
(b) companies incorporated or to be incorporated outside India, whether the company has or has not established, or when formed may or may not establish, a place of business in India,
in so far as they relate to the offering for subscription in the securities, requirements related to the prospectus, and all matters incidental thereto in the International Financial Services Centres set up under section 18 of the Special Economic Zones Act, 2005.', true, 'Inserted by Companies (Amendment) Act, 2017 (w.e.f. 09-02-2018) empowering CG to exempt foreign companies/foreign-incorporated entities from prospectus/securities rules in IFSCs.', 'Section 393A (inserted by the 2017 Amendment) supports India''s International Financial Services Centres (such as GIFT City) by empowering the Central Government to exempt classes of foreign companies and overseas entities from Chapter XXII prospectus and securities-offering requirements when operating in an IFSC under Section 18 of the SEZ Act, 2005.', 'Example 1 — GIFT IFSC listing: A foreign issuer offering securities inside GIFT IFSC can avail Central Government exemptions u/s 393A.', 'MCQ on IFSC exemption scope u/s 393A.', '2026-11-25 06:55:56', '2026-12-07 14:05:56'),
  (385, 4, 'Sec 3(18) & 196-201', 'Concept of Tax Year, Partial Integration of Agricultural Income & Surcharge', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', 'Sec 2(45), 111A, 112, 112A', 'Under the Income-tax Act, 2025, ''Previous Year'' and ''Assessment Year'' are replaced by a single ''Tax Year'' (12-month financial year starting 1st April; for new business, from date of setting up to 31st March). Agricultural income is exempt under Sch II but partially integrated if: (i) Net agricultural income > Rs. 5,000 AND (ii) Non-agricultural total income > Basic Exemption Limit (Rs. 4L under Sec 202(1) / Rs. 2.5L old). Surcharge under Sec 202(1) is capped at 25% (10% >50L-1Cr, 15% >1Cr-2Cr, 25% >2Cr).', null, 'Writing ''A.Y. 2027-28'' or ''P.Y. 2026-27'' instead of ''Tax Year 2026-27'', or applying 37% surcharge under Sec 202(1) (37% applies only to old regime >5 Cr).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'One Year = Tax Year; Agri >5K + Non-Agri >BEL = Integrate!', 3, 'Under the Income-tax Act, 2025, ''Previous Year'' and ''Assessment Year'' are replaced by a single ''Tax Year'' (12-month financial year starting 1st April; for new business, from date of setting up to 31st March). Agricultural income is exempt under Sch II but partially integrated if: (i) Net agricultural income > Rs. 5,000 AND (ii) Non-agricultural total income > Basic Exemption Limit (Rs. 4L under Sec 202(1) / Rs. 2.5L old). Surcharge under Sec 202(1) is capped at 25% (10% >50L-1Cr, 15% >1Cr-2Cr, 25% >2Cr).', true, 'Dual concepts of Previous Year & Assessment Year are abolished and unified into ''Tax Year'' (Sec 3) effective 1-4-2026.', 'The Income-tax Act, 2025 uses one period where the old Act used two: the tax year.
What it does: a tax year is the 12-month financial year beginning on 1st April; for a person newly carrying on a business or profession, it runs from the date the business or profession is set up to the following 31st March.
Who it binds: every assessee, because every computation, return and due date is anchored to it.
Agricultural income: it is exempt under Schedule II, but it is partially integrated where net agricultural income is more than Rs. 5,000 and your non-agricultural total income is above the basic exemption limit (Rs. 4,00,000 under Sec 202(1), Rs. 2,50,000 under the old regime). Once both conditions hold, the agricultural income is brought in for the limited purpose of working out the rate of tax on your non-agricultural income, and it stays exempt.
Surcharge: under Sec 202(1) it is capped at 25 per cent, with 10 per cent above Rs. 50 lakh up to 1 crore, 15 per cent above 1 crore up to 2 crore and 25 per cent above 2 crore.
There is no 37 per cent surcharge under Sec 202(1).', 'Example 1 — Your tax year is 1st April 2026 to 31st March 2027, so you write Tax Year 2026-27 throughout your answer. An answer that still says previous year or assessment year will be marked wrong.
Example 2 — Net agricultural income of Rs. 60,000 with non-agricultural total income of Rs. 6,00,000 crosses both conditions (more than Rs. 5,000, and above the Rs. 4,00,000 basic exemption limit), so the agricultural income is partially integrated and your non-agricultural income is taxed at a higher rate than it would be on its own. If the same agricultural income came with non-agricultural income of only Rs. 3,50,000, there would be no integration at all.
Example 3 — Total income Rs. 2,50,00,000 under Sec 202(1). Slab tax is Rs. 70,80,000 (nil to Rs. 4,00,000, then 5% to 10% to 15% to 20% to 25% up to Rs. 24,00,000, and 30% on the Rs. 2,26,00,000 above it). Surcharge at the maximum 25 per cent is Rs. 17,70,000, and tax plus surcharge is Rs. 88,50,000.', 'ICAI tests whether you have absorbed the new vocabulary by asking you to state the tax year for a given period and to write Tax Year 2026-27 in place of P.Y. 2026-27 and A.Y. 2027-28. The second trap is applying 37 per cent surcharge, which does not exist under Sec 202(1), where the ceiling is 25 per cent.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (389, 9, 'Sec 196, 197 & 198', 'Special Capital Gains Tax Rates — 20% STCG, 12.5% LTCG & Rs. 1.25L Equity Exemption', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', 'Sec 111A, 112, 112A', 'Sec 196 (legacy 111A): STCG on STT-paid listed equity shares / equity-oriented MF / business trust taxed at 20%. Sec 197 (legacy 112): General LTCG taxed at 12.5% (no indexation, EXCEPT resident Individuals/HUFs selling land/building acquired BEFORE 23rd July 2024 pay lower of 12.5% without indexation OR 20% with indexation under Sec 197(3)). Sec 198 (legacy 112A): LTCG on STT-paid equity shares / equity MF taxed at 12.5% ONLY on gains EXCEEDING Rs. 1,25,000. Chapter VIII deductions are NOT allowed from Sec 196/197/198 CG, and Sec 156 rebate is barred on Sec 198.', null, 'Using old 15%/10%/1L rates instead of 20%/12.5%/1.25L, or forgetting the pre-23 July 2024 resident immovable property grandfathering option under Sec 197(3).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '196 = 20% Short; 197 = 12.5% Long (23-Jul-24 Shield); 198 = 1.25L Free + 12.5%', 2, 'Sec 196 (legacy 111A): STCG on STT-paid listed equity shares / equity-oriented MF / business trust taxed at 20%. Sec 197 (legacy 112): General LTCG taxed at 12.5% (no indexation, EXCEPT resident Individuals/HUFs selling land/building acquired BEFORE 23rd July 2024 pay lower of 12.5% without indexation OR 20% with indexation under Sec 197(3)). Sec 198 (legacy 112A): LTCG on STT-paid equity shares / equity MF taxed at 12.5% ONLY on gains EXCEEDING Rs. 1,25,000. Chapter VIII deductions are NOT allowed from Sec 196/197/198 CG, and Sec 156 rebate is barred on Sec 198.', false, '', 'Sec 196, Sec 197 and Sec 198 give three special rates for capital gains, each tied to a different kind of asset.
What it does: Sec 196 taxes short-term capital gains on listed equity shares, units of equity-oriented funds and units of business trusts traded with securities transaction tax at 20 per cent. Sec 197 taxes long-term capital gains at 12.5 per cent on any asset, without indexation. Sec 198 taxes long-term capital gains on such listed equity shares and equity-oriented funds at 12.5 per cent, and that charge bites only on the gain exceeding Rs. 1,25,000.
Who it binds: any assessee who has such a gain.
When it bites: on the transfer that produces the gain.
What happens: the gain is taxed at the flat rate, and the Chapter VIII deductions are not allowed against any of these gains.
The exception: a resident individual or HUF who sold land or building acquired before 23rd July 2024 may, under Sec 197(3), choose the lower of 12.5 per cent without indexation and 20 per cent with indexation. The rebate under Sec 156 is barred against the tax under Sec 198.', 'Example 1 — Short-term capital gain on listed equity shares traded with securities transaction tax is Rs. 50,000, the sale consideration being Rs. 3,00,000 and the cost Rs. 2,50,000. The tax under Sec 196 is 20 per cent of Rs. 50,000, that is Rs. 10,000.
Example 2 — Long-term capital gain on units of an equity-oriented fund is Rs. 2,00,000. The first Rs. 1,25,000 is outside the charge under Sec 198, and 12.5 per cent of the remaining Rs. 75,000 is Rs. 9,375.
Example 3 — A resident individual sells land acquired on 1 March 2023. The gain is Rs. 22,00,000 without indexation and Rs. 30,00,000 with indexation. Without indexation the tax is 12.5 per cent of Rs. 22,00,000, that is Rs. 2,75,000; with indexation it is 20 per cent of Rs. 30,00,000, that is Rs. 6,00,000. Sec 197(3) lets him take the lower, that is Rs. 2,75,000.', 'ICAI asks you to identify which of the three sections applies to a gain and to compute the tax, then tests the grandfathering option for property bought before 23rd July 2024. The trap is quoting the old 15 per cent, 10 per cent and Rs. 1,00,000 figures, and allowing Chapter VIII deductions or the Sec 156 rebate against these gains.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (390, 12, 'Sec 126 & 153', 'Health Insurance (Sec 126) & Consolidated Savings/Deposit Interest Deduction (Sec 153)', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', 'Sec 80D, 80TTA, 80TTB', 'Available ONLY when opting out of Sec 202(1): Sec 126 (legacy 80D): Health insurance premium (non-cash) + preventive health check-up (Rs. 5,000 cash allowed within overall cap) up to Rs. 25,000 (Rs. 50,000 if senior citizen) for self/spouse/dependent children + separate Rs. 25,000 (Rs. 50,000 if senior citizen) for parents; medical expenditure up to Rs. 50,000 for uninsured senior citizens. Sec 153 (merges 80TTA & 80TTB): Non-senior Individual/HUF gets deduction up to Rs. 10,000 on savings account interest; Resident Senior Citizen (>=60 yrs) gets up to Rs. 50,000 on BOTH savings & time/FD deposits with banks, co-op banks, or post office.', null, 'Allowing Sec 126 or Sec 153 under the default Section 202(1) regime, or treating Rs. 5,000 preventive check-up as over and above Rs. 25,000.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '126 = 25K+25K (50K Sr) Medical; 153 = 10K Savings / 50K Senior FD+Savings', 3, 'Available ONLY when opting out of Sec 202(1): Sec 126 (legacy 80D): Health insurance premium (non-cash) + preventive health check-up (Rs. 5,000 cash allowed within overall cap) up to Rs. 25,000 (Rs. 50,000 if senior citizen) for self/spouse/dependent children + separate Rs. 25,000 (Rs. 50,000 if senior citizen) for parents; medical expenditure up to Rs. 50,000 for uninsured senior citizens. Sec 153 (merges 80TTA & 80TTB): Non-senior Individual/HUF gets deduction up to Rs. 10,000 on savings account interest; Resident Senior Citizen (>=60 yrs) gets up to Rs. 50,000 on BOTH savings & time/FD deposits with banks, co-op banks, or post office.', false, '', 'What it does — Summarises two Old Regime deductions available only on opting out of Sec 202(1): health insurance/medical expenses (Sec 126) and savings/deposit interest (Sec 153).
Who it binds — Individuals and HUFs opting out of Sec 202(1); enhanced Sec 153 applies to resident senior citizens (60+).
When it bites — On paying non-cash health insurance premia, preventive check-ups, or uninsured senior medical expenses (Sec 126), or earning bank, co-operative bank, or post office interest (Sec 153).
What happens — Sec 126 allows up to Rs. 25,000 (Rs. 50,000 senior) for self/spouse/dependent children plus Rs. 25,000 (Rs. 50,000 senior) for parents; preventive check-up up to Rs. 5,000 (cash allowed) sits within the cap. Sec 153 allows up to Rs. 10,000 on savings interest (non-senior), or up to Rs. 50,000 on savings and time/FD interest (resident senior citizen).
The exception / carve-out — Neither applies under default Sec 202(1). Medical expenditure up to Rs. 50,000 is only for uninsured senior citizens.', 'Example 1 — In Tax Year 2026-27, a resident senior citizen opting out of Sec 202(1) pays Rs. 45,000 health insurance premium by bank transfer and Rs. 5,000 cash for a preventive health check-up, and earns Rs. 48,000 FD and savings interest. The taxpayer claims Rs. 50,000 under Sec 126 and Rs. 48,000 under Sec 153.', 'ICAI tests two frequent errors: allowing Sec 126 or Sec 153 under the default Sec 202(1) regime, and treating the Rs. 5,000 preventive health check-up as extra above Rs. 25,000/50,000 instead of within the overall limit.', '2026-11-26 15:45:49', '2026-12-22 13:48:09'),
  (391, 34, 'Sec 403-408 & 424', 'Advance Tax Liability (Rs. 10,000), 4 Instalments & Default Interest (234B/234C Eq)', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', 'Sec 208, 211, 234B, 234C', 'Sec 404: Advance tax is payable if estimated tax liability (after TDS/TCS) >= Rs. 10,000 (Exempt: resident senior citizen >=60 years having NO PGBP income). Sec 408 Instalments: 15 June >= 15%; 15 Sept >= 45%; 15 Dec >= 75%; 15 March = 100% (No interest if >=12% by Jun 15 & >=36% by Sep 15). Presumptive taxpayers under Sec 58 pay 100% by 15th March. Sec 424/425 (legacy 234B/234C): 1% p.m. simple interest on shortfall (<90% of assessed tax for Sec 424; 3 months per quarter & 1 month for Mar 15 for Sec 425).', null, 'Forgetting the 12%/36% tolerance buffer for June/September instalments or taxing a senior citizen without business income for advance tax.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '15-45-75-100 (12-36 buffer); >=10K pay; Senior non-PGBP exempt!', 7, 'Sec 404: Advance tax is payable if estimated tax liability (after TDS/TCS) >= Rs. 10,000 (Exempt: resident senior citizen >=60 years having NO PGBP income). Sec 408 Instalments: 15 June >= 15%; 15 Sept >= 45%; 15 Dec >= 75%; 15 March = 100% (No interest if >=12% by Jun 15 & >=36% by Sep 15). Presumptive taxpayers under Sec 58 pay 100% by 15th March. Sec 424/425 (legacy 234B/234C): 1% p.m. simple interest on shortfall (<90% of assessed tax for Sec 424; 3 months per quarter & 1 month for Mar 15 for Sec 425).', false, '', 'What it does — Sets the threshold, instalment schedule, and simple interest rules for advance tax (legacy sections 208, 211, 234B, and 234C).
Who it binds — Every assessee whose estimated tax liability after TDS/TCS is Rs. 10,000 or more, including section 58 presumptive taxpayers.
When it bites — Four cumulative instalments under section 408: at least 15% by 15th June, 45% by 15th September, 75% by 15th December, and the whole liability by 15th March.
What happens — Shortfall triggers 1% per month simple interest: under section 424 if paid tax is below 90% of assessed tax, and under section 425 for 3 months per earlier quarter plus 1 month for 15th March.
The exception / carve-out — Resident senior citizens aged 60 or more with no PGBP income are exempt. Presumptive taxpayers under section 58 pay the entire amount by 15th March. No deferment interest applies if at least 12% is paid by 15th June and 36% by 15th September.', 'Example 1 — For Tax Year 2026-27, a non-presumptive taxpayer has estimated tax liability after TDS of Rs. 2,00,000. She pays Rs. 26,000 (13%) by 15th June and Rs. 76,000 (38%) cumulatively by 15th September. Because she meets the 12% and 36% buffers, no deferment interest arises for those two instalments.', 'ICAI tests the 12% and 36% tolerance buffers for June and September, the 90% assessed-tax test under section 424, and the senior citizen exemption. Students frequently apply deferment interest on exact 15%/45% shortfalls or wrongly charge a senior citizen without business income.', '2026-11-26 15:45:49', '2026-12-22 13:48:09'),
  (394, 13, 'Sec 9(5) ECO & 2025 Updates', 'ECO Tax Liability (Local Delivery, Omnibus, Specified Premises & 18% Cab Renting)', 'CGST Act, 2017', 'May 2027', 'Notif 17/2017-CT(R)', 'Under Sec 9(5), ECO pays GST as deemed supplier on notified services: (a) Passenger transport via radio-taxi/motorcab/maxicab/motorcycle/omnibus EXCEPT omnibus provided by a COMPANY (company pays itself); (b) Hotel accommodation UNLESS supplier is liable u/s 22(1); (c) Housekeeping (plumbing/carpentry) UNLESS supplier liable u/s 22(1); (d) Restaurant service OTHER THAN at ''Specified Premises'' (hotel with declared/preceding-FY tariff > Rs. 7,500/unit/day; July 2026 Corrigendum clarifies premises & amendment of registration); (e) Local delivery services through ECO UNLESS supplier is liable u/s 22(1). Renting passenger motor vehicle with fuel: 5% (limited same-line ITC) or 18% (full ITC, increased from 12%).', null, 'Making ECO pay GST on omnibus operated by a company, or treating local delivery through ECO as exempt GTA service.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '9(5) ECO = Ride (not Co. Bus), Hotel, Plumber, Restro (not >7.5K), Local Delivery!', 2, 'Under Sec 9(5), ECO pays GST as deemed supplier on notified services: (a) Passenger transport via radio-taxi/motorcab/maxicab/motorcycle/omnibus EXCEPT omnibus provided by a COMPANY (company pays itself); (b) Hotel accommodation UNLESS supplier is liable u/s 22(1); (c) Housekeeping (plumbing/carpentry) UNLESS supplier liable u/s 22(1); (d) Restaurant service OTHER THAN at ''Specified Premises'' (hotel with declared/preceding-FY tariff > Rs. 7,500/unit/day; July 2026 Corrigendum clarifies premises & amendment of registration); (e) Local delivery services through ECO UNLESS supplier is liable u/s 22(1). Renting passenger motor vehicle with fuel: 5% (limited same-line ITC) or 18% (full ITC, increased from 12%).', true, 'Local delivery services through ECO added under Sec 9(5); omnibus by a company excluded from ECO (company pays); Renting of passenger motor vehicle with full ITC raised from 12% to 18% (Notif 15/2025).', 'Sec 9(5), read with the 2025 updates, keeps the ECO in the tax net on five notified categories of services.
What it does: the ECO is a deemed supplier on the notified intra-State services and pays GST on them; separately, renting out a passenger motor vehicle with fuel is taxed at 5 per cent with limited credit on the same line or at 18 per cent with full credit, raised from 12 per cent.
Who it binds: the ECO, and the person renting out the passenger motor vehicle with fuel.
When it bites: when the ECO intermediates passenger transport, hotel accommodation, housekeeping, restaurant service or local delivery, or when a passenger vehicle is rented with fuel.
What happens: the ECO pays the GST as the deemed supplier and registers under Sec 24(iv) irrespective of turnover; the renter charges GST at the rate of his chosen option.
The exception: an omnibus provided by a company is excluded, the company paying itself; hotel accommodation, housekeeping and local delivery are outside where the actual supplier is liable to register under Sec 22(1); restaurant service at specified premises with a tariff above Rs. 7,500 a day is outside.', 'Example 1 — A renter charges Rs. 10,000 for a passenger car hired with fuel. At 5 per cent the tax is Rs. 500 and the credit is limited to the same line; at 18 per cent the tax is Rs. 1,800 with full credit. Before the 2025 change the higher rate was 12 per cent, which on Rs. 10,000 came to Rs. 1,200.
Example 2 — A hotel whose declared tariff for the preceding financial year was Rs. 9,000 per unit per day serves restaurant orders through an app. The premises are specified premises above the Rs. 7,500 threshold, so the ECO does not pay GST on that restaurant service and the hotel charges it on its own invoice.
Example 3 — A company operates its own omnibus and sells seats through an app. Since the omnibus is provided by a company, the ECO does not pay GST as deemed supplier; the company charges the GST itself on the passenger transport.', 'ICAI frames this as the ECO deemed-supplier list with its carve-outs, together with the rate question on passenger motor vehicles rented with fuel. The trap is charging 12 per cent with full credit where the current rate for that option is 18 per cent, and pulling a company-run omnibus into the ECO''s liability.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (395, 55, 'Notif 12/2017 Entries 36C-36E', 'New GST Exemptions — Individual/Family Life & Health Insurance (Eff. 22.09.2025)', 'CGST Act, 2017', 'May 2027', 'Notif 12/2017-CT(R)', 'New Exemptions under Notification 12/2017-CT(R) w.e.f. 22.09.2025: • Entry 36C: Life insurance services provided to an individual or individual + family (where insured is NOT a group). • Entry 36D: Health insurance services (medical, sickness, personal accident) provided to an individual or individual + family (NOT a group). • Entry 36E: Reinsurance of services in 36C or 36D. Note: Employer-employee group policies and non-employer affinity groups remain TAXABLE.', null, 'Exempting employer-sponsored group medical insurance (only non-group individual/family policies are exempt under 36C/36D!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AMENDMENT', '36C-36D-36E = Individual/Family Life, Health & Reinsurance Tax-Free!', 2, 'New Exemptions under Notification 12/2017-CT(R) w.e.f. 22.09.2025: • Entry 36C: Life insurance services provided to an individual or individual + family (where insured is NOT a group). • Entry 36D: Health insurance services (medical, sickness, personal accident) provided to an individual or individual + family (NOT a group). • Entry 36E: Reinsurance of services in 36C or 36D. Note: Employer-employee group policies and non-employer affinity groups remain TAXABLE.', true, 'Effective 22.09.2025, Entries 36C, 36D & 36E exempt individual & family life insurance, health insurance, and their reinsurance from GST.', 'Entries 36C, 36D and 36E, effective 22 September 2025, exempt insurance services provided to individuals and families rather than to groups.
What it does: life insurance and health insurance services supplied to an individual, or to an individual along with his family, are exempt, and so is the reinsurance of those services; health insurance here covers medical, sickness and personal accident risk.
Who it binds: the insurer and the reinsurer, and the policyholder, who is now an individual or a family.
When it bites: from 22 September 2025, on every such insurance or reinsurance supply.
What happens: no GST is payable on the premium or on the reinsurance charge for those policies.
The exception: it is not a group exemption. Employer-employee group policies and affinity groups that are not employer-sponsored remain taxable, and so is any policy where the insured is a group.', 'Example 1 — An individual buys a life insurance policy on his own life; the service is exempt under Entry 36C. The same insurer issues a group life policy to an employer for its employees; the policy is a group policy and remains taxable.
Example 2 — A family takes health insurance covering medical, sickness and personal accident risk for all members; the service is exempt under Entry 36D. A trade association takes a group health policy for its members, which is an affinity group and not employer-sponsored, so it remains taxable.
Example 3 — A reinsurer re-insures a life insurance policy issued under Entry 36C; the reinsurance service is exempt under Entry 36E, and the same treatment follows for reinsurance of a health insurance policy under Entry 36D.', 'ICAI asks you to place a policy on the exempt side or the taxable side, with the status of the insured as the deciding fact. The trap is exempting an employer-employee group policy or an affinity group policy simply because the individual ultimately benefits from it.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (396, 57, 'Sec 15(3)(b) & Sec 34 (FA 2026)', 'Post-Supply Discounts & Credit Notes (Finance Act 2026 Prior-Agreement Removal)', 'CGST Act, 2017', 'May 2027', 'Sec 15(3)(b) & 34(1)', '1. Finance Act, 2026 substituted Section 15(3)(b) and amended Section 34(1) of the CGST Act.
2. The value of supply shall not include a discount given after the supply is effected where a GST credit note under Section 34 is issued by the supplier for that discount.
3. The recipient must reverse the input tax credit attributable to that discount, and both conditions must be satisfied.
4. The earlier conditions of a prior discount agreement at or before the supply and of invoice-level linkage have been removed.
5. A commercial or financial credit note without GST adjustment under Circular 251/08/2025 leaves the original tax unaltered and the recipient keeps the full input tax credit.', null, 'Testing old law that post-supply discounts without a prior agreement can never be excluded under Sec 15(3)(b)—Finance Act 2026 removed that condition!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AMENDMENT', 'FA26 15(3)(b): Drop Old Agreement -> Issue GST CN + Recipient Reverses ITC!', 1, 'Under Finance Act, 2026 amended Section 15(3)(b) & Section 34(1): Value of supply shall NOT include any discount given AFTER supply if: (1) a GST Credit Note under Sec 34 is issued by the supplier for such discount, AND (2) input tax credit attributable to such discount has been reversed by the recipient. Pre-existing prior agreement and invoice-level linking requirement in Sec 15(3)(b) have been removed! Distinguish from commercial/financial credit notes (Circular 251/08/2025): if supplier issues commercial credit note WITHOUT reducing GST, recipient keeps full ITC.', true, 'Finance Act, 2026 substituted Sec 15(3)(b) and amended Sec 34(1): post-supply discounts no longer require an agreement before/at time of supply—only a GST Credit Note + recipient ITC reversal!', 'What it does: Finance Act, 2026 rewrote the test for excluding a discount granted after the supply from the value of supply, and linked that test to the credit note procedure in Section 34(1).
Who it binds: The supplier who issues the discount and the recipient who has taken credit on the original invoice.
When it bites: From 1 November 2026, whenever a post-supply discount is given and the supplier wants to reduce the tax already charged.
What happens: The value of supply does not include the discount if two conditions hold together, namely that the supplier issues a GST credit note under Section 34 for that discount and that the recipient reverses the input tax credit attributable to the discount.
The change: The earlier requirements of a prior discount agreement at or before the supply and of invoice-to-invoice linkage have been removed, so a post-supply discount is no longer disqualified for want of those documents.
The carve-out: A commercial or financial credit note issued without adjusting GST, as allowed by Circular 251/08/2025, is a different instrument. There the original tax is unaltered and the recipient keeps the full input tax credit.', 'Example 1 - A supplier invoices Rs. 1,00,000 plus GST at 18 per cent and later grants a discount of Rs. 15,000. Under the amended Section 15(3)(b) the supplier needs only to issue a Section 34 GST credit note for Rs. 15,000, on which GST of Rs. 2,700 is reversed, and the recipient reverses input tax credit of Rs. 2,700. No prior agreement and no invoice linkage is required, so the discount of Rs. 15,000 is excluded from the value of supply.
Example 2 - The same supplier communicates the Rs. 15,000 discount through a commercial credit note that leaves GST untouched, as Circular 251/08/2025 permits. GST of Rs. 2,700 remains payable on the original invoice and the recipient retains its input tax credit of Rs. 2,700 without reversal.', 'ICAI sets out a post-supply discount and asks whether it can be excluded from value of supply. The trap is testing the old law and stating that a prior agreement at or before the supply is indispensable, or overlooking that the two conditions of a Section 34 credit note and recipient reversal must both be satisfied.', '2026-11-26 15:45:49', '2026-12-04 16:42:13'),
  (397, 58, 'Sec 20 ISD & Rule 39', 'Mandatory Input Service Distributor (ISD) for Common Input Services Across Branches', 'CGST Act, 2017', 'May 2027', 'Sec 2(61), Sec 20', '1. Where the Head Office receives invoices for common input services, including services taxable under reverse charge in Section 9(3) or Section 9(4), and these are attributable to distinct persons such as branches holding separate GSTINs under the same PAN, the Head Office must compulsorily register as an Input Service Distributor.
2. The Head Office distributes the input tax credit to the recipient units through an ISD invoice in proportion to the turnover of each unit in the relevant period.
3. The ISD furnishes the monthly return in Form GSTR-6 by the 13th of the following month.
4. Services generated internally by Head Office employees are settled by cross-charge and not through the ISD mechanism.', null, 'Using normal tax invoice cross-charge for third-party common vendor bills instead of mandatory ISD distribution.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Third-Party Common Service -> Mandatory ISD; Internal Staff -> Cross-Charge!', 4, 'Under amended Section 2(61) and Section 20 of CGST Act: Where a Head Office receives invoices for common input services (including services taxable under RCM u/s 9(3)/9(4)) that are attributable to distinct persons (other GSTIN branches under same PAN), the Head Office MUST compulsorily register as an ISD and distribute the ITC via ISD Invoice in proportion to turnover of each recipient unit in the relevant period. Internally generated services by HO employees still use cross-charge.', true, 'Mandatory ISD mechanism for common input services (including RCM services) attributable to distinct persons (branches with same PAN) eff. 1-4-2025.', 'What it does: It routes input tax credit on common input services to the units that actually use them, so that no unit is left holding credit it cannot use.
Who it binds: A Head Office that receives third-party invoices for common input services attributable to distinct persons, typically branch units holding separate GSTINs under the same PAN.
When it bites: Whenever such invoices are received, and in the amended scheme this includes services taxable under reverse charge in Section 9(3) or Section 9(4).
What happens: The Head Office must compulsorily register as an Input Service Distributor, take the credit in the ISD invoice and distribute it to the recipient units in proportion to the turnover of each unit in the relevant period. The ISD files the monthly return in Form GSTR-6 by the 13th of the following month.
The carve-out: Services that the Head Office itself provides to its branches, such as staff salaries, are not ISD cases. Those continue to be settled by cross-charge on a normal tax invoice.', 'Example 1 - The Head Office pays a vendor Rs. 1,00,000 for common input services, on which GST of Rs. 18,000 is charged, and the services are used by three branches with separate GSTINs under the same PAN. The Head Office must register as an ISD and distribute the credit of Rs. 18,000 through the ISD invoice in proportion to turnover, so a branch with turnover of Rs. 50 lakh out of Rs. 100 lakh takes Rs. 9,000, one with Rs. 30 lakh takes Rs. 5,400 and one with Rs. 20 lakh takes Rs. 3,600.
Example 2 - The Head Office''s own employees provide internal accounting support to the branches. This is an internal supply, so no ISD registration and no ISD invoice arise. The Head Office raises a normal tax invoice and the branches take credit on it under the cross-charge.', 'ICAI asks how credit on common third-party services reaches the branches and whether reverse charge services are covered. The trap is using a normal tax invoice and cross-charge for third-party common vendor bills where the ISD route is mandatory, and missing that internally generated services still go by cross-charge.', '2026-11-26 15:45:49', '2026-12-04 16:42:13'),
  (398, 59, 'Sec 22-25 & Rule 14A', 'GST Registration Thresholds, Compulsory Cases (Sec 24) & Rule 14A Fast-Track', 'CGST Act, 2017', 'May 2027', 'Sec 22, 23, 24, Rule 9A/14A', '1. The Section 22 aggregate turnover limit is Rs. 40 lakh for a supplier of only goods, and Rs. 20 lakh for a supplier of services or of both goods and services.
2. Lower figures apply in the special Union Territories, namely Rs. 20 lakh for goods in Arunachal Pradesh, Manipur, Meghalaya, Mizoram, Nagaland, Puducherry, Sikkim, Telangana, Tripura and Uttarakhand, and Rs. 10 lakh for services or mixed supplies in Manipur, Mizoram, Nagaland and Tripura.
3. Registration under Section 24 is compulsory, with no turnover threshold, for inter-state supply of taxable goods, and for casual registration and registration for non-resident taxable persons.
4. Section 24 also makes registration compulsory for a recipient of services liable under reverse charge, for an electronic commerce operator under Section 52, and for a person supplying goods through an electronic commerce operator, unless turnover is within the threshold and the intra-state simplified exemption applies.
5. Inter-state supply of services continues to enjoy the Section 22 threshold of Rs. 20 lakh, or Rs. 10 lakh in Manipur, Mizoram, Nagaland and Tripura.
6. Rules 9A and 14A provide for electronic grant of registration by the Common Portal on Aadhaar authentication, with Rule 14A granting it within 3 working days where B2B output tax does not exceed Rs. 2.5 lakh per month.
7. Only one registration is allowed per State.', null, 'Applying compulsory Sec 24 registration to inter-state supply of SERVICES (inter-state services enjoy the Rs. 20L/10L threshold!) or missing Manipur/Mizoram/Nagaland/Tripura at Rs. 10L.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '40L Goods / 20L Services (MMNT 10L); Rule 14A = 2.5L/mo in 3 Days!', 2, 'Sec 22 Aggregate Turnover limits: • Exclusive Goods: Rs. 40 Lakh (Rs. 20L in Arunachal, Manipur, Meghalaya, Mizoram, Nagaland, Puducherry, Sikkim, Telangana, Tripura, Uttarakhand) • Services / Mixed: Rs. 20 Lakh (Rs. 10L in Manipur, Mizoram, Nagaland, Tripura). Sec 24 Compulsory Registration (no threshold): Inter-state supply of taxable goods (services up to 20L/10L exempt!), Casual/NRTP, RCM recipient, ECO u/s 52, persons supplying goods through ECO (unless turnover <= threshold & intra-state simplified exemption). Rule 9A & 14A: Electronic grant within 3 working days via Aadhaar auth (Rule 14A if B2B output tax <= Rs. 2.5L/month; single registration per State).', true, 'Notif 18/2025 CT introduced Rule 14A (eff. 01.11.2025): 3-working-day Aadhaar-based electronic registration for suppliers whose B2B output tax liability <= Rs. 2.5 Lakh/month.', 'What it does: Section 22 sets the turnover limits for registration, Section 24 lists the situations where registration is compulsory whatever the turnover, and Rules 9A and 14A set the electronic grant route.
Who it binds: Any person making taxable supplies in India, or receiving supplies on which tax is liable under reverse charge.
When it bites: For supplies of goods alone the aggregate turnover limit is Rs. 40 lakh, and for services or a mix of goods and services it is Rs. 20 lakh, with lower figures in the special Union Territories.
What happens: Below the applicable limit registration is optional; on crossing it registration becomes necessary, and a person liable under Section 24 must register regardless of turnover.
The carve-outs that matter: Inter-state supply of services still enjoys the Rs. 20 lakh limit, or Rs. 10 lakh in Manipur, Mizoram, Nagaland and Tripura, and a person supplying goods through an electronic commerce operator is outside Section 24 where turnover is within the threshold and the intra-state simplified exemption applies.
The fast track: Where B2B output tax does not exceed Rs. 2.5 lakh a month, Rule 14A grants registration electronically within 3 working days on Aadhaar authentication, and Rule 9A deals with low-risk applicants.', 'Example 1 - A service provider in Maharashtra has aggregate turnover of Rs. 18 lakh for the year and makes only intra-state supplies. The Section 22 limit for services is Rs. 20 lakh, so the turnover does not call for registration and the supplies can continue without it.
Example 2 - A trader in Punjab makes aggregate turnover of Rs. 45 lakh on goods and supplies buyers in Rajasthan. The goods limit of Rs. 40 lakh is crossed, and the supply is inter-state, so registration is compulsory under Section 24 on both counts.
Example 3 - A supplier of services in Manipur has aggregate turnover of Rs. 12 lakh and serves only intra-state buyers. The services limit in Manipur is Rs. 10 lakh, so the threshold is crossed and registration becomes necessary.', 'ICAI mixes the threshold table with the compulsory cases and the fast-track rules. The traps are reading inter-state supply of services into Section 24 when it still enjoys the threshold, missing the lower Rs. 10 lakh limit in Manipur, Mizoram, Nagaland and Tripura, and overlooking that Rule 14A needs B2B output tax within Rs. 2.5 lakh a month.', '2026-11-26 15:45:49', '2026-12-04 16:42:13'),
  (399, 60, 'Sec 31 & E-Invoicing', 'Tax Invoice Time Limits, E-Invoicing (Rs. 5 Cr) & Revised Invoice Rules', 'CGST Act, 2017', 'May 2027', 'Sec 31, Rule 46, 48(4)', '1. Section 31 requires a tax invoice before or at the time of removal of goods where the supply involves movement of goods.
2. For other goods, the tax invoice must be issued before or at the time of delivery.
3. For a continuous supply of goods, the tax invoice must be issued before or at each successive statement or payment.
4. For services, the tax invoice must be issued within 30 days from the date of supply, and within 45 days for banks, non-banking financial companies and insurers.
5. Under Rule 48(4), e-invoicing is mandatory for business-to-business supplies and exports where aggregate turnover in any preceding financial year from 2017-18 onwards exceeded Rs. 5 crore.
6. E-invoicing does not apply to a Government department, a local authority, a unit in a Special Economic Zone, a banking or insurance company, a goods transport agency, a passenger transport service provider and a multiplex.
7. A dynamic QR code is required on a tax invoice for business-to-consumer supplies where turnover exceeds Rs. 500 crore.', null, 'Checking only immediately preceding FY for the Rs. 5 Crore e-invoicing threshold—if turnover exceeded Rs. 5 Cr in ANY year since 2017-18, e-invoicing applies!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Goods = Removal/Delivery; Service = 30d (45d Bank); E-Invoice = 5 Cr Any Year!', 1, 'Sec 31 Time limits for Tax Invoice: • Goods involving movement: Before/at time of removal • Other goods: Before/at delivery • Continuous supply of goods: Before/at each successive statement or payment • Services: Within 30 days from supply (45 days for Banks/NBFCs/Insurers). E-Invoicing (Rule 48(4)): Mandatory for B2B/Exports if aggregate turnover in ANY preceding FY from 2017-18 onwards exceeded Rs. 5 Crore (Exempt: Govt Dept, Local Authority, SEZ Unit, Banking/Insurance, GTA, Passenger Transport, Multiplex). Dynamic QR Code for B2C if turnover > Rs. 500 Cr.', false, '', 'What it does: Section 31 fixes the latest moment at which you must issue a tax invoice, and Rule 48(4) decides who has to generate that invoice electronically.
Who it binds: Every registered person issuing a tax invoice, and the business-to-business or export supplier whose turnover crosses the e-invoice ceiling.
When it bites: For goods involving movement, the tax invoice must be issued before or at the time of removal from the seller''s place of business; for other goods, before or at the time of delivery; for a continuous supply of goods, before or at each successive statement or payment; for services, within 30 days from the date of supply, and within 45 days for banks, non-banking financial companies and insurers.
What happens: The invoice has to be issued inside that window, and where the e-invoice ceiling applies the invoice is generated in electronic form so that it can be reported.
The e-invoice test: E-invoicing applies where aggregate turnover in any preceding financial year from 2017-18 onwards exceeded Rs. 5 crore, and the test is not confined to the immediately preceding year.
The carve-outs: Government departments, local authorities, a unit in a Special Economic Zone, banking or insurance companies, goods transport agencies, passenger transport service providers and multiplexes are outside the e-invoice requirement, while a dynamic QR code is needed on business-to-consumer invoices where turnover exceeds Rs. 500 crore.', 'Example 1 - A supplier of services bills a client for a supply made on 20 March. The tax invoice must be issued within 30 days from the date of supply, so the last date is 19 April. If the client is a bank, a non-banking financial company or an insurer, the window is 45 days and the last date is 4 May.
Example 2 - A supplier of goods had aggregate turnover of Rs. 6 crore in 2018-19 and Rs. 1 crore in the immediately preceding year. E-invoicing still applies to business-to-business supplies and exports, because the test looks to any preceding financial year from 2017-18 onwards and that year exceeded Rs. 5 crore.
Example 3 - A business-to-consumer supplier with turnover of Rs. 600 crore must carry a dynamic QR code on its tax invoice, since the requirement begins above Rs. 500 crore of turnover.', 'ICAI asks you to fix the deadline for issuing the tax invoice and to test whether e-invoicing applies. The traps are checking only the immediately preceding year for the Rs. 5 crore test, treating the 45-day window as available to every service provider, and missing the dynamic QR code threshold of Rs. 500 crore.', '2026-11-26 15:45:49', '2026-12-04 16:42:13'),
  (400, 89, 'Sec 54(6) & 54(14) (FA 2026)', 'Refunds — 90% Provisional Refund for Inverted Duty & Zero-Rated Export Threshold Removal', 'CGST Act, 2017', 'May 2027', 'Sec 54', '1. Under Finance Act, 2026, Section 54(6) allows a provisional refund of 90 per cent within 7 days on a prima facie basis.
2. The 90 per cent provisional refund is now available not only for zero-rated supplies and supplies to a Special Economic Zone but also for refunds of unutilised input tax credit under the Inverted Duty Structure, in the first proviso to clause (ii) of Section 54(3).
3. Section 54(14) removes the minimum refund of Rs. 1,000 for refunds claimed on goods exported out of India where tax has been paid.
4. The general time limit for a refund claim is 2 years from the relevant date.', null, 'Stating that 90% provisional refund u/s 54(6) is available only for zero-rated exports—Finance Act 2026 extended it to Inverted Duty Structure!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AMENDMENT', 'FA26 Sec 54: 90% Quick Refund for Inverted Duty Too + No 1000 Bar on Tax-Paid Exports!', 2, 'Under Finance Act, 2026 amendments to Section 54: (1) Sec 54(6): 90% provisional refund within 7 days (on prima facie basis) is now available NOT ONLY for zero-rated exports/SEZ supplies, but ALSO for unutilised ITC refunds under Inverted Duty Structure (first proviso clause (ii) to Sec 54(3))! (2) Sec 54(14): Minimum refund bar of Rs. 1,000 will NOT apply to refunds claimed on goods exported out of India with payment of tax. General refund time limit: 2 years from relevant date.', true, 'Finance Act, 2026 amended Sec 54(6) to grant 90% provisional refund on inverted duty structure claims and amended Sec 54(14) to remove the Rs. 1,000 minimum refund bar for exports with payment of tax.', 'What it does: Section 54(6) decides how quickly a large part of a refund reaches you, and Section 54(14) sets the small-amount bar and the outer time limit for claims.
Who it binds: A person claiming refund of unutilised input tax credit, including under the Inverted Duty Structure, and a person exporting goods out of India after paying tax.
When it bites: On a claim that passes the prima facie test. Finance Act, 2026 has extended the 90 per cent provisional refund route beyond zero-rated supplies and supplies to a Special Economic Zone to refunds of unutilised input tax credit under the first proviso to clause (ii) of Section 54(3).
What happens: 90 per cent of the refund is released provisionally within 7 days on a prima facie basis, and the balance is settled after the claim is examined in full.
The change in Section 54(14): The minimum refund of Rs. 1,000 no longer applies to refunds claimed on goods exported out of India where tax has been paid, so a small claim on such exports is not to be rejected on the ground of its size.
The outer limit: A refund claim is to be made within 2 years from the relevant date.', 'Example 1 - A trader has unutilised input tax credit of Rs. 5,00,000 under the Inverted Duty Structure and the claim satisfies the prima facie test. Under the amended Section 54(6) the provisional route is available, so 90 per cent of Rs. 5,00,000, that is Rs. 4,50,000, is released within 7 days, and the balance of Rs. 50,000 is settled after scrutiny of the claim.
Example 2 - An exporter has a refund claim of Rs. 800 on goods exported out of India where tax was paid. The minimum refund of Rs. 1,000 under Section 54(14) does not apply to such exports, so the claim is not to be rejected because of its amount.', 'ICAI asks whether a claim attracts the 90 per cent provisional route and whether a small refund claim survives. The trap is stating that the provisional route is available only for zero-rated exports after the Finance Act, 2026 extended it to inverted duty claims, and applying the Rs. 1,000 bar to exports made with payment of tax.', '2026-11-26 15:45:49', '2026-12-04 16:42:13'),
  (401, 90, 'Sec 51 & Sec 52', 'GST TDS (2% above Rs. 2.5 Lakh) & ECO TCS (0.5%)', 'CGST Act, 2017', 'May 2027', 'Sec 51, 52', 'Sec 51 (GST TDS): Deducted at 2% (1% CGST + 1% SGST or 2% IGST) by Government, Local Authority, Govt Agencies, PSUs when total contract value (excluding GST) exceeds Rs. 2,50,000. Deposited via GSTR-7 by 10th of next month (No TDS if location of supplier and POS are in a different State from recipient registration). Sec 52 (GST TCS): Collected by Electronic Commerce Operators at 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) on net value of taxable supplies made through it where consideration is collected by ECO (does not apply to Sec 9(5) supplies). Filed via GSTR-8 by 10th of next month.', null, 'Including GST in the Rs. 2,50,000 contract threshold for Sec 51, or deducting TCS on Sec 9(5) services (ECO pays full tax on 9(5), so no TCS!), or quoting old 1% TCS rate instead of 0.5%.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'TDS 51 = 2% above 2.5L (10th); TCS 52 = 0.5% Net Supply (not 9(5))!', 2, 'Sec 51 (GST TDS): Deducted at 2% (1% CGST + 1% SGST or 2% IGST) by Government, Local Authority, Govt Agencies, PSUs when total contract value (excluding GST) exceeds Rs. 2,50,000. Deposited via GSTR-7 by 10th of next month (No TDS if location of supplier and POS are in a different State from recipient registration). Sec 52 (GST TCS): Collected by Electronic Commerce Operators at 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) on net value of taxable supplies made through it where consideration is collected by ECO (does not apply to Sec 9(5) supplies). Filed via GSTR-8 by 10th of next month.', false, '', 'What it does — Mandates GST TDS deduction by notified government buyers (Sec 51) and GST TCS collection by Electronic Commerce Operators (Sec 52).
Who it binds — Government bodies, local authorities, agencies, and PSUs for Sec 51; Electronic Commerce Operators (ECOs) collecting supplier consideration for Sec 52.
When it bites — Sec 51 bites when total contract value (excluding GST) exceeds Rs. 2,50,000. Sec 52 bites on net value of taxable supplies made through an ECO where consideration is collected by the ECO.
What happens — Sec 51 deducts 2% (1% CGST + 1% SGST or 2% IGST) and deposits via GSTR-7 by the 10th of the next month. Sec 52 collects 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) and files GSTR-8 by the 10th of the next month.
The exception / carve-out — No TDS applies if both supplier location and Place of Supply lie in a different State from the recipient''s registration; no TCS applies to Sec 9(5) supplies where the ECO itself pays the full tax.', 'Example 1 — A PSU signs a Rs. 2,40,000 + 18% GST (Rs. 2,83,200 gross) supply contract. Because value EXCLUDING GST is Rs. 2,40,000 (not exceeding Rs. 2,50,000), no Sec 51 TDS applies.
Example 2 — An ECO facilitates Rs. 4,00,000 of intra-State taxable supplies (non-9(5)) and collects consideration. Sec 52 TCS = 0.5% × 4,00,000 = Rs. 2,000 (Rs. 1,000 CGST + Rs. 1,000 SGST), reported in GSTR-8 by the 10th of next month.', 'ICAI tests three traps: excluding GST from the Rs. 2,50,000 TDS threshold, using the updated 0.5% TCS rate (not old 1%), and exempting Sec 9(5) supplies from TCS.', '2026-11-26 15:45:49', '2026-12-22 13:43:51'),
  (402, 37, 'COST-CLASS-CORE', 'Cost Classification: Sunk, Opportunity, Imputed, Relevant & Responsibility Centres', 'Cost Accounting Standards', 'May 2027', '', 'Cost Classification for decision-making: • Relevant Costs: Future incremental cash flows (differential cost & opportunity cost). • Irrelevant Costs: Sunk costs (past historical expenditure) & committed fixed costs. • Imputed (Notional) Costs: Hypothetical cost involving no cash outflow (rent on own premises, interest on own capital). • Responsibility Centres: Cost Centre (cost control), Revenue Centre (sales), Profit Centre (profit = rev - cost), Investment Centre (ROI & Residual Income). • Controllable vs Uncontrollable Costs (depends on management level & time horizon).', null, 'Including historical book value/sunk cost of existing machinery in replacement decisions instead of salvage value (opportunity inflow).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'FIC = Relevant (Future, Incremental, Cash); Sunk = Dead/Ignore!', 1, 'Cost Classification for decision-making: • Relevant Costs: Future incremental cash flows (differential cost & opportunity cost). • Irrelevant Costs: Sunk costs (past historical expenditure) & committed fixed costs. • Imputed (Notional) Costs: Hypothetical cost involving no cash outflow (rent on own premises, interest on own capital). • Responsibility Centres: Cost Centre (cost control), Revenue Centre (sales), Profit Centre (profit = rev - cost), Investment Centre (ROI & Residual Income). • Controllable vs Uncontrollable Costs (depends on management level & time horizon).', false, '', 'What it does — Separates costs that change a management decision from past or committed costs that do not.
Who it binds — Cost accountants and managers evaluating replacement, pricing, make-or-buy, or departmental performance.
When it bites — Whenever comparing two future courses of action or assigning accountability to a centre head.
What happens — Only future incremental cash flows and opportunity costs enter the decision sheet; historical sunk costs and committed fixed costs are excluded. Imputed costs (like rent on owned premises or interest on own capital) have no cash outflow yet reflect economic cost. Responsibility centres split into Cost (cost control), Revenue (sales), Profit (revenue minus cost), and Investment (ROI and Residual Income).
The exception / carve-out — A cost is controllable only relative to the manager''s authority level and time horizon.', 'Example 1 — A factory holds an old machine with a historical book value of Rs. 8 lakh that can be sold today as scrap for Rs. 1.5 lakh. In a replacement decision, the Rs. 8 lakh book value is a sunk cost and is ignored; the Rs. 1.5 lakh scrap inflow is relevant.
Example 2 — A branch manager who controls operating expenses and sales price but cannot approve capital expenditure runs a Profit Centre, not an Investment Centre.', 'ICAI tests whether students strip out historical book value and committed fixed costs in replacement cases and correctly distinguish imputed cost from sunk cost or Profit Centre from Investment Centre.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (403, 38, 'COST-STOCK-LEVELS', 'Inventory Stock Levels (ROL, Max, Min, Danger) & ABC / VED / JIT Controls', 'Cost Accounting Standards', 'May 2027', '', 'Key Stock Level Formulas: • Re-Order Level (ROL) = Max Consumption × Max Re-order Period (or Min Stock + Avg Consumption × Avg Lead Time). • Minimum Stock Level = ROL - (Normal Consumption × Normal Re-order Period). • Maximum Stock Level = ROL + ROQ (or EOQ) - (Min Consumption × Min Re-order Period). • Average Stock = (Min + Max)/2 OR Min + 0.5×ROQ. • Danger Level = Avg/Min Consumption × Emergency Lead Time. • Inventory Turnover Ratio = Cost of Material Consumed / Avg Stock.', null, 'Subtracting Max×Max instead of Min×Min in Maximum Stock Level, or using Normal instead of Max in ROL.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'ROL = Max×Max; Min = ROL - Avg×Avg; Max = ROL + EOQ - Min×Min!', 2, 'Key Stock Level Formulas: • Re-Order Level (ROL) = Max Consumption × Max Re-order Period (or Min Stock + Avg Consumption × Avg Lead Time). • Minimum Stock Level = ROL - (Normal Consumption × Normal Re-order Period). • Maximum Stock Level = ROL + ROQ (or EOQ) - (Min Consumption × Min Re-order Period). • Average Stock = (Min + Max)/2 OR Min + 0.5×ROQ. • Danger Level = Avg/Min Consumption × Emergency Lead Time. • Inventory Turnover Ratio = Cost of Material Consumed / Avg Stock.', false, '', 'What it does — Sets trigger quantities for raw material so production neither runs out of stock nor ties up excess working capital.
Who it binds — Stores managers, purchase teams, and cost accountants monitoring inventory control.
When it bites — Every time stock is ordered, received, or issued under variable usage rates and supplier lead times.
What happens — Re-Order Level (ROL) equals Max Consumption multiplied by Max Re-order Period (or Min Stock plus Avg Consumption times Avg Lead Time). Minimum Level equals ROL minus Normal Consumption times Normal Period. Maximum Level equals ROL plus ROQ (or EOQ) minus Min Consumption times Min Period. Average Stock is either (Min + Max)/2 or Min + 0.5×ROQ. Danger Level equals Avg or Min Consumption times Emergency Lead Time. Inventory Turnover Ratio is Material Consumed divided by Average Stock.
The exception / carve-out — If a question specifies ABC proportions, Category A holds high value in low quantity while Category C holds low value in high quantity.', 'Example 1 — Weekly usage ranges from 40 to 100 units (normal 70 units), lead time ranges from 2 to 4 weeks (normal 3 weeks), and ROQ is 300 units. ROL = 100 × 4 = 400 units. Min Level = 400 - (70 × 3) = 190 units. Max Level = 400 + 300 - (40 × 2) = 620 units. Average Stock = (190 + 620)/2 = 405 units.', 'ICAI traps students into subtracting Max×Max inside Maximum Stock Level instead of Min×Min, or using normal usage instead of maximum usage when calculating ROL.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (404, 39, 'COST-LABOUR-INCENTIVE', 'Halsey (50%) vs Rowan Bonus Plans & Labour Turnover Ratios (Separation/Replacement/Flux)', 'Cost Accounting Standards', 'May 2027', '', 'Incentive Earnings (T = Time Taken, S = Time Allowed, R = Rate/hr, Time Saved = S - T): • Halsey Plan (50%): Earnings = (T × R) + 50% × (S - T) × R. • Rowan Plan: Earnings = (T × R) + (T / S) × (S - T) × R. Notice Rowan bonus > Halsey when T < 0.5×S; equal at T = 0.5×S; Halsey > Rowan when T > 0.5×S! • Labour Turnover (on Avg Workers): Separation = Separations/Avg; Replacement = Replacements (excl. expansion)/Avg; Flux = (Sep + Repl)/Avg (or Sep + Accessions/Avg).', null, 'Including new workers hired for business expansion in Replacement Rate (only workers replacing separated workers count!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Halsey = Half Saved; Rowan = Ratio (T/S) × Saved; Expansion != Replacement!', 1, 'Incentive Earnings (T = Time Taken, S = Time Allowed, R = Rate/hr, Time Saved = S - T): • Halsey Plan (50%): Earnings = (T × R) + 50% × (S - T) × R. • Rowan Plan: Earnings = (T × R) + (T / S) × (S - T) × R. Notice Rowan bonus > Halsey when T < 0.5×S; equal at T = 0.5×S; Halsey > Rowan when T > 0.5×S! • Labour Turnover (on Avg Workers): Separation = Separations/Avg; Replacement = Replacements (excl. expansion)/Avg; Flux = (Sep + Repl)/Avg (or Sep + Accessions/Avg).', false, '', 'What it does — Computes bonus wages for time saved under Halsey and Rowan plans and measures workforce movement via turnover ratios.
Who it binds — Payroll and costing teams evaluating worker incentives and annual employee retention.
When it bites — When actual time taken (T) is less than time allowed (S), or when employees leave and join during a period.
What happens — Under Halsey (50%), earnings equal (T × R) + 50% × (S - T) × R. Under Rowan, earnings equal (T × R) + (T / S) × (S - T) × R. Because Rowan scales by T/S, Rowan pays a higher bonus when T exceeds half of S (T/S > 0.5), both match exactly when T equals 0.5 × S, and Halsey pays more when T is below half of S (T/S < 0.5). On average workers, Separation Rate is Separations/Avg, Replacement Rate is Replacements (excluding expansion)/Avg, and Flux Rate combines separations with replacements (or total accessions).
The exception / carve-out — New workers hired strictly for business expansion are excluded from the Replacement Rate numerator.', 'Example 1 — Time allowed (S) is 40 hours, time taken (T) is 30 hours, and wage rate (R) is Rs. 100/hr. Time saved is 10 hours. Halsey earnings = (30 × 100) + 50% × 10 × 100 = Rs. 3,500. Rowan earnings = (30 × 100) + (30/40) × 10 × 100 = Rs. 3,750. Since T/S = 0.75 > 0.5, Rowan pays Rs. 250 more.
Example 2 — If the worker finishes in 10 hours (T/S = 0.25 < 0.5), time saved is 30 hours: Halsey bonus = 0.5 × 30 × 100 = Rs. 1,500, while Rowan bonus = 0.25 × 30 × 100 = Rs. 750.', 'ICAI tests the crossover point (T = 50% of S) and tricks students into adding business expansion recruits inside the Replacement Rate formula.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (405, 61, 'COST-OH-REDISTRIBUTION', 'Secondary Distribution (Repeated vs Simultaneous Equation) & Machine Hour Rate', 'Cost Accounting Standards', 'May 2027', '', 'Service Dept Redistribution: • Non-Reciprocal: Direct or Step-Ladder (start with dept serving max others). • Reciprocal: Simultaneous Equation (solve X = OH_x + %Y, Y = OH_y + %X BEFORE distributing to Production), Repeated Distribution (iterate until negligible), or Trial & Error. Machine Hour Rate (MHR) = (Standing/Fixed Charges per period + Running/Variable Expenses per hour) / Effective Machine Hours (exclude normal idle/setup if non-productive, include if treated productive per question).', null, 'Charging normal setup time in MHR without checking whether the problem treats setup time as productive or unproductive, or forgetting abnormal under-absorption goes to Costing P&L.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Solve Reciprocal First (X = a + bY) -> Absorb -> Compare Actual vs Absorbed!', 2, 'Service Dept Redistribution: • Non-Reciprocal: Direct or Step-Ladder (start with dept serving max others). • Reciprocal: Simultaneous Equation (solve X = OH_x + %Y, Y = OH_y + %X BEFORE distributing to Production), Repeated Distribution (iterate until negligible), or Trial & Error. Machine Hour Rate (MHR) = (Standing/Fixed Charges per period + Running/Variable Expenses per hour) / Effective Machine Hours (exclude normal idle/setup if non-productive, include if treated productive per question).', false, '', 'What it does — Allocates service department overheads to production departments and converts total overhead into an hourly Machine Hour Rate (MHR).
Who it binds — Cost accountants preparing overhead absorption rates for machine-intensive factories.
When it bites — When service departments serve each other (reciprocal services) or when setting a per-hour absorption rate.
What happens — For non-reciprocal cases, use Direct or Step-Ladder distribution (starting with the service department serving the most others). For reciprocal services, solve Simultaneous Equations (X = OH_x + %Y and Y = OH_y + %X) before apportioning to production, or apply Repeated Distribution / Trial and Error until balances become negligible. MHR equals Standing (fixed) plus Running (variable) charges divided by Effective Productive Machine Hours. Under/Over Absorption equals Absorbed OH minus Actual OH.
The exception / carve-out — Normal setup or idle time enters the MHR denominator only if the problem treats that time as productive.', 'Example 1 — Service Dept X has primary OH of Rs. 20,000 and receives 10% of Y; Service Dept Y has primary OH of Rs. 10,000 and receives 20% of X. Equations: X = 20,000 + 0.1Y and Y = 10,000 + 0.2X. Substituting Y gives X = 20,000 + 1,000 + 0.02X, so 0.98X = 21,000 and X = Rs. 21,429; then Y = 10,000 + 0.2(21,429) = Rs. 14,286. Distribute these totals to production departments.', 'ICAI asks students to solve reciprocal service departments via simultaneous equations before absorption and checks whether abnormal under-absorption is transferred to Costing P&L.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (406, 64, 'COST-RECONCILE-INT', 'Non-Integrated Cost Ledger Control Accounts & Cost-Financial Profit Reconciliation', 'Cost Accounting Standards', 'May 2027', '', 'Non-Integrated System uses Cost Ledger Control A/c (General Ledger Adjustment A/c) instead of personal/cash accounts. Integrated System maintains one common ledger (no reconciliation needed). Reconciliation Rule (Starting with Costing Profit): ADD items that reduced Costing Profit more / increased Financial Profit (Over-absorption of OH, Opening Stock overvalued in Cost, Closing Stock undervalued in Cost, Pure Financial Incomes like dividend/rent). DEDUCT Under-absorption of OH, Pure Financial Expenses (goodwill written off, penalties, interest on debentures), Opening Stock undervalued / Closing Stock overvalued in Cost.', null, 'Reversing stock valuation signs: remember Higher Closing Stock INCREASES profit, so if Cost Closing Stock is higher, Cost Profit is overstated -> DEDUCT!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Cost Profit Base: Add (Over-Absorbed OH, Fin Income, High Open, Low Close)!', 1, 'Non-Integrated System uses Cost Ledger Control A/c (General Ledger Adjustment A/c) instead of personal/cash accounts. Integrated System maintains one common ledger (no reconciliation needed). Reconciliation Rule (Starting with Costing Profit): ADD items that reduced Costing Profit more / increased Financial Profit (Over-absorption of OH, Opening Stock overvalued in Cost, Closing Stock undervalued in Cost, Pure Financial Incomes like dividend/rent). DEDUCT Under-absorption of OH, Pure Financial Expenses (goodwill written off, penalties, interest on debentures), Opening Stock undervalued / Closing Stock overvalued in Cost.', false, '', 'What it does — Explains how non-integrated cost books maintain double entry without personal accounts and reconciles Costing Profit to Financial Profit.
Who it binds — Manufacturing entities keeping separate cost and financial ledgers.
When it bites — At period end when Costing Profit differs from Financial Profit due to valuation or pure financial items.
What happens — A non-integrated system replaces personal and cash accounts with the Cost Ledger Control Account (General Ledger Adjustment Account). An integrated system uses one common ledger and needs no reconciliation. Starting from Costing Profit, ADD over-absorbed overheads, pure financial incomes (dividend, rent), overvalued opening stock in Cost books, and undervalued closing stock in Cost books. DEDUCT under-absorbed overheads, pure financial expenses (goodwill written off, penalties, debenture interest), undervalued opening stock in Cost books, and overvalued closing stock in Cost books.
The exception / carve-out — Under an integrated accounting system, no profit reconciliation statement is prepared.', 'Example 1 — Costing Profit is Rs. 5,00,000. Over-absorption of OH is Rs. 20,000, pure dividend income is Rs. 15,000, goodwill written off is Rs. 40,000, and Closing Stock in Cost books is Rs. 10,000 higher than in Financial books. Financial Profit = 5,00,000 + 20,000 + 15,000 - 40,000 - 10,000 = Rs. 4,85,000.', 'ICAI reverses stock signs as the main trap: higher closing stock inflates profit, so when Cost Closing Stock exceeds Financial Closing Stock, you must deduct the difference from Costing Profit.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (407, 65, 'COST-EBQ-BATCH', 'Economic Batch Quantity (EBQ) & Unit Costing Fundamentals', 'Cost Accounting Standards', 'May 2027', '', 'Batch Costing treats a homogenous lot/batch as the cost unit (pharma, garments, fasteners). Economic Batch Quantity (EBQ) = sqrt((2 × D × S) / C), where D = Annual Demand, S = Setup cost per batch, C = Carrying cost per unit per annum. Note: If production is gradual (production rate P > demand rate d), adjusted carrying cost uses C × (1 - d/P). Optimal number of batches = D / EBQ; Cycle time between setups = 365 / (D/EBQ).', null, 'Using monthly demand with annual carrying cost—both D and C must match the exact same time period (per annum).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'EBQ = EOQ twin: replace Ordering Cost (O) with Setup Cost (S)!', 1, 'Batch Costing treats a homogenous lot/batch as the cost unit (pharma, garments, fasteners). Economic Batch Quantity (EBQ) = sqrt((2 × D × S) / C), where D = Annual Demand, S = Setup cost per batch, C = Carrying cost per unit per annum. Note: If production is gradual (production rate P > demand rate d), adjusted carrying cost uses C × (1 - d/P). Optimal number of batches = D / EBQ; Cycle time between setups = 365 / (D/EBQ).', false, '', 'What it does — Calculates the Economic Batch Quantity (EBQ) that minimizes combined annual setup cost and inventory carrying cost for batch production.
Who it binds — Industries producing homogenous lots such as pharma, garments, or fasteners.
When it bites — Whenever a factory runs discrete production batches rather than placing external purchase orders.
What happens — EBQ equals the square root of (2 × D × S) / C, where D is annual demand, S is setup cost per batch, and C is annual carrying cost per unit. Optimal number of batches per year equals D / EBQ, and cycle time between setups equals 365 / (D / EBQ). Where production is gradual at rate P greater than demand rate d, substitute adjusted carrying cost C × (1 - d/P).
The exception / carve-out — Both D and C must share the exact same time period (per annum); never mix monthly demand with annual carrying cost.', 'Example 1 — Annual demand D is 24,000 units, setup cost S is Rs. 1,200 per batch, and annual carrying cost C is Rs. 4 per unit. EBQ = sqrt((2 × 24,000 × 1,200) / 4) = sqrt(1,44,00,000) = 3,795 units (approx.). Optimal batches per year = 24,000 / 3,795 = 6.32 batches.', 'ICAI mixes monthly demand with annual carrying cost or asks for the gradual production adjustment factor (1 - d/P) in the carrying cost denominator.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (408, 66, 'COST-CONTRACT-PROFIT', 'Contract Costing — Work Certified, Retention Money, Escalation & Notional Profit', 'Cost Accounting Standards', 'May 2027', '', 'Contract Account collects all direct costs, sub-contract charges, and plant depreciation for long-term site contracts. • Value of Work Certified = Contract Price × % Certified. • Cash Received = Work Certified - Retention Money. • Work Uncertified = Cost incurred after last certification (valued at COST, never includes profit!). • Notional Profit = (Work Certified + Work Uncertified) - Cost of Work to Date. • Escalation Clause protects contractor against price hikes in material/labour above base price for actual standard quantity.', null, 'Valuing Work Uncertified at selling/contract price instead of cost, or omitting abnormal plant loss from Credit side of Contract A/c.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Certified @ Contract %, Uncertified @ COST, Notional = Value - Cost!', 1, 'Contract Account collects all direct costs, sub-contract charges, and plant depreciation for long-term site contracts. • Value of Work Certified = Contract Price × % Certified. • Cash Received = Work Certified - Retention Money. • Work Uncertified = Cost incurred after last certification (valued at COST, never includes profit!). • Notional Profit = (Work Certified + Work Uncertified) - Cost of Work to Date. • Escalation Clause protects contractor against price hikes in material/labour above base price for actual standard quantity.', false, '', 'What it does — Computes Notional Profit and balances on long-term site contracts using Work Certified, Work Uncertified, Retention Money, and Escalation Clauses.
Who it binds — Construction and engineering contractors executing multi-period contracts.
When it bites — At period end on incomplete contracts where architect certification covers only part of total work performed.
What happens — Value of Work Certified equals Contract Price multiplied by % Certified. Cash Received equals Work Certified minus Retention Money. Work Uncertified represents work completed after the last certification date and is valued strictly at cost (no profit element). Notional Profit equals (Work Certified + Work Uncertified) minus Cost of Work to Date. Estimated Profit equals Contract Price minus Total Estimated Cost. An Escalation Clause compensates the contractor for material or labour price hikes above the base rate for actual standard quantities.
The exception / carve-out — Abnormal loss of plant or material must be credited to the Contract Account separately so it does not inflate contract cost.', 'Example 1 — Contract Price is Rs. 50 lakh, work certified is 60% (Rs. 30 lakh), retention money is 20% of certified (so cash received is Rs. 24 lakh), cost of uncertified work is Rs. 3 lakh, and total cost incurred to date is Rs. 27 lakh. Notional Profit = (30,00,000 + 3,00,000) - 27,00,000 = Rs. 6,00,000.', 'ICAI frequently catches students valuing Work Uncertified at contract selling price instead of cost, or forgetting to credit abnormal plant losses to the Contract Account.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (409, 92, 'COST-BUDGET-FLEX', 'Flexible Budgets, Functional Budgets, Capacity Ratios & Zero-Based Budgeting (ZBB)', 'Cost Accounting Standards', 'May 2027', '', 'Flexible Budget separates Semi-Variable Costs using High-Low method: Variable Cost/unit = (Cost at High - Cost at Low) / (Units High - Units Low); Fixed Cost = Total Cost - (VC/unit × Units). Master Budget consolidates all functional budgets (Sales -> Production -> Material Purchase = Prod + Cl.FG - Op.FG, etc.). • Budget Ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity/Volume = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = Efficiency × Capacity. • ZBB justifies every rupee from zero base each cycle.', null, 'Mixing up Standard Hours for Actual Output vs Budgeted Hours in Capacity vs Efficiency ratios!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'E = SH/AH, C = AH/BH, Activity = SH/BH = E × C!', 1, 'Flexible Budget separates Semi-Variable Costs using High-Low method: Variable Cost/unit = (Cost at High - Cost at Low) / (Units High - Units Low); Fixed Cost = Total Cost - (VC/unit × Units). Master Budget consolidates all functional budgets (Sales -> Production -> Material Purchase = Prod + Cl.FG - Op.FG, etc.). • Budget Ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity/Volume = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = Efficiency × Capacity. • ZBB justifies every rupee from zero base each cycle.', false, '', 'What it does — Builds flexible budgets across multiple activity levels, computes core budget control ratios, and explains ZBB (starting each cycle from scratch).
Who it binds — Budgeting teams controlling costs when actual output differs from the original static budget.
When it bites — When splitting semi-variable costs via the High-Low method or evaluating departmental efficiency, capacity, and activity ratios.
What happens — Under High-Low, Variable Cost per unit equals (Cost at High - Cost at Low) / (Units High - Units Low), and Fixed Cost equals Total Cost minus (VC/unit × Units). Material Purchase Budget equals Production needed plus Closing FG minus Opening FG (adjusted for stock). Budget ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = (Efficiency × Capacity) / 100. ZBB justifies every rupee from scratch each cycle rather than rolling over historical spend.
The exception / carve-out — No historical baseline is carried forward automatically under ZBB.', 'Example 1 — At 1,000 units, semi-variable cost is Rs. 45,000; at 1,500 units, it is Rs. 60,000. Variable cost/unit = (60,000 - 45,000) / (1,500 - 1,000) = Rs. 30/unit. Fixed cost = 45,000 - (30 × 1,000) = Rs. 15,000.
Example 2 — Standard hours for actual output are 900, actual hours worked are 1,000, and budgeted hours are 1,200. Efficiency = 90%, Capacity = 83.33%, Activity = 900/1,200 = 75% (check: 90 × 83.33 / 100 = 75%).', 'ICAI tests whether students swap Standard Hours for Actual Output with Budgeted Hours when computing Capacity versus Efficiency ratios.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (410, 70, 'COST-VAR-OH', 'Variable & Fixed Overhead Variances (Expenditure, Volume, Efficiency, Capacity, Calendar)', 'Cost Accounting Standards', 'May 2027', '', 'Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH = Expenditure Variance [(SR - AR)×AH] + Efficiency Variance [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH = Expenditure Variance [Budgeted FOH - Actual FOH] + Volume Variance [(SH - BH)×SR]. FOH Volume Variance splits into: • Efficiency = (SH - AH)×SR • Capacity = (AH - Revised Budget Hrs)×SR • Calendar = (Revised BH - Original BH)×SR = (Actual Days - Budget Days)×Std FOH/day.', null, 'Using FOH Recovery Rate per unit instead of per hour when computing Efficiency/Capacity variances, or forgetting sign convention (Standard/Recovered - Actual = +ve Favorable!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Always Recovered minus Actual! FOH Volume = Eff + Cap + Cal!', 3, 'Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH = Expenditure Variance [(SR - AR)×AH] + Efficiency Variance [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH = Expenditure Variance [Budgeted FOH - Actual FOH] + Volume Variance [(SH - BH)×SR]. FOH Volume Variance splits into: • Efficiency = (SH - AH)×SR • Capacity = (AH - Revised Budget Hrs)×SR • Calendar = (Revised BH - Original BH)×SR = (Actual Days - Budget Days)×Std FOH/day.', false, '', 'What it does — Breaks Variable and Fixed Overhead variances into actionable spending, efficiency, capacity, and calendar components.
Who it binds — Management accountants diagnosing why actual factory overheads diverged from recovered standard overheads.
When it bites — At month or year end when comparing Recovered Overhead (SH × SR) against Actual Overhead.
What happens — Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH, split into Expenditure [(SR - AR)×AH] and Efficiency [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH, split into Expenditure [Budgeted FOH - Actual FOH] and Volume [(SH - BH)×SR]. FOH Volume Variance splits further into Efficiency [(SH - AH)×SR], Capacity [(AH - Revised BH)×SR], and Calendar [(Revised BH - Original BH)×SR or (Actual Days - Budget Days)×Std FOH/day].
The exception / carve-out — Under the Recovered minus Actual convention, a positive result is Favorable (F) and a negative result is Adverse (A).', 'Example 1 — Budgeted FOH is Rs. 1,00,000 for 2,000 budgeted hours (SR = Rs. 50/hr) over 25 budget days (Rs. 4,000/day). Actual days were 24, actual hours 1,950, standard hours for actual output 2,040, and actual FOH Rs. 1,03,000. Recovered FOH = 2,040 × 50 = Rs. 1,02,000. Total FOH Variance = 1,02,000 - 1,03,000 = Rs. 1,000 (A). Expenditure = 1,00,000 - 1,03,000 = Rs. 3,000 (A). Volume = (2,040 - 2,000) × 50 = Rs. 2,000 (F). Check: 3,000 (A) + 2,000 (F) = 1,000 (A). Calendar = (24 - 25) × 4,000 = Rs. 4,000 (A).', 'ICAI tests whether students mix up the recovery rate per unit versus per hour in Efficiency and Capacity variances, and checks consistent sign convention throughout the reconciliation.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (411, 91, 'COST-KEY-FACTOR', 'Marginal Costing Short-Term Decisions — Limiting/Key Factor, Make-or-Buy & Shutdown', 'Cost Accounting Standards', 'May 2027', '', 'Short-Term Managerial Decisions: (1) Limiting (Key) Factor (e.g., scarce machine hours or raw material): Rank products by Contribution PER UNIT OF KEY FACTOR (not contribution per unit or P/V ratio!). (2) Make or Buy: Compare Variable Cost to Make + Opportunity Cost of lost capacity vs Purchase Price (ignore unavoidable fixed costs). (3) Export / Special Order (spare capacity): Accept if Offer Price > Incremental Variable Cost (+ incremental specific fixed cost). (4) Shutdown Point = (Total Fixed Cost - Unavoidable/Shutdown Fixed Cost) / Contribution per unit.', null, 'Ranking products by contribution per unit or P/V ratio when machine hours or material kg are scarce!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Scarce Resource -> Maximize Contribution PER Key Factor!', 3, 'Short-Term Managerial Decisions: (1) Limiting (Key) Factor (e.g., scarce machine hours or raw material): Rank products by Contribution PER UNIT OF KEY FACTOR (not contribution per unit or P/V ratio!). (2) Make or Buy: Compare Variable Cost to Make + Opportunity Cost of lost capacity vs Purchase Price (ignore unavoidable fixed costs). (3) Export / Special Order (spare capacity): Accept if Offer Price > Incremental Variable Cost (+ incremental specific fixed cost). (4) Shutdown Point = (Total Fixed Cost - Unavoidable/Shutdown Fixed Cost) / Contribution per unit.', false, '', 'What it does — Guides short-term product mix, make-or-buy, special order, and temporary shutdown choices using marginal costing contribution.
Who it binds — Managers operating under scarce resource constraints or evaluating spare-capacity orders.
When it bites — When a limiting factor (machine hours, raw material kg, labour hours) caps output, or when deciding whether to manufacture internally or outsource.
What happens — For a Key Factor, rank products strictly by Contribution per unit of the limiting factor (not per unit or P/V ratio). For Make-or-Buy, compare Variable Cost to Make plus Opportunity Cost of lost capacity against Purchase Price; ignore unavoidable fixed costs. For a Special/Export Order using spare capacity, accept if Offer Price exceeds Incremental Variable Cost plus any incremental specific fixed cost. Shutdown Point equals (Total Fixed Cost - Unavoidable Shutdown Fixed Cost) divided by Contribution per unit.
The exception / carve-out — Unavoidable fixed costs persist regardless of the choice and must be excluded from short-term differential comparisons.', 'Example 1 — Product A gives Rs. 60 contribution per unit and needs 3 machine hours (Rs. 20/hr). Product B gives Rs. 48 contribution per unit and needs 2 machine hours (Rs. 24/hr). When machine hours are scarce, rank Product B first even though Product A has higher contribution per unit.
Example 2 — Total fixed cost is Rs. 10 lakh, unavoidable shutdown fixed cost is Rs. 4 lakh, and contribution per unit is Rs. 30. Shutdown Point = (10,00,000 - 4,00,000) / 30 = 20,000 units.', 'ICAI''s classic trap is supplying both contribution per unit and P/V ratio alongside a scarce resource—students must always divide contribution by the limiting factor before ranking.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (414, 21, 'SA 402', 'Audit Considerations Relating to an Entity Using a Service Organisation (Type 1 vs Type 2)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 402 applies when user entity outsources functions (like payroll, cloud IT, share registry) to a service organisation. User auditor obtains understanding of services & internal controls, and may use Service Auditor''s reports: • Type 1 Report: Report on description AND design of controls AT A SPECIFIC DATE (cannot be used as evidence of operating effectiveness!). • Type 2 Report: Report on description, design AND OPERATING EFFECTIVENESS of controls OVER A SPECIFIED PERIOD (supports reducing control risk). User auditor NEVER refers to the service auditor''s work in an unmodified report unless required by law.', null, 'Relying on a Type 1 report to conclude that controls operated effectively throughout the year (only Type 2 covers operating effectiveness!).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', 'Type 1 = Design at 1 Point; Type 2 = Tested Over Time (2nd step = Operating)!', 7, 'SA 402 applies when user entity outsources functions (like payroll, cloud IT, share registry) to a service organisation. User auditor obtains understanding of services & internal controls, and may use Service Auditor''s reports: • Type 1 Report: Report on description AND design of controls AT A SPECIFIC DATE (cannot be used as evidence of operating effectiveness!). • Type 2 Report: Report on description, design AND OPERATING EFFECTIVENESS of controls OVER A SPECIFIED PERIOD (supports reducing control risk). User auditor NEVER refers to the service auditor''s work in an unmodified report unless required by law.', false, '', 'What it does — Guides the user auditor when the client outsources functions (such as payroll, cloud IT, or share registry) to an external service organisation.
Who it binds — The statutory (user) auditor evaluating how outsourced controls affect the risk of material misstatement.
When it bites — Whenever outsourced services are relevant to the user entity''s financial reporting and internal controls.
What happens — The user auditor obtains an understanding of the outsourced services and may rely on Service Auditor reports. A Type 1 Report covers the description and design of controls at a specific point in time only. A Type 2 Report covers description, design, and operating effectiveness of controls over a specified period, enabling reduction of control risk.
The exception / carve-out — A Type 1 report cannot be used as evidence of operating effectiveness, and the user auditor must never refer to the service auditor''s work in an unmodified audit report unless required by law.', 'Example 1 — A manufacturing company outsources monthly payroll processing to a cloud vendor and submits a Type 1 report dated 31 March. The auditor can confirm control design on that date but cannot conclude that payroll controls operated effectively throughout the year.
Example 2 — To reduce control risk on payroll assertions across the full year, the auditor requests a Type 2 report covering the operating period.', 'ICAI checks whether students distinguish Type 1 (design at a point in time) from Type 2 (operating effectiveness over a period) and remember the ban on referencing the service auditor in an unmodified report.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (415, 22, 'SA 540', 'Auditing Accounting Estimates & Related Disclosures (Estimation Uncertainty & Bias)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 540 governs accounting estimates (bad debt provisions, warranty obligations, inventory obsolescence, fair values). Auditor evaluates: (1) How management makes estimates & underlying data/assumptions; (2) Subsequent events up to audit report date; (3) Testing management''s method/developing an auditor''s point estimate or range; (4) Reviewing prior-year estimates retrospectively for management bias; (5) Obtaining Written Representations on reasonableness of significant assumptions.', null, 'Skipping retrospective review of prior year''s estimates—it is mandatory under SA 540 to detect management bias.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', 'SA 540 Estimates = Review Past Bias + Test Method/Range + Check Subsequent Events!', 8, 'SA 540 governs accounting estimates (bad debt provisions, warranty obligations, inventory obsolescence, fair values). Auditor evaluates: (1) How management makes estimates & underlying data/assumptions; (2) Subsequent events up to audit report date; (3) Testing management''s method/developing an auditor''s point estimate or range; (4) Reviewing prior-year estimates retrospectively for management bias; (5) Obtaining Written Representations on reasonableness of significant assumptions.', false, '', 'What it does — Sets mandatory audit procedures for accounting estimates and related disclosures involving estimation uncertainty and potential management bias.
Who it binds — Statutory auditors examining bad debt provisions, warranty obligations, inventory obsolescence, and fair value measurements.
When it bites — Whenever financial statements contain judgemental amounts rather than exact historical transaction values.
What happens — The auditor understands how management prepares estimates and tests underlying data and assumptions. Core responses include reviewing subsequent events up to the audit report date, testing management''s method or developing an auditor''s point estimate/range, and testing relevant controls. The auditor must retrospectively review prior-year estimates to detect management bias and obtain Written Representations on the reasonableness of significant assumptions.
The exception / carve-out — Skipping the retrospective review of prior-year estimates breaches SA 540 even if current-year calculations appear reasonable.', 'Example 1 — Management sets warranty provision at 2% of sales every year, yet actual warranty claims averaged 5% over the past three years. Retrospective review under SA 540 flags systematic downward bias.
Example 2 — A major customer defaults on 10 April before the audit report is signed on 25 April; this subsequent event directly tests the adequacy of the 31 March bad debt provision.', 'ICAI tests all four SA 540 audit responses and penalizes answers that omit retrospective review of prior-year estimates or Written Representations on significant assumptions.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (416, 23, 'CH5-FS-ITEMS', 'Audit of Items of Financial Statements — Assertions (Occurrence, Completeness, Existence, Valuation)', 'Auditing & ICAI Module', 'May 2027', '', 'Core Audit Assertions tested heavily in Paper 5 Ch 5: • Income Statement (Transactions): Occurrence (really happened), Completeness (all recorded), Accuracy, Cut-off (correct period), Classification. • Balance Sheet (Balances): Existence (physically exists), Rights & Obligations (entity owns/owes it), Completeness (no unrecorded liabilities), Valuation & Allocation (NRV/depreciation/impairment). • Key Checks: PPE (Title deeds, physical verification, AS 10 capitalization vs repairs), Inventory (SA 501 count, AS 2 lower of cost/NRV), Trade Receivables (Ageing, SA 505 confirmation, ECL/provision), Borrowings (Charge registration u/s 77, debt covenants).', null, 'Mixing up Existence (for Balance Sheet assets) with Occurrence (for P&L transactions like Sales/Purchases).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'P&L = O-C-A-C-C (Occurrence); BS = E-R-C-V (Existence & Valuation)!', 2, 'Core Audit Assertions tested heavily in Paper 5 Ch 5: • Income Statement (Transactions): Occurrence (really happened), Completeness (all recorded), Accuracy, Cut-off (correct period), Classification. • Balance Sheet (Balances): Existence (physically exists), Rights & Obligations (entity owns/owes it), Completeness (no unrecorded liabilities), Valuation & Allocation (NRV/depreciation/impairment). • Key Checks: PPE (Title deeds, physical verification, AS 10 capitalization vs repairs), Inventory (SA 501 count, AS 2 lower of cost/NRV), Trade Receivables (Ageing, SA 505 confirmation, ECL/provision), Borrowings (Charge registration u/s 77, debt covenants).', false, '', 'What it does — Organizes core financial statement audit assertions and links them to key substantive checks for Balance Sheet and Profit & Loss items.
Who it binds — Auditors verifying account balances (assets, liabilities, equity) and classes of transactions (sales, purchases, expenses).
When it bites — When designing audit procedures to prove assertions across PPE, Inventory, Trade Receivables, and Borrowings.
What happens — Income Statement (transaction) assertions are Occurrence, Completeness, Accuracy, Cut-off, and Classification. Balance Sheet (balance) assertions are Existence, Rights & Obligations, Completeness, and Valuation & Allocation. Key checks include title deeds, physical verification, and AS 10 capitalization vs repairs for PPE; SA 501 physical count and AS 2 lower of cost/NRV for Inventory; ageing, SA 505 external confirmation, and provision testing for Trade Receivables; and Section 77 charge registration plus covenant checks for Borrowings.
The exception / carve-out — Existence tests Balance Sheet items; Occurrence tests Profit & Loss transactions — never swap the two labels.', 'Example 1 — Checking whether a recorded December machinery purchase belongs to the current financial year tests the Cut-off assertion (P&L/transaction), while inspecting original title deeds and physical asset tags tests Rights & Obligations and Existence (Balance Sheet).
Example 2 — Comparing inventory cost against net realisable value under AS 2 directly tests the Valuation & Allocation assertion.', 'ICAI frequently catches students writing Existence for Sales transactions or Occurrence for PPE balances, and expects exact cross-references to AS 2, AS 10, SA 501, SA 505, and Section 77.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (417, 25, 'SA 710 & SA 720', 'Comparative Information (SA 710) & Other Information in Annual Report (SA 720)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 710: Two reporting frameworks: (1) Corresponding Figures (prior period numbers are part of current FS; audit opinion refers ONLY to current period unless prior misstatement unresolved/prior unaudited -> Other Matter para); (2) Comparative Financial Statements (audit opinion refers to EACH period presented). SA 720 (Revised): Auditor reads ''Other Information'' (Board Report, MD&A, CSR, Chairman''s message) for material inconsistency with FS or auditor''s knowledge. Dedicated ''Other Information'' section is mandatory in Auditor''s Report of listed entities (and others where obtained before report date) stating no assurance is expressed on it.', null, 'Stating that the auditor expresses an audit opinion on the Board''s Report under SA 720—the auditor only reads it for material inconsistency and disclaims assurance.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SA', '710 = Past Numbers (Corresponding = Current Opinion only); 720 = Board Report Read & Compare!', 5, 'SA 710: Two reporting frameworks: (1) Corresponding Figures (prior period numbers are part of current FS; audit opinion refers ONLY to current period unless prior misstatement unresolved/prior unaudited -> Other Matter para); (2) Comparative Financial Statements (audit opinion refers to EACH period presented). SA 720 (Revised): Auditor reads ''Other Information'' (Board Report, MD&A, CSR, Chairman''s message) for material inconsistency with FS or auditor''s knowledge. Dedicated ''Other Information'' section is mandatory in Auditor''s Report of listed entities (and others where obtained before report date) stating no assurance is expressed on it.', false, '', 'What it does — Governs how auditors report on prior-period numbers (SA 710) and read non-financial narrative in the Annual Report (SA 720 Revised).
Who it binds — Statutory auditors issuing reports on financial statements accompanied by prior-period figures or annual reports.
When it bites — When presenting comparative figures alongside current statements, or when Board Reports, MD&A, CSR notes, or Chairman''s messages accompany the financial statements.
What happens — Under SA 710, Corresponding Figures integrate prior numbers into current FS and the opinion covers only the current period (unresolved prior misstatements or unaudited prior figures require an Other Matter paragraph). Under Comparative Financial Statements, the opinion covers each period presented. Under SA 720, the auditor reads Other Information for material inconsistency with the FS or audit knowledge and adds a dedicated ''Other Information'' section disclaiming any assurance on it.
The exception / carve-out — Under SA 720, the auditor does not express an audit opinion or assurance conclusion on the Board''s Report.', 'Example 1 — Last year''s financial statements were unaudited and are presented as Corresponding Figures in the current year''s Balance Sheet. Under SA 710, the auditor includes an Other Matter paragraph flagging that comparative figures are unaudited.
Example 2 — A listed company''s MD&A claims revenue grew 30% while the financial statements show 12% growth. Under SA 720, the auditor flags the material inconsistency and requests correction.', 'ICAI traps students into saying the auditor gives an opinion on the Board''s Report under SA 720, or forgetting the Other Matter paragraph when prior corresponding figures were unaudited.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (418, 71, 'SA 600 & SA 620', 'Using Work of Another Auditor (SA 600) & Using Work of an Auditor''s Expert (SA 620)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 600 (Branch/Component Auditors): Principal auditor evaluates professional competence of other auditor (if ICAI member, competence is generally presumed unless doubts exist), advises on significant accounting/auditing/reporting requirements, and states the division of responsibility (assets/revenue audited by other auditor) in an Other Matter paragraph. SA 620 (Auditor''s Expert — actuarial, valuation, engineering, legal): Auditor assesses competence, capabilities, and objectivity (COI) of expert; agrees scope/confidentiality in writing; evaluates adequacy of expert''s findings. Auditor retains SOLE responsibility for the audit opinion and never references an expert in an unmodified report.', null, 'Referencing the Auditor''s Expert in an unmodified audit report (prohibited under SA 620, whereas SA 600 division of responsibility IS disclosed in Other Matter para).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', '600 = Branch Auditor (Share division in OMP); 620 = Expert (Never share responsibility!)', 5, 'SA 600 (Branch/Component Auditors): Principal auditor evaluates professional competence of other auditor (if ICAI member, competence is generally presumed unless doubts exist), advises on significant accounting/auditing/reporting requirements, and states the division of responsibility (assets/revenue audited by other auditor) in an Other Matter paragraph. SA 620 (Auditor''s Expert — actuarial, valuation, engineering, legal): Auditor assesses competence, capabilities, and objectivity (COI) of expert; agrees scope/confidentiality in writing; evaluates adequacy of expert''s findings. Auditor retains SOLE responsibility for the audit opinion and never references an expert in an unmodified report.', false, '', 'What it does — Separates the auditor''s responsibility rules when using another auditor for branches/components (SA 600) versus using an external specialist expert (SA 620).
Who it binds — Principal statutory auditors coordinating branch auditors or engaging actuarial, valuation, engineering, or legal experts.
When it bites — Whenever audit evidence depends partly on another auditor''s report or a non-accounting expert''s findings.
What happens — Under SA 600, the principal auditor evaluates the other auditor''s competence (generally presumed if an ICAI member unless doubts arise), communicates significant accounting/reporting requirements, and discloses the division of responsibility (assets/revenue covered by the other auditor) in an Other Matter paragraph. Under SA 620, the auditor evaluates the expert''s competence, capability, and objectivity, agrees scope and confidentiality in writing, and assesses the adequacy of findings.
The exception / carve-out — Under SA 620, the auditor retains sole responsibility for the opinion and must never reference an expert in an unmodified report; under SA 600, division of responsibility IS disclosed in an Other Matter paragraph.', 'Example 1 — A company''s 4 overseas branches accounting for Rs. 20 crore revenue are checked by another CA firm. The principal auditor mentions this division of responsibility in an Other Matter paragraph per SA 600.
Example 2 — The principal auditor engages an independent actuary for gratuity valuation under SA 620. Even in an unmodified report, the auditor does not name the actuary.', 'ICAI contrasts SA 600 and SA 620 directly: students lose marks by claiming an expert may be cited in an unmodified report to share responsibility.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (419, 72, 'CH9-GOVT-NGO-ENTITIES', 'Audit of Special Entities — Government Audit (CAG), NGOs, LLPs, Hotels, Hospitals & Cinema', 'Auditing & ICAI Module', 'May 2027', '', 'Special Entity Audit Focus (Chapter 9): • Government Audit (CAG Art 148-151): Expenditure Audit covers (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit (wisdom, faithfulness & economy — no waste/private gain!), (5) Performance Audit (3Es: Economy, Efficiency, Effectiveness). • LLP Audit: Mandatory if Turnover > Rs. 40 Lakh OR Contribution > Rs. 25 Lakh (Form 8/11). • NGOs: Corpus vs earmarked grants, 80G/12AB compliance, FCRA foreign contributions. • Hospitals/Hotels/Cinema: Daily occupancy/room tariffs, advance bookings, entertainment tax/GST reconciliation, free bed charity compliance.', null, 'Writing ''AND'' instead of ''OR'' for LLP audit limits (Turnover > Rs. 40L OR Contribution > Rs. 25L triggers LLP audit!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'CAG = RSF-PP (Rules, Sanctions, Funds, Propriety, 3E Performance); LLP = 40L/25L OR!', 2, 'Special Entity Audit Focus (Chapter 9): • Government Audit (CAG Art 148-151): Expenditure Audit covers (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit (wisdom, faithfulness & economy — no waste/private gain!), (5) Performance Audit (3Es: Economy, Efficiency, Effectiveness). • LLP Audit: Mandatory if Turnover > Rs. 40 Lakh OR Contribution > Rs. 25 Lakh (Form 8/11). • NGOs: Corpus vs earmarked grants, 80G/12AB compliance, FCRA foreign contributions. • Hospitals/Hotels/Cinema: Daily occupancy/room tariffs, advance bookings, entertainment tax/GST reconciliation, free bed charity compliance.', false, '', 'What it does — Consolidates key audit mandates and focus areas for Government Audit (CAG), LLPs, NGOs, and specialized service entities.
Who it binds — Auditors examining public sector bodies under Articles 148–151, LLPs, charitable trusts, hospitals, hotels, and cinema halls.
When it bites — When conducting expenditure/propriety/performance audits, checking LLP audit applicability, or auditing non-corporate revenue streams.
What happens — Government Expenditure Audit under CAG covers five pillars: Rules & Orders, Sanctions, Provision of Funds, Propriety Audit (wisdom, faithfulness, and economy), and Performance Audit (3Es: Economy, Efficiency, Effectiveness). LLP audit is mandatory if turnover exceeds Rs. 40 lakh OR contribution exceeds Rs. 25 lakh (Form 8/11). NGO audits check corpus vs earmarked grants, 80G/12AB status, and FCRA receipts. Hospitals, hotels, and cinemas focus on occupancy/tariffs, advance bookings, GST/entertainment tax reconciliation, and charity bed compliance.
The exception / carve-out — LLP audit is triggered by an OR condition — exceeding either Rs. 40 lakh turnover OR Rs. 25 lakh contribution makes audit mandatory.', 'Example 1 — An LLP reports annual turnover of Rs. 32 lakh and partner contribution of Rs. 28 lakh. Because contribution exceeds Rs. 25 lakh, statutory audit is mandatory under the OR trigger.
Example 2 — A government department purchases luxury vehicles without functional justification despite sanctioned funds. Propriety Audit flags extravagance and lack of economy.', 'ICAI tricks students into writing ''AND'' instead of ''OR'' for the LLP audit threshold (Rs. 40 lakh turnover OR Rs. 25 lakh contribution) and expects all 3 Es for Performance Audit.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (420, 73, 'CH10-BANK-NPA-CRAR', 'Audit of Banks — 90-Day NPA Classification, Asset Provisioning, Drawing Power & LFAR', 'RBI & Banking Reg Act', 'May 2027', '', 'RBI Prudential Norms for Bank Audit: • NPA Definition: Interest/principal overdue > 90 days (Term Loan); Cash Credit/OD ''out of order'' (outstanding > sanctioned/DP continuously for 90 days, or credits in 90 days insufficient to cover interest debited); Bills purchased/discounted overdue > 90 days; Agri loans: 2 crop seasons (short duration) or 1 crop season (long duration). • Asset Categories & Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard (<=12 months as NPA: 15% secured, 25% unsecured), Doubtful D1 (up to 1 yr: 25% sec), D2 (1–3 yrs: 40% sec), D3 (>3 yrs: 100%), Loss (100%). Unsecured portion of Doubtful = 100%! • Income Recognition: Recognise interest on NPA ONLY on cash/realisation basis. • Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin. • Long Form Audit Report (LFAR) submitted alongside statutory report.', null, 'Applying 25%/40% provisioning to the UNSECURED portion of a Doubtful asset (the unsecured portion is ALWAYS 100% provided!), or recognising accrued interest on NPA accounts.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', '90d NPA -> Sub(15/25) -> D1(25) D2(40) D3(100) -> Unsecured ALWAYS 100%!', 2, 'RBI Prudential Norms for Bank Audit: • NPA Definition: Interest/principal overdue > 90 days (Term Loan); Cash Credit/OD ''out of order'' (outstanding > sanctioned/DP continuously for 90 days, or credits in 90 days insufficient to cover interest debited); Bills purchased/discounted overdue > 90 days; Agri loans: 2 crop seasons (short duration) or 1 crop season (long duration). • Asset Categories & Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard (<=12 months as NPA: 15% secured, 25% unsecured), Doubtful D1 (up to 1 yr: 25% sec), D2 (1–3 yrs: 40% sec), D3 (>3 yrs: 100%), Loss (100%). Unsecured portion of Doubtful = 100%! • Income Recognition: Recognise interest on NPA ONLY on cash/realisation basis. • Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin. • Long Form Audit Report (LFAR) submitted alongside statutory report.', false, '', 'What it does — Applies RBI prudential norms for NPA classification, asset provisioning, income recognition, Drawing Power, and LFAR reporting in Bank Audits.
Who it binds — Statutory auditors reviewing commercial banks'' advances, cash credit/OD accounts, agricultural loans, and bills.
When it bites — Whenever interest or principal remains overdue beyond 90 days (or agricultural crop-season triggers) or when preparing the Long Form Audit Report.
What happens — Term loans and bills turn NPA if overdue > 90 days; CC/OD turns ''out of order'' when continuously above sanctioned limit/DP for 90 days or credits fail to cover debited interest; agri loans turn NPA after 2 crop seasons (short duration) or 1 crop season (long duration). Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard up to 12 months (15% secured, 25% unsecured), Doubtful D1 up to 1 yr (25% sec), D2 1–3 yrs (40% sec), D3 > 3 yrs (full amount), Loss (full amount). Unsecured portion of Doubtful attracts full provisioning. Interest on NPAs is recognised only on cash/realisation basis. Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin.
The exception / carve-out — Never accrue unpaid interest on an NPA account or apply 25%/40% rates to the unsecured slice of a Doubtful asset.', 'Example 1 — A Doubtful D2 advance (2 years in Doubtful category) has Rs. 10 lakh outstanding with realizable security of Rs. 6 lakh (unsecured portion Rs. 4 lakh). Required provision = (40% × Rs. 6 lakh) + (all Rs. 4 lakh) = Rs. 2.4 lakh + Rs. 4 lakh = Rs. 6.4 lakh.', 'ICAI tests the Doubtful provisioning split (25%/40% only on the secured portion, full provision on the unsecured portion) and rejects answers recognising accrued interest on NPA accounts.', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (421, 74, 'CH11-ETHICS-THREATS', 'Code of Ethics — 5 Fundamental Principles & 5 Threats to Auditor Independence', 'ICAI Code of Ethics', 'May 2027', '', '5 Fundamental Principles (ICAI Code of Ethics): (1) Integrity, (2) Objectivity, (3) Professional Competence & Due Care, (4) Confidentiality, (5) Professional Behaviour. Independence = Independence of Mind + Independence in Appearance. 5 Threats to Independence: • Self-Interest Threat (financial stake, overdue fees, contingent fees) • Self-Review Threat (auditing accounts/systems one''s own firm designed) • Advocacy Threat (promoting client''s shares or acting as legal advocate in court) • Familiarity Threat (close relative as director/CFO, long association) • Intimidation Threat (threat of replacement/litigation).', null, 'Confusing Self-Review (checking your own valuation/bookkeeping) with Advocacy (promoting client''s shares or legal defense).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Principles: I-O-PCC-B; Threats: S-S-A-F-I (Self-Int, Self-Rev, Adv, Fam, Intim)!', 2, '5 Fundamental Principles (ICAI Code of Ethics): (1) Integrity, (2) Objectivity, (3) Professional Competence & Due Care, (4) Confidentiality, (5) Professional Behaviour. Independence = Independence of Mind + Independence in Appearance. 5 Threats to Independence: • Self-Interest Threat (financial stake, overdue fees, contingent fees) • Self-Review Threat (auditing accounts/systems one''s own firm designed) • Advocacy Threat (promoting client''s shares or acting as legal advocate in court) • Familiarity Threat (close relative as director/CFO, long association) • Intimidation Threat (threat of replacement/litigation).', false, '', 'What it does — Establishes the five Fundamental Principles of the ICAI Code of Ethics and classifies the five Threats to Auditor Independence.
Who it binds — Chartered Accountants in practice and audit team members during assurance engagements.
When it bites — Whenever personal, financial, operational, or relational conflicts could impair Independence of Mind or Independence in Appearance.
What happens — The five Fundamental Principles are Integrity, Objectivity, Professional Competence & Due Care, Confidentiality, and Professional Behaviour. The five Threats are Self-Interest (financial stake, overdue/contingent fees), Self-Review (auditing systems or accounts one''s own firm prepared), Advocacy (promoting client shares or acting as legal advocate), Familiarity (close relative as CFO/director or long association), and Intimidation (threat of replacement or litigation).
The exception / carve-out — Independence requires both Independence of Mind (actual objectivity) and Independence in Appearance (avoiding perception of bias by an informed third party).', 'Example 1 — An auditor who designed and implemented the client''s payroll accounting software last year now tests payroll controls during the statutory audit: this creates a Self-Review threat.
Example 2 — A client warns the auditor it will switch firms next year unless a qualification is dropped: this creates an Intimidation threat.', 'ICAI presents short ethics caselets asking students to identify the exact threat — watch the distinction between Self-Review (checking own work) and Advocacy (promoting the client''s position).', '2026-11-26 15:45:49', '2026-12-22 13:42:38'),
  (422, 40, 'FM-SCOPE-WEALTH', 'Wealth Maximization vs Profit Maximization & Agency Problem', 'Financial Management Frameworks', 'May 2027', '', 'Two primary FM objectives: Profit Maximization (ignores timing/TVM, ignores risk, ambiguous definition) vs WEALTH MAXIMIZATION (maximizing Market Value of Equity = NPV of future cash flows; considers both timing & risk). Three core FM decisions: Financing (capital mix), Investment (capital budgeting), Dividend (retention vs payout). Agency Problem: conflict between Shareholders (Principals) and Managers (Agents), mitigated via ESOPs, performance-linked pay, independent board audit, and takeover threats.', null, 'Stating Profit Maximization is the superior goal (Wealth Maximization is always superior because it accounts for Time Value of Money and Risk).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Wealth > Profit because Wealth counts Time + Risk!', 1, 'Two primary FM objectives: Profit Maximization (ignores timing/TVM, ignores risk, ambiguous definition) vs WEALTH MAXIMIZATION (maximizing Market Value of Equity = NPV of future cash flows; considers both timing & risk). Three core FM decisions: Financing (capital mix), Investment (capital budgeting), Dividend (retention vs payout). Agency Problem: conflict between Shareholders (Principals) and Managers (Agents), mitigated via ESOPs, performance-linked pay, independent board audit, and takeover threats.', false, '', 'What it does — Establishes Shareholder Wealth Maximization as the primary financial management objective over narrow Profit Maximization and defines the Agency Problem.
Who it binds — Corporate boards, CFOs, and managers making financing, investment, and dividend decisions.
When it bites — Whenever weighing accounting profit targets against long-term cash flows, timing, and risk.
What happens — Profit Maximization ignores time value of money, ignores risk, and relies on an ambiguous accounting figure. Wealth Maximization seeks to maximize the Market Value of Equity (the NPV of future cash flows), capturing both timing and risk. The three core FM decisions are Financing (capital mix), Investment (capital budgeting), and Dividend (retention vs payout). The Agency Problem arises from conflict between Shareholders (Principals) and Managers (Agents), addressed through ESOPs, performance-linked pay, independent board oversight, and takeover threats.
The exception / carve-out — Profit Maximization is never preferred over Wealth Maximization in FM exam conclusions.', 'Example 1 — Project X earns Rs. 10 lakh total profit over 5 years with high uncertainty; Project Y earns Rs. 9 lakh mostly in Years 1 and 2 with low risk. Wealth Maximization favours Project Y if its discounted NPV is higher, even though Project X reports higher total accounting profit.', 'ICAI frames short theory questions asking why Wealth Maximization is superior to Profit Maximization and expects three specific mitigations for the Principal-Agent conflict.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (423, 41, 'FM-FINANCING-SOURCES', 'Sources of Finance — Equity, Preference, Debentures, Euro/Masala Bonds, Lease & Seed/VC', 'Financial Management Frameworks', 'May 2027', '', 'Long-Term Sources: Equity (residual ownership, non-tax-deductible dividend), Preference Shares (fixed dividend, cumulative/convertible), Debentures/Bonds (tax-shielded interest, Deep Discount/Zero Coupon, Convertible). Lease Financing: Operating Lease (short-term, cancellable, lessor bears obsolescence) vs Finance Lease (long-term, non-cancellable, lessee bears maintenance & risks). International Sources: ADR/GDR, ECBs, Foreign Currency Convertible Bonds (FCCBs), Masala Bonds (Rupee-denominated offshore bonds—investor bears currency risk!). Bridge Finance & Venture Capital stages.', null, 'Stating the Indian issuer bears exchange-rate risk on Masala Bonds (because Masala Bonds are Rupee-denominated, the foreign investor bears the currency risk!).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Debt = Tax Shield; Masala Bond = Rupee (Investor holds FX risk)!', 1, 'Long-Term Sources: Equity (residual ownership, non-tax-deductible dividend), Preference Shares (fixed dividend, cumulative/convertible), Debentures/Bonds (tax-shielded interest, Deep Discount/Zero Coupon, Convertible). Lease Financing: Operating Lease (short-term, cancellable, lessor bears obsolescence) vs Finance Lease (long-term, non-cancellable, lessee bears maintenance & risks). International Sources: ADR/GDR, ECBs, Foreign Currency Convertible Bonds (FCCBs), Masala Bonds (Rupee-denominated offshore bonds—investor bears currency risk!). Bridge Finance & Venture Capital stages.', false, '', 'What it does — Surveys long-term domestic, lease, and international funding instruments and contrasts who bears tax shields and currency risk.
Who it binds — Finance managers choosing debt, equity, preference shares, leases, or offshore bonds.
When it bites — When raising capital via domestic securities, ADRs/GDRs, ECBs, FCCBs, Masala Bonds, or leasing arrangements.
What happens — Equity carries residual ownership and non-tax-deductible dividends. Preference shares pay fixed dividends. Debentures and bonds deliver tax-deductible interest shields (including deep discount / convertible variants). Operating Leases are short-term and cancellable with obsolescence risk on the lessor; Finance Leases are long-term and non-cancellable with maintenance and risks on the lessee. Masala Bonds are rupee-denominated offshore bonds.
The exception / carve-out — Because Masala Bonds are denominated in Indian Rupees, the foreign investor—not the Indian issuer—bears the exchange-rate risk.', 'Example 1 — An Indian infrastructure company issues Rs. 500 crore of Masala Bonds to overseas investors. If the rupee weakens against the US dollar before maturity, the company still repays Rs. 500 crore in INR; the foreign investor bears the FX loss.
Example 2 — A firm leases laptops for 12 months with a 30-day cancellation clause and lessor-funded repairs: this is an Operating Lease.', 'ICAI tests the Masala Bond currency-risk trap repeatedly and asks students to distinguish cancellable Operating Leases from non-cancellable Finance Leases.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (424, 75, 'FM-RATIOS-DUPONT', 'Ratio Analysis Master Formulas — Liquidity, Solvency, Activity, Profitability & DuPont', 'Financial Management Formulas', 'May 2027', '', 'Core Ratios: • Current Ratio = CA/CL (Ideal 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (Ideal 1:1). • Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; DSCR = (PAT + Depr + Interest) / (Interest + Principal Instalment). • Inventory Turnover = COGS/Avg Inv; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365 / DTO). • ROE (DuPont 3-Step) = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity). • Capital Gearing = (Pref Cap + Debt) / Equity.', null, 'Using Sales instead of COGS in Inventory Turnover, or forgetting to add back Depreciation AND Interest in DSCR numerator!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'DuPont = Margin × Turnover × Leverage; DSCR adds Depr+Int to PAT!', 1, 'Core Ratios: • Current Ratio = CA/CL (Ideal 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (Ideal 1:1). • Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; DSCR = (PAT + Depr + Interest) / (Interest + Principal Instalment). • Inventory Turnover = COGS/Avg Inv; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365 / DTO). • ROE (DuPont 3-Step) = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity). • Capital Gearing = (Pref Cap + Debt) / Equity.', false, '', 'What it does — Summarizes liquidity, solvency, activity, profitability, and 3-step DuPont ROE formulas used to diagnose financial health.
Who it binds — Analysts, lenders, and CFOs evaluating balance sheets and income statements.
When it bites — Whenever computing ratios from trial balances, preparing projected financials, or answering credit-appraisal questions.
What happens — Current Ratio = CA/CL (benchmark 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (benchmark 1:1). Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; Capital Gearing = (Pref Cap + Debt)/Equity. DSCR = (PAT + Depreciation + Interest) / (Interest + Principal Instalment). Inventory Turnover = COGS/Avg Inventory; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365/DTO). DuPont 3-step ROE = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity).
The exception / carve-out — Prepaid expenses and inventory are both stripped out of Current Assets in the Quick Ratio.', 'Example 1 — PAT is Rs. 10 lakh, Sales Rs. 100 lakh, Total Assets Rs. 50 lakh, and Equity Rs. 25 lakh. Net Profit Margin = 10%, Asset Turnover = 2.0×, Equity Multiplier = 2.0×. DuPont ROE = 0.10 × 2.0 × 2.0 = 40%.
Example 2 — PAT is Rs. 12 lakh, Depreciation Rs. 4 lakh, Interest Rs. 4 lakh, and Principal Instalment Rs. 6 lakh. DSCR = (12 + 4 + 4) / (4 + 6) = 20 / 10 = 2.0 times.', 'ICAI deducts marks when students use Sales instead of COGS in Inventory Turnover or omit Depreciation and Interest from the DSCR numerator.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (425, 77, 'FM-CAP-STRUCTURE', 'Capital Structure Theories (NI, NOI, Traditional, MM) & EBIT-EPS Indifference Point', 'Financial Management Formulas', 'May 2027', '', 'Capital Structure Theories: • Net Income (NI) Approach (Durand): Ke and Kd stay constant -> increasing debt LOWERS WACC and MAXIMIZES Firm Value (100% debt optimal). • Net Operating Income (NOI) & MM (Without Taxes): WACC & Firm Value stay CONSTANT regardless of leverage (Ke rises linearly to offset cheaper debt). • MM (With Corporate Tax t): Value of Levered Firm (VL) = Value of Unlevered Firm (VU) + (Debt × Tax Rate t) — tax shield adds value! • EBIT-EPS Indifference Point: [(EBIT - I1)(1-t) - PD1] / N1 = [(EBIT - I2)(1-t) - PD2] / N2. (Above Indifference EBIT -> choose higher-debt plan!).', null, 'Choosing the lower-debt plan when expected EBIT is ABOVE the Indifference Point (higher EBIT magnifies EPS faster in the higher-leverage plan!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'NI = Debt Wins; NOI/MM0 = Irrelevant; MM-Tax = VU + Dt; Above Indiff = Debt!', 1, 'Capital Structure Theories: • Net Income (NI) Approach (Durand): Ke and Kd stay constant -> increasing debt LOWERS WACC and MAXIMIZES Firm Value (100% debt optimal). • Net Operating Income (NOI) & MM (Without Taxes): WACC & Firm Value stay CONSTANT regardless of leverage (Ke rises linearly to offset cheaper debt). • MM (With Corporate Tax t): Value of Levered Firm (VL) = Value of Unlevered Firm (VU) + (Debt × Tax Rate t) — tax shield adds value! • EBIT-EPS Indifference Point: [(EBIT - I1)(1-t) - PD1] / N1 = [(EBIT - I2)(1-t) - PD2] / N2. (Above Indifference EBIT -> choose higher-debt plan!).', false, '', 'What it does — Explains whether capital structure affects WACC and Firm Value under NI, NOI, and MM theories, and calculates the EBIT-EPS Indifference Point.
Who it binds — Finance managers choosing between equity-heavy and debt-heavy financing plans.
When it bites — When comparing alternative financing mixes under different EBIT projections with or without corporate taxes.
What happens — Under Net Income (NI) Approach (Durand), Ke and Kd remain constant so adding debt lowers WACC and raises firm value. Under NOI and MM (without taxes), WACC and firm value stay constant because Ke rises linearly to offset cheaper debt. Under MM (with corporate tax t), Levered Firm Value VL = VU + (Debt × t) due to the interest tax shield. The EBIT-EPS Indifference Point equates [(EBIT - I1)(1-t) - PD1]/N1 = [(EBIT - I2)(1-t) - PD2]/N2.
The exception / carve-out — Above the Indifference Point EBIT, the higher-debt/fixed-charge plan yields higher EPS; below it, the lower-debt plan wins.', 'Example 1 — Unlevered firm value (VU) is Rs. 200 lakh, corporate tax rate (t) is 30%, and the firm raises Rs. 50 lakh debt. Under MM (with tax), VL = 200 + (50 × 0.30) = Rs. 215 lakh.
Example 2 — Plan 1 (all equity, 1,00,000 shares, I=0) vs Plan 2 (50,000 shares, I=Rs. 2 lakh), tax 30%. Equating EPS: 0.7×EBIT/1,00,000 = 0.7×(EBIT - 2,00,000)/50,000 gives EBIT = Rs. 4,00,000 indifference point.', 'ICAI tests whether students pick the higher-debt plan above the Indifference Point and distinguish MM without tax (irrelevant) from MM with tax (VL = VU + D×t).', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (426, 81, 'FM-CASH-INV-CREDIT', 'Working Capital Sub-Units — Baumol Cash Model, Miller-Orr & Credit Policy Evaluation', 'Financial Management Formulas', 'May 2027', '', 'Cash Management: • Baumol Model Optimum Cash Balance (C) = sqrt((2 × A × T) / H), where A = Annual Cash Need, T = Transaction Cost per conversion, H = Holding/Opportunity Cost (interest rate). • Miller-Orr Model (uncertain cash flows): Spread (Z) = 3 × [ (3/4 × b × variance) / i ]^(1/3); Upper Limit = Lower Limit + Spread; Return Point = Lower Limit + (Spread / 3). • Receivables/Credit Policy: Compare Incremental Contribution on extra sales LESS Incremental Variable Cost, Bad Debts, Cash Discount, and Opportunity Cost on Receivables Investment (at Cost, NOT Selling Price!).', null, 'Computing opportunity cost of receivables on Credit Sales (Selling Price) instead of Cost of Sales (Total Cost / Variable Cost)!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Baumol = Cash EOQ; Miller-Orr = Lower + 1/3 Spread; Debtors Inv @ COST!', 2, 'Cash Management: • Baumol Model Optimum Cash Balance (C) = sqrt((2 × A × T) / H), where A = Annual Cash Need, T = Transaction Cost per conversion, H = Holding/Opportunity Cost (interest rate). • Miller-Orr Model (uncertain cash flows): Spread (Z) = 3 × [ (3/4 × b × variance) / i ]^(1/3); Upper Limit = Lower Limit + Spread; Return Point = Lower Limit + (Spread / 3). • Receivables/Credit Policy: Compare Incremental Contribution on extra sales LESS Incremental Variable Cost, Bad Debts, Cash Discount, and Opportunity Cost on Receivables Investment (at Cost, NOT Selling Price!).', false, '', 'What it does — Determines optimum cash balances (Baumol and Miller-Orr) and evaluates credit policy changes on receivables.
Who it binds — Treasury and credit managers balancing cash liquidity against opportunity interest cost.
When it bites — When deciding marketable-security conversion lots or reviewing proposals to extend customer credit days.
What happens — Under Baumol, optimum cash balance C = sqrt((2 × A × T) / H), where A is annual cash need, T is transaction cost per conversion, and H is holding/opportunity interest rate. Under Miller-Orr (uncertain cash flows), Spread Z = 3 × [(3/4 × b × variance) / i]^(1/3), Upper Limit = Lower Limit + Spread, and Return Point = Lower Limit + Spread/3. For credit policy, compare incremental contribution on extra sales against incremental variable cost, bad debts, cash discount, and opportunity cost on receivables investment.
The exception / carve-out — Opportunity cost on receivables must be computed on Cost of Sales (not on Selling Price).', 'Example 1 — Annual cash demand A is Rs. 20,00,000, conversion cost T is Rs. 500, and annual interest H is 10% (0.10). Baumol optimum cash C = sqrt((2 × 20,00,000 × 500) / 0.10) = sqrt(2,00,00,00,000) = Rs. 1,41,421 (approx.).
Example 2 — Under Miller-Orr, if Lower Limit is Rs. 50,000 and Spread is Rs. 90,000, then Return Point = 50,000 + 30,000 = Rs. 80,000 and Upper Limit = 50,000 + 90,000 = Rs. 1,40,000.', 'ICAI routinely penalizes students who multiply credit period interest by Credit Sales (selling price) instead of Cost of Sales when computing investment in debtors.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (427, 42, 'SM-INTENT-LEVELS', 'Strategic Intent (Vision, Mission, Goals, Objectives) & Three Levels of Strategy', 'Strategic Management Frameworks', 'May 2027', '', 'Strategic Intent answers ''what an organization strives for'': • Vision: Future desired destination (''Where we want to go''). • Mission: Fundamental purpose & business scope (''Who we are and what we do''). • Goals (open-ended) vs Objectives (time-bound, SMART). • Three Strategy Levels: (1) Corporate Level (Board/CEO — portfolio, diversification, expansion/retrenchment); (2) Business/SBU Level (Divisional Heads — how to compete in a specific market via Cost Leadership/Differentiation); (3) Functional Level (Finance, HR, Ops, Marketing — operational execution). Proactive (planned) vs Reactive (adaptive) strategy.', null, 'Confusing Vision (future aspiration) with Mission (current purpose & customer scope), or placing SBU competitive strategy at Corporate level.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'V-M-G-O; Corp = Which Business, SBU = How to Win, Func = Daily Work!', 1, 'Strategic Intent answers ''what an organization strives for'': • Vision: Future desired destination (''Where we want to go''). • Mission: Fundamental purpose & business scope (''Who we are and what we do''). • Goals (open-ended) vs Objectives (time-bound, SMART). • Three Strategy Levels: (1) Corporate Level (Board/CEO — portfolio, diversification, expansion/retrenchment); (2) Business/SBU Level (Divisional Heads — how to compete in a specific market via Cost Leadership/Differentiation); (3) Functional Level (Finance, HR, Ops, Marketing — operational execution). Proactive (planned) vs Reactive (adaptive) strategy.', false, '', 'What it does — Defines the Strategic Intent hierarchy (Vision, Mission, Goals, Objectives) and separates Corporate, Business (SBU), and Functional levels of strategy.
Who it binds — Boards, CEOs, divisional heads, and functional managers crafting and executing strategy.
When it bites — When classifying management statements or distinguishing planned (proactive) actions from adaptive (reactive) moves.
What happens — Vision describes the future desired destination (''where we want to go''); Mission defines current purpose and scope (''who we are and what we do''). Goals are open-ended while Objectives are time-bound and SMART. Corporate Level decides which businesses to enter or exit (portfolio, diversification, retrenchment). Business/SBU Level decides how to compete in a chosen market (Cost Leadership or Differentiation). Functional Level (Finance, HR, Ops, Marketing) drives operational execution.
The exception / carve-out — Competitive positioning inside a single market belongs at Business/SBU level, never Corporate level.', 'Example 1 — ''To become India''s leading electric mobility provider by 2035'' is a Vision statement; ''We manufacture affordable two-wheelers for urban commuters'' is a Mission statement.
Example 2 — A conglomerate acquiring a logistics arm is a Corporate-level decision; that logistics arm offering next-day delivery to win retail clients is an SBU-level decision.', 'ICAI presents short company vignettes and asks students to label each decision as Corporate, Business (SBU), or Functional level, or separate Vision from Mission.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (428, 82, 'SM-PESTLE-GLOBAL', 'PESTLE Analysis, Key Success Factors (KSF), Product Life Cycle & Globalisation Drivers', 'Strategic Management Frameworks', 'May 2027', '', 'External Environment Analysis: • PESTLE: Political (stability, policy), Economic (GDP, inflation, interest), Social (demographics, lifestyle), Technological (AI, automation), Legal (regulations, taxes), Environmental (sustainability, carbon rules). • Product Life Cycle (PLC): Introduction (slow growth, high marketing), Growth (rapid sales, new rivals), Maturity (price competition, saturation), Decline (harvest/divest). • Key Success Factors (KSFs): 3–5 capabilities determining competitive survival in an industry. • Strategic Group Mapping plots rivals on two dimensions (e.g., Price vs Quality) to spot whitespace & direct competitors.', null, 'Treating competitors in DIFFERENT strategic groups as direct rivals instead of firms inside the same strategic group.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'PESTLE = Macro; PLC = I-G-M-D; Strategic Map = Who Competes Directly!', 2, 'External Environment Analysis: • PESTLE: Political (stability, policy), Economic (GDP, inflation, interest), Social (demographics, lifestyle), Technological (AI, automation), Legal (regulations, taxes), Environmental (sustainability, carbon rules). • Product Life Cycle (PLC): Introduction (slow growth, high marketing), Growth (rapid sales, new rivals), Maturity (price competition, saturation), Decline (harvest/divest). • Key Success Factors (KSFs): 3–5 capabilities determining competitive survival in an industry. • Strategic Group Mapping plots rivals on two dimensions (e.g., Price vs Quality) to spot whitespace & direct competitors.', false, '', 'What it does — Frameworks for scanning the macro environment (PESTLE), industry evolution (Product Life Cycle), Key Success Factors, and direct competitors (Strategic Group Mapping).
Who it binds — Strategists analyzing external forces outside management''s immediate control.
When it bites — Before entering a new market, launching a product, or mapping rival positioning.
What happens — PESTLE scans six macro forces: Political, Economic, Social, Technological, Legal, and Environmental. Product Life Cycle tracks four stages: Introduction (slow growth, high marketing), Growth (rapid sales, new entrants), Maturity (price competition, saturation), and Decline (harvest or divest). Key Success Factors are the 3 to 5 capabilities required for survival in an industry. Strategic Group Mapping plots rivals on two dimensions (such as Price vs Quality) to reveal direct rivals and open whitespace.
The exception / carve-out — Firms placed in different strategic groups are not direct rivals; only firms sharing similar positions inside the same group compete head-to-head.', 'Example 1 — Mandatory battery-recycling rules and carbon taxes affecting an EV maker fall under Legal and Environmental forces in PESTLE.
Example 2 — A luxury watch brand and a Rs. 500 plastic-watch maker sit in different strategic groups on a Price-vs-Quality map, so they are not direct competitors.', 'ICAI tests whether students correctly classify external factors into the right PESTLE pillar and spot direct competition only inside the same strategic group.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (429, 83, 'SM-SWOT-DRIVERS', 'Stakeholder Analysis (Mendelow Matrix), Strategic Drivers & SWOT / TOWS Matrix', 'Strategic Management Frameworks', 'May 2027', '', 'Internal & Stakeholder Analysis: • Mendelow''s Power-Interest Matrix: High Power + High Interest = Key Players (Manage Closely); High Power + Low Interest = Keep Satisfied; Low Power + High Interest = Keep Informed; Low/Low = Minimal Effort. • Four Strategic Drivers (Sep 2026 RTP!): Industry & Markets, Products & Services, Customers, Channels. • SWOT Analysis matches Internal Strengths/Weaknesses with External Opportunities/Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).', null, 'Classifying Opportunities/Threats as Internal factors (S & W are Internal; O & T are External!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Mendelow: H/H Close, H/L Satisfied, L/H Informed, L/L Minimal; Drivers = I-P-C-C!', 2, 'Internal & Stakeholder Analysis: • Mendelow''s Power-Interest Matrix: High Power + High Interest = Key Players (Manage Closely); High Power + Low Interest = Keep Satisfied; Low Power + High Interest = Keep Informed; Low/Low = Minimal Effort. • Four Strategic Drivers (Sep 2026 RTP!): Industry & Markets, Products & Services, Customers, Channels. • SWOT Analysis matches Internal Strengths/Weaknesses with External Opportunities/Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).', false, '', 'What it does — Prioritizes stakeholders using Mendelow''s Matrix, identifies four Strategic Drivers, and matches internal and external factors via SWOT/TOWS.
Who it binds — Managers evaluating internal capabilities alongside stakeholder pressure.
When it bites — During internal capability audits, transformation programs, or stakeholder communication planning.
What happens — Mendelow''s Power-Interest Matrix plots four responses: High Power / High Interest = Key Players (Manage Closely); High Power / Low Interest = Keep Satisfied; Low Power / High Interest = Keep Informed; Low Power / Low Interest = Minimal Effort. The four Strategic Drivers are Industry & Markets, Products & Services, Customers, and Channels. SWOT matches Internal Strengths and Weaknesses against External Opportunities and Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).
The exception / carve-out — Opportunities and Threats are strictly external; Strengths and Weaknesses are strictly internal.', 'Example 1 — A major institutional investor holding 25% equity who rarely attends operational briefings has High Power and Low Interest under Mendelow''s Matrix, so management must Keep Satisfied.
Example 2 — A hospital adding mobile telehealth consultations to reach rural patients pairs an internal Strength with an external Opportunity (SO strategy).', 'ICAI frequently asks students to apply Mendelow''s Matrix or the four Strategic Drivers (Industry & Markets, Products & Services, Customers, Channels) to a short caselet.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (430, 84, 'SM-GRAND-GENERIC', 'Grand Strategies (Stability, Expansion, Retrenchment/Turnaround) & Porter''s Generic Strategies', 'Strategic Management Frameworks', 'May 2027', '', 'Glueck & Jauch''s Grand Strategies: (1) Stability (no-change, cautious pause); (2) Expansion via Concentration (Ansoff) OR Diversification (Vertically Integrated Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions & Strategic Alliances; (3) Retrenchment: Turnaround (internal recovery when sick), Divestment (sell a unit), Liquidation (last resort). • Porter''s Generic Strategies: Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, Focused Differentiation (narrow niche — tested in Sep 2026 RTP!). Beware getting ''Stuck in the Middle''!', null, 'Confusing Concentric (technologically/market-related) with Conglomerate (completely unrelated) diversification, or confusing Turnaround (saving business) with Divestment (selling a unit).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'S-E-R (Stability, Expansion, Retrenchment); Concentric = Related, Conglomerate = Unrelated!', 3, 'Glueck & Jauch''s Grand Strategies: (1) Stability (no-change, cautious pause); (2) Expansion via Concentration (Ansoff) OR Diversification (Vertically Integrated Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions & Strategic Alliances; (3) Retrenchment: Turnaround (internal recovery when sick), Divestment (sell a unit), Liquidation (last resort). • Porter''s Generic Strategies: Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, Focused Differentiation (narrow niche — tested in Sep 2026 RTP!). Beware getting ''Stuck in the Middle''!', false, '', 'What it does — Maps Glueck & Jauch''s Grand Strategies (Stability, Expansion, Retrenchment) alongside Porter''s Generic Competitive Strategies.
Who it binds — Corporate boards choosing growth or survival paths and SBU heads selecting competitive positioning.
When it bites — When evaluating diversification moves, sick-unit turnarounds, divestments, or niche targeting.
What happens — Stability maintains a cautious pause/no-change path. Expansion grows via Concentration (Ansoff) or Diversification (Vertical Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions, or Alliances. Retrenchment covers Turnaround (internal recovery), Divestment (selling a unit), and Liquidation (last resort). Porter''s Generic Strategies are Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, and Focused Differentiation (narrow niche). Avoid getting ''Stuck in the Middle''.
The exception / carve-out — Concentric diversification relates to existing technology or markets; Conglomerate diversification enters completely unrelated industries.', 'Example 1 — A dairy cooperative launching packaged cheese uses Concentric (related) diversification; the same cooperative buying a cement plant uses Conglomerate (unrelated) diversification.
Example 2 — A boutique hotel serving only luxury wellness travellers at premium rates applies Porter''s Focused Differentiation strategy.', 'ICAI tests the exact boundary between Concentric vs Conglomerate diversification, Turnaround vs Divestment, and broad vs Focused Differentiation.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (431, 85, 'SM-BSC-LEADERSHIP', 'Balanced Scorecard (4 Perspectives), Transformational vs Transactional Leadership & Digital Change', 'Strategic Management Frameworks', 'May 2027', '', 'Strategy Implementation & Evaluation: • Kaplan & Norton Balanced Scorecard (4 Perspectives): (1) Financial, (2) Customer, (3) Internal Business Processes, (4) Learning & Growth. • Strategic Leadership (Sep 2026 RTP!): Transactional Leadership (systems, compliance, explicit rewards & penalties in stable environments) vs Transformational Leadership (charisma, inspiration, intellectual stimulation for turbulent change). • Strategy-Structure Fit (Chandler: ''Structure follows Strategy'' — Functional -> Divisional -> SBU -> Matrix -> Hourglass/Network).', null, 'Limiting performance evaluation to Financial ratios alone—Balanced Scorecard requires all four perspectives.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'BSC = F-C-I-L; Chandler = Structure Follows Strategy!', 3, 'Strategy Implementation & Evaluation: • Kaplan & Norton Balanced Scorecard (4 Perspectives): (1) Financial, (2) Customer, (3) Internal Business Processes, (4) Learning & Growth. • Strategic Leadership (Sep 2026 RTP!): Transactional Leadership (systems, compliance, explicit rewards & penalties in stable environments) vs Transformational Leadership (charisma, inspiration, intellectual stimulation for turbulent change). • Strategy-Structure Fit (Chandler: ''Structure follows Strategy'' — Functional -> Divisional -> SBU -> Matrix -> Hourglass/Network).', false, '', 'What it does — Translates strategy into measurable KPIs using the Balanced Scorecard, aligns organization structure via Chandler''s rule, and contrasts Transactional vs Transformational Leadership.
Who it binds — Senior leaders implementing, monitoring, and leading organizational change.
When it bites — When evaluating multi-dimensional performance beyond profit alone or reorganizing teams after strategic shifts.
What happens — Kaplan & Norton''s Balanced Scorecard tracks four perspectives: Financial, Customer, Internal Business Processes, and Learning & Growth. Chandler''s principle states ''Structure follows Strategy'', progressing from Functional to Divisional, SBU, Matrix, or Hourglass/Network designs as complexity grows. Transactional Leadership relies on systems, compliance, and explicit rewards/penalties suited to stable environments; Transformational Leadership uses inspiration, vision, and intellectual stimulation to drive turbulent change.
The exception / carve-out — Relying solely on financial ratios fails the Balanced Scorecard requirement of covering all four perspectives.', 'Example 1 — A SaaS firm tracks ARR growth (Financial), Net Promoter Score (Customer), average bug-fix cycle time (Internal Business Processes), and engineer upskilling hours (Learning & Growth) on its Balanced Scorecard.
Example 2 — A legacy bank migrating to digital-first operations requires Transformational Leadership to shift employee mindset rather than purely rule-based Transactional Leadership.', 'ICAI regularly tests whether students name all four Balanced Scorecard perspectives and match Transactional vs Transformational leadership to stable versus turbulent change scenarios.', '2026-11-26 15:45:49', '2026-12-22 13:42:37'),
  (432, 44, 'AS 25', 'Interim Financial Reporting — Discrete vs Integral View & Minimum Components', 'Accounting Standards', 'May 2027', '', 'AS 25 does not mandate WHO must publish interim reports (SEBI LODR mandates quarterly results for listed entities), only HOW if published. Minimum components: Condensed BS, Condensed P&L, Condensed Cash Flow, Selected Explanatory Notes. Measurement: Same accounting policies as annual FS. Uses Discrete Approach for revenues/costs (no smoothing of seasonal revenues; year-end costs like bonus/volume discounts anticipated only if reliably estimable; income tax computed using estimated weighted-average annual effective tax rate!).', null, 'Spreading seasonal revenues evenly across quarters (AS 25 prohibits deferring/anticipating seasonal revenues) or using quarter-specific tax slabs instead of annual effective tax rate.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'AS', 'AS 25 = Condensed 4 + Annual Effective Tax + No Seasonal Smoothing!', 7, 'AS 25 does not mandate WHO must publish interim reports (SEBI LODR mandates quarterly results for listed entities), only HOW if published. Minimum components: Condensed BS, Condensed P&L, Condensed Cash Flow, Selected Explanatory Notes. Measurement: Same accounting policies as annual FS. Uses Discrete Approach for revenues/costs (no smoothing of seasonal revenues; year-end costs like bonus/volume discounts anticipated only if reliably estimable; income tax computed using estimated weighted-average annual effective tax rate!).', false, '', 'What it does: sets out how an interim report is to be prepared once an enterprise has decided to publish one.
Who it binds: every enterprise that publishes interim financial statements; the standard does not itself say who must publish them.
When it bites: for each interim reporting period.
Minimum components: condensed balance sheet, condensed statement of profit and loss, condensed cash flow statement and selected explanatory notes.
Measurement: the same accounting policies are applied as in the annual financial statements.
Discrete approach: revenue and costs are recognised for the interim period as they arise, and seasonal revenue is not spread evenly across the quarters.
Year-end costs: costs expected at the year end, such as bonus and volume discounts, are recognised in the interim period only if they can be reliably estimated.
Income tax: computed using the estimated weighted average annual effective tax rate for the year.
Comparatives: the balance sheet is compared as of the immediately preceding financial year end, and the profit and loss figures are shown for the current period, the year to date and the corresponding prior period.
The exception: none - the standard is silent on the obligation to publish and governs only the presentation once published.', 'Example 1 - A company''s quarterly sales are Rs. 40 lakh, Rs. 40 lakh, Rs. 40 lakh and Rs. 80 lakh, so annual sales are Rs. 200 lakh. The fourth quarter is shown as Rs. 80 lakh; the sales are not smoothed to Rs. 50 lakh a quarter.
Example 2 - The company estimates its annual effective tax rate at 25% for the year and reports interim pre-tax profit of Rs. 40 lakh for the quarter. The tax charge for the quarter is Rs. 10 lakh on the estimated annual effective rate, instead of the tax on the quarter''s profit at a single slab.', 'ICAI frames AS 25 as who publishes and what must be in it, and the exam trap is the discrete approach: seasonal revenue is not smoothed and tax uses the estimated annual effective rate. The second trap is treating a year-end bonus as certain in a quarter when it is only reliably estimable.', '2026-11-26 15:45:49', '2026-12-04 16:52:09'),
  (433, 48, 'AS 23 & AS 27', 'Associates (AS 23 Equity Method) & Joint Ventures (AS 27 Proportionate Consolidation)', 'Accounting Standards', 'May 2027', '', 'AS 23 (Associates): Significant influence (>= 20% voting power unless disproved). Consolidated via EQUITY METHOD: Investment initially at cost (identify goodwill/capital reserve inside carrying amount), adjusted post-acquisition for investor''s share of profit/loss and dividends received (dividends reduce carrying value!). Eliminate unrealized profits on upstream/downstream transactions to investor''s share %. AS 27 (Joint Ventures): Jointly Controlled Operations (no separate books), Jointly Controlled Assets, Jointly Controlled Entities (accounted in CFS using PROPORTIONATE CONSOLIDATION line-by-line).', null, 'Consolidating an Associate line-by-line (only Subsidiaries under AS 21 use full line-by-line consolidation; Associates use 1-line Equity Method and JCEs use Proportionate Consolidation).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AS', '21 Sub = Full Line; 23 Assoc = 1-Line Equity; 27 JV = Proportionate Line!', 3, 'AS 23 (Associates): Significant influence (>= 20% voting power unless disproved). Consolidated via EQUITY METHOD: Investment initially at cost (identify goodwill/capital reserve inside carrying amount), adjusted post-acquisition for investor''s share of profit/loss and dividends received (dividends reduce carrying value!). Eliminate unrealized profits on upstream/downstream transactions to investor''s share %. AS 27 (Joint Ventures): Jointly Controlled Operations (no separate books), Jointly Controlled Assets, Jointly Controlled Entities (accounted in CFS using PROPORTIONATE CONSOLIDATION line-by-line).', false, '', 'What it does — Prescribes how an investor accounts for Associates (AS 23 Equity Method) and Joint Ventures (AS 27 Proportionate Consolidation) in Consolidated Financial Statements.
Who it binds — Parent/investor entities holding significant influence (>= 20% voting power) or participating in joint venture arrangements.
When it bites — At acquisition and each reporting date when preparing Consolidated Financial Statements.
What happens — Under AS 23, an associate is recorded initially at cost (noting goodwill or capital reserve inside carrying amount), adjusted each period for the investor''s share of post-acquisition profit or loss, and reduced by dividends received. Unrealized profits on upstream and downstream transactions are eliminated to the extent of the investor''s share. Under AS 27, Jointly Controlled Operations keep no separate books, Jointly Controlled Assets share assets directly, and Jointly Controlled Entities use line-by-line Proportionate Consolidation in CFS.
The exception / carve-out — Never consolidate an Associate line-by-line; full line-by-line consolidation applies only to subsidiaries under AS 21.', 'Example 1 — An investor buys 30% of Associate A for Rs. 50 lakh. In Year 1, A earns Rs. 10 lakh profit and pays Rs. 2 lakh total dividend. Carrying amount under AS 23 Equity Method = 50 + (30% × 10) - (30% × 2) = 50 + 3 - 0.6 = Rs. 52.4 lakh.
Example 2 — Two co-venturers hold 50% each in a Jointly Controlled Entity owning Rs. 80 lakh PPE. Under AS 27 Proportionate Consolidation, each includes Rs. 40 lakh PPE line-by-line in its CFS.', 'ICAI tests the dividend adjustment (reduces investment carrying amount under Equity Method) and separates AS 21 (full line-by-line), AS 23 (one-line equity), and AS 27 (proportionate line-by-line).', '2026-11-26 15:45:49', '2026-12-22 13:43:51'),
  (434, 49, 'SCHEDULE-III-RATIOS', 'Schedule III Division I — Operating Cycle, Current/Non-Current & Share Capital Disclosures', 'Companies Act, 2013', 'May 2027', '', 'Schedule III Division I Rules: (1) Asset/Liability is Current if settled within 12 months OR within normal Operating Cycle (default 12 months if unidentifiable). (2) Trade Payables ageing (<1 yr, 1-2 yrs, 2-3 yrs, >3 yrs; MSME vs Others) & Trade Receivables ageing (<6m, 6m-1y, 1-2y, 2-3y, >3y) mandatory. (3) Share Capital Notes: Authorised, Issued, Subscribed & Paid-up, Reconciliation of shares, >5% shareholders, Promoter shareholding & % change. (4) Long-term borrowing maturing within 12 months moves to ''Short-term Borrowings'' (Current Liability)!', null, 'Showing Current Maturities of Long-Term Debt under ''Other Current Liabilities'' (ICAI Schedule III amendment moved it under ''Short-Term Borrowings''!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', '12m or Op Cycle; >5% Owners + Promoters; Current LT Debt -> ST Borrowings!', 2, 'Schedule III Division I Rules: (1) Asset/Liability is Current if settled within 12 months OR within normal Operating Cycle (default 12 months if unidentifiable). (2) Trade Payables ageing (<1 yr, 1-2 yrs, 2-3 yrs, >3 yrs; MSME vs Others) & Trade Receivables ageing (<6m, 6m-1y, 1-2y, 2-3y, >3y) mandatory. (3) Share Capital Notes: Authorised, Issued, Subscribed & Paid-up, Reconciliation of shares, >5% shareholders, Promoter shareholding & % change. (4) Long-term borrowing maturing within 12 months moves to ''Short-term Borrowings'' (Current Liability)!', false, '', 'What it does — Sets Schedule III Division I classification rules between Current and Non-Current items plus mandatory Balance Sheet ageing and share capital disclosures.
Who it binds — Companies preparing statutory Financial Statements under Companies Act, 2013 Schedule III Division I.
When it bites — At every balance sheet date when classifying assets, liabilities, borrowings, receivables, payables, and share capital notes.
What happens — An asset or liability is Current if expected to settle within 12 months or within the normal operating cycle (defaulting to 12 months if unidentifiable). Trade Payables ageing must report <1 yr, 1-2 yrs, 2-3 yrs, and >3 yrs (split between MSME and Others). Trade Receivables ageing covers <6m, 6m-1y, 1-2y, 2-3y, and >3y. Share Capital notes disclose Authorised, Issued, Subscribed & Paid-up capital, share reconciliation, shareholders holding >5%, and promoter shareholding with % change.
The exception / carve-out — Long-term borrowings maturing within 12 months must be shown under Short-term Borrowings (Current Liability), not Other Current Liabilities.', 'Example 1 — A company has an operating cycle of 15 months and holds trade receivables due in 14 months. Because 14 months is within the 15-month operating cycle, the receivable is classified as Current.
Example 2 — A Rs. 40 lakh 5-year term loan has an Rs. 8 lakh instalment due in 9 months. That Rs. 8 lakh current maturity is reported under Short-Term Borrowings.', 'ICAI tests whether students move current maturities of long-term debt to Short-Term Borrowings and remember the >5% shareholder disclosure and exact ageing buckets.', '2026-11-26 15:45:49', '2026-12-22 13:43:51'),
  (435, 50, 'BUYBACK-TESTS', 'Buy-Back of Shares — Three Statutory Limits (25% Paid-up/Free Reserves & 2:1 Post Debt-Equity)', 'Companies Act, 2013', 'May 2027', '', 'Under Section 68 of Companies Act, 2013, Maximum Buy-back = LEAST of: (1) Shares Test: 25% of total paid-up EQUITY capital (number of equity shares); (2) Resource Test: 25% of aggregate of Paid-up Capital (Equity + Pref) + Free Reserves (including Securities Premium!); (3) Debt-Equity Ratio Test: Post buy-back Secured & Unsecured Debt / (Post buy-back Equity + Free Reserves incl. Sec Premium) <= 2 : 1 (remember CRR created out of Free Reserves/Sec Premium reduces available equity!).', null, 'Forgetting that transferring nominal value of bought-back shares to CRR reduces Free Reserves/Securities Premium in the Post-Buyback Debt-Equity Test! Let x = number of shares bought back and adjust denominator by BOTH (Buyback Outflow + CRR) if solving algebraically.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Buyback = Least of (25% Shares, 25% Funds, 2:1 Debt-Equity); Always Transfer Nominal to CRR!', 2, 'Under Section 68 of Companies Act, 2013, Maximum Buy-back = LEAST of: (1) Shares Test: 25% of total paid-up EQUITY capital (number of equity shares); (2) Resource Test: 25% of aggregate of Paid-up Capital (Equity + Pref) + Free Reserves (including Securities Premium!); (3) Debt-Equity Ratio Test: Post buy-back Secured & Unsecured Debt / (Post buy-back Equity + Free Reserves incl. Sec Premium) <= 2 : 1 (remember CRR created out of Free Reserves/Sec Premium reduces available equity!).', false, '', 'What it does — Caps the maximum equity buy-back a company can execute in a financial year under Section 68 using three statutory tests.
Who it binds — Companies proposing to buy back their own equity shares under the Companies Act, 2013.
When it bites — Whenever a board or special resolution authorizes a share buy-back.
What happens — Maximum buy-back is the LEAST of three tests: (1) Shares Test — 25% of total paid-up equity share count; (2) Resource Test — 25% of Paid-up Capital (Equity + Preference) plus Free Reserves (including Securities Premium); (3) Debt-Equity Ratio Test — post buy-back Secured and Unsecured Debt divided by post buy-back Equity plus Free Reserves (including Securities Premium) must not exceed 2 : 1. Nominal value of shares bought back out of Free Reserves/Securities Premium must be transferred to Capital Redemption Reserve (CRR).
The exception / carve-out — CRR created out of Free Reserves or Securities Premium reduces post buy-back equity in the 2:1 Debt-Equity denominator.', 'Example 1 — Paid-up equity capital is Rs. 100 lakh (10 lakh shares of Rs. 10 each), Free Reserves incl. Securities Premium are Rs. 60 lakh, and Debt is Rs. 180 lakh. Shares Test caps buy-back at 2.5 lakh shares. Resource Test caps total outflow at 25% × (100 + 60) = Rs. 40 lakh. Debt-Equity Test requires post-buyback equity + free reserves >= 180 / 2 = Rs. 90 lakh (so combined outflow + CRR transfer must keep equity + free reserves at or above Rs. 90 lakh).', 'ICAI''s main exam trap is omitting the CRR transfer from the denominator of the Post Buy-Back 2:1 Debt-Equity Test when solving algebraically for the maximum buy-back shares.', '2026-11-26 15:45:49', '2026-12-22 13:43:51'),
  (437, 3, 'Sec 35', 'Civil Liability for Mis-statements in Prospectus', 'Companies Act, 2013', '2026-27', null, '1. Who can sue: Any person who subscribed for securities acting on a misleading statement or omission in the prospectus and sustained loss/damage (only original allottee, not open-market buyer: Peek v. Gurney).
2. Who is liable to compensate: (a) Company, (b) Directors at time of issue, (c) Persons named as directors/agreed to become directors, (d) Promoters, (e) Persons who authorised issue, and (f) Experts u/s 26(5).
3. Defences u/s 35(2): (a) Withdrew consent before issue + issued without authority; (b) Issued without knowledge/consent + gave reasonable public notice forthwith; (c) Misleading statement by expert was fair copy/extract + reasonable belief in expert''s competence and unwithdrawn consent (2017 Amendment).
4. Unlimited personal liability u/s 35(3): If prospectus issued with intent to defraud, every liable person is personally liable without limitation of liability.', null, 'Allowing a secondary-market purchaser to claim compensation under Sec 35 — Peek v. Gurney restricts prospectus remedies to subscribers who took shares on the faith of the prospectus.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 35 Civil = 6 Liable (Co, Dir, Named-Dir, Promoter, Authoriser, Expert); Defences = Withdrew / Public Notice / Fair Expert Extract.', 13, '35. Civil liability for mis-statements in prospectus.—(1) Where a person has subscribed for securities of a company acting on any statement included, or the inclusion or omission of any matter, in the prospectus which is misleading and has sustained any loss or damage as a consequence thereof, the company and every person who—
(a) is a director of the company at the time of the issue of the prospectus;
(b) has authorised himself to be named and is named in the prospectus as a director of the company, or has agreed to become such director, either immediately or after an interval of time;
(c) is a promoter of the company;
(d) has authorised the issue of the prospectus; and
(e) is an expert referred to in sub-section (5) of section 26,
shall, without prejudice to any punishment to which any person may be liable under section 36, be liable to pay compensation to every person who has sustained such loss or damage.
(2) No person shall be liable under sub-section (1), if he proves—
(a) that, having consented to become a director of the company, he withdrew his consent before the issue of the prospectus, and that it was issued without his authority or consent; or
(b) that the prospectus was issued without his knowledge or consent, and that on becoming aware of its issue, he forthwith gave a reasonable public notice that it was issued without his knowledge or consent;
(c) that, as regards every misleading statement purported to be made by an expert or contained in what purports to be a copy of or an extract from a report or valuation of an expert, it was a correct and fair representation of the statement, or a correct and fair copy of, or extract from, the report or valuation; and he had reasonable ground to believe and did up to the time of the issue of the prospectus believe, that the person making the statement was competent to make it and that the said person had given the consent required by sub-section (5) of section 26 to the issue of the prospectus and had not withdrawn that consent before filing of a copy of the prospectus with the Registrar or, to the defendant''s knowledge, before allotment thereunder.
(3) Notwithstanding anything contained in this section, where it is proved that a prospectus has been issued with intent to defraud the applicants for the securities of a company or any other person or for any fraudulent purpose, every person referred to in subsection (1) shall be personally responsible, without any limitation of liability, for all or any of the losses or damages that may have been incurred by any person who subscribed to the securities on the basis of such prospectus.', true, 'Companies (Amendment) Act, 2017 inserted Sec 35(2)(c) providing a specific expert-statement defence for directors/promoters.', 'Section 35 gives a civil remedy of compensation to investors who suffer loss or damage after subscribing for securities on the faith of a misleading prospectus. Compensation is payable jointly by the company, its directors, persons named as directors, promoters, persons authorising the issue, and experts under Section 26(5). Classic case law shapes the boundaries: the misstatement must be one of fact, not mere opinion or puffery (Smith v. Chadwick), and only a primary subscriber (not a subsequent market buyer, per Peek v. Gurney) can sue on the prospectus. A defendant escapes civil liability under Section 35(2) by proving withdrawal of consent before issue, immediate public notice upon learning of unauthorised issue, or — added by the 2017 Amendment in clause (c) — reasonable belief in a competent expert''s unwithdrawn statement. If fraud is proved under Section 35(3), liability becomes personal and unlimited.', 'Example 1 — Secondary market buyer (Peek v. Gurney): Ramesh buys shares on NSE from an existing shareholder after reading an IPO prospectus containing a misstatement. Ramesh cannot sue under Sec 35.
Example 2 — Director absent during issue: A director discovers the prospectus was published while he was abroad without his consent and immediately publishes a newspaper notice disowning it. Protected under Sec 35(2)(b).', 'Frequently tested on Peek v. Gurney (primary subscriber only), 2017 Amendment defence u/s 35(2)(c), and unlimited liability u/s 35(3).', '2026-12-04 15:57:54', '2026-12-06 13:37:19'),
  (438, 3, 'Sec 41', 'Global Depository Receipt (GDR)', 'Companies Act, 2013', '2026-27', null, '1. A company may, after passing a Special Resolution in its general meeting, issue depository receipts in any foreign country in such manner and subject to such conditions as may be prescribed.
2. Governed by Companies (Issue of Global Depository Receipts) Rules, 2014.', null, 'Thinking an Ordinary Resolution suffices for issuing GDRs — Sec 41 expressly requires a Special Resolution.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 41 GDR = Special Resolution + Foreign Depository Receipts.', 19, '41. Global depository receipt.— A company may, after passing a special resolution in its general
meeting, issue depository receipts in any foreign country in such manner, and subject to such conditions,
as may be prescribed.', false, '', 'Section 41 enables Indian companies to tap international capital markets by issuing Global Depository Receipts (GDRs) abroad. Before issuing depository receipts in any foreign country, the company must pass a Special Resolution in its general meeting and comply with the prescribed manner and conditions under the Companies (Issue of Global Depository Receipts) Rules, 2014.', 'Example 1 — Foreign capital raise: An Indian infrastructure company passes a Special Resolution at an EGM to issue USD-denominated GDRs on the Luxembourg Stock Exchange under Sec 41.', 'Quick MCQ testing the resolution required (Special Resolution) to issue GDRs under Sec 41.', '2026-12-04 15:57:54', '2026-12-06 13:37:19'),
  (439, 15, 'Sec 54', 'Issue of Sweat Equity Shares (Rule 8)', 'Companies Act, 2013', '2026-27', null, '1. Sweat equity (Sec 2(88)): Equity shares issued to directors or employees at a discount or for non-cash consideration for providing know-how, IPRs, or value additions.
2. Conditions u/s 54(1): Class already issued; Special Resolution (valid for allotment within 12 months) specifying number, current market price, consideration, and eligible classes; listed cos follow SEBI, unlisted follow Rule 8.
3. No age bar: 1-year commencement-of-business condition (clause c) OMITTED in 2017!
4. Rule 8 limits: Annual ceiling = HIGHER of 15% of existing paid-up equity capital OR Rs 5 crore issue value; Cumulative ceiling = 25% of paid-up equity capital at any time (50% for Startups up to 10 years from incorporation).
5. Mandatory 3-year lock-in from allotment date; Registered Valuer report required for share price & IPR/know-how; Register in Form SH-3; holders rank pari passu with equity shareholders.', null, 'Claiming a new company must wait 1 year after commencing business before issuing sweat equity — clause (c) was omitted w.e.f. 7 May 2018!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sweat = No 1y Wait! SR (12m) | Yearly: Higher(15%, 5 Cr) | Total: 25% (Startup 50% for 10y) | 3y Lock-in | SH-3.', 12, '54. Issue of sweat equity shares.—(1) Notwithstanding anything contained in section 53, a company may issue sweat equity shares of a class of shares already issued, if the following conditions are fulfilled, namely:—
(a) the issue is authorised by a special resolution passed by the company;
(b) the resolution specifies the number of shares, the current market price, consideration, if any, and the class or classes of directors or employees to whom such equity shares are to be issued;
(c) [Omitted by the Companies (Amendment) Act, 2017]
(d) where the equity shares of the company are listed on a recognised stock exchange, the sweat equity shares are issued in accordance with the regulations made by the Securities and Exchange Board in this behalf and if they are not so listed, the sweat equity shares are issued in accordance with such rules as may be prescribed.
(2) The rights, limitations, restrictions and provisions as are for the time being applicable to equity shares shall be applicable to the sweat equity shares issued under this section and the holders of such shares shall rank pari passu with other equity shareholders.', true, 'Companies (Amendment) Act, 2017 (w.e.f. 7-5-2018) omitted Sec 54(1)(c), removing the 1-year waiting period since commencement of business.', 'Section 54 carves out the primary exception to Section 53 by allowing a company to issue sweat equity shares (Section 2(88)) to its permanent employees or directors (including holding/subsidiary) at a discount or for non-cash consideration in exchange for know-how, IPRs, or value additions. Conditions: the share class must already be issued, authorised by a Special Resolution (valid for 12 months) stating quantity, market price, consideration, and eligible classes, and compliant with SEBI (if listed) or Rule 8 (if unlisted). Crucially, the 2017 Amendment omitted the 1-year waiting period from commencement of business, so even a newly incorporated company can issue sweat equity. Under Rule 8, annual issuance cannot exceed the HIGHER of 15% of existing paid-up equity or Rs 5 crore, and cumulative sweat equity cannot exceed 25% of paid-up equity (50% for Startups up to 10 years). Shares carry a mandatory 3-year lock-in, require Registered Valuer reports, are recorded in Form SH-3, and rank pari passu with ordinary equity.', 'Example 1 — Newly incorporated company: Trisha Ltd commenced business 1 year ago and wants to issue sweat equity. Valid — there is no minimum age requirement after the 2017 omission of Sec 54(1)(c).
Example 2 — Annual vs cumulative cap: XYZ Ltd has Rs 20 Cr paid-up equity and proposes Rs 4 Cr sweat equity. Annual limit = higher of 15% (Rs 3 Cr) or Rs 5 Cr = Rs 5 Cr; cumulative limit = 25% of Rs 20 Cr = Rs 5 Cr. Rs 4 Cr is valid.', 'Very high-frequency question testing the omitted 1-year age bar, annual limit (higher of 15% or Rs 5 Cr), 25%/50% cumulative cap, and 3-year lock-in.', '2026-12-04 15:57:54', '2026-12-06 13:37:19'),
  (440, 26, 'Sec 90', 'Register of Significant Beneficial Owners (SBO — BEN-1 to BEN-4)', 'Companies Act, 2013', '2026-27', null, '1. SBO Definition (Sec 90(1) + SBO Rules): Every INDIVIDUAL who (alone or together, or via persons/trusts incl. NRIs) holds indirectly (or together with direct holdings) >= 10% of shares, >= 10% of voting rights, >= 10% of distributable dividend/distribution, OR right/exercise of significant influence or control.
2. Declarations & Filings: SBO files Form BEN-1 with company within 30 days of acquiring/changing SBO status; Company files Form BEN-2 with ROC within 30 days of receipt; Company maintains Register in Form BEN-3.
3. Sec 90(4A) & (5)-(9) Tracing: Company must identify SBOs and send Form BEN-4 notice (reply within 30 days); if no/unsatisfactory reply, company MUST apply to NCLT within 15 days for share restrictions (transfer/voting/dividend freeze); NCLT decides in 60 days; if no lifting application within 1 year, shares transfer to IEPF!
4. Penalties (2020 Amendment): SBO default u/s 90(10) = Rs 50,000 + Rs 1,000/day (max Rs 2L); Company/officer default u/s 90(11) = Co Rs 1L + Rs 500/day (max Rs 5L), Officer Rs 25k + Rs 200/day (max Rs 1L); False info u/s 90(12) -> Sec 447.', null, 'Stating the Act''s 25% default instead of the SBO Rules'' prescribed 10% threshold, or thinking a company can be an SBO (ONLY an individual can be an SBO!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'SBO = Individual >=10% (Indirect+Direct) | BEN-1 (30d) -> BEN-2 (30d) + BEN-3 Reg | BEN-4 Notice (30d) -> NCLT (15d) -> 1y Unclaimed = IEPF!', 3, '90. Register of significant beneficial owners in a company.—(1) Every individual, who acting alone or together, or through one or more persons or trust, including a trust and persons resident outside India, holds beneficial interests, of not less than twenty-five per cent. or such other percentage as may be prescribed, in shares of a company or the right to exercise, or the actual exercising of significant influence or control as defined in clause (27) of section 2, over the company (herein referred to as "significant beneficial owner"), shall make a declaration to the company, specifying the nature of his interest and other particulars, in such manner and within such period of acquisition of the beneficial interest or rights and any change thereof, as may be prescribed:
Provided that the Central Government may prescribe a class or classes of persons who shall not be required to make declaration under this sub-section.
(2) Every company shall maintain a register of the interest declared by individuals under sub-section (1) and changes therein which shall include the name of individual, his date of birth, address, details of ownership in the company and such other details as may be prescribed.
(3) The register maintained under sub-section (2) shall be open to inspection by any member of the company on payment of such fees as may be prescribed.
(4) Every company shall file a return of significant beneficial owners of the company and changes therein with the Registrar containing names, addresses and other details as may be prescribed within such time, in such form and manner as may be prescribed.
(4A) Every company shall take necessary steps to identify an individual who is a significant beneficial owner in relation to the company and require him to comply with the provisions of this section.
(5) A company shall give notice, in the prescribed manner, to any person (whether or not a member of the company) whom the company knows or has reasonable cause to believe—
(a) to be a significant beneficial owner of the company;
(b) to be having knowledge of the identity of a significant beneficial owner or another person likely to have such knowledge; or
(c) to have been a significant beneficial owner of the company at any time during the three years immediately preceding the date on which the notice is issued,
and who is not registered as a significant beneficial owner with the company as required under this section.
(6) The information required by the notice under sub-section (5) shall be given by the concerned person within a period not exceeding thirty days of the date of the notice.
(7) The company shall,—
(a) where that person fails to give the company the information required by the notice within the time specified therein; or
(b) where the information given is not satisfactory,
apply to the Tribunal within a period of fifteen days of the expiry of the period specified in the notice, for an order directing that the shares in question be subject to restrictions with regard to transfer of interest, suspension of all rights attached to the shares and such other matters as may be prescribed.
(8) On any application made under sub-section (7), the Tribunal may, after giving an opportunity of being heard to the parties concerned, make such order restricting the rights attached with the shares within a period of sixty days of receipt of application or such other period as may be prescribed.
(9) The company or the person aggrieved by the order of the Tribunal may make an application to the Tribunal for relaxation or lifting of the restrictions placed under sub-section (8), within a period of one year from the date of such order:
Provided that if no such application has been filed within a period of one year from the date of the order under sub-section (8), such shares shall be transferred, without any restrictions, to the authority constituted under sub-section (5) of section 125, in such manner as may be prescribed.
(10) If any person fails to make a declaration as required under sub-section (1), he shall be liable to a penalty of fifty thousand rupees and in case of continuing failure, with a further penalty of one thousand rupees for each day after the first during which such failure continues, subject to a maximum of two lakh rupees.
(11) If a company, required to maintain register under sub-section (2) and file the information under sub-section (4) or required to take necessary steps under sub-section (4A), fails to do so or denies inspection as provided therein, the company shall be liable to a penalty of one lakh rupees and in case of continuing failure, with a further penalty of five hundred rupees for each day, after the first during which such failure continues, subject to a maximum of five lakh rupees and every officer of the company who is in default shall be liable to a penalty of twenty-five thousand rupees and in case of continuing failure, with a further penalty of two hundred rupees for each day, after the first during which such failure continues, subject to a maximum of one lakh rupees.
(12) If any person wilfully furnishes any false or incorrect information or suppresses any material information of which he is aware in the declaration made under this section, he shall be liable to action under section 447.', true, 'Substituted by 2017 Amendment, updated by 2019 & 2020 Amendments and SBO Rules 2018/2019: 10% prescribed threshold, BEN-1 (30d), BEN-2 (30d), BEN-3 register, BEN-4 notice (30d), NCLT 15d application, 1-year IEPF transfer.', 'Section 90 (completely revamped by the 2017–2020 Amendments and SBO Rules, 2018/2019) pierces multi-layered corporate and trust holdings to expose the real natural person behind a company. A Significant Beneficial Owner (SBO) must be an INDIVIDUAL who, alone or together with others/trusts, holds indirectly (or together with direct holdings) at least 10% of shares, voting rights, or distributable dividends, or exercises significant influence or control. The SBO files Form BEN-1 within 30 days; the company records it in Form BEN-3 and files Form BEN-2 with ROC within 30 days. Under Section 90(4A)–(9), the company must actively identify SBOs via Form BEN-4 notice (30-day reply); if unanswered or unsatisfactory, it must apply to NCLT within 15 days to freeze transfer, voting, and dividend rights — and if unchallenged for 1 year, those shares transfer to IEPF! Wilful falsehoods attract Section 447.', 'Example 1 — Indirect holding test: Mr. A holds 55% (majority stake) in HoldCo, which holds 20% of Reporting Co. Mr. A is an SBO of Reporting Co (>=10% indirect) and must file BEN-1 within 30 days.
Example 2 — Ignoring BEN-4: A shareholder ignores a BEN-4 notice for 30 days; the company must petition NCLT within 15 days for freezing share rights, risking IEPF transfer after 1 year.', 'High-priority question on the 10% SBO threshold, BEN-1/2/3/4 forms, 15-day NCLT application, 1-year IEPF transfer, and 2020 penalties.', '2026-12-04 15:57:54', '2026-12-07 12:37:27'),
  (441, 26, 'Sec 92', 'Annual Return (Form MGT-7 / MGT-7A & MGT-8)', 'Companies Act, 2013', '2026-27', null, '1. Every company prepares Annual Return as on FY close in Form MGT-7 (OPC & Small Companies file abridged Form MGT-7A from FY 2020-21 onwards).
2. Signing: Signed by Director + CS (or PCS if no CS); for OPC, Small Co, and Private Co (if Start-up): CS alone, or Director if no CS.
3. Certification in Form MGT-8 by PCS (Sec 92(2)): Mandatory for Listed companies AND companies with Paid-up Capital >= Rs 10 crore OR Turnover >= Rs 50 crore.
4. Sec 92(3) (2017 Amendment): Place copy of Annual Return on company website (if any) and disclose web-link in Board''s Report (MGT-9 extract omitted!).
5. Filing u/s 92(4): File with ROC within 60 days from AGM date (or due date if no AGM held). Penalty u/s 92(5) (2020 Amendment): Rs 10,000 + Rs 100/day, max Rs 2,00,000 (Co) & Rs 50,000 (Officer); PCS wrong MGT-8 u/s 92(6): Rs 2,00,000.', null, 'Asking for Form MGT-9 extract in Board''s Report (omitted in 2017 Amendment!), forgetting MGT-7A for OPC/Small Co, or quoting old Rs 50k-5L penalties.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'MGT-7 (MGT-7A OPC/Small) | MGT-8 (Listed / PUC >=10 Cr / TO >=50 Cr) | Website Link in BR (No MGT-9!) | File 60d from AGM | Penalty: 10k+100/d (Max 2L/50k).', 5, '92. Annual return.—(1) Every company shall prepare a return (hereinafter referred to as the annual
return) in the prescribed form containing the particulars as they stood on the close of the financial year
regarding—
(a) its registered office, principal business activities, particulars of its holding, subsidiary and
associate companies;
(b) its shares, debentures and other securities and shareholding pattern;
(c) [Omitted by the Companies (Amendment) Act, 2017]
(d) its members and debenture-holders along with changes therein since the close of the previous
financial year;
(e) its promoters, directors, key managerial personnel along with changes therein since the close
of the previous financial year;
(f) meetings of members or a class thereof, Board and its various committees along with
attendance details;
(g) remuneration of directors and key managerial personnel;
(h) penalty or punishment imposed on the company, its directors or officers and details of
compounding of offences and appeals made against such penalty or punishment;

(i) matters relating to certification of compliances, disclosures as may be prescribed;
(j) details, as may be prescribed, in respect of shares held by or on behalf of the Foreign
Institutional Investors indicating their names, addresses, countries of incorporation, registration and
percentage of shareholding held by them; and
(k) such other matters as may be prescribed,
and signed by a director and the company secretary, or where there is no company secretary, by a
company secretary in practice:
Provided that in relation to One Person Company and small company, the annual return shall be
signed by the company secretary, or where there is no company secretary, by the director of the company.
(2) The annual return, filed by a listed company or, by a company having such paid-up capital and
turnover as may be prescribed, shall be certified by a company secretary in practice in the prescribed
form, stating that the annual return discloses the facts correctly and adequately and that the company has
complied with all the provisions of this Act.
(3) Every company shall place a copy of the annual return on the website of the company, if any, and the web-link of such annual return shall be disclosed in the Board''s report.
(4) Every company shall file with the Registrar a copy of the annual return, within sixty days from the date on which the annual general meeting is held or where no annual general meeting is held in any year within sixty days from the date on which the annual general meeting should have been held together with the statement specifying the reasons for not holding the annual general meeting, with such fees or additional fees as may be prescribed.
(5) If any company fails to file its annual return under sub-section (4), before the expiry of the period specified therein, such company and its every officer who is in default shall be liable to a penalty of ten thousand rupees and in case of continuing failure, with further penalty of one hundred rupees for each day during which such failure continues, subject to a maximum of two lakh rupees in case of a company and fifty thousand rupees in case of an officer who is in default.
(6) If a company secretary in practice certifies the annual return otherwise than in conformity with the requirements of this section or the rules made thereunder, he shall be liable to a penalty of two lakh rupees.', true, '2017 & 2020 Amendments: Indebtedness (92(1)(c)) omitted; MGT-9 extract replaced by Sec 92(3) website link in Board''s Report; Form MGT-7A introduced for OPC & Small Cos (FY 2020-21+); 92(5)-(6) decriminalised.', 'Section 92 mandates an Annual Return reflecting the company''s position at financial-year close in Form MGT-7 (or abridged Form MGT-7A for OPCs and Small Companies). It is signed by a director and the Company Secretary (or a Practising CS if none; for OPC/Small/Start-up private companies, CS alone or a director suffices). Listed companies and companies with Paid-up Capital >= Rs 10 crore or Turnover >= Rs 50 crore also need PCS certification in Form MGT-8. Under the 2017-amended Section 92(3), the old MGT-9 Board''s Report extract is gone — companies simply post the Annual Return on their website (if any) and state the web-link in the Board''s Report. File with ROC within 60 days of AGM; late filing attracts Rs 10,000 plus Rs 100/day (capped at Rs 2 lakh for company, Rs 50,000 for officer), and faulty MGT-8 certification costs the PCS Rs 2 lakh.', 'Example 1 — MGT-8 threshold: An unlisted company has Rs 12 crore paid-up capital and Rs 30 crore turnover. Since PUC >= Rs 10 crore, MGT-8 certification by PCS is mandatory.
Example 2 — AGM not held: If AGM is not held, the 60-day clock runs from the latest date on which the AGM should have been held, filed with reasons.', 'Top-tested section: MGT-7 vs MGT-7A, MGT-8 thresholds (10 Cr / 50 Cr), website link u/s 92(3), 60-day filing, and 2020 penalties.', '2026-12-04 15:57:54', '2026-12-07 12:37:27'),
  (443, 26, 'Sec 110', 'Postal Ballot (Rule 22)', 'Companies Act, 2013', '2026-27', null, '1. Sec 110(1): Company SHALL transact Rule 22(16) items ONLY by postal ballot (e.g., alteration of MOA objects, shifting Reg Office outside local limits, Sec 27 prospectus variation, DVR issue, Sec 68 buy-back, Sec 180(1)(a) undertaking sale, etc.), and MAY transact any other item except Ordinary Business & items where directors/auditors have right to be heard.
2. 2017 Proviso Relief: Any item mandatory for postal ballot u/s 110(1)(a) MAY be transacted at a GM by a company required to provide e-voting u/s 108!
3. Rule 22 Exemptions: OPCs and companies having <= 200 members are NOT required to transact any business through postal ballot.
4. Procedure: 30-day window from notice dispatch for members to assent/dissent; Scrutinizer submits report within 7 days of last receipt date.', null, 'Forgetting the 2017 proviso allowing e-voting companies (Sec 108) to transact postal-ballot items at a GM, or allowing Ordinary Business by postal ballot.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Postal Ballot (30d) = Rule 22 Mandatory Items, EXCEPT E-Voting Cos u/s 108 (2017 Proviso) | Exempt: OPC & <=200 Members | Never for Ordinary Business!', 22, '110. Postal ballot.—(1) Notwithstanding anything contained in this Act, a company—
(a) shall, in respect of such items of business as the Central Government may, by notification,
declare to be transacted only by means of postal ballot; and
(b) may, in respect of any item of business, other than ordinary business and any business in
respect of which directors or auditors have a right to be heard at any meeting, transact by means of
postal ballot,
in such manner as may be prescribed, instead of transacting such business at a general meeting.
(2) If a resolution is assented to by the requisite majority of the shareholders by means of postal
ballot, it shall be deemed to have been duly passed at a general meeting convened in that behalf.', true, '2017 Amendment added proviso to Sec 110(1): any mandatory postal-ballot item may instead be transacted at a general meeting by a company required to provide e-voting u/s 108!', 'Section 110 read with Rule 22 allows widespread shareholder participation without physical attendance. Certain major decisions (such as altering MOA objects, shifting the registered office outside city limits, Section 27 prospectus variation, buy-back, or selling an undertaking) must go through postal ballot — EXCEPT, under the 2017 Amendment proviso, companies required to provide Section 108 e-voting may transact them at a general meeting instead. OPCs and companies with up to 200 members are exempt from mandatory postal ballot, and Ordinary Business or items giving directors/auditors a right to be heard can never go by postal ballot. Members get 30 days from notice dispatch to vote, and the scrutinizer reports within 7 days.', 'Example 1 — 2017 e-voting relief: A listed company wants to sell an undertaking u/s 180(1)(a); because it provides e-voting u/s 108, it can pass the Special Resolution at an AGM/EGM instead of separate postal ballot.
Example 2 — 200-member exemption: A private company with 150 members issues DVR shares; exempt from Rule 22 postal ballot.', 'Tested on the 2017 e-voting proviso, <=200 member / OPC exemption, bar on Ordinary Business, and 30-day voting window.', '2026-12-04 15:57:54', '2026-12-07 12:37:27'),
  (444, 26, 'Sec 118', 'Minutes of Proceedings of General Meeting, Board & Other Meetings', 'Companies Act, 2013', '2026-27', null, '1. Minutes must be prepared, signed, and kept within 30 DAYS of the conclusion of every general meeting, class/creditor meeting, Board/committee meeting, or postal ballot (Rule 25).
2. Consecutively numbered pages; fair and correct summary of proceedings; Chairman has absolute discretion to exclude defamatory, irrelevant, or detrimental matter.
3. Signing (Rule 25): GM minutes signed by Chairman of that meeting within 30 days (or next Director authorised by Board if Chairman dies/unable); Board minutes signed by Chairman of that meeting or Chairman of next succeeding meeting.
4. Sec 118(10): Mandatory observance of ICSI Secretarial Standards (SS-1 Board, SS-2 General Meetings). Minutes preserved PERMANENTLY (Rule 25).
5. Penalties: Default u/s 118(11) = Co Rs 25,000, Officer Rs 5,000; Tampering with minutes u/s 118(12) = Imprisonment up to 2 years AND fine Rs 25,000 to Rs 1,00,000.', null, 'Thinking Board minutes can only be signed by the Chairman of THAT meeting (Rule 25 allows Chairman of that OR next meeting for Board, whereas GM minutes require Chairman of that meeting unless dead/unable).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Minutes in 30d (Permanent) | SS-1 & SS-2 Mandatory (118(10)) | Default: 25k Co / 5k Officer | Tampering: 2y AND 25k-1L.', 30, '118. Minutes of proceedings of general meeting, meeting of Board of Directors and other
meeting and resolutions passed by postal ballot.—(1) Every company shall cause minutes of the
proceedings of every general meeting of any class of shareholders or creditors, and every resolution
passed by postal ballot and every meeting of its Board of Directors or of every committee of the Board, to
be prepared and signed in such manner as may be prescribed and kept within thirty days of the conclusion
of every such meeting concerned, or passing of resolution by postal ballot in books kept for that purpose
with their pages consecutively numbered.
(2) The minutes of each meeting shall contain a fair and correct summary of the proceedings thereat.
(3) All appointments made at any of the meetings aforesaid shall be included in the minutes of the
meeting.
(4) In the case of a meeting of the Board of Directors or of a committee of the Board, the minutes
shall also contain—
(a) the names of the directors present at the meeting; and
(b) in the case of each resolution passed at the meeting, the names of the directors,
if any, dissenting from, or not concurring with the resolution.
(5) There shall not be included in the minutes, any matter which, in the opinion of the Chairman of
the meeting,—
(a) is or could reasonably be regarded as defamatory of any person; or
(b) is irrelevant or immaterial to the proceedings; or
(c) is detrimental to the interests of the company.
(6) The Chairman shall exercise absolute discretion in regard to the inclusion or non-inclusion of any
matter in the minutes on the grounds specified in sub-section (5).
(7) The minutes kept in accordance with the provisions of this section shall be evidence of the
proceedings recorded therein.
(8) Where the minutes have been kept in accordance with sub-section (1) then, until the contrary is
proved, the meeting shall be deemed to have been duly called and held, and all proceedings thereat to
have duly taken place, and the resolutions passed by postal ballot to have been duly passed and in
particular, all appointments of directors, key managerial personnel, auditors or company secretary in
practice, shall be deemed to be valid.
(9) No document purporting to be a report of the proceedings of any general meeting of a company
shall be circulated or advertised at the expense of the company, unless it includes the matters required by
this section to be contained in the minutes of the proceedings of such meeting.
(10) Every company shall observe secretarial standards with respect to general and Board meetings
specified by the Institute of Company Secretaries of India constituted under section 3 of the Company
Secretaries Act, 1980 (56 of 1980), and approved as such by the Central Government.
(11) If any default is made in complying with the provisions of this section in respect of any meeting, the company shall be liable to a penalty of twenty-five thousand rupees and every officer of the company who is in default shall be liable to a penalty of five thousand rupees.
(12) Any person found guilty of tampering with the minutes of the proceedings of meeting shall be punishable with imprisonment for a term which may extend to two years and with fine which shall not be less than twenty-five thousand rupees but which may extend to one lakh rupees.', true, 'Companies (Amendment) Act, 2020 fixed Sec 118(11) penalties at Rs 25,000 (company) and Rs 5,000 (officer); Secretarial Standards SS-1 & SS-2 compliance mandatory u/s 118(10).', 'Section 118 read with Rule 25 requires every company to record fair and accurate minutes of every general meeting, class/creditor meeting, Board/committee meeting, and postal ballot in consecutively numbered minute books within 30 days of meeting conclusion, and preserve them permanently. The Chairman holds absolute discretion to exclude defamatory, irrelevant, or company-detrimental remarks. General meeting minutes are signed by that meeting''s Chairman within 30 days (or a Board-authorised director if he dies/is unable), whereas Board minutes may be signed by the Chairman of that meeting or the next succeeding meeting. Section 118(10) mandates compliance with ICSI Secretarial Standards (SS-1 and SS-2). Default attracts Rs 25,000 (company) and Rs 5,000 (officer), while tampering attracts up to 2 years jail AND Rs 25,000 to Rs 1 lakh fine.', 'Example 1 — Chairman dies within 30 days: GM Chairman dies 10 days after AGM before signing minutes; the Board authorises another director to sign within the 30-day window under Rule 25.
Example 2 — Tampering penalty: A company secretary alters a recorded dividend figure in signed minutes; liable to up to 2 years imprisonment AND Rs 25,000–1,00,000 fine u/s 118(12).', 'High-yield question on the 30-day preparation window, GM vs Board signing rules, SS-1/SS-2 mandate, permanent preservation, and tampering penalty.', '2026-12-04 15:57:54', '2026-12-07 12:37:27'),
  (445, 87, 'Sec 2(1)(a)', 'Address', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Scope: the definition deals with the address of a partner of a limited liability partnership.
2. Individual partner: the address is his usual residential address.
3. Body corporate partner: the address is the address of its registered office.
4. No carve-out: the definition provides no exception for any kind of partner.', null, 'Giving a temporary hotel address instead of usual residence/registered office.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Address = Place of Residence (Individual) or Registered Office (Body Corporate).', 8, ': “Address” in relation to a partner of a limited liability partnership, means— (i) if an individual, his usual residential address; and (ii) if a body corporate, the address of its registered office. 2. Body Corporate', false, null, 'What it does: It fixes whose address counts as the address of a partner, and it treats the two kinds of partner differently.
Who it binds: Partners of an LLP, and the LLP itself, since the partner''s address forms part of what the LLP''s records carry.
When it bites: Whenever the address of a partner has to be recorded or notified - on admission to the LLP, and on any subsequent change of address.
What happens: For a partner who is an individual, the address is his usual residential address. For a partner that is a body corporate, the address is the address of its registered office.
The exception: There is no carve-out in the definition. The two limbs are mutually exclusive, and the only question you have to ask is whether the partner is an individual or a body corporate.', 'Example 1 — A partner of an LLP is a salaried employee who owns a flat in Pune and works in Mumbai. The address of that partner is the Pune flat, because for an individual partner the address is the usual residential address.
Example 2 — One of the partners is a private limited company whose registered office is in Chennai. The address of that partner is the Chennai registered office, because a body corporate partner is addressed at its registered office.', 'ICAI sets an individual partner against a partner that is a company and asks which address goes into the records. The trap is applying the registered office rule to an individual partner, or the residential address rule to a company partner.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (446, 87, 'Sec 2(1)(e)', 'Business', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Inclusion: business includes every trade.
2. Inclusion: business includes every profession.
3. Inclusion: business includes every service.
4. Inclusion: business includes every occupation.
5. Exception: any activity which the Central Government may, by notification, exclude.
6. Form of the exception: the exclusion is made by notification of the Central Government; the clause itself names no excluded activity.', null, 'Assuming non-profit/social ventures cannot be an LLP — LLP Act requires carrying on a lawful business with a view to profit (Sec 11).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Business = T-P-S-O (Trade, Profession, Service, Occupation), EXCEPT notified exclusions.', 10, ': “Business” includes every trade, profession, service and occupation except any activity which the Central Government may, by notification, exclude. Means A company & includes - LLP, foreign LLP, foreign company, Does not include – corporation sole; co- operative society & any other body corporate notified by Central Government. CORPORATE AND OTHER LAWS 12.6 4. Chartered Accountant', false, null, 'What it does: It defines business widely for the purposes of the LLP Act.
Who it binds: Every LLP, and every partner whose conduct has to be tested against what the LLP''s business is.
When it bites: Whenever a provision of the Act turns on the nature of the activity - for instance when deciding whether an act falls in the course of the LLP''s business.
What happens: Business includes every trade, every profession, every service and every occupation, so an LLP engaged in any of these is carrying on business within the meaning of the clause.
The exception: The Central Government may, by notification, exclude any activity. That is the only carve-out, and it operates through a notification rather than through the section itself.', 'Example 1 — An LLP runs a software consultancy and also takes on a teaching assignment. Teaching is a profession and so falls within business, unless the Central Government has excluded that activity by notification.
Example 2 — The Central Government notifies that the activity of running a certain class of lottery is excluded. An LLP carrying on only that activity is not carrying on business within the meaning of this clause, so the business-linked provisions of the Act do not bite on it.', 'ICAI uses this clause to test how wide the word business is, and to check the route by which an activity is carved out. The trap is reading the clause as a closed list, or forgetting that the only exclusion mechanism is a notification, which the Act itself does not specify.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (447, 87, 'Sec 2(1)(f)', 'Chartered Accountant', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. First limb: the person must be a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949.
2. Second limb: the person must have obtained a certificate of practice under sub-section (1) of section 6 of the Chartered Accountants Act, 1949.
3. Nature: the two requirements are cumulative and both must be met.
4. No carve-out: the definition provides no exception for any class of person.', null, 'Confusing a Cost Accountant or Company Secretary with a Chartered Accountant u/s 2(1)(f).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'CA = Member of ICAI under CA Act, 1949.', 12, ': means a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949 and who has obtained a certificate of practice under sub-section (1) of section 6 of that Act. 5. Designated Partner', false, null, 'What it does: It defines the kind of Chartered Accountant that the LLP Act means, by adding a second requirement to the definition already contained in the Chartered Accountants Act.
Who it binds: Persons who wish to act as a Chartered Accountant for the purposes of the LLP Act, and the LLPs and engagements that need one.
When it bites: Whenever the Act refers to a Chartered Accountant - for instance in connection with the accounts of an LLP and the audit of those accounts.
What happens: The person must be a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949, and must also have obtained a certificate of practice under sub-section (1) of section 6 of that Act.
The exception: There is no carve-out. The two requirements are cumulative: enrolment as a Chartered Accountant by itself is not enough, because the certificate of practice is needed as well.', 'Example 1 — A firm appoints a Chartered Accountant who is enrolled with the institute but has not taken out a certificate of practice. He is not a Chartered Accountant for the purposes of the LLP Act, because clause (f) requires both conditions.
Example 2 — A Chartered Accountant holds a certificate of practice granted under sub-section (1) of section 6 of the Chartered Accountants Act, 1949 and appears for an LLP in connection with its accounts. He answers to this definition, and the LLP Act''s references to a Chartered Accountant reach him.', 'ICAI asks which person qualifies as a Chartered Accountant under the LLP Act. The trap is treating the definition as a bare cross-reference to the Chartered Accountants Act: the certificate of practice under section 6(1) is an additional requirement, and both limbs have to be satisfied.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (448, 87, 'Sec 2(1)(j)', 'Designated partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Definition: designated partner means any partner designated as such pursuant to section 7.
2. Source of the requirements: the number of designated partners, their individual status and the residency condition are all found in section 7.
3. No independent test: this clause adds no requirement of its own.
4. No carve-out: the definition provides no exception.', null, 'Treating every partner as a Designated Partner automatically.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'DP = Partner designated u/s 7.', 14, ': “Designated partner” means any partner designated as such pursuant to section 7. 6. Entity', false, null, 'What it does: It is a short cross-reference that tells you where the concept of designated partner comes from.
Who it binds: The partners of an LLP, since section 7 decides which partners can be designated and on what conditions.
When it bites: Whenever the Act refers to a designated partner, and so whenever the section 7 conditions - two designated partners, at least one of them resident in India - have to be checked.
What happens: A designated partner is simply a partner who has been designated as such pursuant to section 7. The clause adds no separate test of its own, so whatever section 7 requires of a designated partner is what the term carries.
The exception: There is no carve-out in the clause. Note that the definition is by reference, so the requirements live in section 7 and this clause simply adopts them.', 'Example 1 — An LLP has four partners, all individuals, and designates two of them as designated partners under section 7, with one of the two resident in India. Those two are designated partners within the meaning of this clause, and the other two partners are not.
Example 2 — The partners of an LLP are all body corporate, and the nominees of two of them act as designated partners under the proviso to section 7. Those nominees are designated partners for the purposes of the LLP Act, since they are designated as such pursuant to section 7.', 'ICAI rarely tests this clause alone; it appears as the gateway to the section 7 conditions, especially the residency rule and the position where all partners are companies. The trap is reading the definition as creating a separate class of partner with its own rules, instead of a pointer to section 7.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (449, 87, 'Sec 2(1)(k)', 'Entity', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Core meaning: entity means any body corporate.
2. Extension: a firm set up under the Indian Partnership Act, 1932 is included as an entity.
3. Limit of the extension: the extension applies for the purposes of sections 18, 46, 47, 48, 49, 50, 52 and 53 only.
4. Outside the listed sections: entity means a body corporate and the firm is not included.
5. No carve-out: the clause provides no exception to the core meaning.', null, 'Treating a traditional partnership firm u/s 4 Partnership Act as an ''entity'' u/s 2(1)(k).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Entity = Any Body Corporate or Foreign Corp/LLP (excludes sole proprietorship).', 16, ': “Entity” means any body corporate and includes, for the purposes of sections 18, 46, 47, 48, 49, 50, 52 and 53, a firm setup under the Indian Partnership Act, 1932. 7. Financial Year', false, null, 'What it does: It supplies the word entity for the Act and, for a listed set of provisions, widens that word to include a partnership firm.
Who it binds: Every LLP and its partners, and a partnership firm where one of the listed sections is in issue.
When it bites: Whenever one of sections 18, 46, 47, 48, 49, 50, 52 and 53 applies and the question is whether a firm set up under the Indian Partnership Act, 1932 is caught along with body corporates.
What happens: Entity means any body corporate. For the purposes of those eight sections, a firm set up under the Indian Partnership Act, 1932 is also an entity.
The exception: The extension to partnership firms is confined to those sections. In every other provision of the Act, entity means a body corporate and a firm falls outside it.', 'Example 1 — A firm set up under the Indian Partnership Act, 1932 is involved in a matter under section 48 of the LLP Act. For the purposes of that section the firm is treated as an entity along with body corporate, because section 48 is one of the listed sections.
Example 2 — The same firm is involved in a matter under a provision that is not among sections 18, 46, 47, 48, 49, 50, 52 and 53. The extension does not apply there, so in that provision entity means a body corporate and the firm is not included.', 'ICAI asks for the meaning of entity and, more often, whether a partnership firm is caught by a given section. The trap is treating the inclusion of a firm as general - it is tied to the eight listed sections and to nothing else.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (450, 87, 'Sec 2(1)(l)', 'Financial year', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Normal period: the financial year of a LLP runs from the 1st day of April of a year to the 31st day of March of the following year.
2. Proviso: where the LLP is incorporated after the 30th day of September of a year, its financial year may end on the 31st day of March of the year next following that year.
3. Effect of the proviso: the first financial year of such a LLP can run for more than twelve months.
4. First accounts: the period for which the first accounts of a LLP are prepared shall not exceed eighteen months.', null, 'Closing the first FY on 31 March of the same year when incorporated in February.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'FY = 1 Apr to 31 Mar (if incorporated >= 1 Jan, ends 31 Mar of NEXT year).', 18, ': “Financial year”, in relation to a LLP, means the period from the 1st day of April of a year to the 31st day of March of the following year. However, in the case of a LLP incorporated after the 30th day of September of a year, the financial year may end on the 31st day of March of the year next following that year. Example: If a LLP has been incorporated on 15th October, 2022, then its financial year may be from 15th October, 2022 to 31st March, 2024. However, the LLP can always maintain its first accounts from 15th October, 2022 to 31st March, 2023 i.e. for a period of less than 12 months. The period for which the first accounts of LLP are prepared shall not exceed 18 months. The Income Tax department has prescribed uniform financial year from 1st April to 31st March of next year. In keeping with the Income tax law, the financial year for LLP should always be from 1st April to 31st March each year. 8. Foreign LLP [section 2(1)(m)]: It means a LLP formed, incorporated or registered outside India which establishes a place of business within India. 9. Limited liability partnership', false, null, 'What it does: It fixes the accounting year of an LLP and provides a special first-year rule for an LLP incorporated late in a year.
Who it binds: Every LLP, and every partner whose accounts are drawn up for a financial year.
When it bites: On incorporation, when the first financial year has to be fixed, and then on every 1 April.
What happens: The financial year runs from the 1st day of April of a year to the 31st day of March of the following year. Where the LLP is incorporated after the 30th day of September of a year, its financial year may end on the 31st day of March of the year next following that year, so the first period can be longer than twelve months.
The exception: The proviso for a LLP incorporated after 30 September is the only departure from the April to March year. Accounts prepared for the first period of an LLP shall not exceed eighteen months.', 'Example 1 — An LLP is incorporated on 15 October 2022. Its first financial year may run to 31 March 2024, that is from 15 October 2022 to 31 March 2024, because the LLP was incorporated after 30 September of 2022.
Example 2 — The same LLP prepares its first accounts for the period from 15 October 2022 to 31 March 2023, which is about five and a half months. It may instead carry the first financial year to 31 March 2024, which is about seventeen and a half months, and both periods are within the eighteen months allowed for the first accounts of an LLP.
Example 3 — An LLP incorporated on 1 August 2026 gets no late-incorporation concession, because 1 August falls before 30 September. Its first financial year runs to 31 March 2027, and every financial year thereafter runs from 1 April to 31 March.', 'ICAI gives an incorporation date and asks for the first financial year and the period of the first accounts, or asks for the filing date that follows from it. The traps are the 30 September cut-off in the proviso and the eighteen-month ceiling on the first accounts, which is a separate limit from the first financial year rule.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (451, 87, 'Sec 2(1)(n)', 'Limited Liability Partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP: a partnership formed and registered under the Limited Liability Partnership Act, 2008.
2. Two limbs: the arrangement must be both formed and registered under the Act.
3. Registration is essential: an arrangement of partners not registered under the Act is not an LLP within this definition.
4. Scope: the clause defines the entity only and does not itself state the liability of partners.
5. No carve-out: the definition provides no exception.', null, 'Thinking an LLP is not a body corporate.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'LLP = Hybrid of Company (Separate Legal Entity, Limited Liability) + Partnership (Flexibility).', 20, ': Limited Liability Partnership means a partnership formed and registered under this Act. 10. Limited Liability partnership agreement', false, null, 'What it does: It states the central legal idea of the Act - the LLP is a partnership that is both formed and registered under the Act.
Who it binds: The LLP and its partners, and anyone who has to describe the entity they belong to.
When it bites: Whenever the status of the entity has to be established, for instance when a document has to say who is liable for an obligation.
What happens: A limited liability partnership is a partnership formed and registered under the Limited Liability Partnership Act, 2008. Registration is part of the definition, so an arrangement of partners that has not been registered is not an LLP under the Act.
The exception: There is no carve-out in the definition. Note that it says nothing about capital or liability; the limited liability of partners is worked out separately in section 28.', 'Example 1 — Two individuals and one company enter into a partnership agreement and carry on a consulting business, but they do not register the entity with the Registrar. The arrangement is a partnership in the general sense, but it is not a limited liability partnership within the meaning of this clause, because registration under the Act is part of the definition.
Example 2 — A partnership is formed and registered under the Limited Liability Partnership Act, 2008. It is a limited liability partnership within the meaning of this clause, and the limited liability of its partners is then worked out under section 28.', 'ICAI uses this clause to test whether a given arrangement is an LLP at all. The trap is reading it as the liability rule: the clause only says what an LLP is, and the limited liability itself comes from section 28.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (452, 87, 'Sec 2(1)(o)', 'LLP agreement', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP agreement means any written agreement between the partners of the LLP or between the LLP and its partners.
2. It must be in writing.
3. It determines the mutual rights and duties of the partners.
4. It also determines the partners'' rights and duties in relation to that LLP.
5. The First Schedule shall be applicable for all matters not covered by the agreement.
6. The First Schedule is confined to the same subject, namely the mutual rights and duties of the partners and their rights and duties in relation to the LLP.
7. Where the agreement covers a matter, the agreement governs and the First Schedule is not called in.', null, 'Forgetting that Schedule I governs whenever the LLP Agreement is silent.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'LLP Agreement = Mutual Rights & Duties (Schedule I applies if silent).', 22, ': It means any written agreement between the partners of the LLP or between the LLP and its partners which determines the mutual rights and duties of the partners and their rights and duties in relation to that LLP. The First Schedule shall be applicable for all matters not covered by the Agreement w.r.t. the mutual rights and duties of the partners and their rights and duties in relation to the LLP. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.7 11. Name', false, null, 'What it does: it defines the LLP agreement as the written agreement between the partners, or between the LLP and its partners, that settles their mutual rights and duties.
Who it binds: the partners and the LLP itself - the agreement is the internal constitution of the firm.
When it bites: whenever the rights and duties of partners are in issue, and it is the first place a question of rights or duty is looked up.
What happens: the agreement determines the mutual rights and duties of the partners and their rights and duties in relation to that LLP. Where the agreement is silent, the First Schedule applies to all matters not covered by the agreement, on the same subject - the mutual rights and duties of the partners and their rights and duties in relation to the LLP.
The exception: there is none as such; the only fill-in is the First Schedule, and it applies to gaps in the agreement, not to matters the agreement deals with.', 'Example 1 — Two partners of an LLP agree in writing that profits are shared equally and that neither may borrow above a stated amount. That written document is the LLP agreement, and it determines their mutual rights and duties and their duties in relation to the LLP.
Example 2 — The LLP agreement deals with profit sharing but is silent on the manner in which a new partner is admitted. The First Schedule applies to that gap, because the First Schedule is applicable for all matters not covered by the agreement.
Example 3 — The LLP agreement sets out the voting ratio for decisions on the business of the LLP. On that matter the agreement itself governs; the First Schedule is not called in, since the matter is covered by the agreement.', 'ICAI frames this as the definition of the LLP agreement plus the rule that fills the gaps. The trap is treating the First Schedule as applying to all matters rather than only to matters the agreement does not cover, and forgetting that the agreement may run between the LLP and its partners and not only between the partners themselves.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (453, 87, 'Sec 2(1)(p)', 'Place of business', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Scope: the definition states the name of a partner of a limited liability partnership.
2. Individual partner: the name means his forename, middle name and surname.
3. Body corporate partner: the name means its registered name.
4. Only two classes: individual and body corporate are covered.
5. No exception: the definition provides no further carve-out.', null, 'Excluding a branch or administrative office.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Place of Business = Main/Branch/Share Transfer Office.', 24, ': in relation to a partner of a limited liability partnership, means— (i) if an individual, his forename, middle name and surname; and (ii) if a body corporate, its registered name; 12. Partner', false, null, 'What it does: it states the name of a partner, in relation to a limited liability partnership, according to the kind of partner.
Who it binds: every partner of an LLP, and the LLP''s records wherever a partner''s name has to be stated.
When it bites: on any occasion a partner''s name is to be entered - on admission, on incorporation, or on a change in the partner list.
What happens: for a partner who is an individual, the name is his forename, middle name and surname; for a partner that is a body corporate, the name is its registered name.
The exception: none is stated. The definition simply divides partners into the two classes, and the limb that applies turns only on whether the partner is an individual or a body corporate.', 'Example 1 — An individual partner of an LLP is named Ramesh Kumar Sharma. His name for the purposes of the Act is his forename Ramesh, his middle name Kumar and his surname Sharma.
Example 2 — A partner of the same LLP is a body corporate whose registered name is Sunrise Analytics Private Limited. The name of that partner is Sunrise Analytics Private Limited, that is, its registered name, and the individual''s forename rule does not apply to it.', 'ICAI poses this as a short two-limb definition question, sometimes with a partner who is a company. The trap is giving only the surname for an individual partner, and expecting the registered office address of a body corporate partner - the definition deals with the registered name, not with the address.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (454, 87, 'Sec 2(1)(q)', 'Partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner, in relation to an LLP, means any person who becomes a partner in the LLP in accordance with the LLP agreement.
2. Source of the status: the partnership comes into being under the LLP agreement.
3. Wide class: the definition says any person, so it is not limited to individuals or bodies corporate.
4. No exception: the definition contains no carve-out.', null, 'Admitting an HUF or unregistered partnership firm as a partner directly.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Partner = Person who becomes a partner per LLP Agreement.', 26, ': Partner, in relation to a LLP, means any person who becomes a partner in the LLP in accordance with the LLP agreement. 13. Regional Director', false, null, 'What it does: it defines a partner of an LLP by reference to how that person became one.
Who it binds: any person asserting partner status in an LLP, and the LLP that has to accept or reject the claim.
When it bites: the moment a question is raised whether a particular person is a partner of a particular LLP - on admission, on a change in the partner list, or in a dispute.
What happens: a partner, in relation to an LLP, is any person who becomes a partner in the LLP in accordance with the LLP agreement. Status follows the agreement; a person who has not come in under the LLP agreement has not become a partner.
The exception: none. The definition carries no carve-out, and by saying any person it is not confined to individuals or bodies corporate.', 'Example 1 — A person whose name is entered as a partner in the LLP agreement, and who has executed that agreement, becomes a partner of the LLP in accordance with the LLP agreement and is a partner under this definition.
Example 2 — A person signs a separate deed of partnership with the partners of an LLP, but the LLP agreement does not admit him. He has not become a partner in accordance with the LLP agreement, so he is not a partner of the LLP for the purposes of the Act.', 'ICAI usually asks in one line who is a partner of an LLP, sometimes with a person who has agreed to join but is not named in the agreement. The trap is reading partner to include anyone who has contractually agreed to join - the Act ties the status to the LLP agreement.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (455, 87, 'Sec 2(1)(ra)', 'Prescribed officer', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Prescribed officer means a person appointed as such by the Central Government.
2. Appointing authority: the Central Government.
3. Purpose of appointment: for the purpose of this Act or the Companies Act 2013, as the case may be.
4. Both Acts covered: the appointment may be made for either Act.
5. No exception: the definition contains no carve-out.', null, 'Confusing Prescribed Officer with Designated Partner.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Prescribed Officer = Officer designated under Rules.', 28, ': means a person appointed as such by the Central Government for the purpose of this Act or the Companies Act 2013, as the case may be. 14. Registrar', false, null, 'What it does: it identifies the officer appointed by the Central Government who carries out the functions the Act assigns to the prescribed officer.
Who it binds: the Central Government, which makes the appointment, and the appointee, who then performs the duties cast on that office by the Act.
When it bites: whenever a function under the Act is to be performed by the prescribed officer.
What happens: a prescribed officer is a person appointed as such by the Central Government for the purpose of this Act or the Companies Act 2013, as the case may be. The same person may therefore be appointed under either Act, and the definition follows the appointment, not the designation used in it.
The exception: none. There is no carve-out and no further condition attached to the appointment.', 'Example 1 — The Central Government appoints an officer for the purposes of the LLP Act, 2008. He is the prescribed officer for that Act, and the functions the Act casts on the prescribed officer are performed by him.
Example 2 — The Central Government appoints an officer for the purpose of the Companies Act, 2013 alone. He is still a prescribed officer as the case may be, so the office covers an appointment made under the other Act as well.', 'ICAI treats this as a one-line definition to be reproduced with its two limbs. The trap is assuming the prescribed officer and the Registrar are the same appointment, and forgetting that the definition is not confined to appointments made under the LLP Act.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (456, 87, 'Sec 2(1)(s)', 'Registrar', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Appointment: by the Central Government, for the purpose of this Act or the Companies Act, 2013, as the case may be.
2. Registrar is within the definition.
3. Additional Registrar is within the definition.
4. Joint Registrar is within the definition.
5. Deputy Registrar is within the definition.
6. Assistant Registrar is within the definition.
7. No exception: all five designations qualify, irrespective of grade.', null, 'Thinking LLPs have a completely separate non-MCA Registrar.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Registrar = ROC appointed under Companies Act, 2013.', 30, ': means a person appointed by Central Government as Registrar, an Additional Registrar, a Joint Registrar, a Deputy Registrar or an Assistant Registrar, for the purpose of this Act or the Companies Act, 2013, as the case may be. 15. Small limited liability partnership', false, null, 'What it does: it lists the offices in the registry hierarchy that count as the Registrar for the purposes of the Act.
Who it binds: the Central Government in making the appointments, and every LLP and partner that files with, or appears before, these officers.
When it bites: on every filing directed to the Registrar, and whenever a provision of the Act speaks of the Registrar.
What happens: a person appointed by the Central Government as Registrar, an Additional Registrar, a Joint Registrar, a Deputy Registrar or an Assistant Registrar, for the purpose of this Act or the Companies Act, 2013, as the case may be, is a Registrar for the purposes of the Act.
The exception: none. All five designations qualify, whatever the grade of appointment, and the definition works for either Act.', 'Example 1 — An LLP files its incorporation document with the Joint Registrar of the State in which its registered office is to be situated. The Joint Registrar is a Registrar for the purposes of the Act, so the filing is good.
Example 2 — An LLP''s annual return reaches an Assistant Registrar who is receiving papers for the Registrar. Since the definition expressly includes an Assistant Registrar, the acceptance of the filing is not defective on that ground.', 'ICAI asks for the designations included in the word Registrar, and sometimes asks who a document was filed with. The trap is listing only the Registrar and the Additional Registrar, and forgetting that the same definition serves the Companies Act, 2013 as well.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (457, 87, 'Sec 2(1)(ta)', 'Small limited liability partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Contribution: must not exceed twenty-five lakh rupees, or such higher amount not exceeding five crore rupees as may be prescribed.
2. Turnover: must not exceed forty lakh rupees, as per the Statement of Account and Solvency for the immediately preceding financial year, or such higher amount not exceeding fifty crore rupees as may be prescribed.
3. Both tests together: the contribution limb and the turnover limb have to be satisfied together.
4. Alternative route: an LLP which meets such other requirements as may be prescribed and fulfils such terms and conditions as may be prescribed is a small LLP.
5. Ceiling on prescription: the higher contribution figure cannot exceed Rs. 5 crore and the higher turnover figure cannot exceed Rs. 50 crore.
6. Reference year: the turnover is taken from the Statement of Account and Solvency for the immediately preceding financial year.', null, 'Using OR instead of AND between contribution and turnover for Small LLP.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Small LLP = Contrib <= 25L (ceiling 5 Cr) AND Turnover <= 40L (ceiling 50 Cr).', 32, ': It means a limited liability partnership— (i) the contribution of which, does not exceed twenty-five lakh rupees or such higher amount, not exceeding five crore rupees, as may be prescribed; and (ii) the turnover of which, as per the Statement of Accounts and Solvency for the immediately preceding financial year, does not exceed forty lakh rupees or such higher amount, not exceeding fifty crore rupees, as may be prescribed; or (iii) which meets such other requirements as may be prescribed, and fulfils such terms and conditions as may be prescribed; Criteria Requirement for Small LLP Contribution Does not exceed ₹25 lakh, or such higher amount (not exceeding ₹5 crore) as may be prescribed. Turnover As per the Statement of Account and Solvency for the immediately preceding financial year, does not exceed ₹40 lakh, or such higher amount (not exceeding ₹50 crore) as may be prescribed. Other Requirements Meets such other prescribed requirements and fulfils such terms and conditions as may be prescribed. CORPORATE AND OTHER LAWS 12.8 16. Tribunal', false, null, 'What it does: it defines a small limited liability partnership by size, measured on contribution and turnover, with an alternative route for LLPs that meet prescribed requirements.
Who it binds: LLPs claiming to be small, and the authorities applying the smaller-LLP rules to them.
When it bites: each time the LLP''s size is assessed, with the turnover taken from the Statement of Account and Solvency for the immediately preceding financial year.
What happens: the contribution must not exceed twenty-five lakh rupees, or such higher amount, not exceeding five crore rupees, as may be prescribed; and the turnover, as per the Statement of Account and Solvency for the immediately preceding financial year, must not exceed forty lakh rupees, or such higher amount, not exceeding fifty crore rupees, as may be prescribed. Alternatively, an LLP which meets such other requirements as may be prescribed and fulfils such terms and conditions as may be prescribed is a small LLP.
The exception: there is no carve-out; the only flexibility is the power to prescribe a higher amount within the stated ceiling and the alternative route under the third limb.', 'Example 1 — An LLP has a total contribution of Rs. 25 lakh and a turnover of Rs. 40 lakh as per the Statement of Account and Solvency for the immediately preceding financial year. Both limbs are satisfied, since Rs. 25 lakh does not exceed Rs. 25 lakh and Rs. 40 lakh does not exceed Rs. 40 lakh. The LLP is a small LLP.
Example 2 — An LLP has a contribution of Rs. 30 lakh and a turnover of Rs. 20 lakh. The contribution limb fails, because Rs. 30 lakh exceeds the Rs. 25 lakh ceiling, and the definition requires the contribution test and the turnover test together, so the LLP is not a small LLP on size - unless it qualifies through the alternative route of meeting such other requirements as may be prescribed and fulfilling such terms and conditions as may be prescribed.
Example 3 — An LLP has a contribution of Rs. 26 lakh, which is above the Rs. 25 lakh figure and below the Rs. 5 crore ceiling. The contribution limb can only be satisfied for such an LLP where a higher amount has been prescribed, and the highest amount that can ever be prescribed is Rs. 5 crore; the turnover limb has to be satisfied as well, on the Rs. 40 lakh figure or on a prescribed figure not above Rs. 50 crore.', 'ICAI asks for the three heads of the definition with their figures and ceilings. The trap is reading the contribution test and the turnover test as alternatives when they have to be satisfied together, and quoting the higher amounts as if they were already fixed rather than dependent on prescription.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (458, 87, 'Sec 2(1)(u)', 'Tribunal', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Tribunal means the National Company Law Tribunal.
2. Constituted under: section 408 of the Companies Act, 2013.
3. No separate forum: the LLP Act does not create a Tribunal of its own.
4. Note on applicability: words and expressions used and not defined in this Act but defined in the Companies Act, 2013 have the meanings respectively assigned to them in that Act.
5. Scope of the note: it applies only to expressions left undefined by this Act.', null, 'Referring LLP winding-up/compromise matters to Civil Court instead of NCLT.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Tribunal = NCLT (National Company Law Tribunal).', 34, ': means the National Company Law Tribunal constituted u/s 408 of Companies Act, 2013. Note: Applicability of the Companies Act, 2013: Words and expressions used and not defined in this Act but defined in the Companies Act, 2013 shall have the meanings respectively assigned to them in that Act.', false, null, 'What it does: it points the Tribunal of the Act to the National Company Law Tribunal, and carries the note on expressions the Act leaves undefined.
Who it binds: everyone who has to approach the Tribunal under the LLP Act, and every reader of the Act who meets an expression not defined there.
When it bites: when a matter under the Act goes to the Tribunal, and whenever the Act uses a word or expression that it does not itself define.
What happens: the Tribunal means the National Company Law Tribunal constituted under section 408 of the Companies Act, 2013 - the LLP Act creates no separate forum of its own. Under the note, words and expressions used and not defined in this Act but defined in the Companies Act, 2013 have the meanings respectively assigned to them in that Act.
The exception: none as such; the note is the saving rule, and it reaches only the expressions that this Act leaves undefined.', 'Example 1 — A winding-up application under the LLP Act is presented before the National Company Law Tribunal constituted under section 408 of the Companies Act, 2013, since that is what the Tribunal means in this Act.
Example 2 — The LLP Act uses an expression that it does not define for itself but that is defined in the Companies Act, 2013. The expression is read with the meaning assigned to it in the Companies Act, 2013, because of the note attached to this definition.', 'ICAI expects two answers - the National Company Law Tribunal under section 408 of the Companies Act, 2013, and the note on Companies Act definitions. The trap is naming a Tribunal set up under the LLP Act itself, and quoting the note as if it imported every definition in the Companies Act, not just those the LLP Act leaves undefined.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (459, 87, 'Sec 2(2)', 'Application of the Indian Partnership Act, 1932', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Non-applicability: the provisions of the Indian Partnership Act, 1932 shall not apply to a LLP.
2. Qualification: the rule is subject to the opening words save as otherwise provided.
3. Effect: the LLP Act, 2008 governs LLPs in place of the Indian Partnership Act, 1932.
4. Carve-out: where a matter is provided otherwise, that other provision prevails.
5. No exceptions are listed: the section names no specific excluded partnership rule.', null, 'Applying Partnership Act unlimited-liability rules to an LLP.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 2(2) / Sec 4: Indian Partnership Act, 1932 does NOT apply to LLPs.', 36, 'Non-applicability of the Indian Partnership Act, 1932: Save as otherwise provided, the provisions of the Indian Partnership Act, 1932 shall not apply to a LLP.', false, null, 'What it does: it switches off the Indian Partnership Act, 1932 for limited liability partnerships, subject to a saving.
Who it binds: every LLP, its partners, and anyone who would otherwise reach for the Partnership Act to answer a question about an LLP.
When it bites: whenever Partnership Act rules would otherwise apply - for instance the rules on mutual agency between partners, or the rights a partner has in a firm.
What happens: save as otherwise provided, the provisions of the Indian Partnership Act, 1932 do not apply to an LLP. The LLP Act, 2008 governs the LLP instead, and the Partnership Act cannot be read in alongside it as a default.
The exception: the section is qualified by its own opening words, save as otherwise provided. So where something is provided otherwise, that other provision prevails over the general rule of non-applicability.', 'Example 1 — A question arises whether the Partnership Act rule about a partner''s right to withdraw from a firm applies to an LLP. It does not, because the provisions of the Indian Partnership Act, 1932 do not apply to an LLP, and the LLP Act, 2008 governs the question.
Example 2 — A matter under the LLP Act is one on which the Act itself provides otherwise. In that case the LLP Act''s own provision applies, and the Partnership Act is not brought in, since the opening words save as otherwise provided carry the exception.', 'ICAI treats this as a one-liner with the saving words attached, and sometimes asks which Act governs a LLP. The trap is quoting it as an absolute bar with no qualification and losing the words save as otherwise provided.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (460, 87, 'Sec 8', 'Duties of designated partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Opening condition: the duties apply unless expressly provided otherwise in this Act.
2. Duty: the designated partner is responsible for doing all acts, matters and things required to be done by the LLP for compliance with the provisions of the Act.
3. Filings included: this covers filing any document, return, statement and the like report pursuant to the Act.
4. LLP agreement: the duty also extends to the acts specified in the limited liability partnership agreement.
5. Penalty liability: the designated partner is liable to all penalties imposed on the LLP for any contravention of those provisions.
6. Two separate heads: responsibility for compliance and liability for penalties.', null, 'Thinking DPs are exempt from filing penalties.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 8 = DP Responsible for All Filings & Liable for Penalties.', 38, 'Unless expressly provided otherwise in this Act, a designated partner shall be— (a) responsible for the doing of all acts, matters and things as are required to be done by the limited liability partnership in respect of compliance of the provisions of this Act including filing of any document, return, statement and the like report pursuant to the provisions of this Act and as may be specified in the limited liability partnership agreement; and (b) liable to all penalties imposed on the limited liability partnership for any contravention of those provisions. Changes in Designated Partners', false, null, 'What it does: it puts the compliance burden on the designated partner and makes that partner answer for the penalties the LLP suffers.
Who it binds: the designated partners of every LLP, unless the Act expressly provides otherwise.
When it bites: whenever the LLP has to do something under the Act, such as filing a document, return, statement or the like report, and again when a penalty is imposed on the LLP.
What happens: the designated partner is responsible for doing all acts, matters and things required to be done by the LLP for compliance with the provisions of the Act, including the filing of any document, return, statement and the like report under the Act and the acts specified in the LLP agreement. The designated partner is also liable to all penalties imposed on the LLP for contravention of those provisions.
The exception: the section opens with unless expressly provided otherwise in this Act, so a specific provision of the Act that places the duty elsewhere displaces this general rule.', 'Example 1 — The LLP fails to file the return required under the Act and a penalty is imposed on the LLP. The designated partner is liable for that penalty, because the duty of filing and the penalties flowing from a contravention both fall on the designated partner.
Example 2 — The LLP agreement requires the designated partner also to file a monthly statement of accounts with the partners. That additional duty is within the designated partner''s responsibility, because the section covers the acts specified in the LLP agreement as well as those required by the Act.
Example 3 — A contravention of the Act attracts a penalty of Rs. 10,000 on the LLP under section 10. The designated partner is liable to that Rs. 10,000 as well, since the liability extends to all penalties imposed on the LLP for contravention of the provisions.', 'ICAI sets up a missed filing and asks who answers for the penalty. The trap is thinking the LLP alone pays, when the designated partner is liable to all penalties imposed on the LLP, and ignoring the opening words unless expressly provided otherwise in this Act.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (461, 87, 'Sec 9', 'Appointment of designated partner to fill a vacancy', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Right to fill vacancy: an LLP may appoint a designated partner when a vacancy arises for any reason.
2. Time limit: the appointment must be made within 30 days of the vacancy arising.
3. Carried-over requirements: sub-section (4) and sub-section (5) of section 7 apply in respect of the new designated partner.
4. Deemed appointment: if no designated partner is appointed, each partner is deemed to be a designated partner.
5. Single designated partner: if at any time there is only one designated partner, each partner is deemed to be a designated partner.
6. Status of the proviso: the deeming is a fallback, not a substitute for the 30-day appointment.', null, 'Allowing 60 days instead of 30 days to fill a DP vacancy.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 9 = Fill DP Vacancy within 30 Days (else all partners deemed DPs u/s 7/9).', 40, 'A limited liability partnership may appoint a designated partner within 30 days of a vacancy arising for any reason and provisions of sub-section (4) and sub-section CORPORATE AND OTHER LAWS 12.14 (5) of section 7 shall apply in respect of such new designated partner, provided that if no designated partner is appointed, or if at any time there is only one designated partner, each partner shall be deemed to be a designated partner. Punishment for contravention of sections 7 and 9', false, null, 'What it does: it lets the LLP fill a vacancy among designated partners, and puts a safety net in place when it does not.
Who it binds: the LLP, and the partners who are appointed or deemed to be designated partners.
When it bites: when a vacancy among designated partners arises, for any reason, and while the LLP is short of the statutory number of designated partners.
What happens: an LLP may appoint a designated partner within 30 days of a vacancy arising for any reason, and the provisions of sub-section (4) and sub-section (5) of section 7 apply in respect of the new designated partner. If no designated partner is appointed, or if at any time there is only one designated partner, each partner is deemed to be a designated partner.
The exception: there is no exemption; the proviso is a fallback rather than a way out, and it does not extend the 30-day window for the LLP to make its own appointment.', 'Example 1 — A designated partner of an LLP resigns on 1 April and the LLP appoints a replacement on 25 April. The appointment is within 30 days of the vacancy arising, and the requirements of section 7(4) and section 7(5) apply to the new designated partner.
Example 2 — A vacancy arises on 1 April and the LLP makes no appointment. Since no designated partner is appointed, each partner is deemed to be a designated partner, so the LLP is not left running without the statutory number of designated partners.
Example 3 — A vacancy arises on 1 April and the LLP waits until 2 May before appointing a new designated partner. More than 30 days have run from the vacancy, so the appointment falls outside the window in this section and the LLP is exposed to the penalty for contravention of section 9.', 'ICAI asks for the time limit for filling a vacancy and the consequence of not filling it. The trap is forgetting the 30-day limit and assuming the LLP simply carries on with one designated partner, and missing that the new designated partner inherits the section 7(4) and section 7(5) requirements.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (462, 87, 'Sec 10', 'Penalty for contravention of Section 7', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. First limb, default: contravention of section 7(1), meaning the number of designated partners is less than two or none of the designated partners is a resident in India.
2. First limb, penalty: Rs. 10,000 on the LLP and on every partner.
3. First limb, continuing contravention: a further Rs. 100 per day, subject to a maximum of Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.
4. Second limb, default: contravention of section 7(4), failure to file the consent of appointment of a designated partner within 30 days of his appointment.
5. Second limb, penalty: Rs. 5,000 on the LLP and on every designated partner, with a further Rs. 100 per day up to Rs. 50,000 for the LLP and Rs. 25,000 for every designated partner.
6. Third limb, default: contravention of section 7(5) or of section 9.
7. Third limb, penalty: Rs. 10,000 on the LLP and on every partner, with a further Rs. 100 per day up to Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.', null, 'Quoting pre-2021 Rs 10k–5L criminal fines instead of 2021 civil penalties.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 10 (2021 Amendment): 10k + 100/d (Max 1L LLP / 50k Partner).', 42, '1. If the LLP contravenes the provisions of sub-section (1) of section 7 (meaning that the number of designated partners are less than two or none of the designated partner is a resident in India), the LLP and its every partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `1,00,000 for LLP and `50,000 for every partner of such LLP. 2. If the LLP contravenes the provisions of sub-section (4) of section 7 (failure to file the consent of appointment of designated partner within 30 days of his appointment), the LLP and its every designated partner shall be liable to a penalty of `5,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `50,000 for LLP and `25,000 for every designated partner. 3. If the LLP contravenes the provisions of sub-section (5) of section 7 or section 9, the LLP and its every partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `1,00,000 for LLP and `50,000 for its every partner. 3. INCORPORATION OF LLP STEPS TO INCORPORATE LLP Step1 Reservation of name of LLP: Applicant has to file e-Form RUN-LLP, for ascertaining availability and reservation of the name of a LLP. File e- Form FiLLiP for incorporating a new LLP: contains the details of proposed LLP, details of partners/designated partners and their consent. Execution of LLP Agreement is mandatory as per Section 23 of Act. It will be filed within 30 days of incorporation of LLP. Step2 Step3 THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.15 Incorporation Document', false, null, 'What it does: it attaches money penalties to three defaults about designated partners, and keeps a daily penalty running while it lasts.
Who it binds: the LLP itself and, per the limb, every partner or every designated partner.
When it bites: on a contravention of section 7(1), 7(4), 7(5) or section 9, and for every day it continues.
What happens: a breach of section 7(1), fewer than two designated partners or none resident in India, costs the LLP and every partner Rs. 10,000, plus Rs. 100 per day while it continues, capped at Rs. 1,00,000 for the LLP and Rs. 50,000 for each partner. A breach of section 7(4), failure to file the consent of appointment within 30 days, costs the LLP and every designated partner Rs. 5,000, plus Rs. 100 per day capped at Rs. 50,000 for the LLP and Rs. 25,000 for each designated partner. A breach of section 7(5) or section 9 attracts the same Rs. 10,000 and Rs. 100 per day, with the same caps.
The exception: there is no carve-out; each limb has its own figure and ceiling, and the daily penalty runs only while the contravention continues.', 'Example 1 — An LLP has only one designated partner, which contravenes section 7(1). The LLP and every partner are liable to a penalty of Rs. 10,000, and if the contravention continues a further penalty of Rs. 100 per day applies, subject to a maximum of Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.
Example 2 — An LLP fails to file the consent of appointment of a designated partner within 30 days of his appointment, which contravenes section 7(4). The LLP and every designated partner are liable to Rs. 5,000, with a further Rs. 100 per day in case of continuing contravention, up to a maximum of Rs. 50,000 for the LLP and Rs. 25,000 for every designated partner.
Example 3 — A section 7(1) contravention continues for 500 days. The daily penalty is 500 x Rs. 100 = Rs. 50,000, which is within the Rs. 1,00,000 ceiling for the LLP; it takes a further 500 days, that is 1,000 days in all, to reach the Rs. 1,00,000 maximum for the LLP. For a partner the ceiling of Rs. 50,000 is reached after 500 days, because 500 x Rs. 100 = Rs. 50,000.', 'ICAI asks for the penalty under one specified limb and expects the fixed amount, the daily rate and the maximum. The trap is using the section 7(1) figures against a section 7(4) default, which is lower, and forgetting that the Rs. 100 per day applies only for a continuing contravention.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (463, 87, 'Sec 11', 'Incorporation document', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Subscribers: two or more persons associated for carrying on a lawful business with a view to earn profit shall subscribe their names to an incorporation document.
2. Filing: with the Registrar of the State in which the registered office of the LLP is to be situated, in the prescribed manner and with the prescribed fees.
3. Statement: a statement in the prescribed form shall be filed along with the incorporation document.
4. Statement maker, first class: an advocate, company secretary, chartered accountant or cost accountant engaged in the formation of the LLP.
5. Statement maker, second class: any one who subscribed his name to the incorporation document.
6. Statement content: that all requirements of the Act and the rules made thereunder have been complied with in respect of incorporation and matters precedent and incidental thereto.
7. Mandatory contents: the prescribed form, the name of the LLP, the proposed business, the address of the registered office, the name and address of each person who is to be a partner on incorporation, the name and address of the persons who are to be designated partners on incorporation, and any other information prescribed.
8. False statement: punishable with imprisonment for a term which may extend to 2 years and with a fine of not less than Rs. 10,000 which may extend to Rs. 5 lakhs.', null, 'Thinking 1 person can incorporate a single-partner LLP.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 11 = >=2 Subscribers + FiLLiP + Professional/Subscriber Compliance Statement.', 44, 'The most important document needed for registration is the incorporation document. (1) For a LLP to be incorporated: (a) two or more persons associated for carrying on a lawful business with a view to earn profit shall subscribe their names to an incorporation document; (b) the incorporation document shall be filed in such manner and with such fees, as may be prescribed with the Registrar of the State in which the registered office of the LLP is to be situated (Incorporation documents are now processed electronically by Registrar, Central Registration Centre); and (c) Statement to be filed:  there shall be filed along with the incorporation document, a statement in the prescribed form: o made by either an advocate, or a Company Secretary or a Chartered Accountant or a Cost Accountant, who is engaged in the formation of the LLP and o by any one who subscribed his name to the incorporation document, o that all the requirements of this Act and the rules made thereunder have been complied with, o in respect of incorporation and matters precedent and incidental thereto. (2) The incorporation document shall— (a) be in a form as may be prescribed; (b) state the name of the LLP; (c) state the proposed business of the LLP; (d) state the address of the registered office of the LLP; CORPORATE AND OTHER LAWS 12.16 (e) state the name and address of each of the persons who are to be partners of the LLP on incorporation; (f) state the name and address of the persons who are to be designated partners of the LLP on incorporation; (g) contain such other information concerning the proposed LLP as may be prescribed. (3) If a person makes a statement as discussed above which he— (a) knows to be false; or (b) does not believe to be true, shall be punishable (Penalty for false declaration)  with imprisonment for a term which may extend to 2 years and  with fine which shall not be less than `10,000 but which may extend to `5 Lakhs. Incorporation by Registration', false, null, 'What it does: it prescribes the incorporation document, the statement filed with it, who signs it, and the penalty for a false statement.
Who it binds: the persons forming the LLP, the professionals engaged in the formation, and every subscriber signing the statement.
When it bites: at incorporation, when the document and statement are filed with the Registrar of the State where the registered office is to be.
What happens: two or more persons associated for carrying on a lawful business with a view to earn profit subscribe their names to the incorporation document, filed in the prescribed manner.
The statement: in the prescribed form, made by an advocate, company secretary, chartered accountant or cost accountant engaged in the formation and by any one who subscribed his name, confirming that the Act and the rules have been complied with in respect of incorporation.
The contents: the LLP''s name, proposed business, registered office address, and the names and addresses of the partners and designated partners on incorporation.
The exception: there is none; but a false statement attracts imprisonment for a term which may extend to 2 years and a fine of at least Rs. 10,000 up to Rs. 5 lakhs.', 'Example 1 — Two persons associated for carrying on a lawful business with a view to earn profit subscribe their names to an incorporation document and file it with the Registrar of the State in which the registered office is to be situated, together with the statement in the prescribed form made by a chartered accountant engaged in the formation of the LLP. Since all requirements of the Act and the rules have been complied with, the statement is true.
Example 2 — A person signs the statement knowing that the incorporation document does not state the names and addresses of the designated partners. He makes a statement which he knows to be false, and is punishable with imprisonment for a term which may extend to 2 years and with a fine of not less than Rs. 10,000 which may extend to Rs. 5 lakhs.', 'ICAI asks for the contents of the incorporation document, the two classes of person who must make the statement, and the penalty for a false statement. The trap is listing only the professional who certifies and forgetting the subscriber who must also make the statement, and omitting the imprisonment, since the fine alone is not the whole punishment.', '2026-12-04 16:07:32', '2026-12-07 14:17:14'),
  (464, 87, 'Sec 12', 'Incorporation by Registration & Certificate of Incorporation', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Registrar registers incorporation document within 14 days and issues Certificate of Incorporation (conclusive evidence of compliance).', null, 'Treating COI as prima facie instead of conclusive evidence.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 12 = Register in 14d -> Certificate is Conclusive Evidence.', 46, '(1) When the requirements imposed by clauses (b) and (c) of sub-section (1) of section 11 have been complied with, the Registrar shall retain the incorporation document and, unless the requirement imposed by clause (a) of that sub-section has not been complied with, he shall, within a period of 14 days— (a) register the incorporation document; and (b) give a certificate that the LLP is incorporated by the name specified therein. (2) The Registrar may accept the statement delivered under clause (c) of sub- section (1) of section 11 as sufficient evidence that the requirement imposed by clause (a) of that sub-section has been complied with. (3) The certificate issued under clause (b) of sub-section (1) shall be signed by the Registrar and authenticated by his official seal. (4) The certificate shall be conclusive evidence that the LLP is incorporated by the name specified therein. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.17 Registered Office of LLP and Change therein', false, null, 'Section 12 directs the Registrar to register the incorporation document within 14 days of filing and issue a Certificate of Incorporation, which serves as conclusive evidence that the LLP is duly incorporated.', 'Example 1 — Conclusive proof: Once issued u/s 12, the Certificate of Incorporation cannot be challenged on technical subscription defects.', 'MCQ on 14-day registration and conclusive evidence status.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (465, 87, 'Sec 13', 'Registered Office of LLP and Change Therein', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Every LLP must have a registered office to receive communications/notices; changes filed with ROC (Form 15) within 30 days.', null, 'Forgetting to notify ROC of registered office change.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 13 = Registered Office Mandatory; Change Notice in Form 15 (30d).', 48, '(1) Every LLP shall have a registered office to which all communications and notices may be addressed and where they shall be received. (2) A document may be served on a LLP or a partner or designated partner thereof by sending it by post under a certificate of posting or by registered post or by any other manner, as may be prescribed, at the registered office and any other address specifically declared by the LLP for the purpose in such form and manner as may be prescribed. (3) A LLP may change the place of its registered office and file the notice of such change with the Registrar in such form and manner and subject to such conditions as may be prescribed and any such change shall take effect only upon such filing. (4) If the LLP contravenes any provisions of this section, the LLP and its every partner shall be punishable with penalty of ` 500 per day subject to maximum ` 50,000. Effect of registration', true, 'LLP (Amendment) Act, 2021: penalty regime decriminalised to Rs 500/day capped at Rs 50,000.', 'Section 13 requires every LLP to maintain a registered office for all statutory communications and notices, and to notify the Registrar of any change in the prescribed manner (Form 15) within 30 days.', 'Example 1 — Shifting office: An LLP shifts its office within Bengaluru; it files Form 15 with ROC within 30 days u/s 13.', 'MCQ on registered office requirement and change filing.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (466, 87, 'Sec 14', 'Effect of Registration of LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. On registration, LLP becomes capable of: suing and being sued; acquiring/holding/disposing property; having a common seal (optional); doing all lawful acts of a body corporate.', null, 'Thinking an LLP cannot own immovable property in its own name.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 14 = Sue/Be Sued + Hold Property + Common Seal + Body Corporate Acts.', 50, 'On Registration, LLP shall by its name, be capable of - i. Suing and being sued; ii. Acquiring, owning, holding and developing or disposing of property, whether movable or immovable, tangible or intangible; iii. Having a common seal, if it decides to have one; and iv. Doing and suffering other acts and things as bodies corporate may lawfully do and suffer. Name', false, null, 'Section 14 confers full corporate personality upon registration: the LLP can sue and be sued in its own name, own and transfer movable or immovable property, adopt an optional common seal, and perform all lawful corporate acts.', 'Example 1 — Property ownership: An LLP buys office premises in its own name; partners have no personal co-ownership over the property u/s 14.', 'Short note on legal effects of LLP registration u/s 14.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (467, 87, 'Sec 15', 'Name of Limited Liability Partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Name must end with ''Limited Liability Partnership'' or ''LLP''; must NOT be undesirable or identical/too nearly resembling an existing LLP, company, or registered trademark.', null, 'Omitting the ''LLP'' suffix on registered name.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 15 = Suffix ''LLP'' + Not Undesirable/Identical.', 52, '(1) Every limited liability partnership shall have either the words “limited liability partnership” or the acronym “LLP” as the last words of its name. (2) No LLP shall be registered by a name which, in the opinion of the Central Government is— (a) undesirable; or CORPORATE AND OTHER LAWS 12.18 (b) identical or too nearly resembles to that of any other LLP or a company or a registered trademark of any other person under the Trade Marks Act, 1999. Reservation of name', false, null, 'Section 15 mandates every LLP name to end with ''Limited Liability Partnership'' or ''LLP'', and prohibits names considered undesirable by the Central Government or identical/too nearly resembling an existing LLP, company, or trademark.', 'Example 1 — Suffix rule: ''Apex Advisory'' cannot register without adding ''LLP'' or ''Limited Liability Partnership'' u/s 15(1).', 'MCQ on mandatory suffix and prohibited identical/undesirable names.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (468, 87, 'Sec 16', 'Reservation of Name', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Apply in RUN-LLP / FiLLiP for name reservation; Registrar reserves available name for 3 MONTHS from intimation date.', null, 'Confusing company RUN (20 days) with LLP Sec 16 (3 months).', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 16 = Name Reservation Valid for 3 Months.', 54, '(1) A person may apply in such form and manner and accompanied by such fee as may be prescribed to the Registrar for the reservation of a name set out in the application as— (a) the name of a proposed LLP; or (b) the name to which a LLP proposes to change its name. (2) Upon receipt of an application under sub-section (1) and on payment of the prescribed fee, the Registrar may, if he is satisfied, subject to the rules prescribed by the Central Government in the matter, that the name to be reserved is not one which may be rejected on any ground referred to in sub- section (2) of section 15, reserve the name for a period of 3 months from the date of intimation by the Registrar. Rectification of name of LLP', false, null, 'Section 16 allows applicants to reserve a proposed new LLP name or a changed name with the Registrar upon paying the prescribed fee; once approved by the Registrar, the name remains exclusively reserved for 3 months from the date of intimation.', 'Example 1 — 3-month window: An LLP reserves ''Zenith Legal LLP'' on 1 June; it must incorporate or change name by 1 September.', 'MCQ on the 3-month LLP name reservation period (contrast 20 days for companies).', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (469, 87, 'Sec 17', 'Change of Name of LLP (Rectification Direction)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. CG may direct LLP to change an identical/resembling name within 3 MONTHS of direction (on suo motu or trademark-owner application within 3 years of incorporation/registration); if LLP defaults, CG allots a new name.', null, 'Forgetting that CG allots a new name automatically if the LLP defaults u/s 17(3) (2021 Amendment).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 17 = CG Directs Name Change -> 3 Months (Trademark App <=3y) -> CG Allots New Name on Default.', 56, '1. Notwithstanding anything contained in sections 15 and 16, if through inadvertence, or otherwise, the LLP, on its first registration or on its registration by new name, is registered by a name which is identical with or too nearly resembles to- (a) that of any other LLP or a company; or (b) a registered trade mark of a proprietor under the Trade Marks Act, 1999 as likely to be mistaken, then on an application of such LLP or proprietor referred to in clauses (a) and (b) respectively or a company, the Central Government may direct such LLP to change its name or new name within a period of 3 months from the date of issue of such direction, Provided that an application of the proprietor of the registered trade marks shall be maintainable within a period of 3 years from the date of incorporation or registration or change of name of the LLP under this Act. 2. Where an LLP changes its name or obtains new name, it shall within a period of 15 days from the date of such change, give notice of the change to Registrar along with the order of the Central Government, who shall carry out THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.19 necessary changes in the certificate of incorporation and within 30 days of such change in the certificate of incorporation, such LLP shall change its name in the LLP agreement. 3. If the LLP is in default in complying with any direction given under sub-section (1), the Central Government shall allot a new name to the LLP and the Registrar shall enter the new name in the register of LLP in place of the old name and issue a fresh certificate of incorporation with new name. Provided that nothing contained in this sub-section shall prevent a LLP from subsequently changing its name. Change of registered name', true, 'LLP (Amendment) Act, 2021: Central Government rectification period reduced to 3 months; government may allot new name on default.', 'Section 17 empowers the Central Government (RD) to direct an LLP to change its name within 3 months if registered identically or too closely to an existing LLP, company, or trademark (on trademark owner''s application within 3 years). On default, CG allots a new name.', 'Example 1 — Trademark clash: A registered trademark owner applies within 2 years; CG directs the LLP to change its name within 3 months u/s 17.', 'Tested on the 3-month compliance window and 2021 CG name-allotment power.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (470, 87, 'Sec 19', 'Change of Registered Name (Voluntary)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP may change its registered name by filing notice in Form 5 within 30 days of complying with LLP Agreement requirements.', null, 'Skipping LLP Agreement consent before changing name.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 19 = Voluntary Name Change -> Notice to ROC (Form 5) in 30d.', 58, 'Any limited liability partnership may change its name registered with the Registrar by filing with him a notice of such change in such form and manner and on payment of such fees as may be prescribed. Penalty for improper use of words "limited liability partnership" or "LLP"', false, null, 'Section 19 permits a registered LLP to change its name voluntarily at any time by following the internal consent procedure laid down in its LLP Agreement and filing notice of the name change in Form 5 with the Registrar for certificate issuance.', 'Example 1 — Voluntary rebrand: Partners approve a new reserved name per the LLP Agreement and file Form 5 with ROC u/s 19.', 'MCQ on voluntary name change u/s 19 vs compulsory rectification u/s 17.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (471, 87, 'Sec 20', 'Penalty for Improper Use of Words ''LLP''', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Anyone carrying on business using ''limited liability partnership'' or ''LLP'' without being duly incorporated as an LLP faces fine Rs 50,000 to Rs 5,00,000.', null, 'Assuming only companies face improper-name penalties.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 20 = Fake ''LLP'' Title -> Fine Rs 50k to Rs 5L.', 60, 'If any person or persons carry on business under any name or title of which the words "Limited Liability Partnership" or "LLP" or any contraction or imitation thereof is or are the last word or words, that person or each of those persons shall, unless duly incorporated as limited liability partnership, be punishable with fine which shall not be less than fifty thousand rupees but which may extend to five lakh rupees. Publication of name and limited liability', false, null, 'Section 20 prohibits any unregistered partnership, firm, or person from carrying on business under any name or title whose last words are ''limited liability partnership'' or ''LLP'', making contravention punishable with a fine between Rs 50,000 and Rs 5,00,000.', 'Example 1 — Unregistered partnership: An ordinary partnership prints ''XYZ LLP'' on its signboard; liable to Rs 50,000–5,00,000 fine u/s 20.', 'MCQ on Rs 50,000–5,00,000 penalty u/s 20.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (472, 87, 'Sec 21', 'Publication of Name and Limited Liability', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Every LLP must print its name, registered office address, registration number, and ''registered with limited liability'' on invoices, official correspondence, and publications.', null, 'Omitting LLPIN/registration number on invoices.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 21 = Invoices/Letters Must Show Name, Reg Office, Reg No. & Limited Liability.', 62, '(1) Every limited liability partnership shall ensure that its invoices, official correspondence and publications bear the following, namely: (a) the name, address of its registered office and registration number of the limited liability partnership; and (b) a statement that it is registered with limited liability. (2) If the limited liability partnership contravenes the provisions of this section, the limited liability partnership shall be liable to a penalty of ten thousand rupees. CORPORATE AND OTHER LAWS 12.20 4. PARTNERS AND THEIR RELATIONS Eligibility to be partners', true, 'LLP (Amendment) Act, 2021: penalty Rs 10,000 for default in statement on invoices/correspondence.', 'Section 21 requires every LLP to ensure that all its invoices, official correspondence, and publications clearly display its name, registered office address, registration number, and a statement that it is registered with limited liability.', 'Example 1 — Invoice check: An LLP issues a tax invoice omitting its registered office address and LLPIN; violates Sec 21.', 'MCQ on mandatory stationery disclosures u/s 21.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (473, 87, 'Sec 22', 'Eligibility to be Partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Subscribers to the incorporation document become partners on incorporation; any other person may become a partner in accordance with the LLP Agreement.', null, 'Assuming new partners join without following the LLP Agreement.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 22 = Subscribers on Incorporation + Others per LLP Agreement.', 64, 'On the incorporation of a LLP, the persons who subscribed their names to the incorporation document shall be its partners and any other person may become a partner of the LLP by and in accordance with the LLP agreement. Relationship of partners', false, null, 'Section 22 explains how partnership arises: initial subscribers to the incorporation document automatically become partners upon registration, while subsequent partners join strictly in accordance with the LLP Agreement.', 'Example 1 — Admission of new partner: A new CA joins an existing CA LLP by executing a supplementary LLP Agreement u/s 22.', 'MCQ on the two modes of becoming an LLP partner u/s 22.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (474, 87, 'Sec 23', 'Relationship of Partners (LLP Agreement & Schedule I)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Mutual rights and duties of partners and LLP are governed by the LLP Agreement (filed in Form 3 within 30 days of incorporation/change).
2. In absence of agreement on any matter, First Schedule (Schedule I) applies.', null, 'Forgetting that Schedule I fills any gaps in the LLP Agreement.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 23 = LLP Agreement (Form 3 in 30d); Silent -> First Schedule Applies!', 66, '(1) Save as otherwise provided by this Act, the mutual rights and duties of the partners of a LLP, and the mutual rights and duties of a LLP and its partners, shall be governed by the LLP agreement between the partners, or between the LLP and its partners. (2) The LLP agreement and any changes, if any, made therein shall be filed with the Registrar in such form, manner and accompanied by such fees as may be prescribed. (3) An agreement in writing made before the incorporation of a LLP between the persons who subscribe their names to the incorporation document may impose obligations on the LLP, provided such agreement is ratified by all the partners after the incorporation of the LLP. (4) In the absence of agreement as to any matter, the mutual rights and duties of the partners and the mutual rights and duties of the LLP and the partners shall be determined by the provisions relating to that matter as are set-out in the First Schedule. Cessation of partnership interest', false, null, 'Section 23 makes the LLP Agreement (filed in Form 3 within 30 days) the charter for mutual rights and duties of partners and the LLP; wherever the agreement is silent, the default rules of the First Schedule automatically apply.', 'Example 1 — Default profit sharing: An LLP Agreement omits profit-sharing ratio; under the First Schedule, partners share profits and losses equally.', 'Tested on Form 3 30-day filing and First Schedule default applicability.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (475, 87, 'Sec 24', 'Cessation of Partnership Interest', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner may cease per LLP Agreement, or by giving >= 30 DAYS'' written notice to other partners; also ceases on death, dissolution, unsound mind, or insolvency.
2. Former partner remains liable for prior acts and is still treated as partner toward outsiders until notice is given or ROC is notified (Form 4 within 30d).', null, 'Thinking a resigning partner immediately escapes apparent authority without notifying ROC/third parties.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 24 = >=30d Notice to Resign | Ceases on Death/Unsound/Insolvency | Notify ROC (30d) to Stop Apparent Authority.', 68, '(1) A person may cease to be a partner of a LLP in accordance with an agreement with the other partners or, in the absence of agreement with the other partners as to cessation of being a partner, by giving a notice in writing of not less than 30 days to the other partners of his intention to resign as partner. (2) A person shall cease to be a partner of a LLP— (a) on his death or dissolution of the LLP; or THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.21 (b) if he is declared to be of unsound mind by a competent court; or (c) if he has applied to be adjudged as an insolvent or declared as an insolvent. (3) Where a person has ceased to be a partner of a LLP (hereinafter referred to as “former partner”), the former partner is to be regarded (in relation to any person dealing with the LLP) as still being a partner of the LLP unless— (a) the person has notice that the former partner has ceased to be a partner of the LLP; or (b) notice that the former partner has ceased to be a partner of the LLP has been delivered to the Registrar. (4) The cessation of a partner from the LLP does not by itself discharge the partner from any obligation to the LLP or to the other partners or to any other person which he incurred while being a partner. (5) Where a partner of a LLP ceases to be a partner, unless otherwise provided in the LLP agreement, the former partner or a person entitled to his share in consequence of the death or insolvency of the former partner, shall be entitled to receive from the LLP— (a) an amount equal to the capital contribution of the former partner actually made to the LLP; and (b) his right to share in the accumulated profits of the LLP, after the deduction of accumulated losses of the LLP, determined as at the date the former partner ceased to be a partner. (6) A former partner or a person entitled to his share in consequence of the death or insolvency of the former partner shall not have any right to interfere in the management of the LLP. Registration of changes in partners', false, null, 'Section 24 allows a partner to resign per the LLP Agreement or on 30 days'' written notice, and triggers automatic cessation on death, dissolution, unsound mind, or insolvency. Until outsiders have notice or ROC is notified, the outgoing partner can still bind the LLP.', 'Example 1 — Resignation notice: A partner gives 30 days'' written notice to co-partners u/s 24(1) and the LLP files Form 4 with ROC within 30 days.', 'Tested on the 30-day resignation notice, automatic cessation grounds, and apparent authority.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (476, 87, 'Sec 25', 'Registration of Changes in Partners (Form 4)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner informs LLP of name/address change within 15 DAYS; LLP files partner admission/cessation/change with ROC in Form 4 within 30 DAYS.
2. Penalty (2021 Amendment): Rs 10,000 on LLP & each DP (plus partner Rs 10,000 for 15d default).', null, 'Mixing up 15 days (partner to LLP) and 30 days (LLP to ROC).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 25 = Partner->LLP 15d | LLP->ROC (Form 4) 30d | Penalty Rs 10,000.', 70, '(1) Every partner shall inform the LLP of any change in his name or address within a period of 15 days of such change. CORPORATE AND OTHER LAWS 12.22 (2) A LLP shall— (a) where a person becomes or ceases to be a partner, file a notice with the Registrar within 30 days from the date he becomes or ceases to be a partner; and (b) where there is any change in the name or address of a partner, file a notice with the Registrar within 30 days of such change. (3) A notice filed with the Registrar under sub-section (2)— (a) shall be in such form and accompanied by such fees as may be prescribed; (b) shall be signed by the designated partner of the LLP and authenticated in a manner as may be prescribed; and (c) if it relates to an incoming partner, shall contain a statement by such partner that he consents to becoming a partner, signed by him and authenticated in the manner as may be prescribed. (4) If the LLP contravenes the provisions of sub-section (2), the LLP and every designated partner of the LLP shall be liable to penalty of `10,000. (5) If any partner contravenes the provisions of sub-section (1), such partner shall be liable to penalty of `10,000. (6) Any person who ceases to be a partner of a LLP may himself file with the Registrar the notice referred to in sub-section (3) if he has reasonable cause to believe that the LLP may not file the notice with the Registrar and in case of any such notice filed by a partner, the Registrar shall obtain a confirmation to this effect from the LLP unless the LLP has also filed such notice. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.23 However, where no confirmation is given by the LLP within 15 days, the registrar shall register the notice made by a person ceasing to be a partner under this section. EXTENT AND LIMITATION OF LIABILITY OF LLP AND PARTNER Partner as agent', true, 'LLP (Amendment) Act, 2021: decriminalised penalty of Rs 10,000 for LLP and each designated partner.', 'Section 25 keeps partner records current: a partner must notify the LLP of any name or address change within 15 days, and the LLP must file Form 4 with ROC within 30 days of any partner admission, cessation, or change.', 'Example 1 — 15d vs 30d: A partner changes residence on 1 May -> informs LLP by 16 May (15d) -> LLP files Form 4 by 15 June (30d).', 'MCQ on the 15-day and 30-day timelines u/s 25.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (477, 87, 'Sec 27', 'Extent of Liability of LLP (Partner''s Acts)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP is NOT bound if partner had NO authority AND the third party knew of lack of authority (or did not know/believe him to be a partner).
2. LLP IS liable for wrongful act/omission of a partner in the course of LLP business or with its authority (to the same extent as the partner); liability is met out of LLP property.', null, 'Holding LLP bound when the third party actually knew the partner lacked authority.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 27 = Bound Unless No Authority + Third Party Knew | Liable for Business Wrongful Acts (Out of LLP Property).', 72, '(1) A LLP, is not bound by anything done by a partner in dealing with a person if— (a) the partner in fact has no authority to act for the LLP in doing a particular act; and (b) the person knows that he has no authority or does not know or believe him to be a partner of the LLP. (2) The LLP is liable if a partner of a LLP is liable to any person as a result of a wrongful act or omission on his part in the course of the business of the LLP or with its authority. (3) An obligation of the LLP whether arising in contract or otherwise, shall be solely the obligation of the LLP. (4) The liabilities of the LLP shall be met out of the property of the LLP. Extent of liability of partner', false, null, 'Section 27 defines when the LLP entity itself is bound by a partner''s acts: the LLP escapes liability only if the partner lacked authority AND the third party knew it (or didn''t believe him to be a partner). For wrongful acts in the ordinary course of business, the LLP is liable out of its property.', 'Example 1 — Unauthorised borrowing: Partner A borrows money despite an explicit restriction known to the lender bank; the LLP is NOT bound u/s 27(1).', 'Case question on Sec 27(1) dual condition (no authority + knowledge) and LLP liability for business torts.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (478, 87, 'Sec 29', 'Holding Out (Partner by Estoppel)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Any person who by words or conduct represents himself (or knowingly permits himself to be represented) as a partner is liable to anyone giving credit to the LLP on faith of that representation.
2. Exception: Deceased partner''s name continued in LLP name does NOT make legal representatives/estate liable.', null, 'Making a deceased partner''s estate liable merely because the LLP kept using his surname.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 29 Holding Out = Liable to Credit-Giver on Faith of Representation (Deceased Name Exception!).', 74, '(1) Any person, who by words spoken or written or by conduct, represents himself, or knowingly permits himself to be represented to be a partner in a LLP is liable to any person who has on the faith of any such representation given credit to the LLP, whether the person representing himself or represented to be a partner does or does not know that the representation has reached the person so giving credit. However, where any credit is received by the LLP as a result of such representation, the LLP shall, without prejudice to the liability of the person so representing himself or represented to be a partner, be liable to the extent of credit received by it or any financial benefit derived thereon. (2) Where after a partner’s death the business is continued in the same LLP name, the continued use of that name or of the deceased partner’s name as a part thereof shall not by itself make his legal representative or his estate liable for any act of the LLP done after his death. Unlimited liability in case of fraud', false, null, 'Section 29 applies partnership-by-estoppel to LLPs: anyone who represents himself—or knowingly allows himself to be represented—as a partner is liable to any creditor who advances credit on the faith of that representation. However, continuing a deceased partner''s name never binds his estate.', 'Example 1 — Holding out: X allows an LLP to list him as a partner on its pitch deck; a bank lends on faith of X''s name. X is liable u/s 29.', 'Classic case question on holding out and the deceased-partner surname exception.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (479, 87, 'Sec 31', 'Whistle Blowing (Reduction or Waiver of Penalty)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Court or Tribunal may reduce or waive any penalty leviable against a partner or employee if he provided useful information during investigation, OR when information leads to LLP/partner/employee being convicted.', null, 'Confusing Sec 31 (LLP whistleblower) with Sec 143(12) Companies Act fraud reporting.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 31 = Useful Info / Conviction Lead -> Reduce/Waive Penalty + Protect Whistleblower.', 76, '(1) The Court or Tribunal may reduce or waive any penalty leviable against any partner or employee of a LLP, if it is satisfied that— such partner or employee of an LLP has provided useful information during investigation of such LLP; or when any information given by any partner or employee (whether or not during investigation) leads to LLP or any partner or employee of such LLP being convicted under this Act or any other Act. (2) No partner or employee of any LLP may be discharged, demoted, suspended, threatened, harassed or in any other manner discriminated against the terms and conditions of his LLP or employment merely because of his providing information or causing information to be provided pursuant to sub-section (1). CORPORATE AND OTHER LAWS 12.26 CONTRIBUTIONS Form of contribution', false, null, 'Section 31 encourages insider cooperation by empowering the Court or Tribunal to reduce or waive penalties against a partner or employee who furnishes useful investigative information leading to findings or conviction, while protecting whistleblowers from discharge or harassment.', 'Example 1 — Cooperation relief: A junior partner reports accounting manipulation during an inspector''s inquiry; NCLT waives his penalty u/s 31.', 'Short note/MCQ on whistleblower penalty waiver u/s 31.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (480, 87, 'Sec 32', 'Form of Contribution', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner''s contribution may consist of tangible, movable or immovable, or intangible property or other benefit to the LLP, including money, promissory notes, agreements to contribute cash/property, and contracts for services performed/to be performed.', null, 'Thinking LLP partner contribution can only be cash — Sec 32 allows intangible property and service contracts too.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 32 = Tangible / Intangible / Money / Promissory Notes / Services.', 78, '(1) A contribution of a partner may consist of tangible, movable or immovable or intangible property or other benefit to the limited liability partnership, including money, promissory notes, other agreements to contribute cash or property, and contracts for services performed or to be performed. (2) The monetary value of contribution of each partner shall be accounted for and disclosed in the accounts of the limited liability partnership in the manner as may be prescribed. Obligation to contribute', false, null, 'Section 32 gives wide flexibility on capital contribution: partners may contribute cash, tangible or intangible property, promissory notes, or contracts for services performed or to be performed, valued per prescribed rules.', 'Example 1 — IP contribution: A tech founder contributes a registered patent valued per LLP Rules as his capital contribution u/s 32.', 'MCQ on permissible forms of partner contribution u/s 32.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (481, 87, 'Sec 33', 'Obligation to Contribute', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner''s obligation to contribute money, property, or benefit per LLP Agreement is enforceable by the LLP; a creditor who extends credit relying on an obligation in the LLP Agreement may also enforce the original obligation.', null, 'Thinking a compromise between partners automatically defeats a creditor who relied on the filed contribution obligation.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 33 = Contribution Enforceable by LLP AND Reliant Creditor.', 80, '(1) The obligation of a partner to contribute money or other property or other benefit or to perform services for a limited liability partnership shall be as per the limited liability partnership agreement. (2) A creditor of a limited liability partnership, which extends credit or otherwise acts in reliance on an obligation described in that agreement, without notice of any compromise between partners, may enforce the original obligation against such partner. 5. FINANCIAL DISCLOSURES 1. Maintain proper books of account in prescribed manner. 2. File Statement of Account and Solvency within 6 months from end of each F.Y. 3. Statement of Account and Solvency shall be filed with the Registrar every year in prescribed form and manner and with prescribed fees. 4. Audit of Accounts. Central Government may exempt. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.27 Maintenance of books of account, other records and audit, etc.', false, null, 'Section 33 makes a partner''s promised contribution legally binding: the LLP can enforce it per the LLP Agreement, and any creditor who extended credit relying on that recorded contribution obligation can enforce the original promise even if compromised internally.', 'Example 1 — Creditor enforcement: Partner P promised Rs 20 lakh contribution in the LLP Agreement; a bank lending on that basis can enforce it u/s 33(2).', 'MCQ on creditor''s right to enforce promised contribution u/s 33(2).', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (482, 87, 'Sec 55', 'Conversion from Firm into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. A partnership firm may convert into an LLP under the Second Schedule (all partners of firm must become partners of LLP, and no one else!).', null, 'Adding a new outside partner during conversion — Second Schedule requires the exact same partners on conversion.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 55 = Firm -> LLP via Second Schedule (Exact Same Partners!).', 82, 'A firm may convert into an LLP in accordance with the provisions of this Chapter and the Second Schedule. Conversion from private company into LLP', false, null, 'Section 55 read with the Second Schedule enables an existing Indian partnership firm to convert into an LLP seamlessly, provided all existing partners—and no outsiders—become partners of the converted LLP.', 'Example 1 — Firm conversion: A 4-partner CA firm converts into an LLP under Sec 55 & Second Schedule with all 4 partners continuing.', 'MCQ matching Sec 55 with the Second Schedule.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (483, 87, 'Sec 56', 'Conversion from Private Company into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. A private company may convert into an LLP under the Third Schedule (no security interest subsisting on its assets, and all shareholders become partners).', null, 'Mixing up Third Schedule (Private Co) with Fourth Schedule (Unlisted Public Co).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 56 = Private Co -> LLP via Third Schedule (No Subsisting Security Interest!).', 84, 'A private company may convert into an LLP in accordance with the provisions of this Chapter and the Third Schedule. Conversion from unlisted public company into LLP', false, null, 'Section 56 read with the Third Schedule allows a private limited company to convert into an LLP if there is no subsisting security interest in its assets at the time of application and all shareholders become partners.', 'Example 1 — Private company conversion: A debt-free private company converts into an LLP by filing Form 18 under Sec 56 & Third Schedule.', 'MCQ matching Sec 56 with the Third Schedule.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (484, 87, 'Sec 57', 'Conversion from Unlisted Public Company into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. An unlisted public company may convert into an LLP under the Fourth Schedule (no security interest subsisting; listed public companies cannot convert directly!).', null, 'Allowing a listed public company to convert u/s 57 — only UNLISTED public companies can convert.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 57 = Unlisted Public Co -> LLP via Fourth Schedule (Listed Co Barred!).', 86, 'An unlisted public company may convert into an LLP in accordance with the provisions of this Chapter and the Fourth Schedule. Registration and effect of conversion', false, null, 'Section 57 read with the Fourth Schedule permits an unlisted public company (without subsisting security interests on its assets) to convert into an LLP; listed public companies cannot convert directly.', 'Example 1 — Listed company barred: A BSE-listed public company cannot use Sec 57 without first delisting.', 'MCQ matching Sec 57 with the Fourth Schedule and unlisted-only restriction.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (485, 87, 'Sec 58', 'Registration and Effect of Conversion', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Registrar issues Certificate of Registration on conversion; all tangible/intangible assets, rights, liabilities, and pending proceedings vest automatically in the LLP, and old firm/company stands dissolved.', null, 'Forgetting that pending legal suits continue against the converted LLP automatically.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 58 = Cert of Conversion -> Auto-Vesting of Assets/Liabilities + Old Entity Dissolved + Notify Old Reg Authority in 15d.', 88, '(i) The Registrar, on satisfying that a firm, private company or an unlisted public company, as the case may be, has complied with the respective Schedules, provisions of this Act and the rules made thereunder, register the documents submitted under such schedules and issue a certificate of registration in such form as the Registrar may determine stating that the LLP is, on and from the date specified in the certificate, registered under this Act. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.33 (ii) The LLP shall, within 15 days of the date of registration, inform the concerned Registrar of Firms or Registrar of Companies, as the case may be, with which it was registered under the provisions of the Indian Partnership Act, 1932 or the Companies Act, 1956 (Now Companies Act, 2013) as the case may be, about the conversion and of the particulars of the LLP in such form and manner as may be prescribed. (iii) Upon such conversion, the partners of the firm, the shareholders of private company or unlisted public company, as the case may be, the LLP to which such firm or such company has converted, and the partners of the LLP shall be bound by the respective Schedules, as the case may be, applicable to them. (iv) Upon such conversion, on and from the date of certificate of registration, the effects of the conversion shall be such as specified in the respective schedules, as the case may be. Effect of Registration: Notwithstanding anything contained in any other law for the time being in force, on and from the date of registration specified in the certificate of registration issued under the respective Schedule, as the case may be,— (a) there shall be a LLP by the name specified in the certificate of registration registered under this Act; (b) all tangible (movable or immovable) and intangible property vested in the firm or the company, as the case may be, all assets, interests, rights, privileges, liabilities, obligations relating to the firm or the company, as the case may be, and the whole of the undertaking of the firm or the company, as the case may be, shall be transferred to and shall vest in the limited liability partnership without further assurance, act or deed; and (c) the firm or the company, as the case may be, shall be deemed to be dissolved and removed from the records of the Registrar of Firms or Registrar of Companies, as the case may be. FOREIGN LLP Foreign limited liability partnerships', false, null, 'Section 58 details the legal effect of conversion: upon issuing the Certificate of Registration, all assets, rights, liabilities, and pending proceedings automatically vest in the new LLP, the old firm or company stands dissolved, and the LLP must notify the earlier Registrar within 15 days.', 'Example 1 — Automatic vesting: After conversion, an existing lease and pending tax appeal continue seamlessly in the LLP''s name u/s 58.', 'Tested on automatic vesting of assets/liabilities and 15-day notice to the previous Registrar.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (486, 87, 'Sec 59', 'Foreign Limited Liability Partnerships', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Central Government may make rules (Rule 34, LLP Rules 2009) for foreign LLPs establishing a place of business in India (file Form 27 within 30 days).', null, 'Applying Companies Act FC-1 instead of LLP Form 27 to a foreign LLP.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 59 = Foreign LLP Rules (Form 27 in 30d).', 90, 'The Central Government may make rules for provisions in relation to establishment of place of business by foreign LLP within India and carrying on their business therein by applying or incorporating, with such modifications, as appear appropriate, the provisions of the Companies Act, 2013 or such regulatory mechanism with such composition as may be prescribed. CORPORATE AND OTHER LAWS 12.34 8. COMPROMISE, ARRANGEMENT OR RECONSTRUCTION OF LIMITED LIABILITY PARTNERSHIPS Compromise or arrangement of limited liability partnerships', false, null, 'Section 59 empowers the Central Government to frame rules (Rule 34 of the LLP Rules, 2009) requiring foreign LLPs with an Indian place of business to file Form 27 within 30 days and deliver annual financial accounts.', 'Example 1 — UK LLP branch: A UK LLP opening a Mumbai office registers with ROC under Sec 59 & Rule 34 via Form 27.', 'MCQ on Sec 59 rule-making power for foreign LLPs.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (487, 87, 'Sec 60', 'Compromise or Arrangement of LLPs', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. NCLT may order meeting of creditors/partners on proposed compromise/arrangement; if majority in number representing >= 3/4ths (75%) in value agrees and NCLT sanctions, it binds all; file NCLT order with ROC within 30 days.', null, 'Using 75% headcount instead of majority in number representing 3/4ths in value.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 60 Compromise = Majority Headcount + >=75% Value -> NCLT Sanction -> File ROC in 30d.', 92, '(1) Where a compromise or arrangement is proposed— (a) between a limited liability partnership and its creditors; or (b) between a limited liability partnership and its partners, the Tribunal may, on the application of the limited liability partnership or of any creditor or partner of the limited liability partnership, or, in the case of a limited liability partnership which is being wound up, of the liquidator, order a meeting of the creditors or of the partners, as the case may be, to be called, held and conducted in such manner as may be prescribed or as the Tribunal directs. (2) If a majority representing three-fourths in value of the creditors, or partners, as the case may be, at the meeting, agree to any compromise or arrangement, the compromise or arrangement shall, if sanctioned by the Tribunal, by order be binding on all the creditors or all the partners, as the case may be, and also on the limited liability partnership, or in the case of a limited liability partnership which is being wound up, on the liquidator and contributories of the limited liability partnership: Provided that no order sanctioning any compromise or arrangement shall be made by the Tribunal unless the Tribunal is satisfied that the limited liability partnership or any other person by whom an application has been made under sub-section (1) has disclosed to the Tribunal, by affidavit or otherwise, all material facts relating to the limited liability partnership, including the latest financial position of the limited liability partnership and the pendency of any investigation proceedings in relation to the limited liability partnership. (3) An order made by the Tribunal under sub-section (2) shall be filed by the limited liability partnership with the Registrar within thirty days after making such an order and shall have effect only after it is so filed. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.35 (4) If default is made in complying with the provisions of sub-section (3), the LLP and its every designated partner shall be liable to a penalty of `10,000 and in case of continuing default, with further penalty of `100 for each day after the first during which such default continues, subject to maximum `1,00,000 for LLP and `50,000 for every designated partner. (5) The Tribunal may, at any time after an application has been made to it under this section, stay the commencement or continuation of any suit or proceeding against the limited liability partnership on such terms as the Tribunal thinks fit, until the application is finally disposed of. Power of Tribunal to enforce compromise or arrangement (Section 61) (1) Where the Tribunal makes an order under section 60 sanctioning a compromise or an arrangement in respect of a limited liability partnership, it— (a) shall have power to supervise the carrying out of the compromise or an arrangement; and (b) may, at the time of making such order or at any time thereafter, give such directions in regard to any matter or make such modifications in the compromise or arrangement as it may consider necessary for the proper working of the compromise or arrangement. (2) If the Tribunal aforesaid is satisfied that a compromise or an arrangement sanctioned under section 60 cannot be worked satisfactorily with or without modifications, it may, either on its own motion or on the application of any person interested in the affairs of the limited liability partnership, make an order for winding up the limited liability partnership, and such an order shall be deemed to be an order made under section 64 of this Act. Provisions for facilitating reconstruction or amalgamation of limited liability partnerships', true, 'LLP (Amendment) Act, 2021: penalty Rs 10,000 for default in filing Tribunal order.', 'Section 60 lets an LLP propose a compromise or arrangement with creditors or partners through NCLT. Approval by a majority in number representing at least 3/4ths in value, followed by NCLT sanction (filed with ROC within 30 days), binds all stakeholders.', 'Example 1 — Binding scheme: 78% in value of creditors (majority in headcount) approve a restructuring scheme; NCLT sanctions it u/s 60.', 'Tested on the 3/4ths-in-value + majority-in-number approval and 30-day ROC filing.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (488, 87, 'Sec 62', 'Provisions for Facilitating Reconstruction or Amalgamation of LLPs', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Where NCLT sanctions a reconstruction/amalgamation scheme u/s 60, it may order transfer of whole/part of undertaking, property, liabilities, allotment of shares/interests, continuation of legal proceedings, and dissolution without winding up; file order with ROC within 30 days.', null, 'Forgetting the 30-day ROC filing deadline for NCLT''s Sec 62 order.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 62 = NCLT Reconstruction/Amalgamation Orders + 30d ROC Filing.', 94, '(1) Where an application is made to the Tribunal under section 60 for sanctioning of a compromise or arrangement proposed between a limited liability partnership and any such persons as are mentioned in that section, and it is shown to the Tribunal that— (a) compromise or arrangement has been proposed for the purposes of, or CORPORATE AND OTHER LAWS 12.36 in connection with, a scheme for the reconstruction of any limited liability partnership or limited liability partnerships, or the amalgamation of any two or more limited liability partnerships; and (b) under the scheme the whole or any part of the undertaking, property or liabilities of any limited liability partnership concerned in the scheme (in this section referred to as a "transferor limited liability partnership") is to be transferred to another limited liability partnership (in this section referred to as the "transferee limited liability partnership"), the Tribunal may, either by the order sanctioning the compromise or arrangement or by a subsequent order, make provisions for all or any of the following matters, namely:— (i) the transfer to the transferee limited liability partnership of the whole or any part of the undertaking, property or liabilities of any transferor limited liability partnership; (ii) the continuation by or against the transferee limited liability partnership of any legal proceedings pending by or against any transferor limited liability partnership; (iii) the dissolution, without winding up, of any transferor limited liability partnership; (iv) the provision to be made for any person who, within such time and in such manner as the Tribunal directs, dissent from the compromise or arrangement; and (v) such incidental, consequential and supplemental matters as are necessary to secure that the reconstruction or amalgamation shall be fully and effectively carried out: Provided that no compromise or arrangement proposed for the purposes of, or in connection with, a scheme for the amalgamation of a limited liability partnership, which is being wound up, with any other limited liability partnership or limited liability partnerships, shall be sanctioned by the Tribunal unless the Tribunal has received a report from the Registrar that the affairs of the limited liability partnership have not been conducted in a manner prejudicial to the interests of its partners or to public interest: THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.37 Provided further that no order for the dissolution of any transferor limited liability partnership under clause (iii) shall be made by the Tribunal unless the Official Liquidator has, on scrutiny of the books and papers of the limited liability partnership, made a report to the Tribunal that the affairs of the limited liability partnership have not been conducted in a manner prejudicial to the interests of its partners or to public interest. (2) Where an order under this section provides for the transfer of any property or liabilities, then, by virtue of the order, that property shall be transferred to and vest in, and those liabilities shall be transferred to and become the liabilities of, the transferee limited liability partnership; and in the case of any property, if the order so directs, freed from any charge which is, by virtue of the compromise or arrangement, to cease to have effect. (3) Within thirty days after the making of an order under this section, every limited liability partnership in relation to which the order is made shall cause a certified copy thereof to be filed with the Registrar for registration. (4) If default is made in complying with the provisions of sub-section (3), the LLP and its every designated partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 for each day after the first during which such default continues, subject to maximum `1,00,000 for LLP and `50,000 for every designated partner. Explanation: (i) In this section "property" includes property, rights and powers of every description; and "liabilities" includes duties of every description. (ii) a LLP shall not be amalgamated with a company. 9. WINDING UP AND DISSOLUTION Winding up and dissolution', true, 'LLP (Amendment) Act, 2021: penalty Rs 10,000 for default in filing compromise/amalgamation order.', 'Section 62 equips NCLT with broad facilitation powers when sanctioning an LLP reconstruction or amalgamation under Section 60—allowing transfer of undertakings, property, and liabilities, continuation of pending suits, and dissolution of the transferor LLP without winding up (filed with ROC within 30 days).', 'Example 1 — Merger of two LLPs: NCLT orders transfer of assets/liabilities of LLP A to LLP B and dissolves LLP A without winding up u/s 62.', 'MCQ on NCLT powers and 30-day ROC filing u/s 62.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (489, 87, 'Sec 63', 'Winding Up and Dissolution of LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Winding up of an LLP may be either VOLUNTARY or BY THE TRIBUNAL (NCLT), and an LLP so wound up may be dissolved.', null, 'Assuming LLP winding up is handled by a Civil Court instead of NCLT.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 63 = Winding Up is Voluntary OR By Tribunal (NCLT).', 96, 'The winding up of a LLP may be either voluntary or by the Tribunal and LLP, so wound up may be dissolved. Circumstances in which LLP may be wound up by Tribunal', false, null, 'Section 63 sets out the two statutory modes for winding up an LLP: either voluntary winding up initiated by the partners/creditors under LLP rules or compulsory winding up ordered by the Tribunal (NCLT), culminating in final dissolution of the LLP.', 'Example 1 — Modes: Partners of a dormant LLP opt for voluntary winding up u/s 63 instead of Tribunal winding up.', 'MCQ on the two modes of LLP winding up u/s 63.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (490, 87, 'Sec 64', 'Circumstances in Which LLP May be Wound Up by Tribunal', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. 6 grounds u/s 64: (a) LLP decides by resolution; (b) < 2 partners for > 6 months; (c) Deleted/merged into IBC inability to pay debts (note: still in module list? Check: module lists 6 grounds incl. sovereignty/integrity, default in filing Form 8/11 for 5 consecutive FYs, just & equitable!).', null, 'Quoting 3 consecutive years instead of 5 consecutive financial years for Form 8/11 default winding up!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 64 NCLT Winding Up = LLP Decides | <2 Partners >6m | Sovereignty/Security | 5 Consecutive FYs Default (Form 8/11) | Just & Equitable.', 98, 'A LLP may be wound up by the Tribunal: (a) if the LLP decides that LLP be wound up by the Tribunal; (b) if, for a period of more than six months, the number of partners of the LLP is reduced below two; CORPORATE AND OTHER LAWS 12.38 (c) if the LLP has acted against the interests of the sovereignty and integrity of India, the security of the State or public order2; (d) if the LLP has made a default in filing with the Registrar the Statement of Account and Solvency or annual return for any five consecutive financial years; or (e) if the Tribunal is of the opinion that it is just and equitable that the LLP be wound up. Rules for winding up and dissolution', false, null, 'Section 64 lists the circumstances in which NCLT may wind up an LLP: if the LLP itself resolves so; if partner count stays below 2 for over 6 months; if the LLP acts against India''s sovereignty, integrity, or public order; if it defaults in filing Statement of Account/Solvency or Annual Return for 5 consecutive financial years; or if NCLT finds it just and equitable.', 'Example 1 — 5-year filing default: An LLP fails to file Form 8 and Form 11 for 5 consecutive financial years; ROC petitions NCLT for winding up u/s 64(d).', 'High-yield question listing the Sec 64 winding-up grounds, especially the 5-consecutive-FY filing default and >6-month single-partner ground.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (491, 87, 'Sec 65', 'Rules for Winding Up and Dissolution', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Central Government may make rules for winding up and dissolution of LLPs (LLP (Winding up and Dissolution) Rules, 2012).', null, 'Applying Companies (Winding Up) Rules without noting LLP''s own Sec 65 Rules.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 65 = CG Rules for LLP Winding Up & Dissolution.', 100, 'The Central Government may make rules for the provisions in relation to winding up and dissolution of LLP. 10. MISCELLANEOUS Business Transactions of Partner with LLP', false, null, 'Section 65 empowers the Central Government to make detailed procedural rules governing both voluntary winding up and compulsory winding up by the Tribunal, as well as the eventual dissolution and asset distribution of LLPs.', 'Example 1 — Procedure: Liquidator appointment and creditor claims in an LLP winding up follow the rules framed u/s 65.', 'MCQ on CG rule-making power u/s 65.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (492, 87, 'Sec 66', 'Business Transactions of Partner with LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. A partner may lend money to and transact other business with the LLP and has the same rights and obligations with respect to the loan or other transactions as a person who is NOT a partner.', null, 'Subordinating a partner''s bona fide loan to outsiders solely because he is a partner — Sec 66 gives equal rights.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 66 = Partner Lending/Transacting with LLP = Treated Like Outside Creditor/Party.', 102, 'A partner may lend money to and transact other business with the LLP and has the same rights and obligations with respect to the loan or other transactions as a person who is not a partner. Application of the Provisions of the Companies Act', false, null, 'Section 66 clarifies that a partner may lend money to and transact other business with his LLP on arm''s-length commercial terms, enjoying the exact same legal rights and obligations with respect to that loan or transaction as a non-partner creditor.', 'Example 1 — Partner loan: Partner A lends Rs 10 lakh to the LLP under a formal loan agreement; he ranks with other creditors on that loan u/s 66.', 'MCQ on partner''s arm''s-length lending rights u/s 66.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (493, 87, 'Sec 67', 'Application of Provisions of Companies Act to LLPs', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Central Government may by notification direct that any provisions of the Companies Act, 2013 specified in the notification shall apply to LLPs (with or without exception, modification, or adaptation), after laying draft before Parliament for 30 days.', null, 'Assuming Companies Act sections apply automatically to LLPs without a Sec 67 notification.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 67 = CG Notification Can Apply Companies Act Sections to LLPs (30d Parliament Lay).', 104, '(1) The Central Government may, by notification in the Official Gazette, direct that any of the provisions of the Companies Act, 2013 specified in the notification— shall apply to any LLP; or shall apply to any LLP with such exception, modification and adaptation, as may be specified, in the notification. (2) A copy of every notification proposed to be issued under sub-section (1) shall be laid in draft before each House of Parliament, while it is in session, for a total period of 30 days which may be comprised in one session or in two or more successive sessions, and if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in disapproving the issue of the notification or both Houses agree in making any modification in the notification, 2 Omitted by the Insolvency and Bankruptcy Code, 2016 (w.e.f. 15.11.2016) THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.39 the notification shall not be issued or, as the case may be, shall be issued only in such modified form as may be agreed upon by both the Houses. Payment of Additional Fee', false, null, 'Section 67 provides a bridge between corporate and LLP law: the Central Government may notify specified provisions of the Companies Act to apply to LLPs (with modifications), subject to laying the draft notification before Parliament for 30 days.', 'Example 1 — Cross-application: CG uses Sec 67 to apply specific Companies Act governance/inspection provisions to LLPs.', 'MCQ on CG''s power u/s 67 and 30-day Parliamentary laying.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (494, 87, 'Sec 69', 'Payment of Additional Fee (Delayed Filings)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Any document/return required to be filed with ROC under the LLP Act that is NOT filed within prescribed time may be filed on payment of prescribed additional fee (2021 Amendment: different additional fees for different classes of LLPs/Small LLPs!).', null, 'Assuming additional fee prevents prosecution — Sec 69 states additional fee is without prejudice to any other action/penalty.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 69 = Late ROC Filings Allowed on Additional Fee (Small LLP Concession post-2021).', 106, 'Any document or return required to be registered or filed under this Act with Registrar, if, is not registered or filed in time provided therein, may be registered or filed after that time, on payment of such additional fee as may be prescribed in addition to any fee as is payable for filing of such document or return: Provided that such document or return shall be filed after the due date of filing, without prejudice to any other action or liability under this Act: Provided further that a different fee or additional fee may be prescribed for different classes of limited liability partnerships or for different documents or returns required to be filed under this Act or rules made thereunder. Enhanced Punishment', true, 'LLP (Amendment) Act, 2021: additional fee structure revised for delayed filings.', 'Section 69 allows belated ROC filings upon paying prescribed additional fees—without prejudice to any other penalty or liability. Under the 2021 Amendment, lower additional fees apply to Small LLPs and Startup LLPs.', 'Example 1 — Late Form 11: An LLP files Form 11 after 60 days by paying daily additional fees u/s 69.', 'MCQ on late-filing additional fees and Small LLP fee concession u/s 69.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (495, 87, 'Sec 70', 'Enhanced Punishment (Repeat Offences)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. In case of a second or subsequent offence by an LLP or partner/DP within 3 years (or continuing offence), punishable with imprisonment as provided AND/OR fine TWICE the maximum fine prescribed for that offence.', null, 'Forgetting the 2x fine multiplier for repeat LLP offences u/s 70.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 70 = Second/Subsequent Offence -> Twice the Prescribed Fine!', 108, 'In case a limited liability partnership or any partner or designated partner of such limited liability partnership commits any offence, the limited liability partnership or any partner or designated partner shall, for the second or subsequent offence, be punishable with imprisonment as provided, but in case of offences for which fine is prescribed either along with or exclusive of imprisonment, with fine which shall be twice the amount of fine for such offence. 11. DIFFERENCES WITH OTHER FORMS OF ORGANISATION Distinction between LLP and Partnership Firm: The points of distinction between a limited liability partnership and partnership firm are tabulated as follows: Basis LLP Partnership firm 1. Regulating Act The Limited Liability Partnership Act, 2008. The Indian Partnership Act, 1932. 2. Body corporate It is a body corporate. It is not a body corporate, 3. Separate legal entity It is a legal entity separate from its members. It is a group of persons with no separate legal entity. CORPORATE AND OTHER LAWS 12.40 4. Creation It is created by a legal process called registration under the LLP Act, 2008. It is created by an agreement between the partners. 5. Registration Registration is mandatory. LLP can sue and be sued in its own name. Registration is voluntary. Only the registered partnership firm can sue the third parties. 6. Perpetual succession The death, insanity, retirement or insolvency of the partner(s) does not affect its existence of LLP. Members may join or leave but its existence continues forever. The death, insanity, retirement or insolvency of the partner(s) may affect its existence. It has no perpetual succession. 7. Name Name of the LLP to contain the word limited liability partners (LLP) as suffix. No guidelines. The partners can have any name as per their choice. 8. Liability Liability of each partner limited to the extent to agreed contribution except in case of willful fraud. Liability of each partner is unlimited. It can be extended up to the personal assets of the partners. 9. Mutual agency Each partner can bind the LLP by his own acts but not the other partners. Each partner can bind the firm as well as other partners by his own acts. 10. Designated partners At least two designated partners and at least one of them shall be resident in India. There is no provision for such partners under the Indian Partnership Act, 1932. 11. Common seal It may have its common seal as its official signatures. There is no such concept in partnership. 12. Legal compliances Only designated partners are responsible for all the compliances and penalties under this Act. All partners are responsible for all the compliances and penalties under the Act. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.41 13. Annual filing of documents LLP is required to file: (i) Statement of accounts and solvency (to be filed annually) (ii) Annual return with the registration of LLP every year. Partnership firm is not required to file any annual document with the registrar of firms. 14. Foreign partnership Foreign nationals can become a partner in a LLP. Foreign nationals cannot become a partner in a partnership firm. 15. Minor as partner Minor cannot be admitted to the benefits of LLP. Minor can be admitted to the benefits of the partnership with the prior consent of the existing partners. DISTINCTION BETWEEN LLP AND LIMITED LIABILITY COMPANY Basis LLP Limited Liability Company 1. Regulating Act The LLP Act, 2008. The Companies Act, 2013. 2. Members/ Partners The persons who contribute to LLP are known as partners of the LLP. The persons who invest the money in the shares are known as members of the company. 3. Internal governance structure The internal governance structure of a LLP is governed by contract agreement between the partners. The internal governance structure of a company is regulated by statute (i.e., Companies Act, 2013). 4. Name Name of the LLP to contain the word “Limited Liability partnership” or “LLP” as suffix. Name of the public company to contain the word “limited” and Pvt. Co. to contain the word “Private limited” as suffix. CORPORATE AND OTHER LAWS 12.42 5. No. of members/ partners Minimum – 2 members Maximum – No such limit on the members in the Act. The members of the LLP can be individuals/or body corporate through the nominees. Private company: Minimum – 2 members Maximum 200 members Public company: Minimum – 7 members Maximum – No such limit on the members. Members can be organizations, trusts, another business form or individuals. 6. Liability of members/ partners Liability of a partners is limited to the extent of agreed contribution in case of intention is fraud. Liability of a member is limited to the amount unpaid on the shares held by them. 7. Management The business of the company is managed by the partners including the designated partners authorized in the agreement. The affairs of the company are managed by board of directors elected by the shareholders. 8. Minimum number of directors/ designated partners Minimum 2 designated partners Pvt. Co. – 2 directors Public co. – 3 directors THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.43 SUMMARY ♦ Applicability: From 31st March, 2009 (Extends whole of India) ♦ Non- Applicability: The Indian Partnership Act, 1932 to LLPs. ♦ Who can be a partner in LLP: Any individual or body corporate may be a partner in a LLP. But not, person of unsound mind, undischarged insolvent; or who has applied to be adjudicated as an insolvent. ♦ Minimum partners: 1. Two partners. 2. If LLP carries on business for more than 6 months with only one partner, he shall be liable personally for the obligations of the LLP incurred during that period. ♦ Designated Partners: 1. At least two designated partners who are individuals and at least one of them shall be a resident in India. 2. Resident in India: a person who has stayed in India for a period of not less than 120 days during the financial year. ♦ Registration of conversion to LLP 1. Registrar, on satisfying, will register the documents and issue a certificate of registration. 2. Information of conversion to Registrar of Firms or Companies by LLP, within 15 days from registration. 3. Upon such conversion, provisions of LLP will be applicable. ♦ Effect of Registration of conversion 1. There shall be a LLP by name specified in certificate of registration. 2. All tangible (movable or immovable) and intangible property of firm or the company, shall vest in LLP 3. Firm or company shall be deemed to be dissolved. CORPORATE AND OTHER LAWS 12.44 ♦ Name of LLP: 1. Use of words “limited liability partnership” or “LLP” as the last words of its name. 2. No LLP registration by a name which, in the opinion of the CG is— a) undesirable; or b) identical or too nearly resembles to any other partnership firm or LLP or company or a registered trade mark. ♦ Change of name of LLP: If name of registered LLP is identical or too nearly resembles to any other partnership firm or LLP or company or a registered t [...provision continues in the bare Act...]', false, null, 'Section 70 deters repeat non-compliance: if an LLP, partner, or Designated Partner commits a second or subsequent offence, the offender faces imprisonment (where prescribed) and a fine equal to twice the amount provided for that offence.', 'Example 1 — Repeat breach: An LLP repeats an offence carrying a Rs 50,000 fine; u/s 70 it faces up to Rs 1,00,000 (twice the fine).', 'MCQ on the 2x fine multiplier for repeat offences u/s 70.', '2026-12-04 16:07:32', '2026-12-07 14:35:54'),
  (496, 4, 'Sec 4', 'Charge of Income-tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Section 4 is the charging provision: income-tax is charged only in accordance with and subject to the provisions of the Act.
2. The rate or rates are those enacted by a Central Act for the tax year in question.
3. The charge is on the total income of the tax year of every person, as per the provisions of the Act.
4. Income-tax includes any additional income-tax levied under the Act, by whatever name called.
5. Where the Act provides that income-tax is to be charged in respect of income of a period other than the tax year, it is charged accordingly.
6. For the income chargeable under the section, income-tax is deducted or collected at source or paid in advance as the Act provides.
7. Section 4 itself fixes no rate, grants no exemption and creates no exception; it points to the rate enacted by a Central Act and to the rest of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 4 charges total income (incl. additional tax) at Central Act rates for the tax year; collected via TDS, TCS or advance tax.', 5, '4.	(1) Where any Central Act enacts that income-tax shall be charged for any
tax year at any rate or rates, income-tax for such tax year shall be charged at
that rate or those rates in accordance with and subject to the provisions of this Act.
(2) The charge of income-tax under sub-section (1) shall be on the total income of
the tax year of every person as per the provisions of this Act.
(3) Income-tax shall also include any additional income-tax, by whatever name
called, levied under this Act.
(4) If this Act provides that income-tax is to be charged in respect of income of a
period other than the tax year, it shall be charged accordingly.
(5) For the income chargeable under this section, income-tax shall be deducted or
collected at source or paid in advance as provided under this Act.
Scope of total income.', false, null, 'Section 4 is the charging provision of the Act. It makes income-tax a statutory charge on you.
What it does: it fixes the method of charging income-tax, at whatever rate or rates a Central Act has enacted for a tax year, in accordance with and subject to the provisions of this Act.
Who it binds: every person whose total income falls under the Act.
When it bites: the charge arises for a tax year in respect of which a Central Act has prescribed the rate or rates.
What happens: tax is charged on the total income of the tax year of every person, computed as per the Act, and it includes any additional income-tax levied under the Act by whatever name called.
The timing limb: where the Act provides that income-tax is to be charged on income of a period other than the tax year, it is charged accordingly.
The payment limb: income so chargeable is deducted or collected at source, or paid in advance, as the Act provides.
There is no exception. Section 4 fixes no rate and grants no exemption; it only points to the rate and to the Act.', 'Example 1 - A Central Act has enacted rates for a tax year and a company has total income for that year computed as per the Act. The company is charged income-tax at those rates. Section 4 supplies no rate of its own, so if a question asks you to state the rate, the answer must come from the Central Act enacted for that year and not from Section 4.
Example 2 - Under the Act, income of a period other than the tax year is chargeable to income-tax in certain cases. That income is taxed for that period and not for the tax year in which it is received. Further, any additional income-tax levied under the Act forms part of income-tax, so it is not a separate levy sitting outside the charge.', 'ICAI opens with the charging section. The trap is that Section 4 states no rate at all, so do not quote a slab under it; remember also that additional income-tax forms part of income-tax and that the charge follows the total income of the tax year.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (497, 53, 'Sec 10', 'Apportionment of income between spouses governed by Portuguese Civil Code.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Applies only where a husband and wife are governed by the community of property system (COMMUNIAO DOS BENS under the Portuguese Civil Code of 1860) in force in the State of Goa and the Union Territories of Dadra and Nagar Haveli and Daman and Diu.
2. Their income under any head of income shall not be assessed together as that of such community of property, whether treated as an association of persons or a body of individuals.
3. The income mentioned in clause (a) under each head of income other than Salaries is divided equally between the husband and the wife.
4. The income so divided is included separately in the total income of the husband and the wife respectively, and the remaining provisions of the Act apply accordingly.
5. Where either spouse has income under the head Salaries, that income is included in the total income of the spouse who has actually earned it.
6. The code carries no other carve-out, and it does not apply to couples outside the specified system and territories.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 10 Portuguese Civil Code (Goa, DNH&DD): split non-Salary income equally between spouses; Salaries taxed on actual earner.', 8, '10.	If a husband and wife are governed by the community of property system
(known as “COMMUNIAO DOS BENS” under the Portuguese Civil Code of
1860) in force in the State of Goa and the Union Territories of Dadra and Nagar
Haveli and Daman and Diu, then—
(a)	their income under any head of income shall not be assessed together as
that of such community of property (whether treated as an association
of persons or a body of individuals);
(b)	the income mentioned in clause (a) under each head of income other
than “Salaries” shall be divided equally between the husband and the
wife;
(c)	the income so divided shall be included separately in the total income
of the husband and the wife respectively, and the remaining provisions
of this Act shall apply accordingly; and
(d)	where either the husband or the wife, has any income under the head
“Salaries”, that income shall be included in the total income of the spouse
who has actually earned it.
CHAPTER III
INCOMES WHICH DO NOT FORM PART OF TOTAL INCOME
A.—Incomes not to be included in total income
Incomes not included in total income.', false, null, 'Section 10 is a special code for a narrow situation: a husband and wife governed by the community of property system (known as Communiao dos Bens under the Portuguese Civil Code of 1860) in force in the State of Goa and the Union Territories of Dadra and Nagar Haveli and Daman and Diu.
What it does: it stops the couple''s income from being assessed together as that of such community of property, whether it is treated as an association of persons or a body of individuals.
Who it binds: such a couple, and the Assessing Officer assessing them.
The split: income under each head of income other than Salaries is divided equally between the husband and the wife.
What happens: the income so divided is included separately in the total income of the husband and the wife respectively, and the remaining provisions of the Act apply accordingly to each of them.
Salaries: salary income is not shared; it is included in the total income of the spouse who has actually earned it.
There is no other carve-out. The code applies only to that community of property system and only in those territories.', 'Example 1 - A Goan couple governed by the Communiao dos Bens has business income of Rs. 12,00,000 for the year. It is not assessed together as that of the community of property. It is divided equally, so Rs. 6,00,000 is included in the total income of the husband and Rs. 6,00,000 in the total income of the wife, and the rest of the Act applies separately to each.
Example 2 - In the same year the wife actually earns a salary of Rs. 3,60,000. This salary is not divided; it is included in the total income of the wife alone because she earned it. The business income continues to be divided equally.', 'Expect a question on Goan spouses, or a request to compare the position under Section 10 with ordinary husband-and-wife assessment. The trap is clause (d): salary income is not divided equally, it stays with the spouse who actually earned it, while every other head is split equally.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (498, 53, 'Sec 11', 'Incomes not included in total income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. In computing the total income of any person for a tax year, any income enumerated in Schedules II, III, IV, V and VI shall not be included, subject to fulfilment of the conditions specified therein.
2. Where the conditions referred to in those Schedules are not satisfied in any tax year, the income is charged to tax under the Act on the total income for that tax year.
3. The persons enumerated in Schedule VII shall, subject to fulfilment of the conditions specified therein, not be chargeable to tax under the Act on the total income for a tax year.
4. Where the Schedule VII conditions are not satisfied in any tax year, the income of such person is charged to tax under the Act for that tax year.
5. The Central Government may make rules or issue notifications for the purposes of this section as specified in Schedules II, III, IV, V, VI and VII.
6. The section grants no exclusion of its own; every benefit runs through a Schedule and the conditions specified in that Schedule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 11 gates exclusions via Schedules II-VI (income) & VII (persons); breach of conditions makes the income taxable.', 10, '11.	(1) In computing the total income of any person for a tax year under this Act,
any income enumerated in Schedules II, III, IV, V and VI shall not be included,
subject to fulfilment of conditions specified therein.
(2) Wherever the conditions referred to in the Schedules referred in sub-section (1)
are not satisfied in any tax year in respect of any income enumerated in the said
Schedules, such income shall be charged to tax under this Act on the total income
for that tax year.
(3) The persons enumerated in Schedule VII shall, subject to fulfilment of the
conditions specified therein, not be chargeable to tax under this Act on the total
income for a tax year.
(4) Wherever the conditions referred to in Schedule VII are not satisfied in respect
of the persons enumerated in the said Schedule in any tax year, the income of such
person shall be charged to tax under the provisions of this Act for that tax year.
(5) The Central Government may make rules or issue notifications for the purposes
of this section as specified in Schedules II, III, IV, V, VI and VII.
B.—Incomes not to be included in total income
of political parties and electoral trusts
Incomes not included in total income of political parties and electoral trusts.', false, null, 'Section 11 lists the incomes that stay out of your total income, pointing to the Schedules rather than spelling out the items.
What it does: any income enumerated in Schedules II, III, IV, V and VI shall not be included in computing the total income of any person for a tax year, subject to the conditions specified therein.
Who it binds: every assessee claiming an exclusion, and the Assessing Officer testing it.
When it bites: when you claim an income of the kind the Schedules enumerate.
What happens: if the conditions in the Schedule are satisfied in that tax year, the income is left out of total income; if they are not, it is charged to tax on the total income for that year.
The second limb: persons enumerated in Schedule VII shall, subject to the conditions therein, not be chargeable to tax on the total income for a tax year; if those conditions fail, their income is charged under the Act for that tax year.
The power: the Central Government may make rules or issue notifications as specified in the Schedules.
There is no exception beyond the conditions in the Schedules; those conditions are the only gateway.', 'Example 1 - An assessee claims an income of the kind enumerated in Schedule III and has satisfied the conditions specified in that Schedule for the tax year. While computing total income under the Act, that income is not included, and tax is charged on the balance of the total income.
Example 2 - The same assessee does not satisfy the conditions specified in the Schedule in a later tax year. The exclusion is lost: that income is charged to tax under the Act on the total income for that tax year.
Example 3 - A person enumerated in Schedule VII satisfies the conditions in that Schedule. He is not chargeable to tax under the Act on his total income for that tax year; if the conditions are not satisfied in any tax year, his income is charged to tax under the Act for that tax year.', 'A standard question asks you to state the incomes not included in total income and the consequence of a failed condition. The trap is sub-section (2): a condition failure does not merely reduce the exclusion, that income is charged to tax on the total income for the year. Note also that Schedule VII deals with persons, not streams of income.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (499, 53, 'Sec 12', 'Incomes not included in total income of political parties and electoral trusts.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Applies to the total income of a political party or an electoral trust for a tax year.
2. Any income enumerated in Schedule VIII shall not be included, subject to fulfilment of the conditions specified in that Schedule.
3. Where the conditions referred to in Schedule VIII are not satisfied in any tax year, such income is charged to tax under the Act on the total income for that tax year.
4. The Central Government may make rules or issue notifications for the purposes of this section as specified in Schedule VIII.
5. The section confers no independent exclusion; the Schedule and the conditions specified in it are the only source of the benefit.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 12: Political parties & electoral trusts exclude Schedule VIII income only if conditions are met; else taxed.', 12, '12.	(1) In computing the total income of any political party or an electoral trust
for a tax year under this Act, any income enumerated in Schedule VIII shall not
be included, subject to fulfilment of conditions specified therein.
(2) Wherever the conditions referred to in Schedule VIII are not satisfied in any tax
year in respect of any income enumerated in the said Schedule, such income shall
be charged to tax under this Act for that tax year.
(3) The Central Government may make rules or issue notifications for the purposes
of this section as specified in Schedule VIII.
CHAPTER IV
COMPUTATION OF TOTAL INCOME
A.—Heads of income
Heads of income.', false, null, 'Section 12 does for political parties and electoral trusts what Section 11 does for ordinary persons, but it points to a single Schedule.
What it does: in computing the total income of any political party or an electoral trust for a tax year, any income enumerated in Schedule VIII shall not be included, subject to fulfilment of the conditions specified therein.
Who it binds: a political party or an electoral trust claiming the exclusion, and the Assessing Officer testing it.
When it bites: when such an entity has income of the kind Schedule VIII enumerates.
What happens: if the conditions in Schedule VIII are satisfied in that tax year, the income is left out of total income; if they are not satisfied, that income is charged to tax under the Act on the total income for that tax year.
The power: the Central Government may make rules or issue notifications for the purposes of this section as specified in Schedule VIII.
There is no exception beyond the conditions specified in Schedule VIII itself, and the section confers no independent exclusion.', 'Example 1 - A political party has receipts of Rs. 5,00,000 of the kind enumerated in Schedule VIII and satisfies the conditions specified in Schedule VIII for the tax year. In computing total income, that income is not included, and the party is charged to tax only on the balance of its total income.
Example 2 - The same political party fails to satisfy the conditions in Schedule VIII for the next tax year. The income of Rs. 5,00,000 is charged to tax under the Act on the total income for that tax year.', 'Questions on political parties and electoral trusts ask which incomes are excluded and what happens when a condition fails. The trap is sub-section (2): failure of the Schedule VIII conditions does not leave the income outside the charge, it is charged to tax on the total income for that tax year.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (500, 53, 'Sec 13', 'Heads of income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Subject to anything otherwise provided in the Act, all incomes are classified for the purposes of charge of income-tax and computation of total income.
2. The five heads are Salaries, income from house property, profits and gains of business or profession, capital gains, and income from other sources.
3. The classification governs both the charge of income-tax and the computation of total income.
4. The opening words save as otherwise provided in this Act mean that a specific provision elsewhere in the Act overrides the default classification.
5. Classification under a head does not by itself bring an income into total income; incomes not included in total income are dealt with separately under the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 13 five heads: Salaries, House Property, Business/Profession, Capital Gains, Other Sources — default unless Act says else.', 14, '13.	Save as otherwise provided in this Act, all incomes shall, for the purposes
of charge of income-tax and computation of total income, be classified under
the following heads of income:—
(a)	Salaries;
(b)	Income from house property;
(c)	Profits and gains of business or profession;
(d)	Capital gains; and
(e)	Income from other sources.
Income not forming part of total income and expenditure in relation to such
income.', false, null, 'Section 13 is the sorting rule for the whole Act: it tells you which bucket every income goes into.
What it does: save as otherwise provided in the Act, all incomes shall, for the purposes of charge of income-tax and computation of total income, be classified under five heads.
The five heads: Salaries; income from house property; profits and gains of business or profession; capital gains; and income from other sources.
Who it binds: every assessee classifying income, and every Assessing Officer.
When it bites: whenever income has to be placed under a head for the charge or for the computation.
What happens: once classified, the rules of the Act that govern that head apply, and the heads are then brought together in the computation of total income.
The exception: the opening words save as otherwise provided in this Act. Where another provision directs that an income is to be dealt with in a particular way, that direction prevails over this classification.
One caution: classifying an income under a head does not by itself bring it into total income, since incomes not forming part of total income are dealt with separately under the Act.', 'Example 1 - An assessee has three streams in the year: salary of Rs. 7,20,000, house property rental income of Rs. 3,00,000 and consideration of Rs. 15,00,000 on the transfer of a building. Each is classified under its own head, namely Salaries, income from house property and capital gains, and the rules of the Act for each head then apply.
Example 2 - Where a specific provision of the Act directs that a particular income is to be dealt with in a stated manner, that provision prevails, because Section 13 applies only save as otherwise provided in the Act. So the five heads are a default and not an absolute rule.', 'Section 13 is usually the framework question: list the five heads and note the saving clause. The trap is forgetting the words save as otherwise provided in this Act. The classification governs both the charge and the computation of total income, and putting an income under a head does not itself bring it into total income.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (501, 53, 'Sec 14', 'Income not forming part of total income and expenditure in relation to such income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Irrespective of anything to the contrary contained in the Act, no deduction is allowed for expenditure incurred by the assessee in relation to income which does not form part of the total income.
2. The rule applies for the purposes of computing total income under the Chapter.
3. Where the Assessing Officer, having regard to the accounts of the assessee, is not satisfied with the claim of expenditure incurred, or with the claim that no expenditure has been incurred, he determines the amount of expenditure in accordance with any method as may be prescribed.
4. The section applies where expenditure is incurred during a tax year in relation to income which does not form part of the total income, but such income has not accrued or arisen, or has not been received, during that tax year.
5. There is no exception to the rule; the opening words in sub-sections (1) and (3) place it beyond any contrary provision of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 14 bars deduction for expense tied to non-total income, even if not yet accrued/received; AO computes by prescribed method.', 16, '14.(1) Irrespective of anything to the contrary contained in this Act, for the
purposes of computing the total income under this Chapter, no deduction shall
be allowed in respect of expenditure incurred by the assessee in relation to income
which does not form part of the total income.
(2) Where the Assessing Officer, having regard to the accounts of the assessee, is
not satisfied with—
(a)	the correctness of the claim of expenditure incurred by the assessee; or
(b)	the claim made by the assessee that no expenditure has been incurred,
in relation to income which does not form part of the total income under this Act,
he shall determine such amount of expenditure in accordance with any method,
as may be prescribed.
(3) Irrespective of anything to the contrary contained in this Act, the provisions of
this section shall apply in a case where any expenditure has been incurred during
any tax year in relation to income which does not form part of the total income
under this Act, but such income has not accrued or arisen or has not been received
during that tax year.
B.—Salaries
Salaries.', false, null, 'Section 14 stops a loss being built out of income that never entered your total income.
What it does: irrespective of anything to the contrary in the Act, no deduction is allowed for expenditure incurred in relation to income which does not form part of the total income.
Who it binds: the assessee claiming such expenditure, and the Assessing Officer who allows or rejects it.
When it bites: when expenditure is claimed in relation to income excluded from total income under the Act.
What happens: the deduction is refused. Where the Assessing Officer, having regard to the accounts, is not satisfied with the claim of expenditure, or with the claim that no expenditure has been incurred, he determines the amount of expenditure in the prescribed manner.
The timing limb: the section applies even where expenditure has been incurred during a tax year in relation to income which does not form part of the total income, but such income has not accrued or arisen, or has not been received, during that tax year.
There is no exception. The rule applies irrespective of anything to the contrary contained in the Act, and it applies to the timing mismatch as well.', 'Example 1 - An assessee claims expenditure of Rs. 4,80,000 in relation to an income that does not form part of total income under the Act. No deduction of Rs. 4,80,000 is allowed while computing total income, because the income related to it is outside the computation.
Example 2 - The same assessee claims that no expenditure at all was incurred in relation to that income, and the Assessing Officer, having regard to the accounts, is not satisfied. The Assessing Officer determines the amount of expenditure himself in accordance with any method as may be prescribed.
Example 3 - The assessee incurred expenditure of Rs. 1,20,000 during the tax year in relation to such income, but that income did not accrue or arise, and was not received, during the year. Section 14 still applies, so the deduction is not allowed.', 'Expect a question where expenditure is claimed against income excluded from total income, and the Assessing Officer''s power when he is not satisfied with the claim. The trap is sub-section (3): the rule bites even when the income has not accrued, arisen or been received in that year, and you must state the power under sub-section (2).', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (502, 54, 'Sec 15', 'Salaries (Basis of Charge).', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Chargeable under the head Salaries: any salary due from an employer to an assessee in the tax year, whether paid or not.
2. Also chargeable: any salary paid or allowed in the tax year by or on behalf of an employer, though it was not due or was paid before it became due.
3. Also chargeable: any arrears of salary paid or allowed in the tax year, if not charged to income-tax for any earlier tax year.
4. Employer includes a former employer.
5. If salary paid in advance is included in the total income of any person for a tax year, it is not included again when the salary becomes due.
6. Salary, bonus, commission or remuneration, by whatever name called, due to or received by a partner of a firm from the firm is not regarded as salary for the purposes of this section.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 15 Salaries: due (paid or not), advance (not taxed again when due), arrears (if untaxed); partner pay from firm excluded.', 12, '15.(1) The following income shall be chargeable to income-tax under the
head “Salaries”:—
(a)	any salary due from an employer to an assessee in the tax year, whether
paid or not;
(b)	any salary paid or allowed to him in the tax year by or on behalf of an
employer though not due or before it became due to him;
(c)	any arrears of salary paid or allowed to him in the tax year by or on behalf
of an employer, if not charged to income-tax for any earlier tax year.
(2) For the purposes of sub-section (1), employer includes former employer.
(3) If any salary paid in advance is included in the total income of any person for
any tax year, it shall not be included again in the total income of such person when
the salary becomes due.
(4) Any salary, bonus, commission or remuneration, by whatever name called, due
to, or received by, a partner of a firm from the firm shall not be regarded as salary
for the purposes of this section.
Income from salary.', false, null, 'Section 15 tells you what is chargeable under the head Salaries, and it does so mainly on the basis of receipt.
What it does: any salary due from an employer to an assessee in the tax year is chargeable, whether paid or not; any salary paid or allowed in the tax year by or on behalf of an employer is chargeable even though it was not due, or was paid before it became due; and arrears of salary paid or allowed in the tax year are chargeable if they were not charged to income-tax for any earlier tax year.
Who it binds: an assessee drawing salary, and the employer who pays or allows it.
The definition point: employer includes a former employer.
Advance salary: if salary paid in advance has been included in your total income for a tax year, it is not included again when that salary becomes due.
The exception: salary, bonus, commission or remuneration, by whatever name called, due to or received by a partner of a firm from the firm is not regarded as salary for this section.', 'Example 1 - Salary of Rs. 6,00,000 due from the employer for the tax year is not paid before the end of the year. It is chargeable under Salaries for that year, because sub-section (1)(a) covers salary due whether paid or not.
Example 2 - The employer pays arrears of salary of Rs. 2,40,000 in the tax year, and this amount was not charged to income-tax for any earlier tax year. The full Rs. 2,40,000 is chargeable under Salaries for this year.
Example 3 - The employer pays Rs. 3,00,000 in advance in the tax year. Include the Rs. 3,00,000 once, when it is paid in advance. When that salary becomes due in the next year, sub-section (3) stops it being included again.', 'Questions test the timing rules: due but unpaid, paid before due, arrears paid now but not taxed earlier, and salary paid in advance. The trap is taxing advance salary twice; include it once when paid in advance and not again when it becomes due. Remember too that a partner''s remuneration from the firm is not salary.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (503, 54, 'Sec 16', 'Income from salary.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Salary includes wages, any annuity or pension, any gratuity, any fees or commission, perquisites, profits in lieu of or in addition to any salary or wages, any advance of salary, and any payment received by an employee in respect of any period of leave not availed of by him.
2. It includes the annual accretion to the balance at the credit of an employee participating in a recognised provident fund, to the extent to which it is chargeable to tax as per paragraph 6 of Part A of Schedule XI.
3. It includes the aggregate of all sums comprised in the transferred balance referred to in paragraph 11(2) of Part A of Schedule XI, to the extent to which it is chargeable to tax under sub-paragraphs (4) and (5) thereof.
4. It includes the contribution made by the Central Government or any other employer in any tax year to the account of an employee under a pension scheme referred to in section 124.
5. It includes the contribution made by the Central Government in any tax year to the Agniveer Corpus Fund account of an individual enrolled in the Agnipath Scheme referred to in section 125.
6. The definition governs the purposes of this Part only; it fixes the scope of the head and does not itself charge any amount.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 14, '16.	For the purposes of this Part, “salary” includes—
(a)	wages;
(b)	any annuity or pension;
(c)	any gratuity;
(d)	any fees or commission;
(e)	perquisites;
(f)	profits in lieu of, or in addition to, any salary or wages;
(g)	any advance of salary;
(h)	any payment received by an employee in respect of any period of leave
not availed of by him;
(i)	the annual accretion to the balance at the credit of an employee par­
ticipating in a recognised provident fund, to the extent to which it is
chargeable to tax as per paragraph 6 of Part A of Schedule XI;
(j)	the aggregate of all sums that are comprised in the transferred balance
as referred to in paragraph 11(2) of Part A of Schedule XI of an employee
participating in a recognised provident fund, to the extent to which it is
chargeable to tax under sub-paragraphs (4) and (5) thereof;
(k)	the contribution made by the Central Government or any other employer
in any tax year, to the account of an employee under a pension scheme
referred to in section 124; and
(l)	the contribution made by the Central Government in any tax year, to the
Agniveer Corpus Fund account of an individual enrolled in the Agnipath
Scheme referred to in section 125.
Perquisite.', false, null, 'Section 16 does not create a charge; it defines what salary covers for this Part.
What it does: salary includes wages, any annuity or pension, any gratuity, any fees or commission, perquisites, profits in lieu of or in addition to any salary or wages, any advance of salary, and any payment for a period of leave not availed of by an employee.
Who it binds: any assessee claiming or receiving these amounts.
The fund items: the annual accretion to a recognised provident fund balance, to the extent chargeable as per paragraph 6 of Part A of Schedule XI; and the sums in the transferred balance referred to in paragraph 11(2) of that Schedule, to the extent chargeable under sub-paragraphs (4) and (5) thereof.
The employer contributions: the contribution made by the Central Government or any other employer in a tax year to the account of an employee under a pension scheme referred to in section 124; and the Central Government''s contribution in a tax year to the Agniveer Corpus Fund account of an individual enrolled in the Agnipath Scheme referred to in section 125.
There is no exception; the list is inclusive, and each item remains subject to the Act.', 'Example 1 - An employee receives Rs. 40,000 in respect of a period of leave that he did not avail of. That payment forms part of his salary for the purposes of this Part, and is chargeable under the head Salaries along with his other salary.
Example 2 - An employee participating in a recognised provident fund has an annual accretion of Rs. 18,000 on the balance at his credit. To the extent this accretion is chargeable to tax as per paragraph 6 of Part A of Schedule XI, that extent forms part of his salary for the purposes of this Part.
Example 3 - The Central Government contributes Rs. 1,20,000 in the tax year to the account of an employee under a pension scheme referred to in section 124. That contribution forms part of salary for the purposes of this Part.', 'Section 16 is a listing question: state what salary includes. The trap is skipping the qualified items. The provident fund accretion and the transferred balance are includable only to the extent they are chargeable under Schedule XI, while the section 124 and section 125 items are employer contributions made in a tax year.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (504, 5, 'Sec 23', 'Arrears of rent and unrealised rent received subsequently.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Arrears of rent received from a tenant, and unrealised rent realised subsequently from a tenant, are deemed to be income from house property for the tax year in which such rent is received or realised.
2. The amount so deemed is included in the total income of the assessee under the head Income from house property.
3. The inclusion applies whether or not the assessee is the owner of the property in that tax year.
4. A sum equal to 30% of the arrears of rent or of the unrealised rent referred to in sub-section (1) is allowed as deduction.
5. The charge follows receipt or realisation, and not the period to which the rent relates.
6. The section provides no other deduction and no exception to the deeming rule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 23: Arrears or realised rent taxed in receipt year under House Property, even if not owner; flat 30% deduction allowed.', 26, '23.	(1) The amount of arrears of rent received by an assessee from a tenant,
or the unrealised rent realised subsequently from a tenant, shall be deemed to
be the income from house property in respect of the tax year in which such rent is
received or realised.
(2) The amount deemed to be income from house property under sub-section (1) shall
be included in the total income of the assessee under the head “Income from house
property”, whether the assessee is the owner of the property or not in that tax year.
(3) A sum equal to 30% of the arrears of rent or the unrealised rent referred to in
sub-section (1) shall be allowed as deduction.', false, null, 'Section 23 deals with rent that arrives late, and it puts the receipt in the year of receipt.
What it does: arrears of rent received by an assessee from a tenant, and unrealised rent realised subsequently from a tenant, are deemed to be income from house property in respect of the tax year in which such rent is received or realised.
Who it binds: an assessee who lets out property and receives arrears of rent or realises unrealised rent.
When it bites: on receipt or realisation, not on the year to which the rent relates.
What happens: the amount deemed as income from house property is included in your total income under the head Income from house property, whether or not you are the owner of the property in that tax year.
The relief: a sum equal to 30% of the arrears of rent or of the unrealised rent is allowed as deduction.
There is no exception. Ownership in the year of receipt is not required, and the only deduction the section itself gives is the 30% allowance.', 'Example 1 - Arrears of rent of Rs. 3,00,000 are received from a tenant during the tax year. The whole Rs. 3,00,000 is deemed income from house property for that year. The deduction is 30% of Rs. 3,00,000, that is Rs. 90,000, so Rs. 2,10,000 is chargeable under this head from these arrears.
Example 2 - Unrealised rent of Rs. 1,20,000 is realised subsequently in the tax year. It is deemed income from house property for that year, the deduction is 30% of Rs. 1,20,000, that is Rs. 36,000, and Rs. 84,000 is chargeable.
Example 3 - The assessee receives arrears of rent of Rs. 3,00,000 but is not the owner of the property in that tax year. The amount is still included in his total income under Income from house property, with the same deduction of Rs. 90,000.', 'A question gives arrears of rent or unrealised rent and asks for the year of charge and the allowable deduction. The trap is the year: the amount is taxed in the year of receipt or realisation, not in the year the rent became due, and the deduction is 30% of that amount with nothing further under this section.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (505, 5, 'Sec 24', 'Property owned by co-owners.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Applies to property co-owned with definite and ascertainable share.
2. The co-owners shall not be assessed as an association of persons.
3. Their income is computed separately under this Part as per their respective share.
4. The income so computed is included in the total income of the co-owners.
5. The relief available under section 21(6) shall be provided as if each co-owner is individually entitled to the said relief.
6. The section does not apply where the shares are not definite and ascertainable.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 28, '24. (1) For property co-owned with definite and ascertainable share, the
co-owners shall not be assessed as an association of persons and their
income computed separately under this Part as per their respective share shall be
included in their total income.
(2) The relief available under section 21(6) shall be provided as if each co-owner is
individually entitled to the said relief.
Interpretation.', false, null, 'Section 24 tells you how a co-owned property is assessed.
What it does: for property co-owned with definite and ascertainable share, the co-owners shall not be assessed as an association of persons, and their income computed separately under this Part as per their respective share shall be included in their total income.
Who it binds: the co-owners, and the Assessing Officer computing the income from the property.
When it bites: whenever a property is held by more than one person and each of them holds a definite and ascertainable share.
What happens: no association of persons is formed. Each co-owner computes his own share of the income from house property under this Part and includes that amount in his own total income.
The relief: the relief available under section 21(6) shall be provided as if each co-owner is individually entitled to the said relief.
The exception: the carve-out is the absence of a definite and ascertainable share. Where the shares cannot be ascertained, this section does not apply, and it carries no other carve-out.', 'Example 1 - Two co-owners hold a let property, each with a definite and ascertainable share of one half, and the rent received for the year is Rs. 4,00,000. There is no association of persons. Each co-owner computes Rs. 2,00,000 separately under this Part and includes that amount in his own total income.
Example 2 - The same two co-owners hold the property, and the relief available under section 21(6) applies to it. That relief is provided as if each co-owner is individually entitled to it, and the two of them are still assessed separately on their respective shares.', 'The question asks how two or more co-owners compute income from a shared property. The trap is forming an association of persons: with definite and ascertainable shares, Section 24 requires separate computation for each co-owner, and the section 21(6) relief is to be allowed as if each one were individually entitled to it.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (506, 5, 'Sec 25', 'Interpretation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. For the purposes of sections 20 to 24, owner in relation to a property or any part thereof includes the categories in clauses (a) to (e), and not merely the person holding title.
2. Clause (a): an individual who transfers without adequate consideration any property to the spouse, except under an agreement to live apart, or to a minor child, other than a married daughter.
3. Clause (b): the holder of an impartible estate, deemed to be an individual owner in respect of all the properties comprised in the estate.
4. Clause (c): a member of a co-operative society, company or other association of persons to whom a building or part thereof is allotted or leased under a house building scheme of the society, company or association.
5. Clause (d): a person allowed to take or retain possession of any building in part performance of a contract of the nature referred to in section 53A of the Transfer of Property Act, 1882 (4 of 1882).
6. Clause (e): a person acquiring rights in or with respect to a building, excluding rights by way of a lease from month to month or for a period not exceeding one year, by transfer by way of sale or exchange or original or extendible lease for a term of not less than twelve years, or by any other transaction having the effect of enabling the enjoyment of the property.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 25 deemed owner (Secs 20-24): gift to spouse/minor, impartible estate, housing society allottee, s.53A, >=12-yr lease.', 30, '25.	For the purposes of sections 20 to 24, the “owner” in relation to a property
or any part thereof shall include—
(a)	an individual who transfers without adequate consideration, any property
to the spouse (except under an agreement to live apart), or to a minor
child (other than a married daughter);
(b)	the holder of an impartible estate, and he shall be deemed to be an
individual owner in respect of all the properties comprised in the estate;
(c)	a member of a co-operative society, company or other association of
persons to whom a building or part thereof is allotted or leased under a
house building scheme of the society, company or association;
(d)	a person who is allowed to take or retain possession of any building or
part thereof in part performance of a contract of the nature referred to
in section 53A of the Transfer of Property Act, 1882 (4 of 1882);
(e)	a person who acquires any rights (excluding any rights by way of a lease
from month to month or for a period not exceeding one year) in or with
respect to any building or its part—
(i)	by virtue of transfer of such property by way of sale or exchange or
original or extendible lease for a term of not less than twelve years;
or
(ii)	accruing or arising from any transaction (whether by way of
becoming a member of, or acquiring shares in, a co-operative
society, company or other association of persons or by way of any
agreement or any arrangement of whatever nature), not being a
transaction by way of sale, exchange or lease which has the effect
of enabling the enjoyment of such property.
D.—Profits and gains of business or profession
Income under head “Profits and gains of business or profession”.', false, null, 'Section 25 defines the owner for sections 20 to 24.
What it does: owner covers five categories beyond the ordinary owner.
Clause (a): a person who transfers without adequate consideration any property to the spouse, except under an agreement to live apart, or to a minor child other than a married daughter.
Clause (b): the holder of an impartible estate, deemed an individual owner of all properties in the estate.
Clause (c): a member of a co-operative society, company or other association of persons to whom a building or part is allotted or leased under a house building scheme.
Clause (d): a person allowed to take or retain possession of a building in part performance of a contract referred to in section 53A of the Transfer of Property Act.
Clause (e): a person acquiring rights in a building by sale or exchange or original or extendible lease for a term of not less than twelve years, or by any other transaction enabling enjoyment of the property.
Who it binds: whoever is taxed on the property income.
The exceptions: a month-to-month lease, or one not exceeding one year, is excluded; a transfer to a married daughter does not attract clause (a).', 'Example 1 - A husband transfers a house to his wife without adequate consideration, and there is no agreement to live apart. The husband is treated as the owner for the purposes of sections 20 to 24, and is taxed on the income from the house.
Example 2 - A wife transfers a house to her married daughter without adequate consideration. This does not attract the deeming, because clause (a) covers a minor child other than a married daughter, so the transferor is not treated as the owner on this ground.
Example 3 - A person takes a building on a lease from month to month. The rights limb excludes a lease from month to month or for a period not exceeding one year, so he is not an owner under clause (e) for the purposes of sections 20 to 24.', 'Questions ask whether a particular person is the owner for sections 20 to 24 and therefore taxable on the property income. The traps are the carve-outs: a month-to-month lease, or a lease not exceeding one year, is excluded, a married daughter is excluded from the no-consideration transfer limb, and a spouse under an agreement to live apart is also excluded.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (507, 5, 'Sec 26', 'Income under head “Profits and gains of business or profession”.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Income referred to in sub-section (2) is chargeable to income-tax under the head Profits and gains of business or profession.
2. The list in sub-section (2) includes profits and gains of any business or profession carried on by the assessee at any time during the tax year.
3. It includes compensation or other payment received by a person managing the affairs of an Indian company or of a company in India, holding an agency in India, or holding a contract relating to business, in connection with termination of management, office, agency or contract, or with modification of the terms and conditions relating to it.
4. It includes the value of any benefit or perquisite arising from business or the exercise of a profession, whether convertible into money or not and whether in cash, in kind or partly both.
5. It includes interest, salary, bonus, commission or remuneration received by a partner from the firm to the extent allowed under section 35(e), and sums received or receivable under agreements not to carry on any activity in relation to a business or profession, or not to share any know-how, patent, copyright, trade-mark, licence, franchise or business or commercial right, subject to the stated carve-outs.
6. It includes any sum received under a Keyman insurance policy including the bonus allocated on it, and the fair market value of inventory on the date it is converted into, or treated as, a capital asset.
7. It includes money received on demolition, destruction, discarding or transfer of a capital asset other than land, goodwill or financial instrument, where the whole expenditure on it was allowed as a deduction under section 46 of this Act.
8. Speculative business is deemed distinct and separate from any other business, and income from letting out a residential house or part of it by the owner is excluded from this head.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 26 PGBP: profits, termination pay, perks, partner pay (s.35(e)), non-compete, Keyman, FMV of converted stock; house rent out.', 32, '26.	(1) The incomes referred to in sub-section (2) shall be chargeable to
income-tax under the head “Profits and gains of business or profession”.
(2) The income under sub-section (1) shall include—
(a)	the profits and gains of any business or profession carried on by the
assessee at any time during the tax year;
(b)	any compensation or other payment, due to, or received, by any
person by whatever name called,—
(i)	wholly or substantially managing the affairs—
(A)	of an Indian company; or
(B)	in India, of any other company; or
(ii)	holding any agency in India for any part of business activities of
any other person; or
(iii)	for any contract relating to business,
in connection with termination of management, office, agency or
contract, as the case may be, or modification of terms and conditions
relating thereto;
(c)	any compensation or payment, due to, or received by, any person for
vesting of the management of any property or business, in the Govern­
ment including any corporation owned or controlled by the Government
under any law in force;
(d)	income derived by a trade, professional or similar association from
specific services performed for its members;
(e)	profits on sale of import licence, cash assistance against export, duty
drawback or duty remission or any other export incentive, received or
receivable;
(f)	the value of any benefit or perquisite arising from business or the
exercise of a profession, whether—
(i)	convertible into money or not; or
(ii)	in cash or in kind or partly in cash and partly in kind;
(g)	any interest, salary, bonus, commission or remuneration, by whatever
name called, which is due to, or received by, a partner of a firm from
such firm to the extent allowed under section 35(e) as a deduction in
computing the income of the firm;
(h)	any sum, received or receivable, in cash or in kind—
(i)	under an agreement for not carrying out any activity in relation to
any business or profession, not being—
(A)	any sum received on account of transfer of the right to manu-
facture, produce or process any article or thing or right to
carry on any business or profession which is chargeable under
the head “Capital gains”;
(B)	any sum received as compensation from the multilateral fund
of the Montreal Protocol on Substances that Deplete the Ozone
layer under the United Nations Environment Programme, as
per the terms of agreement entered into with the Government
of India; or
(ii)	under an agreement for not sharing any know-how, patent, copyright,
trade-mark, licence, franchise or any other business or commercial
right of similar nature, or information or technique likely to assist
in the manufacture or processing of goods or provision for services;
(i)	any sum received under a Keyman insurance policy including the sum
allocated by way of bonus on such policy;
(j)	the fair market value of inventory as on the date on which it is converted
into, or treated as, a capital asset determined in the manner, as may be
prescribed; and
(k)	any sum which is received or receivable in cash or kind, when—
(i)	a capital asset other than land or goodwill or financial instrument,
is demolished, destroyed, discarded or transferred; and
(ii)	the whole of the expenditure on it has been allowed as a deduction
under section 35AD of the Income-tax Act, 1961 (43 of 1961) or
section 46 of this Act.
(3) Where speculative transactions carried on by an assessee are of such nature
to constitute a business, the business (herein referred to as speculation business)
shall be deemed to be distinct and separate from any other business.
(4) Any income from letting out of a residential house or a part of it by the owner
shall not be included in income under sub-section (1) and shall be chargeable only
under the head “Income from house property”.
Manner of computing profits and gains of business or profession.', false, null, 'Section 26 is the doorway to the business head: it lists what income is chargeable under Profits and gains of business or profession.
It binds every assessee carrying on a business or profession in the tax year, and also catches compensation received by a person managing a company or holding a business contract.
The list includes profits and gains of the business, income of a trade or professional association from services performed for its members, the value of any benefit or perquisite arising from the business, sums received under agreements to refrain from activity or from sharing know-how, sums under a Keyman insurance policy, the fair market value of inventory once it becomes a capital asset, and money received on demolition, destruction or transfer of a capital asset whose whole expenditure was allowed as a deduction.
Speculative transactions that are a business in themselves are deemed distinct from any other business.
Income from letting out a residential house by the owner is excluded here and goes only under Income from house property.
One carve-out: a sum for transferring the right to manufacture or process goods, where that right is chargeable under Capital gains, is kept out of this head.', 'Example 1 - A company pays its managing director Rs. 3,00,000 as compensation on termination of his management of the affairs of the company. The payment is received in connection with termination of management, so it is included in income under this head whatever name the company gives it.
Example 2 - The owner of a residential house lets it out on rent. That rent is not included under this head; it is chargeable only under Income from house property, and sub-section (4) is what keeps it out of business income.
Example 3 - A business converts its closing stock into a fixed asset. The fair market value of the inventory on the date of conversion is included under this head, and from that date the asset is dealt with under the capital asset rules.', 'ICAI usually tests Section 26 through classification: a payment of compensation on termination of management, a receipt under a Keyman policy, or the fair market value of stock converted into a capital asset. The trap is treating house property income as business income when sub-section (4) sends it to the house property head.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (508, 5, 'Sec 27', 'Manner of computing profits and gains of business or profession.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The income referred to in section 26 shall be computed as per the provisions of sections 28 to 60.
2. Section 58 is expressly excluded from that computation chain.
3. The chain applies to income chargeable under the head Profits and gains of business or profession.
4. Section 28 provides for rent, rates, taxes, repairs and insurance, which are the first items in that chain.
5. Section 27 carries no addition or deduction of its own; it only points to sections 28 to 60.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 27 routes Sec 26 PGBP income through Secs 28-60, expressly skipping Sec 58.', 34, '27.	The income referred to in section 26 shall be computed as per the provisions
of sections 28 to 60, except section 58.
Rent, rates, taxes, repairs and insurance.', false, null, 'Section 27 is a pointer section: the income chargeable under Section 26 is computed as per the provisions of sections 28 to 60, except section 58.
Who it binds: every assessee claiming income under the business head.
When it bites: at the stage of computing that income, after the items included by Section 26 have been settled.
What happens: the whole computation chain runs through sections 28 to 60 in order, so business income is not computed on any basis of its own. The additions, the deductions and the order in which they are applied are fixed by those sections.
The carve-out: section 58 is expressly excluded, and section 58 deals with presumptive taxation for business and for professionals, where income is deemed rather than computed through the sections 28 to 60 chain.
Read it with Section 26: Section 26 tells you what enters the head and Section 27 tells you how that income is worked out.', 'Example 1 - A trading company with sales of Rs. 60,00,000 and sundry expenses of Rs. 22,00,000 must route every addition and deduction through sections 28 to 60, because Section 27 makes that chain mandatory for income chargeable under Section 26.
Example 2 - A professional whose income is covered by presumptive taxation under section 58 does not walk through sections 28 to 60. The words except section 58 in Section 27 keep that section outside the chain.', 'Short question, short answer: name the range of sections used to compute business income and the one section left out. Students lose marks by writing that business income is computed under the Act generally, or by forgetting that section 58 on presumptive taxation sits outside sections 28 to 60.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (509, 6, 'Sec 29', 'Deductions related to employee welfare.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Applies to an assessee who is an employer, claiming deduction in computing income chargeable under section 26.
2. Contribution towards a recognised provident fund or an approved superannuation fund is allowed, subject to prescribed limits and to conditions specified by the Board where contributions are not made annually as fixed amounts or on a definite basis.
3. Contribution towards a pension scheme referred to in section 124 is allowed up to 14 per cent of the salary of the employee in the tax year, where the salary includes dearness allowance if the terms of employment so provide, and excludes all other allowances and perquisites.
4. Contribution towards an approved gratuity fund created by the assessee for the exclusive benefit of his employees under an irrevocable trust is allowed.
5. Any provision made for contributing to an approved gratuity fund or for payment of a gratuity that has become payable during the tax year is allowed, irrespective of sub-section (2).
6. The amount of contribution received from an employee to which section 2(49)(o) applies is allowed if it is credited by the assessee to the account.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 29 employer welfare: RPF/ASF, s.124 pension up to 14% salary (+DA), approved gratuity fund/provision, credited emp. share.', 52, '29.(1) The following sums, in the case of an assessee being an employer,
shall be allowed as deduction in computing income chargeable under
section 26:—
(a)	any sum paid by way of contribution towards a recognised provident
fund or an approved superannuation fund, subject to—
(i)	such limits, as may be prescribed, for recognising the provident
fund or approving the superannuation fund; and
(ii)	such conditions, as the Board may specify, for cases where the
contributions are not made annually either as fixed amounts, or
annual contributions fixed on some definite basis by reference to the
income chargeable under the head “Salaries” or the contributions
or to the number of members of the fund;
(b)	any sum paid by way of contribution towards a pension scheme
referred to in section 124, for an employee up to 14% of the salary of the
employee in the tax year, where such salary includes dearness allowance,
if the terms of employment so provide, but excludes all other allowances
and perquisites;
(c)	any sum paid by way of contribution towards an approved gratuity fund
created by the assessee for the exclusive benefit of his employees under
an irrevocable trust;
(d)	irrespective of anything contained in sub-section (2), any provision made
for the purpose of making contribution towards approved gratuity fund
or for the purpose of payment of any gratuity that has become payable
during the tax year;
7[(e)	the amount of contribution received from an employee to which the provi­
sions of section 2(49)(o) apply, if it is credited by the assessee to the account', false, null, 'Section 29 lists the deductions an employer gets for employee welfare spending, claimed in computing income chargeable under Section 26.
It binds an assessee who is an employer.
When it bites: when the employer has actually paid the amount and the fund or scheme conditions are satisfied.
What happens: the qualifying sum is allowed as a deduction from business income.
The limbs: contribution to a recognised provident fund or approved superannuation fund, subject to prescribed limits and Board conditions; contribution to a pension scheme referred to in Section 124 up to 14 per cent of the salary of the employee, where that salary includes dearness allowance if the terms of employment so provide, and excludes all other allowances and perquisites; contribution to an approved gratuity fund under an irrevocable trust for the exclusive benefit of employees; any provision for an approved gratuity fund or for a gratuity payable during the year, irrespective of sub-section (2); and employee contributions to which Section 2(49)(o) applies, credited to the account.
There is no blanket percentage for the provident fund and gratuity fund limbs; their ceiling comes from the prescribed limits and Board conditions.', 'Example 1 - An employee''s salary for the year is Rs. 5,00,000, which includes dearness allowance of Rs. 50,000, and the terms of employment provide for dearness allowance to be included. The employer contributes Rs. 80,000 to a pension scheme referred to in Section 124. The ceiling is 14 per cent of Rs. 5,00,000, that is Rs. 70,000, so Rs. 70,000 is allowed and Rs. 10,000 is disallowed. Other allowances of Rs. 20,000 and perquisites of Rs. 10,000 shown separately are excluded from the base.
Example 2 - A company creates an approved gratuity fund under an irrevocable trust for the exclusive benefit of its employees and contributes Rs. 12,00,000 to it. The contribution is allowed as a deduction under Section 29.
Example 3 - A company sets aside Rs. 3,00,000 in the books as a provision for a gratuity that has become payable during the tax year. Clause (d) allows that provision irrespective of anything contained in sub-section (2).', 'The usual question gives a salary, a dearness allowance, other allowances and a contribution, and asks how much is deductible. The trap is computing 14 per cent on total salary including all allowances and perquisites, and forgetting that the contribution must actually be paid to the fund or scheme.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (510, 6, 'Sec 30', 'Deduction on certain premium.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Premium paid by any assessee for insurance against risk of damage or destruction of stocks or stores used for the purposes of the business or profession is deductible.
2. Premium paid by a federal milk co-operative society to effect or to keep in force insurance on the life of cattle owned by a member of a primary society engaged in supplying milk raised by its members to that federal society is deductible.
3. Premium paid by an employer, through any mode of payment other than cash, to effect or to keep in force insurance on the health of its employees under a scheme framed by the General Insurance Corporation of India approved by the Central Government, or by any other insurer approved by the Insurance Regulatory and Development Authority, is deductible.
4. The deduction is allowed in computing income chargeable under section 26.
5. No percentage or ceiling on the premium is stated in this section; the conditions are those in the three limbs.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 30 three premiums: stock/store damage, milk co-op cattle life, employee health (non-cash mode, GIC/IRDA approved).', 54, '30.	The following sums shall be allowed as deduction in computing income
chargeable under section 26, being premium paid:—
(a)	by any assessee in respect of insurance against risk of damage or destruc­
tion of stocks or stores used for the purposes of business or profession;
(b)	by a federal milk co-operative society to effect or to keep in force an
insurance on the life of the cattle owned by a member of a co-operative
society, being a primary society engaged in supplying milk raised by its
members to such federal milk co-operative society;
(c)	by the assessee as an employer, through any mode of payment other
than cash, to effect or to keep in force an insurance on the health of its
employees under a scheme framed in this behalf by—
(i)	the General Insurance Corporation of India formed under section
9 of the General Insurance Business (Nationalisation) Act, 1972
(57 of 1972) and approved by the Central Government; or
(ii)	any other insurer and approved by the Insurance Regulatory
and Development Authority established under section 3(1) of the
Insurance Regulatory and Development Authority Act, 1999
(41 of 1999).
Deduction for bad debt and provision for bad and doubtful debt.', false, null, 'Section 29 handles welfare funds; Section 30 handles insurance premiums.
It binds the assessee paying the premium in each limb.
When it bites: the premium must be paid for the cover described, and the health insurance limb needs payment other than in cash.
What happens: the premium is allowed as a deduction in computing income chargeable under Section 26.
The three limbs are: any assessee insuring against risk of damage or destruction of stocks or stores used for the business; a federal milk co-operative society insuring on the life of cattle owned by a member of a primary society engaged in supplying milk raised by its members to that federal society; and an employer, paying other than in cash, insuring the health of employees under a scheme framed by the General Insurance Corporation of India formed under section 9 of the General Insurance Business (Nationalisation) Act, 1972 and approved by the Central Government, or by any other insurer approved by the Insurance Regulatory and Development Authority established under section 3(1) of the Insurance Regulatory and Development Authority Act, 1999.
The carve-out: a health premium paid in cash falls outside the third limb, which allows only payment other than in cash.', 'Example 1 - A trader pays Rs. 45,000 as premium to insure its stock of medicines against fire and theft. The premium is allowed as a deduction in computing business income, because it covers risk of damage or destruction of stocks used for the business.
Example 2 - A company pays a health insurance premium for its employees by cheque under a group scheme framed by an insurer approved by the Insurance Regulatory and Development Authority. The premium is allowed, since the payment is made other than in cash and the insurer is one approved by the Authority.
Example 3 - The same company pays the same health premium in cash. That payment does not qualify, because the employer limb requires a mode of payment other than cash.', 'ICAI frames this as a list of qualifying premium payments: stock insurance by a business, cattle insurance by a federal milk co-operative society, and employer health insurance under a scheme framed by an approved insurer. The trap is paying the health premium in cash and still claiming the deduction.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (511, 6, 'Sec 31', 'Deduction for bad debt and provision for bad and doubtful debt.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The amount stated in column C of the Table is allowed as a deduction in computation of income chargeable under section 26.
2. The deduction is available to the assessees specified in column B of the Table.
3. The deduction is on account of a provision for bad and doubtful debts made by that assessee.
4. Column B is read first, because it decides whether the assessee can claim at all, and column C then supplies the amount.
5. The operative words of this section state no percentage; the Table carries the amount of deduction.
6. Recovery of an amount in respect of a bad debt for which a deduction was allowed is taxed under section 38.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 31 bad/doubtful debt provision: check Table col B (who qualifies) first, then col C (amount); recovery taxed under s.38.', 56, '31.(1) The amount mentioned in column C of the Table below, in respect of any
provision for bad and doubtful debts made by the assessee specified in
column B thereof, shall be allowed as a deduction in computation of income charge­
able under section 26.
TABLE
Sl.
No.
Specified assessee
Amount of deduction
A
B
C', false, null, 'Section 31 deals with the provision for bad and doubtful debts, and it works through a Table rather than a rate in the text.
What it does: the amount stated in column C of the Table, in respect of any provision for bad and doubtful debts made by the assessee specified in column B, is allowed as a deduction in computing income chargeable under Section 26.
Who it binds: only the assessees specified in column B of the Table.
When it bites: when the assessee has made a provision for bad and doubtful debts and falls within the column B description.
What happens: the amount in column C is deductible against business income for the year.
Two points to hold on to. First, the deduction is read from the Table and matched to the right kind of assessee; a percentage quoted from memory is not the answer. Second, it is a deduction for a provision, and where an amount is later recovered on a bad debt deduction allowed here, the excess over what was allowed is taxed under Section 38.
No rate is stated in the text, so the answer must be read from the Table.', 'Example 1 - A business closes its books on 31 March and makes a provision for bad and doubtful debts on its trade receivables. The deduction allowed is the amount shown in column C of the Table in this section, matched to the description of the assessee in column B, and it is claimed in computing income chargeable under section 26.
Example 2 - An assessee whose description does not appear in column B of the Table cannot claim this deduction merely by creating a provision for doubtful debts; the column B test comes before the column C amount.
Example 3 - Where an amount is later recovered on a debt for which a deduction was allowed under this section, the excess over the amount allowed is taxed under section 38, so the provision is not a permanent tax saving.', 'Expect a short answer: the amount in column C of the Table for the assessee described in column B is deductible against business income. The trap is quoting a flat percentage of receivables from memory, and forgetting that a later recovery is taxed under section 38.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (512, 6, 'Sec 32', 'Other deductions.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The listed amounts are allowed as deductions in computing income chargeable under section 26.
2. Bonus or commission paid to an employee for services rendered is deductible only where it would not have been payable to the employee as profits or dividend but for being paid as bonus or commission.
3. Interest on capital borrowed for business or profession is deductible, but it excludes interest on capital borrowed for acquisition of an asset, whether capitalised in the books or not, for the period from the date the capital was borrowed until the asset is first put to use; recurring subscriptions by shareholders or subscribers in qualifying Mutual Benefit Societies are deemed to be capital borrowed.
4. Contribution paid by a public financial institution to the credit guarantee fund trust for small industries, as specified by Central Government notification, and the pro rata amount of discount on a zero coupon bond having regard to the period of life of the bond, are deductible.
5. The amount carried to a special reserve created and maintained by a specified entity is deductible, subject to the cap of 20 per cent of the profits of the eligible business computed before any deduction under that clause, and no deduction is allowable on the excess of the aggregate carried over twice the amount of the paid-up share capital and of the general reserves of that entity.
6. Specified entity covers a public financial institution, a financial corporation which is a public sector company, a banking company, a co-operative bank other than a primary agricultural credit society or a primary co-operative agricultural and rural development bank, a housing finance company, and any other financial corporation including a public company; eligible business and infrastructure facility are defined in the clause.
7. Capital expenditure on promoting family planning amongst employees is deductible, with one fifth deducted in the year of incurrence and the balance in equal instalments for the four immediately succeeding tax years, and sections 33(11) and 112(3) applying as they do to depreciation.
8. The other limbs cover expenditure of a notified corporation or body corporate for the objects of its Act, sugarcane purchases by a sugar manufacturing co-operative society at or below the Government price, marked to market loss or other expected loss computed as per the notified income computation and disclosure standards, the difference between actual cost and carcass realisation on animals that died or became permanently useless, and securities transaction tax or commodities transaction tax.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 32: bonus, borrowed-cap interest (post put-to-use), small-industry trust, bond discount, 20% special reserve (2x cap), 1/5 family plan.', 58, '32.	The following amounts shall be allowed as deduction in computing income
chargeable under section 26:—
(a)	bonus or commission paid to an employee for services rendered, but
only when such amount would not have been payable to the employee
as profits or dividend if it had not been paid as bonus or commission;
(b)	interest paid in respect of capital borrowed for the purposes of
business or profession, where—
(i)	such interest shall not include interest on capital borrowed for
acquisition of an asset, whether capitalised in the books of
account or not, for any period beginning from the date the capital
was borrowed for acquisition of the asset till the date that asset
was first put to use;
(ii)	recurring subscriptions paid periodically by shareholders or sub­
scribers in Mutual Benefit Societies fulfilling the conditions as may
be prescribed, shall be deemed to be capital borrowed;
(c)	contribution paid by a public financial institution to the credit guaran­
tee fund trust for small industries as the Central Government may, by
notification, specify;
(d)	the pro rata amount of discount on a zero coupon bond having regard
to the period of life of such bond calculated in the manner, as may be
prescribed, where—
(i)	“discount” means the difference between the amount received or
receivable by the infrastructure capital company or infrastructure
capital fund or public sector company or scheduled bank issuing
the bond, and the amount payable on maturity or redemption of
such bond;
(ii)	“period of life of bond” means the period commencing from the
date of issue of the bond and ending on the date of the maturity or
redemption of such bond;
(e)	the amount carried to a special reserve created and maintained by a
specified entity, subject to the following conditions:—
(i)	such amount shall not exceed 20% of the profits derived from an
eligible business computed under the head “Profits and gains of
business or profession” before any deductions under this clause;
and
(ii)	when the aggregate of such amounts carried to such reserve account
from time to time exceeds twice the amount of paid-up share capital
and of general reserves of the specified entity, no deduction shall
be allowable on such excess,
and for the purposes of this clause,—
(A)	“specified entity” means—
(I)	a public financial institution as specified in section 2(72) of
the Companies Act, 2013 (18 of 2013);
(II)	a financial corporation which is a public sector company;
(III)	a banking company;
(IV)	a co-operative bank other than a primary agricultural credit
society or a primary co-operative agricultural and rural
development bank;
(V)	a housing finance company; and
(VI)	any other financial corporation including a public com-
pany;
(B)	“eligible business” means,—
(I)	in respect of any of the specified entities referred to in clause
(e)(A)(I) to (IV), the business of providing long-term finance
for—
(a)	industrial or agricultural development;
(b)	development of infrastructure facility in India; or
(c)	development of housing in India;
(II)	in respect of the specified entity referred to in clause (e)(A)(V),
the business of providing long-term finance for the construc­
tion or purchase of houses in India for residential purposes;
and
(III)	in respect of the specified entity referred to in clause (e)(A)(VI),
the business of providing long-term finance for development
of infrastructure facility in India;
(C)	“infrastructure facility” means—
(I)	an infrastructure facility as defined in Explanation to section
80-IA(4)(i) of the Income-tax Act, 1961 (43 of 1961) or any
other public facility of a similar nature as may be notified by
the Board in this behalf and which fulfils the conditions as
may be prescribed;
(II)	an undertaking referred to in section 80-IA(4)(ii) or (iii) or
(iv) or (vi) of the Income-tax Act, 1961 (43 of 1961); and
(III)	an undertaking referred to in section 80-IB(10) of the
Income-tax Act, 1961 (43 of 1961);
(f)	any expenditure, not being capital expenditure, incurred by a corporation
or a body corporate, by whatever name called, if,—
(i)	it is constituted or established by a Central Act or State Act or
Provincial Act;
(ii)	it is notified by the Central Government for the purposes of this
clause having regard to the objects and purposes of the Act referred
to in sub-clause (i); and
(iii)	the expenditure is incurred for the objects and purposes authorised
by the Act under which it is constituted or established;
(g)	the expenditure incurred by a co-operative society engaged in the business
of manufacture of sugar, on purchase of sugarcane at a price equal to or
less than the price fixed or approved by the Government;
(h)	marked to market loss or other expected loss as computed as per the
income computation and disclosure standards notified under section
276(2);
(i)	any expenditure bona fide incurred by a company for the purpose of pro­
moting family planning amongst its employees, subject to the following
conditions:—
(A)	if such expenditure or any part of it is of capital nature, one-fifth
of it shall be deducted for the tax year in which it was incurred and
the balance shall be deducted in equal instalments for each of the
four immediately succeeding tax years;
(B)	the provisions of sections 33(11) and 112(3) shall apply to
deduction under this clause as they apply in relation to deductions
allowable in respect of depreciation;
(C)	the provisions of sections 38(1)(c), 39(4) (Table: Sl. No. 9), 45(6)
and (10), shall apply to an asset representing capital expenditure
for promoting family planning, to the extent they apply to an asset
representing capital expenditure on scientific research;
(j)	the amount being difference between the actual cost of animals used
for the purposes of the business or profession otherwise than as stock-
in-trade and the amount realised from the carcasses or animals, where
such animals have died or become permanently useless; and
(k)	the amount paid as securities transaction tax or commodities trans­
action tax, if—
(i)	the taxable securities transactions or taxable commodities trans­
actions are entered into the course of the business during the tax
year; and
(ii)	the income arising from such taxable securities transactions or
taxable commodities transactions is included in the income
computed under the head “Profits and gains of business or pro­
fession”.
Deduction for depreciation.', false, null, 'Section 32 is the working list of specific deductions allowed in computing income chargeable under Section 26; each clause is a limb with its own conditions.
It binds the assessee claiming the deduction, and in some clauses a specified class of assessee.
When it bites: the amount must fall within a clause and that clause''s conditions must be met; where they fail, it is disallowed or capped.
Limbs to memorise: bonus or commission to an employee, allowed only if it would not have been payable as profits or dividend but for being paid as bonus or commission; interest on capital borrowed for business, excluding interest on capital borrowed for asset acquisition until the asset is used; contribution to the credit guarantee fund trust for small industries as notified; pro rata discount on a zero coupon bond; the amount carried to a special reserve of a specified entity, capped at 20 per cent of eligible business profits and blocked once the aggregate exceeds twice the paid-up share capital and general reserves; family planning expenditure of a company, with capital spend spread over five years; and securities transaction tax.
There is no catch-all here: every deduction must match a clause.', 'Example 1 - A specified entity derives profits of Rs. 10,00,000 from its eligible business for the year and carries Rs. 1,50,000 to the special reserve. The cap is 20 per cent of Rs. 10,00,000, that is Rs. 2,00,000, so the whole Rs. 1,50,000 is deductible. Had it carried Rs. 3,00,000, only Rs. 2,00,000 would be allowed and the excess of Rs. 1,00,000 would be disallowed.
Example 2 - A company incurs capital expenditure of Rs. 50,00,000 on promoting family planning amongst its employees. One fifth, that is Rs. 10,00,000, is deducted in the tax year in which it was incurred, and the balance of Rs. 40,00,000 is deducted in four equal instalments of Rs. 10,00,000 each over the four immediately succeeding tax years.
Example 3 - A business borrows capital on 1 January to buy a machine, which is first put to use on 1 September. Interest from 1 January to 31 August is interest on capital borrowed for acquisition of the asset and is not deductible under clause (b); interest for the period from 1 September onwards is.', 'Questions on this section are limb by limb: identify the clause and apply its conditions. The two traps are quoting the special reserve percentage without applying the paid-up capital and general reserves cap, and forgetting the five-year spread for capital family planning expenditure.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (513, 6, 'Sec 34', 'General conditions for allowable deductions.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Revenue expenditure laid out or expended wholly and exclusively for the purposes of the business or profession is allowed in computing income chargeable under the head Profits and gains of business or profession.
2. Expenditure of the nature specified in sections 28 to 33, 44 to 49, 51 and 52 is outside this general condition, as are capital expenditure and personal expenses of the assessee.
3. Expenditure incurred for any purpose which is an offence or is prohibited by law is not deductible.
4. Expenditure incurred on activities relating to corporate social responsibility referred to in section 135 of the Companies Act, 2013 is not deductible.
5. Expenditure incurred on advertisement in any souvenir, brochure, tract, pamphlet or the like published by a political party is not deductible.
6. The excluded expenditure for an unlawful purpose includes a purpose prohibited by law in or outside India, a benefit or perquisite offered where acceptance would violate the law, rule, regulation or guideline governing the conduct of the recipient, compounding an offence, and settling proceedings for contravention of a law notified by the Central Government.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 34: revenue expense wholly for business; bars capital, personal, offence/illegal, s.135 CSR & political brochure ads.', 60, '34.	(1) Any expenditure (not being an expenditure of the nature specified in
sections 28 to 33, 44 to 49, 51 and 52 and not being in the nature of capital
expenditure or personal expenses of the assessee), laid out or expended wholly
and exclusively for the purposes of the business or profession shall be allowed in
computing the income chargeable under the head “Profits and gains of business or
profession”.
(2) For the purposes of sub-section (1), an expenditure laid out or expended wholly
and exclusively for business or profession by the assessee shall not include any of
the following:—
(a)	an expenditure incurred for any purpose which is an offence or is pro­
hibited by law; or
(b)	an expenditure incurred on the activities relating to corporate social
responsibility referred to in section 135 of the Companies Act, 2013
(18 of 2013); or
(c)	an expenditure incurred on advertisement in any souvenir, brochure,
tract, pamphlet or the like, published by a political party.
(3) The expenditure mentioned in sub-section (2)(a) shall include expenditure
incurred for—
(a)	any purpose which is an offence under, or is prohibited by, any law in
force in or outside India; or
(b)	providing a benefit or perquisite in any form to a person, who may or
may not be carrying on a business or exercising a profession, when its
acceptance by the person is in violation of any law or rule or regulation
or guideline governing the conduct of that person; or
(c)	compounding an offence under any law in force in or outside India; or
(d)	settling proceedings initiated in relation to contravention under any law
notified by the Central Government in this behalf.
Amounts not deductible in certain circumstances.', false, null, 'Section 34 gives the general condition for a deduction: revenue expenditure, wholly and exclusively for the business, allowed in computing income chargeable under Section 26.
Who it binds: every assessee claiming a deduction that no specific section already covers.
When it bites: at the point of claiming an expenditure as a deduction.
What happens: if the expenditure is revenue in nature, is not of the kind already dealt with in sections 28 to 33, 44 to 49, 51 and 52, is neither capital expenditure nor a personal expense of the assessee, and is wholly and exclusively for the business, it is deductible.
The carve-out list in sub-section (2): expenditure for a purpose that is an offence or prohibited by law; expenditure on corporate social responsibility activities under Section 135 of the Companies Act, 2013; and expenditure on advertisement in any souvenir, brochure, tract, pamphlet or the like published by a political party. Sub-section (3) widens the first of these to unlawful purposes outside India, benefits or perquisites offered against the conduct rules of the recipient, compounding an offence, and settling proceedings for contravention.
The short version: revenue in nature, wholly and exclusively for business, and not caught by sub-section (2).', 'Example 1 - A trading company buys a machine for Rs. 18,00,000 and claims the whole amount as an expense. The expenditure is capital in nature, so Section 34(1) does not allow it even though it was wholly and exclusively for business; it belongs in the depreciation regime.
Example 2 - A company spends Rs. 5,00,000 on corporate social responsibility activities referred to in Section 135 of the Companies Act, 2013. The spend is rejected by Section 34(2)(b), so it is not deductible even though the company says the activity served its business.
Example 3 - A firm pays Rs. 40,000 to advertise in a souvenir published by a political party. The amount falls within Section 34(2)(c) and is not deductible, whereas advertising in the firm''s own channels passes the sub-section (2) test and is allowed if it is revenue and wholly and exclusively for business.', 'ICAI asks you to test an expenditure: is it revenue, is it wholly and exclusively for business, and is it caught by the sub-section (2) list? The trap is allowing corporate social responsibility spend or a political party advertisement because the firm called it business promotion.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (514, 6, 'Sec 35', 'Amounts not deductible in certain circumstances.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The listed amounts are not allowed as deduction in computing income chargeable under the head Profits and gains of business or profession, irrespective of any other provision of Chapter IV-D.
2. Income tax paid, including tax paid by the employer referred to in Schedule III and tax paid in another country for which relief is eligible under section 159 or 160, together with any surcharge or cess, is disallowed.
3. 30 per cent of a sum payable to a resident on which tax is deductible at source under Chapter XIX-B is disallowed where the tax was not deducted, or was deducted and not paid up to the due date specified in section 263(1); it is allowed in the year in which the tax is paid.
4. The same disallowance applies to interest, royalty, fees for technical services or other sum payable outside India or in India to a non-resident which is not a company or to a foreign company, and to a payment chargeable under Salaries payable outside India or to a non-resident.
5. A payment to a provident or other fund for the benefit of employees is disallowed unless the assessee has made effective arrangements to secure that tax is deducted at source from payments made from the fund which are chargeable under Salaries.
6. Amounts levied exclusively on, or appropriated directly or indirectly from, a State Government undertaking by the State Government are disallowed.
7. Remuneration to a partner who is not a working partner is disallowed, and working partner remuneration or partner interest not authorised by the partnership deed, or relating to a period before the applicable deed, is disallowed.
8. Aggregate working partner remuneration is disallowed to the extent it exceeds the amount computed on the first Rs. 6,00,000 of book profit or, in case of a loss, Rs. 3,00,000 or 90 per cent of book profit, whichever is higher, plus 60 per cent of the balance of book profit; interest to a partner is disallowed to the extent it exceeds 12 per cent simple interest per annum, with the representative capacity carve-out.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 35 bars: income tax/cess, 30% resident TDS default, NR/foreign TDS default, partner cap (6L/90%+60%) & interest >12%.', 62, '35.	Irrespective of any other provision of Chapter IV-D, the following amounts
shall not be allowed as deduction in computing the income chargeable under
the head “Profits and gains of business or profession”:—
(a)	any amount on account of—
(i)	tax paid on income; or
(ii)	tax paid by employer referred to in Schedule III (Table: Sl. No. 10);
or
(iii)	tax paid in any other country for which relief is eligible under
section 159 or 160,
and shall include any surcharge or cess on such tax, by whatever name
called;
(b)
(i)	30% of any sum payable to a resident, on which tax is deductible
at source under Chapter XIX-B and during the tax year, such tax
has not been deducted or, after deduction, has not been paid up to
the due date specified in section 263(1), so, however, that—
(A)	where in respect of any such sum, tax is deducted in any
subsequent year, or is deducted during the tax year but paid
after the due date specified in section 263(1), 30% of such sum
shall be allowed as a deduction in computing the income of
the tax year, in which such tax has been paid;
(B)	where the assessee is required to and fails to deduct whole or
any part of the tax under Chapter XIX-B on any such sum but
he is not deemed to be an assessee in default under section
398(2), then for the purposes of this sub-clause, the assessee
shall be deemed to have deducted and paid the tax on such
sum on the date on which the return has been filed by the
payee referred to in section 398(2);
(ii)	any interest, royalty, fees for technical services or other sum charge­
able under this Act which is payable—
(A)	outside India; or
(B)	in India to a non-resident (which is not a company) or to a
foreign company,
on which tax is deductible at source under Chapter XIX-B and
during the tax year, such tax, has not been deducted or after
deduction, has not been paid up to the due date specified in section
263(1), so, however, that —
(I)	where in respect of any such sum, tax is deducted in any sub-
sequent year, or is deducted during the tax year but paid after
the due date specified in section 263(1), such sum shall be
allowed as a deduction in computing the income of the tax
year, in which such tax has been paid;
(II)	where the assessee is required to and fails to deduct whole or
any part of the tax under Chapter XIX-B on any such sum but
he is not deemed to be an assessee in default under section
398(2), then for the purposes of this sub-clause the assessee
shall be deemed to have deducted and paid the tax on such
sum on the date on which the return has been filed by the
payee as referred to in section 398(2);
(iii)	any payment to a provident or other fund established for the benefit
of employees of the assessee, unless the assessee has made effective
arrangements to secure that tax shall be deducted at source under
Chapter XIX-B from any payments made from the fund which are
chargeable to tax under the head “Salaries”;
(c)	any payment chargeable under the head “Salaries”, payable outside India
or to a non-resident on which tax is deductible at source under Chapter
XIX-B and such tax has not been deducted or, after deduction, has not
been paid;
(d)	any amount—
(i)	paid by way of royalty, licence fee, service fee, privilege fee, service
charge or any other fee or charge, by whatever name called, which
is levied exclusively on; or
(ii)	which is appropriated, directly or indirectly, from,
a State Government undertaking by the State Government;
(e)	the expenditure incurred by a firm, assessable as such—
(i)	in the nature of salary, bonus, commission or remuneration,
by whatever name called (herein referred as remuneration) to a
partner, who is not a working partner; or
(ii)	on the remuneration to a working partner, and interest to any
partner, if it is—
(A)	not authorised by the partnership deed applicable for the
period for which such remuneration or interest is paid; or
(B)	authorised by and is as per the terms of partnership deed but
relates to the period prior to the date of such partnership deed,
or which was not authorised by the earlier partnership deed;
or
(iii)	on the aggregate remuneration to all working partners as author­
ised by the partnership deed, exceeding the amount computed as
under:—
(A)	on the first ` 600000 of the book profit or in case of a loss,
` 300000 or at the rate of 90% of the book profit, whichever
is higher;
(B)	on the balance of the book profit, at the rate of 60%; or
(iv)	on interest to any partner as authorised by the partnership deed,
exceeding 12% simple interest per annum, so, however, that—
(A)	where an individual is a partner in a firm, on behalf, or for
the benefit, of any other person (such partner and the other
person being herein referred to as “partner in a representative
capacity” and “person so represented”, respectively),—
(I)	interest paid by the firm to such individual otherwise
than as partner in a representative capacity, shall not be
taken into account for the purposes of this clause;
(II)	interest paid by the firm to such individual as partner in
a representative capacity and interest paid by the firm
to the person so represented shall be taken into account
for the purposes of this clause;
(B)	where an individual is a partner in a firm otherwise than as
partner in a representative capacity, interest paid by the firm
to such individual shall not be taken into account for the
purposes of this clause, if such interest is received by him on
behalf, or for the benefit, of any other person;
(v)	in this clause—
(A)	“book profit” means the net profit, as shown in the profit
and loss account for the relevant tax year, computed as per
Chapter IV-D as increased by the aggregate amount of the
remuneration to all the partners of the firm, if such amount
has been deducted while computing the net profit;
(B)	“working partner” means an individual who is actively engaged
in conducting the affairs of the business or profession of the
firm of which he is a partner;
(f)	the expenditure incurred by an association of persons or a body of
individuals (other than a company, or a co-operative society or society
registered under the Societies Registration Act, 1860 (21 of 1860), or
under any law corresponding to that Act in force in any part of India) in
the nature of interest, salary, bonus, commission or remuneration, by
whatever name called, made to a member of such association or body,
provided that—
(i)	where the interest has been paid by the association or the body to
its member and such member has 
[... provision continues in the bare Act ...]', false, null, 'Section 35 lists what is not allowed as a deduction against business income, and overrides other provisions of the chapter.
Who it binds: the assessee claiming the deduction, and a firm or payer who failed to deduct tax at source.
When it bites: as soon as you claim the amount; it is disallowed.
The limbs: income tax paid, with surcharge or cess; 30 per cent of a sum payable to a resident on which tax was deductible at source under Chapter XIX-B but was not deducted or not paid by the due date; interest, royalty, technical service fees or other sum payable outside India or to a non-resident, with that failure; a payment to an employee provident or other fund without effective arrangements to deduct tax at source from payments chargeable under Salaries; remuneration to a non-working partner; working partner remuneration or interest not authorised by the partnership deed; and partner interest above 12 per cent simple interest per annum.
The partner remuneration limit runs on book profit: the first Rs. 6,00,000 of book profit or, in case of a loss, Rs. 3,00,000 or 90 per cent of book profit, whichever is higher, and the balance at 60 per cent.', 'Example 1 - A firm has book profit of Rs. 10,00,000 for the year and the partnership deed authorises working partner remuneration of Rs. 9,80,000, all of which has been paid. The permissible amount is Rs. 9,00,000, being 90 per cent of book profit which is higher than Rs. 6,00,000, plus 60 per cent of the balance of Rs. 1,00,000, that is Rs. 60,000. The permissible total is Rs. 9,60,000, so Rs. 20,000 is disallowed.
Example 2 - A firm pays interest of Rs. 75,000 to a partner on capital of Rs. 5,00,000 at 15 per cent, while the partnership deed allows interest at 12 per cent simple interest per annum. The permissible interest is Rs. 60,000 and the excess of Rs. 15,000 is disallowed.
Example 3 - A company pays Rs. 10,00,000 to a resident professional on which tax was deductible at source under Chapter XIX-B, but no tax was deducted during the year. The disallowance is 30 per cent of Rs. 10,00,000, that is Rs. 3,00,000. If the tax is deducted and paid in a subsequent year, 30 per cent of the sum becomes deductible in that year.', 'A Section 35 question usually hands you a firm''s book profit and working partner remuneration, or a payment on which tax was not deducted at source. The traps are missing the two-step remuneration computation on book profit and forgetting that the 30 per cent disallowance on unpaid tax at source is allowed back in the year the tax is paid.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (515, 6, 'Sec 38', 'Certain sums deemed as profits and gains of business or profession.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The listed sums are deemed to be profits and gains of business or profession and are chargeable to income-tax, subject to sub-section (2).
2. Where an allowance or deduction was allowed for a loss, expenditure or trading liability, the benefit of cessation or remission of that trading liability, including a unilateral act of write-off in accounts, is taxable in the year the benefit accrues.
3. Any amount obtained later in respect of such loss or expenditure is taxable in the year it is obtained, whether or not the business still exists.
4. For a tangible asset sold, discarded, demolished or destroyed, the charge is A minus C where A, being money payable plus scrap value, is less than actual cost B, and B minus C in any other case, with C being the written down value, in the year the money becomes due.
5. For a scientific research capital asset sold without being used for other purposes, the charge is the excess of sale proceeds plus deductions allowed over the capital expenditure, or the deduction allowed, whichever is less.
6. Recovery of a bad debt in excess of the difference between the debt and the amount allowed, and any withdrawal of a special reserve created under section 32(e), are taxable in the year of recovery or withdrawal.
7. Conditions: the allowance must have been made in assessment, the asset must have been used for business with depreciation allowed under section 33(2), and the research asset must not have been used for other purposes.
8. Where the business has ceased to exist, its loss for that year is set off against the deemed income so far as possible; where the benefit accrues to a successor in business the successor is taxed on it; sold includes exchange or compulsory acquisition but not a transfer in a scheme of amalgamation to an Indian company.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 38 deemed PGBP: remitted trading liability, recovered loss, asset sale balancing charge, research asset sale, bad debt/res.', 64, '38.	(1) The following sums shall be deemed to be profits and gains of business or
profession and shall be chargeable to income-tax, in the manner specified
below, subject to the provisions of sub-section (2):—
(a)	where an allowance or deduction has been allowed in respect of any loss,
expenditure or trading liability incurred by the assessee during any tax
year, then,—
(i)	the value of any benefit accruing to the assessee by way of cessation
or remission of such trading liability, including a unilateral act of
write-off of such liability in his accounts, in a subsequent tax year
in which such benefit accrues; or
(ii)	any amount obtained by the assessee, whether in cash or other-
wise, in respect of such loss or expenditure incurred, in subse-
quent tax year in which the amount is obtained,
whether the business or profession in respect of which the allowance or
deduction was made is in existence in such subsequent tax year or not;
(b)	in a case where any tangible asset [as referred to in section 33(12)(a)
(i)], which is owned by assessee, is sold, discarded, demolished or
destroyed, and the moneys payable for such asset, together with the
scrap value [A] exceeds the written down value of such assets [C], the
sum as computed below, in the tax year in which the moneys payable
for such asset becomes due—
(i)	where the moneys payable for such asset together with the scrap
value [A] is less than the actual cost of such asset [B], then—
[A] – [C]; or
(ii)	in any other case,—
[B] – [C];
(c)	in a case where an asset representing expenditure of a capital nature
on scientific research, referred to in section 45(1)(a)(i) is sold, without
having been used for other purposes, and the sale proceeds together
with the total deductions allowed under that section exceed the amount
of capital expenditure, the excess or the amount of deduction so made,
whichever is less, in the tax year in which the asset was sold;
(d)	in a case where a deduction has been allowed for a bad debt (or part of
it) under the provisions of section 31(2), and any amount subsequently
recovered exceeds the difference between such debt and the amount
allowed, then the amount in excess, in the tax year in which recovery is
made;
(e)	in a case where a deduction has been allowed for any special reserve
created and maintained under the provisions of section 32(e), any
amount subsequently withdrawn from such reserve, in the tax year in
which the amount is withdrawn.
(2) The provisions of sub-section (1) shall apply subject to fulfilment of the following
conditions:—
(a)	in respect of sub-section (1)(a), only when an allowance or deduction has
been made in assessment for any tax year towards the trading liability,
loss or expenditure incurred;
(b)	in respect of sub-section (1)(b), only when the asset owned by the assessee,
has been used for the purpose of business or profession, and depreciation
has been claimed and allowed thereon under section 33(2);
(c)	in respect of sub-section (1)(c), only when the asset has not been used
for other purposes.
(3) Where the business or profession referred to in this section is no longer in exis-
tence and there is income chargeable to tax under sub-section (1)(a), (c), (d) or
(e), in respect of that business or profession, any loss, not being a loss sustained in
speculation business, which arose in that business or profession during the tax year
in which it ceased to exist and which could not be set off against any other income
of that tax year shall, so far as may be, be set off against the income chargeable to
tax under the said clauses of that sub-section.
(4) In respect of sums referred to in sub-section (1)(a), if the benefit referred therein
accrues to, or amount referred therein is obtained, by the successor in business, the
value of the benefit or the amount shall be chargeable to income-tax as income in
the hands of successor in business.
(5) The provisions of sub-section (1)(b), (c), (d) and (e) shall apply in a tax year even
if the business is no longer in existence.
(6) For the purposes of this section,—
(a)	“sold” includes a transfer by way of exchange or a compulsory acquisition
under any law for the time being in force but does not include a transfer,
in a scheme of amalgamation, of any asset by the amalgamating company
to the amalgamated company where the amalgamated company is an
Indian company;
(b)	“successor in business” means—
(i)	the amalgamated company, where there has been an amalgamation;
(ii)	the resulting company, where there has been a demerger;
(iii)	where the assessee is succeeded by any other person in that business
or profession, that other person;
(iv)	where a firm carrying on a business or profession is succeeded by
another firm, that other firm.
Computation of actual cost.', false, null, 'Section 38 treats certain amounts as deemed profits and gains of business or profession.
Who it binds: an assessee who took a deduction earlier and now gets a benefit, a recovery or a withdrawal.
When it bites: in a later tax year; the amount is then chargeable to income-tax, subject to sub-section (2).
The limbs: cessation or remission of a trading liability; an amount later obtained in respect of a loss or expenditure for which a deduction was allowed; profit on sale, discard, demolition or destruction of a tangible asset where money payable plus scrap value exceeds written down value; the excess on sale of a scientific research capital asset, the excess or the deduction allowed whichever is less; recovery of a bad debt beyond what was allowed; and withdrawal of a special reserve.
The conditions: the allowance must have been made in assessment; the asset must have been used for business with depreciation allowed under Section 33(2); the research asset must not have been used for other purposes.
Safeguards: a loss of the year in which the business ceased to exist is set off against the deemed income, and a successor in business is taxed on the benefit.', 'Example 1 - A tangible asset with actual cost of Rs. 10,00,000 and written down value of Rs. 7,00,000 is sold for Rs. 8,00,000 and the scrap value is Rs. 50,000. The money payable plus scrap value, that is A, is Rs. 8,50,000, which is more than the written down value of Rs. 7,00,000. Since A is less than actual cost B of Rs. 10,00,000, the charge is A minus C, that is Rs. 8,50,000 less Rs. 7,00,000, which is Rs. 1,50,000, in the year the money becomes due.
Example 2 - An asset on which capital expenditure of Rs. 5,00,000 was incurred for scientific research, with deductions of Rs. 3,00,000 allowed, is sold for Rs. 3,00,000 without having been used for other purposes. Sale proceeds plus deductions are Rs. 6,00,000, more than the capital expenditure of Rs. 5,00,000, so the charge is the excess of Rs. 1,00,000 or the deduction allowed of Rs. 3,00,000, whichever is lower, that is Rs. 1,00,000.
Example 3 - A debt of Rs. 4,00,000 on which a deduction of Rs. 2,00,000 was allowed is later recovered to the tune of Rs. 3,00,000. The excess over the difference between the debt and the amount allowed, that is Rs. 3,00,000 less Rs. 2,00,000, is Rs. 1,00,000, taxable in the year of recovery.', 'Section 38 questions give a loss allowed earlier and a later recovery, or an asset sale with actual cost, written down value and scrap value. The trap is applying A minus C when A is more than actual cost B, where the section gives B minus C instead.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (516, 6, 'Sec 39', 'Computation of actual cost.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Actual cost of an asset used for the business or profession means the actual cost to the assessee, as reduced by the amounts listed in sub-section (1).
2. Reduction includes part of the cost met by any other person or authority, directly or indirectly, and goods and services tax in respect of which credit of input tax has been claimed and allowed under the relevant law.
3. Reduction includes duty of excise or additional duty on which a claim of credit has been made and allowed under the Central Excise Rules, 1944.
4. Reduction includes any subsidy, grant or reimbursement relatable to the acquisition of the asset, received directly or indirectly from the Central Government, a State Government, any authority established under law or any other person.
5. A payment or aggregate of payments exceeding Rs. 10,000 in a day for acquisition of an asset or part of it, made otherwise than by specified banking or online mode, is excluded from the actual cost of that asset.
6. Where the subsidy, grant or reimbursement is not directly relatable to the asset, the reduction is A multiplied by B over C, that is the total amount of such receipt multiplied by the cost of the asset acquired and divided by the cost of all the assets in respect of which it was received.
7. In the circumstances set out in the Table, the actual cost is as specified in column C of that Table.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 39 actual cost: deduct others'' share, GST ITC, excise credit, subsidies (A*B/C if unallocated) & >Rs.10,000/day non-bank pay.', 66, '39.(1) The actual cost of an asset used for the purposes of the business or
profession shall be the actual cost to the assessee, as reduced by the following
amounts:—
(a)	part of cost of asset, if any, met by any other person or authority,
directly or indirectly;
(b)	goods and services tax paid in respect of which credit of input tax has
been claimed and allowed under the relevant law;
(c)	duty of excise or additional duty leviable under section 3 of the Customs
Tariff Act, 1975 (51 of 1975) in respect of which a claim of credit has
been made and allowed under the Central Excise Rules, 1944;
(d)	subsidy, grant or reimbursement, by whatever name called, if any,
relatable to the acquisition of the asset, received, directly or indirectly,
by the assessee from—
(i)	the Central Government;
(ii)	a State Government;
(iii)	any authority established under any law; or
(iv)	any other person.
(2) The payment or aggregate of payments exceeding ` 10,000 in a day for acquisition
of an asset or part thereof, made to a person in a mode otherwise than by specified
banking or online mode, shall be excluded from the actual cost of that asset.
(3) In a case where the subsidy, grant or reimbursement referred to in sub-section
(1)(d) is not directly relatable to the asset acquired, the amount of reduction under
sub-section (1)(d) shall be determined as under:—
A
B
C
× 



where,—
A = total amount of subsidy, grant or reimbursement not directly relatable to
the asset;
B = cost of the asset acquired for which actual cost is to be determined;
C = cost of all the assets in respect of or in reference to which the subsidy or
grant or reimbursement is so received.
(4) In circumstances specified under column B of the Table below, the actual cost
of the asset shall be as specified in column C thereof.
TABLE
Sl.
No.
Specified circumstances
Determination of actual cost
A
B
C', false, null, 'Section 39 fixes the starting point of the depreciation regime: the actual cost of a business asset.
Who it binds: the assessee holding a business asset and claiming depreciation on it.
When it bites: when actual cost is computed; every downstream figure, including written down value, starts from it.
What happens: the reductions in sub-section (1) pull the cost down, so the depreciation charge is smaller.
The reductions: cost met by any other person or authority, directly or indirectly; goods and services tax on which input tax credit has been allowed; excise duty or additional duty on which credit has been allowed; and subsidy, grant or reimbursement relatable to the acquisition of the asset, received directly or indirectly from the Central Government, a State Government, any authority established under law, or any other person.
Two more rules: a payment exceeding Rs. 10,000 in a day for acquisition of an asset, made other than by specified banking or online mode, is excluded from actual cost; and where the subsidy is not directly relatable to the asset, the reduction is spread by the formula in sub-section (3).', 'Example 1 - A company buys a machine for Rs. 12,00,000 and receives a subsidy of Rs. 2,00,000 from the Central Government directly relatable to the acquisition. It also paid excise duty of Rs. 30,000 on which credit was claimed and allowed. The actual cost is Rs. 12,00,000 less Rs. 2,00,000 less Rs. 30,000, that is Rs. 9,70,000.
Example 2 - A subsidy of Rs. 3,00,000 is received that is not directly relatable to any one asset. The cost of the particular asset is Rs. 10,00,000 and the cost of all the assets in respect of which the subsidy was received is Rs. 25,00,000. The reduction is Rs. 3,00,000 multiplied by Rs. 10,00,000 divided by Rs. 25,00,000, that is Rs. 1,20,000, and the actual cost of that asset is Rs. 8,80,000.
Example 3 - A payment of Rs. 12,000 in a day for the asset is made in cash. Since it exceeds Rs. 10,000 in a day and is made in a mode other than specified banking or online mode, that payment is excluded from the actual cost of the asset.', 'Section 39 questions test the starting figure: which receipts are knocked off from cost, and how a subsidy that is not asset-specific is spread. The trap is forgetting that input tax credit and excise duty credit also reduce actual cost, and misreading the A over B over C proportion.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (517, 6, 'Sec 40', 'Special provision for computation of cost of acquisition of certain assets.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Applies to computation of income under the head Profits and gains of business or profession where the asset is sold as stock-in-trade.
2. Covered assets are those that become the property of an amalgamated company under a scheme of amalgamation, or of an assessee under a gift, a will, an irrevocable trust, or on a total or partial partition of a Hindu undivided family.
3. The cost of acquisition is the sum of the cost of acquisition of the asset in the hands of the amalgamating company or of the transferor or donor, any cost of improvement made, and any expenditure incurred by the amalgamating company or transferor or donor wholly and exclusively in connection with the transfer.
4. This section does not apply to an asset referred to in section 67(6).', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 40 stock-in-trade (amalgamation/gift/will/trust/HUF): prior cost + improvement + transfer cost; skips s.67(6) assets.', 68, '40.	(1) For the purposes of computation of income under the head “Profits and
gains of business or profession”, cost of acquisition of an asset which becomes
property of—
(a)	an amalgamated company under a scheme of amalgamation; or
(b)	an assessee, under a gift, or will, or an irrevocable trust, or on total or
partial partition of a Hindu undivided family,
when sold as stock-in-trade shall be the sum of—
(i)	cost of acquisition of the said asset in the hands of the amalgamating
company in case of clause (a), or the transferor or donor in case of clause
(b);
(ii)	any cost of improvement made;
(iii)	any expenditure incurred by the amalgamating company or transferor
or donor, as the case may be, wholly and exclusively in connection with
such transfer.
(2) This section shall not apply to an asset referred to in section 67(6).
Written down value of depreciable asset.', false, null, 'Section 40 is a special rule for one situation: an asset arrives in your hands without a fresh purchase price and you later sell it as stock-in-trade.
Who it binds: an amalgamated company taking an asset under a scheme of amalgamation, or an assessee taking an asset under a gift, a will, an irrevocable trust, or on a total or partial partition of a Hindu undivided family.
When it bites: when the cost of acquisition of that asset has to be worked out for a sale in the course of business.
What happens: the cost of acquisition is taken as the sum of three things: the cost of acquisition of the asset in the hands of the amalgamating company, or of the transferor or donor; any cost of improvement made; and any expenditure incurred by the amalgamating company or the transferor or donor wholly and exclusively in connection with the transfer.
So the donor''s own cost travels with the asset, and the improvement and the transfer expenses ride on top of it.
The carve-out: this section does not apply to an asset referred to in Section 67(6).', 'Example 1 - Property is taken over by a member on a total partition of a Hindu undivided family, and he later sells it as stock-in-trade in the course of his business. The cost in the hands of the donor was Rs. 3,00,000. Improvements of Rs. 50,000 were made and the donor spent Rs. 20,000 wholly and exclusively in connection with the transfer. The cost of acquisition is Rs. 3,00,000 plus Rs. 50,000 plus Rs. 20,000, that is Rs. 3,70,000.
Example 2 - An asset comes to an amalgamated company under a scheme of amalgamation, having cost the amalgamating company Rs. 8,00,000, and the amalgamating company spent Rs. 1,50,000 wholly and exclusively in connection with the transfer. When the amalgamated company later sells the asset as stock-in-trade, the cost of acquisition is Rs. 9,50,000, being Rs. 8,00,000 plus Rs. 1,50,000.', 'The question gives an asset received by gift, will, trust, partition or amalgamation and asks for the cost of acquisition on a later stock-in-trade sale. The trap is stopping at the donor''s original cost and leaving out the cost of improvement and the expenditure on the transfer.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (518, 6, 'Sec 41', 'Written down value of depreciable asset.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. For an asset acquired in the tax year, written down value is the actual cost to the assessee.
2. For an asset acquired before the tax year, written down value is actual cost less depreciation actually allowed under this Act or under the Income-tax Act, 1961.
3. For a block of assets, written down value is (A minus D) plus B minus C, minus E, where A is the written down value of the block in the immediately preceding tax year, B the actual cost of assets acquired in the block during the year, C the money payable together with scrap value on assets sold, transferred, demolished, destroyed or discarded during the year, D the depreciation actually allowed for the preceding year, and E the slump sale deduction.
4. C cannot exceed (A minus D) plus B.
5. E, in a slump sale, is the actual cost of the asset reduced by depreciation actually allowed for the tax year commencing on 1 April 1986 or any earlier tax year and depreciation allowable from 1 April 1987 onwards, as if that asset were the only asset in the block.
6. On the listed transfers between a holding company, a subsidiary company and an amalgamated company, on a demerger, on conversion of a private or unlisted public company into a limited liability partnership, on corporatisation of a recognised stock exchange, and on succession in business, the transferee takes a cost fixed by this section irrespective of section 39.
7. Any depreciation allowance carried forward under section 33(11) is deemed to be depreciation actually allowed, and where the assessee was not required to compute total income for earlier years, book depreciation is treated as depreciation actually allowed with a revaluation adjustment.
8. Where income is derived partly from agriculture and partly from business, depreciation for assets acquired before the year is computed as if the entire income were business income; and sold has the meaning given in section 38(6)(a).', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 41 WDV block: [(A - D) + B - C] - E; C capped at (A-D)+B; E handles slump sale reduction.', 70, '41.	(1) For the purposes of computation of income under the head “Profits and
gains of business or profession”, written down value means—
(a)	in case the asset is acquired in the tax year, the actual cost to the assessee;
(b)	in case the asset is acquired before the tax year, actual cost to the
assessee less depreciation actually allowed under this Act or under the
Income-tax Act, 1961 (43 of 1961);
(c)	in case of block of assets, the written down value computed in the
following manner:
[(A – D) + B – C] – E, where
A = the written down value of the block of assets in the immediately
preceding tax year;
B = actual cost of any asset falling within that block, acquired during
the tax year;
C = moneys payable together with scrap value, if any, in respect
of any asset falling within the block, which is sold, transferred,
demolished, destroyed or discarded during the tax year, where “C”
shall not exceed (A – D) + B;
D = depreciation actually allowed in respect of block of assets in
relation to the said immediately preceding tax year;
E = in the case of a slump sale, the actual cost of the asset falling
within that block as reduced by—
(i)	depreciation actually allowed in respect of tax year commenc­
ing on 1st April, 1986 or any earlier tax year; and
(ii)	depreciation allowable for tax year commencing on or after
1st April, 1987 under this Act or under the Income-tax Act,
1961 (43 of 1961), as if such asset was the only asset in the
relevant block of asset.
(2) Where any block of asset is transferred by—
(a)	a holding company to its subsidiary company and the conditions of
section 70(1)(c) are satisfied;
(b)	a subsidiary company to its holding company and the conditions of
section 70(1)(d) are satisfied; or
(c)	amalgamating company to the amalgamated company being an Indian
company,
then the actual cost of the block of assets, irrespective of anything contained in
section 39, in the hands of transferee company or amalgamated company, as the
case may be, shall be the same as written down value of the block of assets as in the
case of the transferor company or the amalgamating company in the immediately
preceding tax year as reduced by depreciation actually allowed in respect of that
block of asset in relation to that tax year.
(3) Where any asset, forming part of a block of assets is transferred by a demerged
company to a resulting company, the written down value of block of assets of
demerged company for the immediately preceding tax year, shall be reduced by
the written down value of the assets transferred to the resulting company pursuant
to such demerger.
(4) Where any asset, forming part of a block of assets is transferred by a demerged
company to a resulting company then the actual cost of the block of assets, irrespec­
tive of anything contained in section 39, for resulting company shall be the written
down value of the assets transferred from the demerged company immediately
before such demerger.
(5) Where any block of assets is transferred by a private company or unlisted public
company to a limited liability partnership and the conditions in section 70(1)(ze)
are satisfied, then the actual cost of the block of assets, irrespective of anything
contained in section 39, in the hands of limited liability partnership shall be writ­
ten down value in the hands of said company as on the date of conversion of the
company into limited liability partnership.
(6) Where any asset forming part of the block of assets is transferred to a
company under the scheme of corporatisation of a recognised stock exchange in
India approved by the Securities and Exchange Board of India, the written down
value of the block of assets in the hands of such company, shall be the written down
value of the assets transferred immediately before such transfer.
(7) In a case of succession in business or profession under section 313, where an
assessment is made in the hands of successor under section 313(2), the written
down value of any asset or block of assets shall be the amount which would have
been taken as its written down value, if the assessment had been made directly on
the person succeeded to.
(8) For the purposes of this section, any allowance in respect of any depreciation
carried forward under section 33(11) shall be deemed to be the depreciation
actually allowed.
(9) Where an assessee was not required to compute his total income for the purposes
of this Act for any tax year or tax years preceding the tax year under consideration,—
(a)	the actual cost of an asset shall be adjusted by the amount attributable
to the revaluation of such asset, if any, in the books of account;
(b)	the total amount of depreciation on such asset provided in the books of
account of the assessee in respect of such tax year or tax years preceding
the tax year under consideration shall be deemed to be the depreciation
actually allowed under this Act for the purposes of this clause; and
(c)	the depreciation actually allowed under clause (b) shall be adjusted by
the amount of depreciation attributable to such revaluation of the asset.
(10) For the purposes of this section, where the income of an assessee is derived, in
part from agriculture and in part from business chargeable to income-tax under the
head “Profits and gains of business or profession”, for computing the written down
value of assets acquired before the tax year, the total amount of depreciation shall
be computed as if the entire income is derived from the business of the assessee
under the head “Profits and gains of business or profession” and the depreciation
so computed shall be deemed to be the depreciation actually allowed under this Act
or under the Income-tax Act, 1961 (43 of 1961).
(11) For the purposes of this section, the term “sold” shall have the meaning assigned
to it in section 38(6)(a).
Capitalising impact of foreign exchange fluctuation.', false, null, 'Section 41 defines written down value, the figure that depreciation and the Section 38 computations run on.
Who it binds: the assessee holding depreciable assets and claiming depreciation, or computing a gain on disposal.
When it bites: whenever written down value has to be stated, for an asset or for a block of assets.
What happens: for a single asset the rule is simple. Acquired in the tax year, written down value is the actual cost to the assessee. Acquired before the tax year, it is actual cost less depreciation actually allowed under this Act or the Income-tax Act, 1961.
For a block of assets the section gives a formula: opening written down value, less depreciation actually allowed for the preceding year, plus actual cost of assets acquired during the year, less money payable with scrap value on assets sold or discarded during the year, and less E, which applies only in a slump sale. The sale proceeds figure cannot exceed opening value plus additions.
There is an override: where a block moves between companies under the listed transfers, or on demerger, conversion to LLP, corporatisation or succession, the transferee takes a cost fixed here rather than by Section 39.', 'Example 1 - A block of assets had a written down value of Rs. 20,00,000 at the end of the preceding year, on which depreciation of Rs. 2,00,000 was allowed. The assessee acquired an asset in the block for Rs. 5,00,000 and sold another asset in the block for Rs. 3,00,000 with no scrap value. The written down value of the block is Rs. 20,00,000 minus Rs. 2,00,000 plus Rs. 5,00,000 minus Rs. 3,00,000, that is Rs. 20,00,000. There is no slump sale, so E is nil.
Example 2 - A machine acquired in the current tax year cost Rs. 7,50,000. Since it is acquired in the tax year, the written down value is its actual cost to the assessee, that is Rs. 7,50,000.
Example 3 - A machine acquired in an earlier year cost Rs. 10,00,000 and depreciation of Rs. 2,50,000 has been allowed on it. The written down value is Rs. 10,00,000 less Rs. 2,50,000, that is Rs. 7,50,000.', 'Written down value questions come either as a single asset or as a block. The traps are misplacing D in the block formula, forgetting that E is deducted only in a slump sale, and overlooking that the sale proceeds figure cannot exceed opening value plus additions.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (519, 6, 'Sec 42', 'Capitalising impact of foreign exchange fluctuation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. The section applies, irrespective of anything contained in any other provision of the Act, where at the time of making payment during the tax year there is a variation in the liability of an assessee expressed in Indian currency, due to a change in the rate of exchange, in relation to an asset acquired for the purpose of business or profession from a country outside India.
2. The variation in liability is computed as A = B - C, where B is the payment expressed in Indian currency at the time it is made, towards the whole or part of the cost of the asset or towards repayment of the whole or part of the moneys borrowed, directly or indirectly, along with interest, in foreign currency specifically for acquiring the asset, and C is the corresponding liability in Indian currency at the time of acquisition of the asset.
3. The liability excludes any part met directly or indirectly by any other person or authority.
4. The variation is added to or reduced from the actual cost referred to in section 39, the expenditure of capital nature referred to in section 32(i) or 45(1)(a)(i), or the cost of acquisition of a capital asset, not being one referred to in section 74, for the purpose of section 72, and the amount so arrived at is taken to be that cost.
5. Where the assessee has entered into a contract with an authorised dealer as defined in section 2 of the Foreign Exchange Management Act, 1999 for a specified sum in a foreign currency on or after a stipulated future date at the rate of exchange specified in the contract, the addition or deduction is computed with reference to the rate of exchange specified in that contract.
6. The section deals with the capital side of the transaction; gains and losses on foreign currency transactions are dealt with separately under section 43.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 42 forex on imported asset: A = B - C adjusts actual/cap/acquisition cost at payment (or forward contract) rate.', 72, '42.	(1) Irrespective of anything contained in any other provision of this Act,
where at the time of making payment during the tax year, there is a variation
in liability of an assessee as expressed in Indian currency, due to change in rate of
exchange, in relation to an asset acquired for the purpose of business or profes­
sion from a country outside India, it shall be dealt with in the manner specified in
sub-sections (2) and (3).
(2) For this section, the liability shall exclude any part met directly or indirectly
by any other person or authority and the “variation in liability” shall be computed
as—
A = B – C
where,—
A = variation in liability;
B = payment expressed in Indian currency at the time when it is made—
(a)	towards the whole or part of the cost of asset; or
(b)	towards repayment of the whole or part of the moneys borrowed,
directly or indirectly, along with interest in foreign currency,
specifically for acquiring such asset;
C = liability, corresponding to the amount referred in B, in Indian cur­
rency at the time of acquisition of such asset.
(3) The variation in liability shall be added or reduced from the—
(a)	actual cost of the asset as referred in section 39; or
(b)	expenditure of capital nature referred to in section 32(i) or 45(1)(a)
(i); or
(c)	cost of acquisition of a capital asset (not being a capital asset referred
to in section 74) for the purpose of section 72,
and the amount arrived at after such addition or deduction shall be taken to be the
actual cost of the asset or the amount of expenditure of a capital nature or, as the
case may be, the cost of acquisition of the capital asset.
(4) Where the assessee has entered into a contract with an authorised dealer as
defined in section 2 of the Foreign Exchange Management Act, 1999 (42 of 1999),
for providing him with a specified sum in a foreign currency on or after a stipu­
lated future date at the rate of exchange specified in the contract to enable him
to meet the whole or any part of the said liability, the amount, if any, to be added
to, or deducted from, the actual cost of the asset or the amount of expenditure of
a capital nature or, as the case may be, the cost of acquisition of the capital asset
under this section shall, in respect of so much of the sum specified in the contract
as is available for discharging the said liability, be computed with reference to the
rate of exchange specified therein.
Taxation of foreign exchange fluctuation.', false, null, 'What it does: it capitalises an exchange-rate movement on a foreign asset, so the rupee cost of the asset follows the rate at which payment was actually made.
Who it binds: an assessee in business or profession that acquired an asset from outside India and settles part of its cost in foreign currency.
When it bites: at the time of making payment during the tax year, when the liability in Indian currency has varied because the rate of exchange has changed.
How it is computed: variation in liability A = B - C, where B is the payment in Indian currency when made, towards the cost of the asset or towards repayment of foreign currency borrowings taken for acquiring it, and C is the corresponding liability in Indian currency at acquisition.
What happens: the variation is added to or reduced from the actual cost under section 39, the capital expenditure under section 32(i) or 45(1)(a)(i), or the cost of acquisition of a capital asset for section 72.
The carve-out: the liability excludes any part met by another person or authority, and a capital asset under section 74 stays outside the third head.
Forward contracts: where there is a contract with an authorised dealer under the Foreign Exchange Management Act, 1999, the amount is computed at the rate in that contract.', 'Example 1 - An assessee buys a machine from outside India for USD 10,000. At the date of acquisition the liability in Indian currency was Rs. 4,00,000, that is C. Payment is made later, after the rate moves, and the same USD 10,000 now costs Rs. 4,50,000, that is B. Variation in liability A = B - C = Rs. 4,50,000 - Rs. 4,00,000 = Rs. 50,000. This is added to the actual cost, so the machine is carried at Rs. 4,50,000 and depreciation runs on that figure.
Example 2 - The rupee strengthens before the payment on the same machine, so the payment in Indian currency is Rs. 3,80,000, that is B, against a liability of Rs. 4,00,000 at acquisition, that is C. Variation A = Rs. 3,80,000 - Rs. 4,00,000 = negative Rs. 20,000, and the actual cost is reduced to Rs. 3,80,000.
Example 3 - The assessee had entered into a forward contract with an authorised dealer for USD 10,000 at a fixed rate, so the rupee liability on payment does not move with the market. The section then computes the addition or deduction with reference to the rate of exchange specified in that contract.', 'ICAI usually tests this section as a computation: B minus C, then the result is capitalised. The trap is treating the exchange difference as a revenue gain or loss, and the second trap is forgetting that any part of the liability met directly or indirectly by another person or authority is excluded before the comparison.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (520, 6, 'Sec 43', 'Taxation of foreign exchange fluctuation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Subject to the provisions of section 42, any gain or loss arising on account of change in foreign exchange rates on foreign currency transactions is to be treated as income or loss, as the case may be.
2. The gain or loss is computed as per the income computation and disclosure standards notified under section 276(2).
3. Sub-section (2) applies the provision to all foreign currency transactions, including monetary items and non-monetary items.
4. It applies to the translation of financial statements of foreign operations.
5. It applies to forward exchange contracts.
6. It applies to foreign currency translation reserves.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 43 (subject to s.42): forex gain/loss per s.276(2) ICDS covers monetary/non-monetary items, foreign ops, forwards & translation res.', 74, '43.	(1) Subject to the provisions of section 42, any gain or loss arising on
account of change in foreign exchange rates on foreign currency transactions
shall be treated as income or loss, as the case may be, and shall be computed as per
the income computation and disclosure standards notified under section 276(2).
(2) The provisions of sub-section (1) shall be applicable to all foreign currency
transactions, including those relating to—
(a)	monetary items and non-monetary items;
(b)	translation of financial statements of foreign operations;
(c)	forward exchange contracts; and
(d)	foreign currency translation reserves.
Amortisation of certain preliminary expenses.', false, null, 'What it does: it brings every gain or loss caused by a change in foreign exchange rates on foreign currency transactions into the income computation, instead of leaving it outside the Act.
Who it binds: every assessee who holds or enters into foreign currency transactions, whatever the business.
When it bites: the moment a rate of exchange moves and a gain or loss arises on a foreign currency transaction.
What happens: the gain is treated as income and the loss as a loss, computed as per the income computation and disclosure standards notified under section 276(2).
Scope: sub-section (2) carries it to all foreign currency transactions, including monetary and non-monetary items, translation of financial statements of foreign operations, forward exchange contracts and foreign currency translation reserves.
The exception: the capital side of a fluctuation on a foreign asset is dealt with under section 42, and this section applies only subject to that section.
Beyond that reference to section 42, there is no further carve-out here.', 'Example 1 - A trading company holds a liability denominated in foreign currency. The rupee weakens between the date of the contract and the date of payment, so the rupee value of the liability rises and a loss arises on the transaction. That loss is treated as a loss under this section, computed as per the standards notified under section 276(2), and the corresponding gain in a year of rupee appreciation is treated as income.
Example 2 - A parent company translates the financial statements of its foreign operation for the year and a translation difference arises on that translation. Sub-section (2)(b) brings translation of financial statements of foreign operations within the section, so the difference is treated as income or loss and is not left outside the computation.', 'ICAI frames this section as a scope question: which exchange differences are income or loss, and which stay in the capital account. The traps are treating every exchange movement as a business loss, ignoring that section 42 takes the capital side first, and ignoring that the section expressly covers translation of financial statements, forward contracts and translation reserves.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (521, 6, 'Sec 44', 'Amortisation of certain preliminary expenses.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. A deduction is allowed to an Indian company, or a person other than a company who is resident in India, for expenditure specified in sub-section (2), incurred before the commencement of its business or, after commencement, in connection with the extension of its undertaking or the setting up of a new unit.
2. The deduction is an amount equal to one-fifth of such expenditure for each of the five successive tax years beginning with the tax year in which the business commences, or the tax year in which the extension of the undertaking is completed or the new unit commences production or operation.
3. Qualifying expenditure includes preparation of a feasibility report or a project report, conducting a market survey or any other survey necessary for the business, engineering services, and legal charges for drafting an agreement for the setting up or conduct of the business; a company also gets legal charges for drafting and printing the Memorandum and Articles of Association, fees for registering the company under the Companies Act, 2013, expenditure on a public subscription of shares or debentures, and any other prescribed item not eligible for a deduction under any other provision.
4. A statement containing the particulars of the expenditure specified in sub-section (2)(a) must be furnished in the prescribed form and manner.
5. The allowable deduction on the aggregate of expenditure referred to in sub-section (2) is restricted to 5% of the cost of the project or, at the option of an Indian company, 5% of the capital employed in the business of the company.
6. Cost of the project is the actual cost of the fixed assets, being land, buildings, leaseholds, plant, machinery, furniture, fittings and railway sidings including development of land and buildings, shown in the books on the last day of the relevant tax year so far as acquired or developed for the extension or the new unit; capital employed is the aggregate of issued share capital, debentures and long-term borrowings shown in the books on that date.
7. A person other than a company or a co-operative society can claim only if the accounts for the years in which the expenditure is incurred carry an audit by an accountant before the specified date referred to in section 63 and the audit report is furnished for the first year in which the deduction is claimed.
8. If the undertaking of an Indian company is transferred before the expiry of the five years in a scheme of amalgamation or demerger, no deduction is allowed to the amalgamating or demerged company for the year of the transfer, and the provisions of the section continue to apply to the amalgamated or resulting company as if the transfer had not taken place.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 44 preliminary exp: 1/5 over 5 yrs; capped at 5% project cost (or 5% capital employed for Indian co.); audit if non-co/co-op.', 76, '44.(1) If an assessee, being an Indian company or a person (other than a
company), who is resident in India, incurs any expenditure specified in
sub-section (2)—
(a)	before the commencement of its business; or
(b)	after the commencement of its business, in connection with the extension
of its undertaking or in connection with its setting up a new unit,
the assessee shall be allowed a deduction of an amount equal to one-fifth of such
expenditure for each of the five successive tax years beginning with—
(i)	the tax year in which the business commences, for clause (a); or
(ii)	the tax year in which the extension of the undertaking is completed or
the new unit commences production or operation, for clause (b).
(2) The expenditure referred to in sub-section (1) shall be—
(a)	the expenditure in connection with—
(i)	preparation of feasibility report;
(ii)	preparation of project report;
(iii)	conducting market survey or any other survey necessary for the
business;
(iv)	engineering services relating to the business;
(b)	legal charges for drafting any agreement between the assessee and any
other person for any purpose relating to the setting up or conduct of the
business;
(c)	in addition to expenditure in clauses (a) and (b), if the assessee is a
company,—
(i)	legal charges for drafting and printing of the Memorandum and
Articles of Association of the company;
(ii)	fees for registering the company under the provisions of the Com­
panies Act, 2013 (18 of 2013);
(iii)	expenditure in connection with the issue, for public subscription,
of shares in or debentures of the company, being underwriting
commission, brokerage and charges for drafting, typing, printing
and advertisement of the prospectus; and
(d)	such other items of expenditure (not being expenditure eligible for any
allowance or deduction under any other provision of this Act), as may
be prescribed.
(3) In relation to expenditure specified in sub-section (2)(a), the assessee shall
furnish a statement containing the particulars of the expenditure in such form and
manner, as may be prescribed.
(4) The allowable deduction under sub-section (1) in respect of aggregate of expend­
iture referred to in sub-section (2) shall be restricted to 5%—
(a)	of the cost of the project; or
(b)	of the capital employed in the business of the company, where the assessee
is an Indian company, at its option.
(5) For the purposes of this section,—
(a)	“cost of the project” means the actual cost of the fixed assets, being land,
buildings, leaseholds, plant, machinery, furniture, fittings and railway
sidings (including expenditure on development of land and buildings)
and—
(i)	for cases under sub-section (1)(a), the actual cost as shown in the
books of the assessee as on the last day of the tax year in which the
business commences;
(ii)	for cases under sub-section (1)(b), the actual cost as shown in the
books of the assessee as on the last day of the tax year in which
either the extension of the undertaking is completed, or the new
unit commences production or operations, as the case may be,
in so far as such fixed assets have been acquired or developed in
connection with the extension of the undertaking or setting up of
new unit;
(b)	“capital employed in the business of the company” means—
(i)	in cases under sub-section (1)(a), the aggregate of the issued share
capital, debentures and long-term borrowings as on the last day of
the tax year in which the business of the company commences;
(ii)	in a case under sub-section (1)(b), the aggregate of the issued share
capital, debentures and long-term borrowings as on the last day
of the tax year in which the extension of the undertaking is com­
pleted or, as the case may be, the new unit commences production
or operation, in so far as such capital, debentures and long-term
borrowings have been issued or obtained in connection with the
extension of the undertaking or the setting up of the new unit of
the company;
(c)	“long-term borrowings” means—
(i)	any moneys borrowed by the company from Government or Indus­
trial Finance Corporation of India Limited or any other financial
institution which is eligible for deduction under section 32(e) or
any banking institution (not being a financial institution referred
to above); or
(ii)	any moneys borrowed or debt incurred by it in a foreign country
in respect of the purchase outside India of capital plant and
machinery, where the tenure of moneys borrowed or debt is not
less than seven years.
(6) If the assessee is a person, other than a company or a co-operative society, no
deduction shall be admissible under sub-section (1) unless,—
(a)	the accounts of the assessee for the year or years in which the expend­
iture specified in sub-section (2) is incurred have been audited by an
accountant before the specified date referred to in section 63; and
(b)	the assessee furnishes for the first year in which the deduction under
this section is claimed, the report of such audit by such date in such
form duly signed and verified by such accountant and setting forth such
particulars, as may be prescribed.
(7) If an undertaking of Indian company entitled for deduction under sub-section
(1) is transferred before expiry of five years specified in the said sub-section, in a
scheme of amalgamation, to another Indian company, then—
(a)	no deduction under sub-section (1) shall be allowed to the amalgamating
company for the tax year in which amalgamation takes place; and
(b)	all provisions of this section shall continue to apply to the amalgamated
company as they would have applied to the amalgamating company, as
if the amalgamation had not taken place.
(8) If an undertaking of Indian company entitled for deduction under sub-section
(1) is transferred before five years specified in the said sub-section, in a scheme of
demerger to another company, then—
(a)	no deduction under sub-section (1) shall be allowed to the demerged
company for the tax year in which demerger takes place; and
(b)	all provisions of this section shall continue to apply to the resulting
company as they would have applied to the demerged company, as if the
demerger had not taken place.
(9) If a deduction under this section is claimed and allowed for any tax year in
respect of any expenditure referred to in sub-section (2), deduction shall not be
allowed for such expenditure under any other provision of this Act for the same or
any other tax year.
Expenditure on scientific research.', false, null, 'What it does: it spreads certain preliminary expenses over five tax years, allowing one-fifth of the qualifying expenditure as a deduction in each of five successive tax years.
Who it binds: an Indian company, or a person other than a company who is resident in India.
When it bites: on expenditure incurred before the commencement of the business, or after commencement in connection with the extension of the undertaking or the setting up of a new unit.
Qualifying heads: feasibility report, project report, market or other necessary survey, engineering services, and legal charges for drafting an agreement for the setting up or conduct of the business; a company also gets Memorandum and Articles drafting and printing, registration fees under the Companies Act, 2013, and public subscription issue expenses, plus any prescribed item not covered elsewhere.
The five years start with the year the business commences, or the year in which the extension is completed or the new unit commences production or operation.
The ceiling: the aggregate deduction is restricted to 5% of the cost of the project or, at an Indian company''s option, 5% of the capital employed in the business, both taken from the books on the last day of the relevant tax year.
Conditions: a person other than a company or a co-operative society must have an audit of the accounts for the years of expenditure and furnish the audit report with the first claim; on amalgamation or demerger before the five years are over, the amalgamating or demerged company gets no deduction for that year and the section continues for the amalgamated or resulting company.', 'Example 1 - Before commencing a business, an Indian company spends Rs. 20,00,000 on a feasibility report, a market survey and engineering services. One-fifth of Rs. 20,00,000 is Rs. 4,00,000, deductible in each of the five successive tax years beginning with the year the business commences, so the whole Rs. 20,00,000 is recovered over five years.
Example 2 - The cost of the project of that business is Rs. 80,00,000 as shown in the books on the last day of the year in which the business commences. The ceiling under sub-section (4) is 5% of Rs. 80,00,000, that is Rs. 40,00,000. Since the aggregate expenditure of Rs. 20,00,000 is below Rs. 40,00,000, the full spread of Rs. 4,00,000 a year is available.
Example 3 - An Indian company opts to measure the ceiling by capital employed in the business. If the aggregate of issued share capital, debentures and long-term borrowings shown in the books on the last day of the relevant tax year is Rs. 1,00,00,000, the ceiling is 5% of that, namely Rs. 5,00,000, so expenditure of Rs. 30,00,000 can be spread only to the extent of Rs. 5,00,000 over the five years.', 'Expect a computation: identify the qualifying expenditure, divide it by five, apply the 5% ceiling of cost of project or capital employed, then check the year from which the five years run. The traps are taking the ceiling as 5% of the expenditure, forgetting the audit-report condition for a person other than a company, and missing the amalgamation and demerger continuity rule.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (522, 6, 'Sec 45', 'Expenditure on scientific research.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. A deduction is allowed for capital expenditure, not on the acquisition of land acquired as such or as part of any property, and for revenue expenditure, incurred on scientific research related to the business of the assessee, subject to the provisions of the section.
2. Salary to an employee engaged in scientific research and purchase of materials used in such research, incurred within three years immediately preceding the commencement of business and certified by the prescribed authority, are deductible and are deemed incurred in the tax year in which the business commences.
3. Capital expenditure incurred within the three years immediately preceding the commencement of business is deemed incurred in the tax year in which the business commences.
4. A company engaged in the business of bio-technology, or in the manufacture or production of any article or thing not specified in Schedule XIII, is allowed a deduction for expenditure on scientific research, other than the cost of any land or building, on an in-house research and development facility approved by the prescribed authority, subject to prescribed conditions and documents.
5. For a company in drugs and pharmaceuticals, expenditure on scientific research includes expenditure on clinical drug trial, on obtaining approval from a regulatory authority under a Central, State or Provincial Act, and on filing an application for a patent under the Patents Act, 1970.
6. A deduction is allowed for sums paid to a research association, a university, college or institution for scientific research or for social science or statistical research, to a company registered in India whose main object is scientific research and development and which is approved in the prescribed manner, or to a national laboratory, a university, an Indian Institute of Technology or a specified person, with a specific direction that the sum be used for scientific research under an approved programme.
7. The deduction is not to be denied merely on the ground that the approval granted to the donee, or the approval of the programme, is withdrawn after the payment.
8. Where a deduction is allowed in respect of expenditure represented wholly or partly by an asset, no deduction is allowed under section 33(3) for that asset for the same or any other tax year; expenditure under sub-section (2)(i) and sums under sub-section (3)(c) cannot be allowed under any other provision of the Act; and questions whether an activity constitutes scientific research are referred to the Central Government or the prescribed authority, whose decision is final.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 45 R&D: revenue & capital (no land), 3-yr pre-start, approved in-house (no land/bldg), pharma trials/patent, donee grants.', 78, '45. (1)(a) A deduction shall be allowed for any expenditure, being in the
nature of—
(i)	capital expenditure, but not on acquisition of land which is acquired as
such or as part of any property; or
(ii)	revenue expenditure,
incurred on scientific research related to the business of the assessee subject to
provisions of this section.
(b) A deduction shall also be allowed under this sub-section in respect of the
aggregate of expenditure (not being in the nature of capital expenditure), related
to business, incurred on—
(i)	salary to an employee engaged in such scientific research; or
(ii)	purchase of materials used in such scientific research,
where such expenditure is incurred within three years immediately preceding the
commencement of business, to the extent certified by the prescribed authority as
incurred on such research and such expenditure shall be deemed to have been
incurred in the tax year in which the business is commenced.
(c) For the purposes of this sub-section, the aggregate of capital expenditure
incurred within three years immediately preceding the commencement of busi­
ness shall be deemed to have been incurred in the tax year in which the business
is commenced.
(2)(i) A deduction shall be allowed in respect of any expenditure on scientific
research incurred (not being expenditure in the nature of cost of any land or build-
ing) by a company engaged in the business of—
(A)	bio-technology; or
(B)	manufacture or production of any article or thing, which is not specified
in Schedule XIII,
on in-house research and development facility as approved by the prescribed
authority, subject to the conditions and manner, as may be prescribed.
(ii) No deduction shall be allowed under this sub-section to a company approved
under sub-section (3)(b)(ii).
(iii) No deduction shall be allowed in respect of the expenditure mentioned in
clause (i) under any other provision of this Act.
(iv) The expenditure under clause (i) shall be allowed subject to such conditions
and on furnishing of documents in such form and manner, as may be prescribed.
(v) For the purposes of this sub-section, “expenditure on scientific research”, in
relation to drugs and pharmaceuticals, shall include expenditure incurred on clini­
cal drug trial, obtaining approval from any regulatory authority under any Central
Act or State Act or Provincial Act and filing an application for a patent under the
Patents Act, 1970 (39 of 1970).
(3) A deduction shall be allowed for any sum, paid to—
(a)
(i)	a research association having the object of undertaking scientific
research or to a University, college or institution to be used for
scientific research; or
(ii)	a research association having the object of undertaking research
in social science or statistical research or to a University, college
or institution to be used for research in social science or statistical
research;
(b)	a company which is—
(i)	registered in India having the main object of scientific research
and development; and
(ii)	approved by such authority, for the purposes of this clause in such
manner and subject to such conditions, as may be prescribed;
(c)
(i)	a national laboratory; or
(ii)	a University; or
(iii)	an Indian Institute of Technology; or
(iv)	a specified person,
with a specific direction that the said sum shall be used for scientific research
undertaken under a programme approved in this behalf by the prescribed
authority.
(4) For the purposes of sub-section (3),—
(a)	the expenditure shall be allowed subject to such conditions and on fur­
nishing of documents in such form and manner, as may be prescribed;
and
(b)	in respect of clause (a) of the said sub-section, only such association,
University, college or other institution shall be eligible for deduction,
which for the time being is approved in the manner and subject to such
conditions, as may be prescribed, and is specified by the Central
Government, by notification.
(5) The deduction for any sum under sub-section (3) shall not be denied merely on
the ground that subsequent to the payment of such sum by the assessee, the approval
granted to such entities or the programme undertaken by entities as mentioned in
sub-section (3)(c), has been withdrawn.
(6) Where a deduction is allowed for any tax year under this section in respect of
expenditure, represented wholly or partly by an asset, no deduction shall be allowed
under section 33(3) for the same or any other tax year in respect of that asset.
(7) The provisions of section 33(11) in respect of depreciation shall apply in relation
to deductions allowable for capital expenditure under sub-section (1).
(8) No deduction in respect of the sum mentioned in sub-section (3)(c) shall be
allowed under any other provision of this Act.
(9) If any question arises under this section as to whether, and if so, to what extent
any activity constitutes or constituted scientific research, or any asset is or was being
used, for scientific research, the Board shall refer the question to—
(a)	the Central Government, when such question relates to any activity under
sub-section (3)(a), and its decision shall be final;
(b)	the prescribed authority, when such question relates to any other activity
other than the activity specified in clause (a), whose decision shall be
final.
(10) When an amalgamating company, in a scheme of amalgamation, sells or
otherwise transfers to the amalgamated company (being an Indian company) any
asset representing capital expenditure on scientific research, the provisions of this
section shall apply to the amalgamated company as they would have applied to
the amalgamating company if the latter had not so sold or otherwise transferred
the asset.
(11) For the purposes of this section,—
(a)	“National Laboratory” means a scientific laboratory functioning at
the national level under the aegis of the Indian Council of Agricultural
Research, the Indian Council of Medical Research, the Council of Scientific
and Industrial Research, the Defence Research and Development Organi­
sation, the Department of Electronics, the Department of Bio-Technology
or the Department of Atomic Energy and which is approved as a National
Laboratory by such authority and in such manner, as may be prescribed;
(b)	“salary” has the meaning assigned to it in section 16 read with section
18 subject to the following modifications:
(i)	in section 16, clauses (e) and (j) shall be omitted;
(ii)	in section 18, the references to “assessee” shall be construed as
references to “empl
[... provision continues in the bare Act ...]', false, null, 'What it does: it allows a deduction for expenditure on scientific research related to the business, whether of a capital or a revenue nature, subject to the conditions of the section.
Who it binds: an assessee carrying on scientific research; a company in bio-technology, or in manufacture or production of an article or thing not specified in Schedule XIII, for expenditure on an approved in-house research and development facility; and any assessee paying sums to the institutions listed in sub-section (3).
When it bites: when the expenditure is incurred, and for the pre-commencement period, when it is incurred within three years immediately preceding the commencement of the business and certified by the prescribed authority.
What happens: revenue and capital expenditure incurred before commencement are both deductible, and are deemed incurred in the tax year in which the business commences.
Land is outside: capital expenditure on acquisition of land acquired as such or as part of any property is not covered, and the in-house research deduction excludes the cost of any land or building.
The bar: the same expenditure cannot be claimed under any other provision of the Act, and where the deduction is represented by an asset, no depreciation deduction is available for that asset.
If the approval of the donee or of the programme is withdrawn later, the deduction is not denied on that ground alone, and disputes on whether an activity is scientific research go to the Central Government or the prescribed authority, whose decision is final.', 'Example 1 - A company starts a business and, in the three years immediately preceding commencement, spent Rs. 6,00,000 on salaries of research staff and Rs. 4,00,000 on materials used in research, certified by the prescribed authority. The aggregate of Rs. 10,00,000 is deemed incurred in the tax year in which the business commences and is deductible in that year.
Example 2 - A bio-technology company incurs expenditure of Rs. 30,00,000 on an in-house research and development facility approved by the prescribed authority. The expenditure of Rs. 30,00,000 is deductible under sub-section (2)(i), but the same expenditure cannot be allowed under any other provision of the Act, and if the asset carries that deduction, no depreciation deduction is available for it.
Example 3 - For a company in drugs and pharmaceuticals, expenditure of Rs. 12,00,000 on a clinical drug trial, Rs. 8,00,000 on obtaining approval from a regulatory authority and Rs. 10,00,000 on filing an application for a patent all fall within expenditure on scientific research, Rs. 30,00,000 in all.', 'ICAI tests this section through three limbs: own research expenditure, sums paid to research bodies, and the in-house research deduction for a bio-technology or specified manufacturing company. The traps are claiming the same expenditure twice, forgetting that pre-commencement expenditure must be certified and is deemed incurred in the year of commencement, and missing that an asset on which the deduction is taken cannot also carry depreciation.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (523, 6, 'Sec 46', 'Capital expenditure of specified business.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. An assessee, at his option, is allowed a deduction of the whole of the capital expenditure incurred wholly and exclusively for the purposes of any specified business carried on by him during the tax year in which the expenditure is incurred.
2. Where the expenditure is incurred prior to the commencement of operations and is capitalised in the books of account as on the date of commencement of operations, it is allowed during the tax year in which the business commences.
3. The section applies to the specified business only if it is not set up by splitting up or the reconstruction of an already existing business.
4. The section applies to the specified business only if it is not set up by the transfer of machinery or plant previously used for any purpose to the specified business.
5. The gas pipeline and infrastructure businesses carry additional conditions of ownership by a company formed and registered in India or a consortium of such companies or an authority, board or corporation, an agreement with the Central or State Government or a local authority, and, for the pipeline business, the specified proportion of total pipeline capacity made available for common carrier use to any person other than the assessee or an associated person.
6. No deduction under the provisions of Chapter VIII-C is allowed in relation to such specified business for the same or any other tax year if a deduction under sub-section (1) is claimed and allowed.
7. Where the deduction under sub-section (1) is claimed and allowed, no deduction in respect of that expenditure is allowed to the assessee under any other section in any tax year or under this section in any other tax year.
8. The section applies to the specified businesses listed in column B of the Table if they commence operations as specified in column C of that Table.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 46 specified biz: whole capex in incurrence year (pre-op on start); new setup, no double claim or Ch VIII-C overlap.', 80, '46.	(1) An assessee, at his option, shall be allowed a deduction of the whole of
the capital expenditure incurred, wholly and exclusively, for the purposes of any
specified business carried on by him during the tax year in which such expenditure
is incurred.
(2) Where the expenditure referred to in sub-section (1) is incurred prior to the
commencement of its operations and such expenditure is capitalised in the books
of account as on the date of commencement of its operations, it shall be allowed
during the tax year in which such business is commenced.
(3) This section shall apply to the specified business fulfilling all of the following
conditions:—
(a)	it is not set up by splitting up, or the reconstruction, of an already existing
business;
(b)	it is not set up by the transfer of machinery or plant previously used for
any purpose to the specified business;
(c)	if the business is of the nature referred to in sub-section (11)(d)(iii)
and such business—
(i)	is owned by a company formed and registered in India under the
Companies Act, 2013 (18 of 2013) or by a consortium of such com­
panies or by an authority or a board or a corporation established
or constituted under any Central Act or State Act;
(ii)	has been approved by the Petroleum and Natural Gas Regulatory
Board established under section 3(1) of the Petroleum and Natural
Gas Regulatory Board Act, 2006 (19 of 2006) and notified by the
Central Government in this behalf;
(iii)	has made not less than such proportion of its total pipeline capacity
as specified by regulations made by the Petroleum and Natural Gas
Regulatory Board established under section 3(1) of the Petroleum
and Natural Gas Regulatory Board Act, 2006 (19 of 2006) availa­
ble for use on common carrier basis by any person other than the
assessee or an associated person; and
(iv)	fulfils any other condition as may be prescribed;
(d)	if the business is of the nature referred to in sub-section (11)(d)(xiv),
such business,—
(i)	is owned by a company registered in India or by a consortium of
such companies or by an authority or a board or corporation or
any other body established or constituted under any Central Act
or State Act;
(ii)	entity referred to in sub-clause (i) has entered into an agreement
with the Central Government or a State Government or a local
authority or any other statutory body for developing or operating
and maintaining or developing, operating and maintaining a new
infrastructure facility.
(4) No deduction shall be allowed under the provisions of Chapter VIII-C in relation
to such specified business for the same or any other tax year, if a deduction under
sub-section (1) is claimed and allowed.
(5) No deduction in respect of the expenditure referred to in sub-section (1) shall
be allowed to the assessee under any other section in any tax year or under this
section in any other tax year, if the deduction has been claimed and allowed to him
under this section.
(6) The provisions of this section shall apply to the specified business referred to in
column B of the Table below if it commences its operations as specified in column
C thereof.
TABLE
Sl.
No.
Nature of specified business
Date of commencement of
operations being on or after
A
B
C', false, null, 'What it does: it lets an assessee, at his option, deduct the whole of the capital expenditure on a specified business in the year in which it is incurred, instead of writing it off over time.
Who it binds: any assessee carrying on a specified business.
When it bites: when capital expenditure is incurred wholly and exclusively for the purposes of the specified business during the tax year; and where it is incurred before operations commence and is capitalised in the books as on the date of commencement, it is allowed in the year the business commences.
Conditions: the business must not be set up by splitting up or reconstruction of an existing business, and must not be set up by the transfer of machinery or plant previously used for any purpose; the gas pipeline and infrastructure businesses carry their own ownership, approval and capacity conditions.
What happens: the whole expenditure is allowed in one go, and the claim is then locked in, with no deduction under Chapter VIII-C for the same or any other year and no further claim for the same expenditure under any other section or again under this section.
Timing: the section applies to the specified businesses listed in the Table if they commence operations on or after the date given in column C of that Table.', 'Example 1 - An assessee sets up a specified business and, before its operations commence, incurs capital expenditure of Rs. 40,00,000, which is capitalised in the books as on the date of commencement of operations. The whole Rs. 40,00,000 is allowed as a deduction in the tax year in which the business commences, even though the money went out before operations started.
Example 2 - The same assessee also claims a deduction under Chapter VIII-C for the year. Once the deduction of Rs. 40,00,000 under sub-section (1) is claimed and allowed, no deduction under Chapter VIII-C is available for that business for the same or any other tax year, and the same expenditure cannot be allowed again under any other section or under this section in any other year.
Example 3 - The assessee proposes to set up the business by transferring machinery and plant that it has already been using. Sub-section (3)(b) blocks this, so the whole-of-expenditure deduction is not available for that business.', 'The question is usually a single-year computation: take the capital expenditure on the specified business, allow it in full in the year of incurrence or in the year the business commences, then show that Chapter VIII-C and any parallel claim fall away. The traps are allowing a part and putting the rest through depreciation, and missing the conditions on how the business must have been set up.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (524, 6, 'Sec 47', 'Expenditure on agricultural extension project and skill development project.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Any expenditure, excluding the cost of any land or building, incurred on an agricultural extension project by any assessee, or on any skill development project by a company, is allowed as a deduction.
2. The deduction is allowed in the tax year in which the expenditure is incurred.
3. The project must be notified by the Board in accordance with the guidelines issued by it.
4. Where a deduction under this section is claimed and allowed for any tax year, no deduction is allowed for that expenditure under any other provision of the Act for the same or any other tax year.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 47 Board-notified projects (no land/bldg): agri extension (any assessee) or skill dev (company); single claim only.', 82, '47.	(1) Any expenditure (excluding cost of any land or building) incurred, on—
(a)	agricultural extension project by any assessee; or
(b)	any skill development project by a company,
shall be allowed as a deduction, in the tax year in which such expenditure is incurred
provided such project is notified by the Board as per the guidelines issued by it.
(2) If a deduction under this section is claimed and allowed for any tax year in
respect of any expenditure referred to in sub-section (1), deduction shall not be
allowed for such expenditure under any other provision of this Act for the same or
any other tax year.
Tea development account, coffee development account and rubber
development account.', false, null, 'What it does: it allows the full expenditure on an agricultural extension project, and on a skill development project run by a company, as a deduction in the year the expenditure is incurred.
Who it binds: any assessee for an agricultural extension project, and a company for a skill development project.
When it bites: in the tax year in which the expenditure is incurred, and only if the project has been notified by the Board in accordance with the guidelines issued by it.
What is outside: the cost of any land or building is excluded from the expenditure.
What happens: the deduction is allowed in full, in the year of expenditure, with no amortisation over years.
The carve-out: once the deduction is claimed and allowed, the same expenditure cannot be deducted under any other provision of the Act for the same or any other tax year.
Beyond the notification and the exclusion of land and building, there is no other condition stated in the section.', 'Example 1 - A company incurs expenditure of Rs. 25,00,000 on a skill development project that the Board has notified in accordance with its guidelines. The whole Rs. 25,00,000 is deductible in the tax year in which the expenditure is incurred.
Example 2 - An assessee spends Rs. 8,00,000 on an agricultural extension project notified by the Board, but the amount includes Rs. 2,00,000 towards the cost of a building. The cost of the building is excluded, so the deduction is Rs. 6,00,000 in that year.
Example 3 - The same assessee shows the project expenditure of Rs. 6,00,000 as a business expense in the books and tries to claim it again under the general provisions. Once the deduction under this section is claimed and allowed, no deduction for that expenditure is available under any other provision for the same or any other tax year.', 'This is a short-answer provision: state the conditions for the deduction and the year of the claim. The traps are claiming the cost of land or building, claiming the deduction without the notification by the Board, and then claiming the same expenditure again under the general provisions.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (525, 6, 'Sec 48', 'Tea development account, coffee development account and rubber development account.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. An assessee carrying on the business of growing and manufacturing tea or coffee or rubber in India is allowed a deduction on the basis of deposits into the special account or the deposit account, computed as per the provisions of Schedule IX.
2. Any amount withdrawn or utilised or released from those accounts at the time of closure or otherwise is charged to tax as per the provisions of Schedule IX.
3. Where any asset acquired under the special scheme or the deposit scheme referred to in Schedule IX is sold or otherwise transferred in any tax year, it is charged to tax in accordance with the provisions of that Schedule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 48 tea/coffee/rubber (Sch IX): deduct deposits into special account; withdrawals, releases or asset transfers are taxed.', 84, '48.	(1) Where an assessee is carrying on business of growing and manufac-
turing tea or coffee or rubber in India, such assessee shall be allowed a
deduction on the basis of deposits into the special account or deposit account
and computed as per the provisions of the Schedule IX.
(2) Any amount withdrawn or utilised or released from the aforesaid accounts at
the time of closure or otherwise shall be charged to tax as per the provisions of the
Schedule IX.
(3) Where any asset acquired as per the special scheme or the deposit scheme, as
referred to in the Schedule IX, is sold or otherwise transferred in any tax year, it
shall be charged to tax in accordance with the provisions of the said Schedule.
Site Restoration Fund.', false, null, 'What it does: it gives a deduction for deposits made by a tea, coffee or rubber business into the special account or the deposit account, on the basis laid down by Schedule IX.
Who it binds: an assessee carrying on the business of growing and manufacturing tea or coffee or rubber in India.
When it bites: on the deposit made into the account, the deduction being computed as per Schedule IX.
What happens on closure: any amount withdrawn, utilised or released from those accounts at the time of closure or otherwise is charged to tax as per Schedule IX.
What happens on disposal: where an asset acquired under the special scheme or the deposit scheme referred to in Schedule IX is sold or otherwise transferred in a tax year, it is charged to tax in accordance with that Schedule.
The point to hold on to: the deposit deduction and the charge on withdrawal work as a pair, so money taken out of the account does not stay outside charge.
Beyond the Schedule IX rules, the section adds nothing of its own.', 'Example 1 - An assessee growing and manufacturing tea in India deposits Rs. 12,00,000 into the tea development account during the year. The deduction is allowed on the basis of the deposit, computed as per Schedule IX, and the amount is shown as the deduction in the return for that year.
Example 2 - The same assessee closes down the tea business and withdraws Rs. 3,00,000 from the account. The withdrawn amount is charged to tax as per the provisions of Schedule IX, so it does not stay outside charge.
Example 3 - An asset of Rs. 7,00,000 bought under the deposit scheme is sold during the year. The asset is charged to tax in accordance with Schedule IX, and the assessee cannot treat the sale as an ordinary business receipt and leave it there.', 'ICAI asks you to set out the three steps: the deposit that gives the deduction, the charge on withdrawal or release, and the charge on the sale of an asset bought under the scheme. The trap is treating the deposit as a permanent deduction and forgetting that money withdrawn at closure and assets sold under the scheme both come back into charge as per Schedule IX.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (526, 6, 'Sec 49', 'Site Restoration Fund.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. An assessee carrying on a business of prospecting for, extracting or producing petroleum or natural gas, or both, in India, and having an agreement with the Central Government for this business, is allowed a deduction on the basis of deposit to a special account or site restoration account, computed as per the provisions of Schedule X.
2. Any amount withdrawn or transferred from those accounts at the time of closure or otherwise is charged to tax in the year in which the amount is transferred or withdrawn, as per the provisions of Schedule X.
3. Where any asset acquired under the special scheme or the deposit scheme referred to in Schedule X is sold or otherwise transferred in any tax year, it is charged to tax in accordance with the provisions of that Schedule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 86, '49.	(1) An assessee carrying on a business of prospecting, extracting, or producing
petroleum or natural gas, or both, in India, and who has an agreement with
the Central Government for this business, shall be allowed a deduction on the basis
of deposit to special account or site restoration account and computed as per the
provisions of the Schedule X.
(2) Any amount withdrawn or transferred from the aforesaid accounts at the time
of closure or otherwise shall be charged to tax in the year in which the amount is
transferred or withdrawn as per the provisions of the Schedule X.
(3) Where any asset acquired as per the special scheme, or the deposit scheme, as
referred to in Schedule X, is sold or otherwise transferred in any tax year, it shall
be charged to tax in accordance with the provisions of the said Schedule.
Special provision in case of trade, profession or similar association.', false, null, 'What it does: it allows a deduction for deposits into a special account or a site restoration account by a petroleum or natural gas business, computed as per Schedule X.
Who it binds: an assessee carrying on the business of prospecting for, extracting or producing petroleum or natural gas, or both, in India, who has an agreement with the Central Government for that business.
When it bites: on the deposit made into the account, the deduction following Schedule X.
What happens on closure or release: any amount withdrawn or transferred from the accounts at the time of closure or otherwise is charged to tax in the year in which the amount is transferred or withdrawn, as per Schedule X.
What happens on disposal: where an asset acquired under the special scheme or the deposit scheme referred to in Schedule X is sold or otherwise transferred in any tax year, it is charged to tax in accordance with that Schedule.
The condition to watch: the agreement with the Central Government is what brings the assessee within the section.
Beyond the three limbs and Schedule X, the section states no other exception.', 'Example 1 - An assessee prospecting for and producing petroleum in India under an agreement with the Central Government deposits Rs. 20,00,000 into the site restoration account. The deduction is allowed on the basis of the deposit, computed as per Schedule X.
Example 2 - The business is closed and Rs. 5,00,000 is transferred out of the site restoration account in that year. The amount transferred is charged to tax in the year in which it is transferred, as per Schedule X.
Example 3 - A drilling asset of Rs. 9,00,000 acquired under the special scheme is sold during the year and the sale proceeds of Rs. 11,00,000 are credited to the business. The asset is charged to tax in accordance with Schedule X, so the assessee cannot leave the sale as an ordinary business receipt.', 'Expect a three-step answer: the deposit that is deductible, the charge on withdrawal or transfer in the year of the transfer, and the charge on the sale of an asset bought under the scheme. The traps are missing that the agreement with the Central Government is a condition, and mixing up this section with the tea, coffee and rubber accounts in the preceding section.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (527, 6, 'Sec 50', 'Special provision in case of trade, profession or similar association.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. If, during the tax year, the amount received by a specified association from its members falls short of the expenditure incurred by the association solely for the protection or advancement of the common interest of its members, the amount so falling short is allowed as a deduction from the income of the association under the head Profits and gains of business or profession, and the remaining amount, if any, is allowed as a deduction from its income under any other head.
2. A specified association means any trade, professional or similar association not covered in Schedule III, Table Sl. No. 24, whose income or its part is not distributed to its members, other than as grants to any associations or institutions affiliated to it.
3. The amount received from members includes any amount by way of subscription or otherwise, and does not include remuneration received by the association for rendering any specific services to such members.
4. The expenditure excludes any expenditure deductible under another provision of the Act and any capital expenditure.
5. The effect of the provisions of the Act relating to carry forward and set off of brought forward losses or allowances is to be given before allowing the deduction under sub-section (1).
6. The maximum allowable deduction under this section cannot exceed 50% of the total income computed before allowing the deduction.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 50 trade assoc. shortfall (exp > member receipts): deduct after b/f losses, capped at 50% of total income pre-deduction.', 88, '50.	(1) Irrespective of anything to the contrary contained in this Act, if, during
the tax year, the amount received by a specified association from its members
falls short of the expenditure incurred by such association solely for the protection
or advancement of common interest of its members, then the amount so falling
short shall be allowed as deduction from the income of such association under the
head “Profits and gains of business or profession” and the remaining amount, if
any, shall be allowed deduction from its income under any other head.
(2) For the purposes of sub-section (1),—
(a)	“specified association” means any trade, professional or similar associ­
ation, not covered in Schedule III (Table: Sl. No. 24), whose income or
its part is not distributed to its members (other than as grants to any
associations or institutions affiliated to it);
(b)	the amount received by the specified association from its members shall
include amount by way of subscription or otherwise, and shall not include
any remuneration received by the association for rendering any specific
services to such members;
(c)	expenditure incurred by specified association shall not include—
(i)	expenditure deductible under any other provision of this Act; and
(ii)	any capital expenditure.
(3) The effect of other provisions of this Act relating to carry forward and set off
of brought forward losses or allowances shall be given before allowing deduction
under sub-section (1).
(4) The maximum allowable deduction under this section shall not exceed 50% of
the total income as computed before allowing deduction under this section.
Amortisation of expenditure for prospecting certain minerals.', false, null, 'What it does: it lets a trade, professional or similar association deduct the shortfall between what it receives from its members and what it spends for the common interest of those members.
Who it binds: a specified association, meaning a trade, professional or similar association not covered in Schedule III, Table Sl. No. 24, whose income or its part is not distributed to its members, other than as grants to affiliated associations or institutions.
When it bites: in a tax year in which the amount received from members falls short of the expenditure incurred solely for the protection or advancement of the common interest of the members.
What is measured: the amount received from members includes subscriptions or other receipts but not remuneration for rendering specific services to members, and the expenditure excludes anything deductible under another provision of the Act and any capital expenditure.
What happens: the shortfall is deductible under Profits and gains of business or profession, and any remaining amount is deductible from the income of the association under any other head.
Order and ceiling: brought forward losses and allowances are given effect first, and the maximum deduction is 50% of the total income computed before allowing it.
The exception: an association that distributes its income to its members, or one covered in Schedule III, is outside the section.', 'Example 1 - An association receives Rs. 40,00,000 from its members by way of subscriptions and spends Rs. 55,00,000 solely for the protection of the common interest of its members, with no capital expenditure and nothing deductible under another provision. The shortfall is Rs. 55,00,000 - Rs. 40,00,000 = Rs. 15,00,000, deductible under Profits and gains of business or profession.
Example 2 - In the same case, if the total income of the association computed before this deduction is Rs. 20,00,000, the deduction is restricted to 50% of that, that is Rs. 10,00,000, and Rs. 5,00,000 of the shortfall of Rs. 15,00,000 is not allowed. Brought forward losses and allowances are given effect before this deduction.
Example 3 - The association also receives Rs. 2,00,000 as remuneration for rendering specific services to members. That amount is excluded from the amount received from members, so the receipts for the shortfall computation are Rs. 38,00,000 and the shortfall becomes Rs. 55,00,000 - Rs. 38,00,000 = Rs. 17,00,000.', 'ICAI usually asks you to compute the shortfall and then apply the ceiling. The traps are counting remuneration for services as receipts from members, forgetting to exclude capital expenditure and amounts deductible elsewhere from the expenditure, and missing the limit of 50% of total income and the order in which brought forward losses are given effect.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (528, 6, 'Sec 51', 'Amortisation of expenditure for prospecting certain minerals.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. An Indian company, or a person other than a company who is resident in India, engaged in operations relating to prospecting for, or extraction or production of, any mineral, is allowed a deduction of an amount equal to one-tenth of the qualifying expenditure in each of the relevant tax years.
2. The qualifying expenditure is that incurred at any time during the year of commercial production and any one or more of the four tax years immediately preceding that year, wholly and exclusively on operations relating to prospecting for minerals or groups of associated minerals specified in Part A or Part B of Schedule XII, or on the development of a mine or other natural deposit.
3. The expenditure is reduced by any expenditure met directly or indirectly by any other person or authority, and by any sale, salvage, compensation or insurance moneys realised in respect of property or rights brought into existence by the expenditure.
4. Excluded from the expenditure are expenditure on acquiring the site of the source of the mineral or rights in or over that site, expenditure on acquiring the deposits or rights in or over them, and expenditure of a capital nature on buildings, machinery, plant or furniture for which depreciation is admissible under section 33.
5. The deduction for a relevant tax year is one-tenth of the expenditure as reduced, or the amount sufficient to reduce to nil the income of that year arising from the commercial exploitation of the mine or deposit, whichever is less.
6. An instalment not fully allowed is carried forward to the subsequent tax year and may continue to carry forward, but not beyond the tenth tax year from the year in which commercial production began; the relevant tax years are the ten tax years beginning with that year.
7. A person other than a company or a co-operative society can claim only if the accounts for the tax years in which the expenditure is incurred carry an audit by an accountant before the specified date referred to in section 63 and the audit report is furnished for the first tax year in which the deduction is claimed.
8. If the undertaking is transferred before the ten years are over in a scheme of amalgamation or demerger to another Indian company, no deduction is allowed to the amalgamating or demerged company for the year of the transfer and the section continues to apply to the amalgamated or resulting company; and the same expenditure cannot be allowed under any other provision of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 51 minerals (Sch XII): 1/10 over 10 yrs (prod. + 4 prior yrs); excludes site/deposit/depreciable; capped at mine income.', 90, '51.	(1) An assessee, being an Indian company or a person (other than a company)
who is resident in India, who is engaged in any operations relating to pros­
pecting for, or extraction or production of, any mineral, shall be allowed a deduc­
tion of an amount equal to one-tenth of the amount of expenditure referred to in
sub-section (2), in each of the relevant tax years.
(2) The expenditure referred to in sub-section (1) is the expenditure incurred by
the assessee at any time during the year of commercial production and any one or
more of the four tax years immediately preceding that year, wholly and exclusively
on any operations relating to prospecting for any mineral or group of associated
minerals specified in Part A or Part B, respectively, of the Schedule XII or on the
development of a mine or other natural deposit of any such mineral or group of
associated minerals.
(3) The expenditure under sub-section (2) shall be reduced by such expenditure
which is met directly or indirectly by any other person or authority and any sale,
salvage, compensation or insurance moneys realised by the assessee in respect of
any property or rights brought into existence as a result of the expenditure.
(4) The following expenditure shall be excluded from the expenditure referred to
in sub-section (2):—
(a)	any expenditure on the acquisition of the site of the source of any mineral
or group of associated minerals referred to in the said sub-section or of
any rights in or over such site; or
(b)	any expenditure on the acquisition of the deposits of such mineral or
group of associated minerals or of any rights in or over such deposits;
or
(c)	any expenditure of a capital nature in respect of any building, machinery,
plant or furniture for which allowance by way of depreciation is admis­
sible under section 33.
(5) The deduction to be allowed under sub-section (1) for any relevant tax year
shall be—
(a)	an amount equal to one-tenth of the expenditure specified in sub-section
(2) as reduced by the expenditure mentioned in sub-sections (3) and (4)
(such one-tenth being herein referred to as the instalment); or
(b)	such amount as is sufficient to reduce to nil the income (as computed
before making the deduction under this section) of that tax year arising
from the commercial exploitation [whether or not such commercial
exploitation is as a result of the operations or development referred to
in sub-sections (2) and (3)] of any mine or other natural deposit of the
mineral or any one or more of the minerals in a group of associated
minerals under this section in respect of which the expenditure was
incurred,
whichever is less.
(6) If any part of the instalment for a relevant tax year is not fully allowed, it shall
be carried forward to the subsequent tax year, becoming part of the instalment of
that tax year and such carrying forward may continue for each following tax year,
but no instalment shall be carried forward beyond the tenth tax year from the tax
year in which commercial production began.
(7) Where the assessee is a person other than a company or a co-operative society,
no deduction shall be admissible under sub-section (1) unless,—
(a)	the accounts of the assessee for the tax year or years in which the
expenditure specified in sub-section (2) are incurred have been audited
by an accountant, before the specified date referred to in section 63; and
(b)	the assessee furnishes for the first tax year in which the deduction under
this section is claimed, the report of such audit, by such date, in such form
and duly signed and verified by such accountant, as may be prescribed.
(8) If an undertaking of an Indian company, entitled for deduction under sub-
section (1), is transferred before ten years specified in the said sub-section in a
scheme of amalgamation or demerger, to another Indian company, then,—
(a)	no deduction shall be allowed to the amalgamating or demerged company
for the year in which such amalgamation or demerger takes place; and
(b)	all the provisions of this section shall continue to apply to the amalgamated
or resulting company as it would have applied to the amalgamating or
demerged company, as if the amalgamation or demerger had not taken
place.
(9) If a deduction under this section is claimed and allowed for any tax year in
respect of any expenditure referred to in sub-section (2), deduction shall not be
allowed for such expenditure under any other provision of this Act for the same or
any other tax year.
(10) For the purposes of this section,—
(a)	“operation relating to prospecting” means any operation undertaken for
the purposes of exploring, locating or proving deposits of any mineral and
includes any such operation which proves to be infructuous or abortive;
(b)	“year of commercial production” means the tax year in which as a result
of any operation relating to prospecting, commercial production of any
mineral or any one or more of the minerals in a group of associated
minerals specified in Part A or Part B, respectively, of Schedule XII,
commences;
(c)	“relevant tax years” means the ten tax years beginning with the year of
commercial production.
Amortisation of expenditure for telecommunications services, amalgamation,
demerger, scheme of voluntary retirement, etc.', false, null, 'What it does: it amortises the cost of prospecting for minerals, allowing a deduction of one-tenth of the qualifying expenditure in each of the ten tax years beginning with the year of commercial production.
Who it binds: an Indian company, or a person other than a company who is resident in India, engaged in operations relating to prospecting for, or extraction or production of, any mineral.
When it bites: the expenditure must be incurred wholly and exclusively on prospecting operations or on development of a mine or other natural deposit, during the year of commercial production or any one or more of the four tax years immediately preceding it.
What is adjusted: the expenditure is reduced by any part met by another person or authority and by sale, salvage, compensation or insurance moneys, and expenditure on acquiring the site or the deposits and capital expenditure on buildings, machinery, plant or furniture carrying depreciation under section 33 is excluded.
How much each year: one-tenth of the admissible expenditure, or the amount sufficient to reduce to nil the income of that year from commercial exploitation of the deposit, whichever is less.
Carry forward: an unallowed part of the instalment carries forward, but not beyond the tenth tax year from the year commercial production began.
Conditions: a person other than a company or a co-operative society must have an audit of the accounts and furnish the audit report with the first claim, and on amalgamation or demerger before ten years the section continues for the amalgamated or resulting company.', 'Example 1 - An assessee incurred expenditure of Rs. 2,00,00,000 wholly and exclusively on prospecting operations during the year of commercial production and the four tax years immediately preceding it. Rs. 20,00,000 of this was realised as insurance money on property brought into existence by the expenditure, so the admissible expenditure is Rs. 2,00,00,000 - Rs. 20,00,000 = Rs. 1,80,00,000. The instalment is one-tenth of that, Rs. 18,00,000, allowed in each of the ten relevant tax years beginning with the year of commercial production.
Example 2 - In the first relevant tax year the income from commercial exploitation of the deposit is Rs. 12,00,000. The amount sufficient to reduce that income to nil is Rs. 12,00,000, which is less than the instalment of Rs. 18,00,000, so the deduction for the year is Rs. 12,00,000 and the balance of Rs. 6,00,000 is carried forward to the next tax year.
Example 3 - The assessee had also incurred expenditure of Rs. 50,00,000 on acquiring the site of the mineral deposit. That expenditure is excluded, so it does not enter the pool from which the one-tenth instalment is computed.', 'The section is examined as a pool and spread computation: build the admissible expenditure pool, deduct what is met by others and what is excluded, take one-tenth subject to the income limitation, then carry forward the unallowed part within ten years. The traps are forgetting the insurance or salvage reduction, allowing expenditure on acquiring the site or the deposits, and carrying the instalment beyond the tenth tax year.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (529, 6, 'Sec 52', 'Amortisation of expenditure for telecommunications services, amalgamation, demerger, scheme of voluntary retirement, etc.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Where an expenditure of the nature specified in column B of the Table is incurred during the tax year, a deduction, or part of it, is allowed in equal instalments in each of the successive tax years mentioned in column D of the Table.
2. The instalments begin from the initial tax year specified in column C of the Table.
3. The Table sets out the nature of the expenditure in column B, the initial tax year in column C and the number of tax years over which the deduction of the expenditure is allowable in equal instalments in column D.
4. The heading to the section records the expenditure covered as expenditure for telecommunications services, amalgamation, demerger, scheme of voluntary retirement and other items of that kind.
5. Only part of the expenditure is allowable where the Table so provides, so the instalment is not always the whole expenditure divided by the number of years.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 52 Table amortisation (telecom, amalgamation, demerger, VRS): col B nature, col C start year, col D equal instalments.', 92, '52.	(1) Where an expenditure of the nature specified in column B of the Table given
below is incurred during the tax year, a deduction or part thereof shall be
allowed in equal instalments in each of the successive tax years as mentioned in
column D of the said Table, beginning from the initial tax year specified in column
C thereof.
TABLE
Sl.
No.
Nature of expenditure
Initial tax year
Number of tax years
over which deduction of
expenditure is allowable
in equal instalments
A
B
C
D', false, null, 'What it does: it allows the amortisation of expenditure of the kinds listed in its Table, spreading the expenditure over the number of tax years the Table prescribes, in equal instalments.
Who it binds: an assessee who has incurred expenditure of the nature described in column B of the Table, covering expenditure on telecommunications services, on amalgamation, on demerger and on schemes of voluntary retirement.
When it bites: when the expenditure is incurred during the tax year.
How it works: the Table fixes, for each kind of expenditure, the initial tax year from which the deduction begins in column C, and the number of tax years over which the expenditure is allowable in equal instalments in column D.
What happens: the deduction, or part of it, is allowed in equal instalments in each of those successive tax years, starting with the initial tax year in column C.
The limit: only part of the expenditure may be allowable where the Table so provides, so the instalment is not always the whole expenditure spread evenly.
Beyond the Table itself, the section states no other condition.', 'Example 1 - The Table lists an item of expenditure as allowable over five tax years from an initial tax year. If the assessee incurs expenditure of Rs. 30,00,000 of that nature in the tax year, the deduction allowed in equal instalments is Rs. 30,00,000 divided by five, that is Rs. 6,00,000, in each of the five successive tax years beginning with the initial tax year.
Example 2 - The assessee incurred expenditure of Rs. 18,00,000 during the tax year but the initial tax year under column C falls in a later year. The five successive tax years are counted from that initial tax year and not from the year of expenditure, so the first instalment falls in the initial tax year.', 'A question on this section asks you to read the Table, find the initial tax year in column C and the number of years in column D, and then spread the expenditure in equal instalments from the initial tax year. The trap is starting the spread from the year of expenditure instead of the initial tax year, and ignoring that only part of the expenditure may be allowable.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (530, 6, 'Sec 54', 'Business of prospecting for mineral oils.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, '1. Deductions under sub-sections (3) and (4) are allowed while computing the income of an assessee who undertakes a specified oil exploration business, under the head Profits and gains of business or profession.
2. Specified oil exploration business means prospecting for or extraction or production of mineral oils where the Central Government has entered into an agreement with the assessee for the association or participation of the Central Government or any person authorised by it, and that agreement is laid before each House of Parliament.
3. Deductible are, for the period before commercial production, expenditure towards infructuous or abortive exploration in respect of any surrendered area; for the period after commercial production, expenditure on drilling or exploration activities or services and on physical assets used in that connection; and, for the tax year of commencement of commercial production and the succeeding tax years specified in the agreement, expenditure towards depletion of mineral oil in the mining area.
4. The deductions are either in lieu of or in addition to any allowance admissible under the Act, as specified in the agreement, and are computed and made in the manner specified in the agreement, with the other provisions of the Act deemed modified to that extent.
5. On transfer of the business or any interest in it, where A, the proceeds of the transfer so far as they consist of capital sums, is less than C, the expenditure incurred remaining unallowed, the difference C - A is allowed as a deduction in the tax year of the transfer.
6. Where A is greater than C but less than B, the total expenditure incurred in connection with the business or to obtain the interest therein, A - C is the profit chargeable under the head Profits and gains of business or profession for the year of transfer; in any other case only B - C is so chargeable, and no deduction is allowed for the expenditure remaining unallowed in the year of transfer or any subsequent year.
7. If the business or the interest therein is no longer in existence in the year of transfer, the transfer rule applies as if the business were in existence during that year.
8. Where the business or interest is sold or transferred in a scheme of amalgamation or demerger and the amalgamated or resulting entity is an Indian company, the transfer rule does not apply to the amalgamating or demerged company and continues to apply to the amalgamated or resulting company as if the transfer had not taken place.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 94, '54.	(1) Where the assessee undertakes specified oil exploration business, then
deduction specified in sub-sections (3) and (4) shall be allowed while computing
the income under the head “Profits and gains of business or profession”.
(2) For the purposes of this section, “specified oil exploration business” means
business consisting of prospecting for or extraction or production of mineral oils
where the following conditions are fulfilled:—
(a)	the Central Government has entered into an agreement with the assessee;
(b)	such agreement is entered for association or participation of the Central
Government or any person authorised by it; and
(c)	such agreement is laid before each House of Parliament.
(3) The deduction referred to in sub-section (1) shall be—
(a)	for the period before the beginning of commercial production, expend­
iture towards infructuous or abortive exploration incurred in respect of
any surrendered area;
(b)	for the period after the commencement of commercial production,
expenditure (whether before or after such production) in respect of drill­
ing or exploration activities or services or in respect of physical assets
used in that connection;
(c)	for the tax year of commencement of commercial production and such
succeeding tax years as specified in the agreement, towards depletion of
mineral oil in the mining area.
(4) The deductions referred to in sub-section (1) shall be—
(a)	either in lieu of, or in addition to, any allowance admissible under this
Act as specified in the agreement; and
(b)	computed and made in the manner specified in the agreement and the
other provisions of this Act shall be deemed to have been modified to
such extent.
(5) Where the business or any interest therein as referred to in sub-section (1) is
wholly or partly transferred as per the provisions of the agreement, the profit shall
be charged to tax or deduction shall be allowed in the following manner:—
(a)	where A is less than C, then (C–A) shall be allowed as deduction in the
tax year in which such business or interest is transferred;
(b)	where A is greater than C,—
(i)	but less than B, then (A–C) shall be the profit chargeable under the
head “Profits and gains of business or profession” for the tax year
in which such transfer takes place;
(ii)	in any other case, only (B–C) shall be the profit chargeable under
the said head for the tax year in which such transfer takes place;
and
(iii)	no deduction shall be allowed for the expenditure incurred remain­
ing unallowed in the tax year in which such transfer takes place or
any subsequent tax year,
where,—
A = proceeds of the transfer (so far as they consist of capital sums);
B = total amount of expenditure incurred in connection with the business
or to obtain interest therein;
C = amount of expenditure incurred remaining unallowed.
(6) If the business or interest therein is no longer in existence in the year of trans­
fer, the provisions of sub-section (5) shall apply as if such business is in existence
during the said year.
(7) Where the business or interest therein is sold or otherwise transferred in a scheme
of amalgamation or demerger and the amalgamated entity or the resulting entity
being an Indian company, then the provisions of sub-section (5) shall—
(a)	not apply to the amalgamating or demerged company; and
(b)	continue to apply to the amalgamated or resulting company as it would
have applied to the amalgamating or demerged company as if the transfer
had not taken place.
Insurance business.', false, null, 'What it does: it allows specified deductions for an oil exploration business while computing income under Profits and gains of business or profession, on the terms of the agreement with the Central Government.
Who it binds: an assessee carrying on a specified oil exploration business, that is prospecting for or extraction or production of mineral oils.
When it bites: only where the Central Government has entered into an agreement with the assessee for the association or participation of the Central Government or a person authorised by it, and that agreement has been laid before each House of Parliament.
What is deductible: before commercial production, expenditure on infructuous or abortive exploration in a surrendered area; after commercial production, expenditure on drilling or exploration activities or services and on the physical assets used in that connection; and depletion of mineral oil in the mining area for the year of commencement of commercial production and the succeeding years specified in the agreement.
How it is computed: the deductions are either in lieu of or in addition to any allowance admissible under the Act, as specified in the agreement, which also governs the manner of computation.
On transfer: if the capital proceeds A are below the unallowed expenditure C, the difference is deductible in the year of transfer; if A is above C but below the total expenditure B, A less C is chargeable as profit in that year, and in any other case only B less C is so chargeable.
The exception: where the transfer is part of a scheme of amalgamation or demerger and the resulting entity is an Indian company, the rule does not apply to the amalgamating or demerged company and continues for the resulting company.', 'Example 1 - An assessee sells its oil exploration interest for capital proceeds A of Rs. 20,00,000. Total expenditure incurred in connection with the business is B = Rs. 1,00,00,000 and the expenditure remaining unallowed is C = Rs. 50,00,000. Since A is less than C, the difference of Rs. 30,00,000 is allowed as a deduction in the tax year in which the transfer takes place.
Example 2 - On the same facts, if the capital proceeds A were Rs. 60,00,000, then A is more than C but less than B, so the profit chargeable under Profits and gains of business or profession for the year of transfer is A - C = Rs. 10,00,000, and no deduction is allowed for the expenditure remaining unallowed in that year or any subsequent year.
Example 3 - If the capital proceeds A were Rs. 1,20,00,000, that is more than B, then in any other case only B - C = Rs. 50,00,000 is chargeable as profit in the year of transfer.', 'ICAI sets this as a three-part question: whether the assessee qualifies under the Central Government agreement laid before Parliament, which expenditure is deductible in which period, and then the transfer computation with A, B and C. The traps are missing the requirement that the agreement be laid before each House, and reading the transfer rule as if profit and deduction could both be taken in the same year.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (531, 6, 'Sec 55', 'Insurance business.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 55.Irrespective of anything to the contrary contained in the provisions of
this Act for computing income under the head “Income from house property”,
“Capital gains” or “Income from other sources”, or in section 390(5) and (6), or
in sections 26 to 54, the profits and gains of any business of insurance, including
any such business carried on by a mutual insurance company or by a co-operative
society, shall be computed as per the provisions of Schedule XIV.
Special provision in case of interest income of specified financial institutions., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 55: Insurance skips HP, CG, IFOS, 26-54 & 390(5)-(6); follow Schedule XIV only.', 96, '55.Irrespective of anything to the contrary contained in the provisions of
this Act for computing income under the head “Income from house property”,
“Capital gains” or “Income from other sources”, or in section 390(5) and (6), or
in sections 26 to 54, the profits and gains of any business of insurance, including
any such business carried on by a mutual insurance company or by a co-operative
society, shall be computed as per the provisions of Schedule XIV.
Special provision in case of interest income of specified financial institutions.', false, null, 'What it does — Overrides normal computation rules and puts profits and gains of any insurance business into a dedicated statutory code under Schedule XIV.
Who it binds — Any assessee carrying on any business of insurance, including a mutual insurance company or a co-operative society carrying on insurance business.
When it bites — Whenever profits and gains of an insurance business are being computed for a tax year under the Income-tax Act, 2025.
What happens — Normal computation provisions for Income from house property, Capital gains, Income from other sources, sections 390(5) and (6), and sections 26 to 54 do not apply; income is computed strictly as per Schedule XIV.
The exception / carve-out — No separate carve-out appears in section 55 itself; Schedule XIV governs exclusively irrespective of anything to the contrary in the overridden provisions.', 'Example 1 — A mutual insurance company earns rental and capital receipts in Tax Year 2026-27 alongside its insurance operations. Under section 55, it cannot compute those receipts separately under Income from house property, Capital gains, or sections 26 to 54; its entire insurance business profit must be computed under Schedule XIV.', 'ICAI tests whether students wrongly apply normal PGBP sections 26 to 54, house property, capital gains, or IFOS rules to an insurance company or co-operative society. The trap is missing that section 55 overrides sections 390(5) and (6) too.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (532, 6, 'Sec 56', 'Special provision in case of interest income of specified financial institutions.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 56.(1) Irrespective of anything to the contrary contained in this Act, the
interest income in relation to bad or doubtful debts of a specified financial
institution shall be chargeable to tax under the head “Profits and gains of business
or profession” in the tax year in which such interest is—
(a)	credited to the profit and loss account; or
(b)	actually received,
whichever is earlier.
(2) For the purposes of this section,—
(a)	“specified financial institution” means—
(i)	a public financial institution; or
(ii)	a scheduled bank; or
(iii)	a co-operative bank, other than—
(A)	a primary agricultural credit society; or
(B)	a primary co-operative agricultural and rural development
bank; or
(iv)	a State Financial Corporation; or
(v)	a State Industrial Investment Corporation; or
(vi)	any such cla, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 56: NPA interest taxed at credit to P&L or receipt, whichever is earlier; PACS excluded.', 98, '56.(1) Irrespective of anything to the contrary contained in this Act, the
interest income in relation to bad or doubtful debts of a specified financial
institution shall be chargeable to tax under the head “Profits and gains of business
or profession” in the tax year in which such interest is—
(a)	credited to the profit and loss account; or
(b)	actually received,
whichever is earlier.
(2) For the purposes of this section,—
(a)	“specified financial institution” means—
(i)	a public financial institution; or
(ii)	a scheduled bank; or
(iii)	a co-operative bank, other than—
(A)	a primary agricultural credit society; or
(B)	a primary co-operative agricultural and rural development
bank; or
(iv)	a State Financial Corporation; or
(v)	a State Industrial Investment Corporation; or
(vi)	any such class of non-banking financial companies, as may be
notified by the Central Government;
(b)	“bad or doubtful debts” shall be such categories of debts, as may be pre­
scribed, having regard to the guidelines issued in relation to such debts
by the Reserve Bank of India.
Revenue recognition for construction and service contracts.', false, null, 'What it does — Sets a special timing rule for taxing interest income on bad or doubtful debts of specified financial institutions under Profits and gains of business or profession.
Who it binds — Public financial institutions, scheduled banks, State Financial Corporations, State Industrial Investment Corporations, notified classes of non-banking financial companies, and co-operative banks other than primary agricultural credit societies or primary co-operative agricultural and rural development banks.
When it bites — Whenever interest relates to bad or doubtful debts, meaning categories of debts prescribed having regard to Reserve Bank of India guidelines.
What happens — Regardless of anything else in the Act, the interest is taxable in the tax year in which it is credited to the profit and loss account or actually received, whichever is earlier.
The exception / carve-out — Primary agricultural credit societies and primary co-operative agricultural and rural development banks are excluded from co-operative bank coverage.', 'Example 1 — A scheduled bank holds a loan classified as a doubtful debt under prescribed Reserve Bank of India guidelines. Accrued interest for Tax Year 2026-27 is neither received nor credited to the profit and loss account during the year. Under section 56, that interest is not taxed in Tax Year 2026-27; tax applies only in the earlier year of credit to profit and loss or actual receipt.', 'ICAI frames MCQs on whether interest on prescribed bad or doubtful debts is taxed on accrual basis or on the earlier of profit-and-loss credit and actual receipt. The trap is including primary agricultural credit societies inside co-operative banks.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (533, 6, 'Sec 57', 'Revenue recognition for construction and service contracts.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 57.	(1) The profits and gains arising from a construction contract or a
contract for providing services, shall be determined on the basis of percentage
of completion method, subject to provisions of sub-section (2), as per the income
computation and disclosure standards notified under section 276(2).
(2) For the purposes of sub-section (1), the profits and gains arising from a contract
for providing services shall be determined—
(a)	on the basis of project completion method, if the duration of such con­
tract is not more than ninety days;
(b)	on the basis of straight line method, if the contract involves indeterminate
number of acts over a specified period of time.
(3) For the purposes of percentage of completion method, project completion method
or straight line method under this section,, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 57: Construction = POCM; Service <=90d = Project, indeterminate = Straight line; add retention.', 100, '57.	(1) The profits and gains arising from a construction contract or a
contract for providing services, shall be determined on the basis of percentage
of completion method, subject to provisions of sub-section (2), as per the income
computation and disclosure standards notified under section 276(2).
(2) For the purposes of sub-section (1), the profits and gains arising from a contract
for providing services shall be determined—
(a)	on the basis of project completion method, if the duration of such con­
tract is not more than ninety days;
(b)	on the basis of straight line method, if the contract involves indeterminate
number of acts over a specified period of time.
(3) For the purposes of percentage of completion method, project completion method
or straight line method under this section,—
(a)	the contract revenue shall include retention money;
(b)	the contract costs shall not be reduced by any incidental income in the
nature of interest, dividends or capital gains.
Special provision for computing profits and gains of business or profession
on presumptive basis in case of certain residents.', false, null, 'What it does — Prescribes mandatory revenue recognition methods for construction contracts and contracts for providing services in line with income computation and disclosure standards notified under section 276(2).
Who it binds — Assessees earning profits and gains under a construction contract or a contract for providing services.
When it bites — When determining profits and gains from such contracts for a tax year.
What happens — Construction contracts follow the percentage of completion method. Service contracts also default to percentage of completion, subject to sub-section (2). Under all three methods, contract revenue must include retention money, and contract costs cannot be reduced by incidental income such as interest, dividends, or capital gains.
The exception / carve-out — A service contract lasting not more than ninety days uses the project completion method, and a service contract involving an indeterminate number of acts over a specified period uses the straight line method.', 'Example 1 — A contractor executes a construction contract in Tax Year 2026-27 where part of the billing is held back as retention money, while surplus advance funds earn interest. Under section 57, profits follow percentage of completion under section 276(2) standards, retention money stays inside contract revenue, and the interest does not reduce contract costs.', 'ICAI tests matching the correct method to service contract type, especially the ninety-day project completion rule versus straight line for indeterminate acts. Another classic trap is excluding retention money or netting interest, dividends, or capital gains against contract costs.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (534, 6, 'Sec 59', 'Computation of royalty and fee for technical services in hands of non-residents.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 59.	(1) Income in the nature of royalty or fees for technical services received
by a specified assessee during a tax year, shall be computed under the
head “Profits and gains of business or profession” under this Act, if the following
conditions are satisfied:—
(a)	income is received from the Government or an Indian concern;
(b)	income is in pursuance to an agreement made by the specified assessee
with the Government or the Indian concern;
(c)	the specified assessee carries on business in India through a permanent
establishment, or performs professional services from a fixed place of
profession, situated in India; and
(d)	the right, property or contract in respect of which the royalties or fees for
technical services are paid is effectively connected with such permanent
establishment or fi, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 59: Royalty/FTS from Govt or Indian concern + agreement + PE/fixed place + effective link = PGBP.', 102, '59.	(1) Income in the nature of royalty or fees for technical services received
by a specified assessee during a tax year, shall be computed under the
head “Profits and gains of business or profession” under this Act, if the following
conditions are satisfied:—
(a)	income is received from the Government or an Indian concern;
(b)	income is in pursuance to an agreement made by the specified assessee
with the Government or the Indian concern;
(c)	the specified assessee carries on business in India through a permanent
establishment, or performs professional services from a fixed place of
profession, situated in India; and
(d)	the right, property or contract in respect of which the royalties or fees for
technical services are paid is effectively connected with such permanent
establishment or fixed place of profession.
(2) No deduction shall be allowed against the income computed under sub-section
(1) in respect of the following amounts:—', false, null, 'What it does — Mandates that royalty or fees for technical services received by a specified assessee under qualifying Indian-connected conditions be computed under the head Profits and gains of business or profession.
Who it binds — A specified assessee receiving royalty or fees for technical services from the Government or an Indian concern.
When it bites — When all four statutory conditions are met during a tax year: income is from the Government or an Indian concern, paid under an agreement with them, the assessee carries on business in India through a permanent establishment or performs professional services from a fixed place of profession in India, and the underlying right, property, or contract is effectively connected with that permanent establishment or fixed place.
What happens — The income is computed under Profits and gains of business or profession, and sub-section (2) bars specified deductions against that income.
The exception / carve-out — If any of the four conditions fails, including lack of effective connection with the permanent establishment or fixed place, section 59 does not apply.', 'Example 1 — A specified assessee carries on business in India through a permanent establishment in Tax Year 2026-27 and receives fees for technical services from an Indian concern under an agreement whose contract is effectively connected with that permanent establishment. Under section 59, the receipts are computed under Profits and gains of business or profession, subject to the deduction bar in sub-section (2).', 'ICAI tests the cumulative four conditions, especially whether the right, property, or contract is effectively connected with an Indian permanent establishment or fixed place of profession. Missing the link between the contract and the PE is the main trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (535, 6, 'Sec 60', 'Deduction of head office expenditure in case of non-residents.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 60. (1) Irrespective of anything to the contrary contained in sections 26 to 54, in
the case of a non-resident assessee, deduction of head office expenditure
incurred by such assessee as is attributable to his business or profession in India,
shall be allowed in computing the income chargeable under the head “Profits and
gains of business or profession” subject to provisions of sub-section (2).
(2) The deduction allowable under sub-section (1) shall be restricted—
(a)	if the adjusted total income of the assessee is a loss, to an upper monetary
limit of 5% of the average adjusted total income of the assessee; or
(b)	in any other case, to an upper monetary limit of 5% of the adjusted total
income of the assessee.
(3) For the purposes of this section,—
(a)	“adjusted total income” means the to, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 60: NR head office cap = 5% of adjusted total income (or average of up to 3 prior years on loss).', 104, '60. (1) Irrespective of anything to the contrary contained in sections 26 to 54, in
the case of a non-resident assessee, deduction of head office expenditure
incurred by such assessee as is attributable to his business or profession in India,
shall be allowed in computing the income chargeable under the head “Profits and
gains of business or profession” subject to provisions of sub-section (2).
(2) The deduction allowable under sub-section (1) shall be restricted—
(a)	if the adjusted total income of the assessee is a loss, to an upper monetary
limit of 5% of the average adjusted total income of the assessee; or
(b)	in any other case, to an upper monetary limit of 5% of the adjusted total
income of the assessee.
(3) For the purposes of this section,—
(a)	“adjusted total income” means the total income computed under this
Act, without giving effect to the allowance referred to in this section
or in section 33(11) or the deduction referred to in section 32(i)(A) or
any loss carried forward under section 111(1) or 112(1) or 113(2) or
115(2) or the deductions under Chapter VIII;
(b)	“average adjusted total income” means,—
(i)	if the assessee is assessable for each of the three tax years imme­
diately preceding the relevant tax year, the arithmetic mean of his
adjusted total income over those three tax years;
(ii)	if the assessee is assessable only for two of the said three tax years,
the arithmetic mean of his adjusted total income over those two
tax years;
(iii)	if the assessee is assessable only for one of the said three tax years,
his adjusted total income for that tax year;
(c)	“head office expenditure” means executive and general administration
expenditure incurred by the assessee outside India, including expendi-
ture incurred in respect of—
(i)	rent, rates, taxes, repairs or insurance of any premises outside India
used for the business or profession;
(ii)	salary, wages, annuity, pension, fees, bonus, commission, gratuity,
perquisites or profits in lieu of, or in addition to, salary, whether
paid or allowed to any employee or other person employed in, or
managing the affairs of, any office outside India;
(iii)	travelling by any employee or other person employed in, or man­
aging the affairs of, any office outside India; and
(iv)	such other matters connected with executive and general admin­
istration, as may be prescribed.
Special provision for computation of income on presumptive basis in respect
of certain business activities of certain non-residents.', false, null, 'What it does — Caps the deduction a non-resident may claim for head office expenditure attributable to Indian business or profession when computing Profits and gains of business or profession.
Who it binds — Non-resident assessees incurring executive and general administration expenditure outside India attributable to their Indian business or profession.
When it bites — Whenever a non-resident computes Indian business or professional income under sections 26 to 54 and claims overseas head office expenditure, including premises rent, rates, taxes, repairs, insurance, and staff remuneration.
What happens — Irrespective of sections 26 to 54, the deduction is restricted to an upper monetary limit of 5% of adjusted total income. Adjusted total income excludes this section, section 33(11), section 32(i)(A), carried-forward losses under sections 111(1), 112(1), 113(2), or 115(2), and Chapter VIII deductions.
The exception / carve-out — If adjusted total income is a loss, the 5% cap applies to average adjusted total income over the three immediately preceding tax years, or two or one preceding tax years if assessable only for those years.', 'Example 1 — A non-resident has an Indian branch in Tax Year 2026-27 with positive adjusted total income and incurs overseas head office administration costs attributable to India. Under section 60, the deduction is capped at 5% of adjusted total income; if adjusted total income had been a loss, the 5% cap would use the average adjusted total income of up to three preceding tax years.', 'ICAI tests computing adjusted total income by adding back the excluded allowances, carried-forward losses, and Chapter VIII deductions, and switching to average adjusted total income only when adjusted total income is a loss. Forgetting the exact exclusions is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (536, 6, 'Sec 61', 'Special provision for computation of income on presumptive basis in respect of certain business activities of certain non-residents.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 61.	(1) The provisions of sections 26 to 54, to the extent contrary to this section,
shall not apply to the manner of computation of profits and gains of the
specified business in sub-section (2).
(2) The profits and gains of any specified business as mentioned in column B of
the Table below, carried on by a specified assessee as mentioned in column C of the
said Table during a tax year, shall be computed in the manner specified in column
D thereof, and shall be deemed to be the profits and gains of such business of such
assessee chargeable to tax for the said tax year under the head “Profits and gains
of business or profession”.
TABLE
Sl
No.
Specified business
Specified
assessee
Profits and gains of business or
profession
A
B
C
D, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 61: Specified business (Col B) + assessee (Col C) = deemed PGBP (Col D); overrides contrary 26-54.', 106, '61.	(1) The provisions of sections 26 to 54, to the extent contrary to this section,
shall not apply to the manner of computation of profits and gains of the
specified business in sub-section (2).
(2) The profits and gains of any specified business as mentioned in column B of
the Table below, carried on by a specified assessee as mentioned in column C of the
said Table during a tax year, shall be computed in the manner specified in column
D thereof, and shall be deemed to be the profits and gains of such business of such
assessee chargeable to tax for the said tax year under the head “Profits and gains
of business or profession”.
TABLE
Sl
No.
Specified business
Specified
assessee
Profits and gains of business or
profession
A
B
C
D', false, null, 'What it does — Establishes a presumptive computation framework for profits and gains of specified business activities carried on by specified assessees under a statutory Table.
Who it binds — Any specified assessee listed in column C of the Table under sub-section (2) carrying on a corresponding specified business listed in column B.
When it bites — Whenever such specified business is carried on during a tax year.
What happens — Profits and gains are computed strictly in the manner set out in column D of the Table, and that computed figure is deemed to be the profits and gains chargeable to tax under the head Profits and gains of business or profession for the tax year.
The exception / carve-out — Sections 26 to 54 are overridden only to the extent they are contrary to section 61; non-conflicting provisions continue to apply.', 'Example 1 — A specified non-resident assessee carries on a business listed in column B of the Table under section 61(2) during Tax Year 2026-27. Its taxable business profits are computed strictly under column D of that Table and deemed chargeable under Profits and gains of business or profession, overriding contrary provisions of sections 26 to 54.', 'ICAI tests whether normal deduction rules in sections 26 to 54 can override the Table computation in section 61(2). The trap is assuming all of sections 26 to 54 are wiped out instead of only to the extent contrary to section 61.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (537, 6, 'Sec 62', 'Maintenance of books of account.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 62. (1)(a) Any person carrying on specified profession; or
(b)any person carrying on, business; or any profession [not being a profes­
sion referred to in clause (a)] and satisfying the conditions referred to
in sub-section (2),
shall keep and maintain such books of account and other documents to enable the
Assessing Officer to compute his total income under this Act.
(2) The conditions in respect of persons referred to in sub-section (1)(b) shall be
the following:—
(a)	where the income from business or profession exceeds ` 120000 or its
total sales, turnover or gross receipts from such business or profession
exceeds ten lakh rupees in any one of the three years immediately preced­
ing the tax year; or
(b) where business or profession is newly set up in the tax year, the income
from busine, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 62: Books—Others 1.2L/10L; Ind/HUF 2.5L/25L; any 1 of 3 prior yrs or lower than deemed.', 108, '62. (1)(a) Any person carrying on specified profession; or
(b)any person carrying on, business; or any profession [not being a profes­
sion referred to in clause (a)] and satisfying the conditions referred to
in sub-section (2),
shall keep and maintain such books of account and other documents to enable the
Assessing Officer to compute his total income under this Act.
(2) The conditions in respect of persons referred to in sub-section (1)(b) shall be
the following:—
(a)	where the income from business or profession exceeds ` 120000 or its
total sales, turnover or gross receipts from such business or profession
exceeds ten lakh rupees in any one of the three years immediately preced­
ing the tax year; or
(b) where business or profession is newly set up in the tax year, the income
from business or profession is likely to exceed ` 120000 or its total sales,
turnover or gross receipts from such business or profession is likely to
exceed ten lakh rupees during such tax year; or
(c)	where during the tax year, the assessee referred to in section 58(2) or
61(2) (Table: Sl. Nos. 4 and 5), has claimed income from business or
profession to be lower than the deemed profits as referred to in section
58(2) or section 61(2); or
(d)	in case of an individual or Hindu undivided family, clauses (a) and (b)
shall be modified to the extent of income from such business or profession
exceeding ` 250000 and its total sales, turnover or gross receipts from
such business or profession exceeding twenty-five lakh rupees.
(3) For the purposes of this section, the Board may prescribe—
(a)	the books of account and other documents (including inventories, wher­
ever necessary) to be kept and maintained;
(b)	particulars to be contained therein;
(c)	the form, manner and place at which they shall be kept and maintained;
and
(d)	the period for which such books of account and other documents are to
be retained.
(4) For the purposes of this section, the expression “specified profession” means—
(a)	legal, medical, engineering, architectural, accountancy, technical consul­
tancy, interior decoration, information technology or company secretary;
or
(b)	any other profession, as may be notified by the Board in this behalf.
Tax audit.', false, null, 'What it does — Requires specified professionals and qualifying business or non-specified professional assessees to keep and maintain books of account and documents so the Assessing Officer can compute total income.
Who it binds — Any person carrying on a specified profession, or any person carrying on business or any other profession who meets sub-section (2) conditions.
When it bites — For non-specified cases: if income exceeds Rs. 1,20,000 or total sales, turnover or gross receipts exceed ten lakh rupees in any one of the three preceding years (or likely to exceed in a newly set up year). Also bites if the assessee claims income lower than deemed profits under section 58(2) or section 61(2) (Table: Sl. Nos. 4 and 5).
What happens — The assessee must maintain prescribed books, particulars, and inventories in the prescribed form, manner, place, and retention period laid down by the Board.
The exception / carve-out — For an individual or Hindu undivided family, the thresholds are modified to income exceeding Rs. 2,50,000 and total sales, turnover or gross receipts exceeding twenty-five lakh rupees.', 'Example 1 — An individual starts a new trading business in Tax Year 2026-27 and expects business income to cross Rs. 2,50,000 during the year. Because the modified individual threshold in section 62(2)(d) is triggered, the assessee must maintain books of account and documents enabling the Assessing Officer to compute total income.', 'ICAI tests the higher thresholds for individuals and HUFs (Rs. 2,50,000 income / twenty-five lakh rupees turnover) versus others (Rs. 1,20,000 / ten lakh rupees), plus the presumptive opt-out trigger under sections 58(2) and 61(2). Using the wrong threshold is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (538, 6, 'Sec 63', 'Tax audit.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 63.	(1) Every person, carrying on the business or profession fulfilling any of the
conditions specified in column B of the Table below, shall get his accounts
of the tax year audited by an accountant, before the specified date.
TABLE
Sl.
No.
Conditions for getting books of account audited
A
B, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 110, '63.	(1) Every person, carrying on the business or profession fulfilling any of the
conditions specified in column B of the Table below, shall get his accounts
of the tax year audited by an accountant, before the specified date.
TABLE
Sl.
No.
Conditions for getting books of account audited
A
B', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (539, 6, 'Sec 64', 'Special provision for computing deductions in case of business reorganisation of co-operative banks.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 64.	(1) The deduction under section 33 or 44 or 52(1) (Table: Sl. No. 1 or 2) shall, in
a case where business reorganisation of a co-operative bank has taken place
during the tax year, be allowed as per provisions of this section.
(2) The amount of deduction allowable to the predecessor co-operative bank or to
the successor co-operative bank or to the converted banking company under section
33 or 44 or 52(1) (Table: Sl. No. 1 or 2)shall be determined as per the formula—
(i)	for predecessor co-operative bank:—
A × B
C
(ii)	for successor co-operative bank or converted banking company:—
A × D
C
where,—
A = the amount of deduction allowable to the predecessor co-operative bank,
if the business reorganisation had not taken place;
B = the number of days comprised in the period beginning with the, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 112, '64.	(1) The deduction under section 33 or 44 or 52(1) (Table: Sl. No. 1 or 2) shall, in
a case where business reorganisation of a co-operative bank has taken place
during the tax year, be allowed as per provisions of this section.
(2) The amount of deduction allowable to the predecessor co-operative bank or to
the successor co-operative bank or to the converted banking company under section
33 or 44 or 52(1) (Table: Sl. No. 1 or 2)shall be determined as per the formula—
(i)	for predecessor co-operative bank:—
A × B
C
(ii)	for successor co-operative bank or converted banking company:—
A × D
C
where,—
A = the amount of deduction allowable to the predecessor co-operative bank,
if the business reorganisation had not taken place;
B = the number of days comprised in the period beginning with the 1st day of
the tax year and ending on the day immediately preceding the date of business
reorganisation; and
C = the total number of days in the tax year in which the business reorgani­
sation has taken place.
D = the number of days comprised in the period beginning with the date of
business reorganisation and ending on the last day of the tax year.
(3) The provisions of section 44 or 52(1) (Table: Sl. No. 1 or 2) shall, in a case
where an undertaking of the predecessor co-operative bank entitled to the deduc­
tion under the said section is transferred before the expiry of the period specified
therein to a successor co-operative bank or to a converted banking company on
account of business reorganisation, apply to the successor co-operative bank or to
the converted banking company in the tax years subsequent to the year of business
reorganisation as they would have applied to the predecessor co-operative bank, as
if the business reorganisation had not taken place.
Interpretation for purposes of section 64.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (540, 6, 'Sec 65', 'Interpretation for purposes of section 64.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 65.	For the purposes of section 64,—
(a)	“amalgamation” means the merger of an amalgamating co-operative
bank with an amalgamated co-operative bank, if—
(i)	all the assets and liabilities of the amalgamating co-operative bank
or banks immediately before the merger (other than the assets
transferred, by sale or distribution on winding up, to the amalga­
mated co-operative bank) become the assets and liabilities of the
amalgamated co-operative bank;
(ii)	the members holding 75% or more voting rights in the amalgam­
ating co-operative bank become members of the amalgamated
co-operative bank; and
(iii)	the shareholders holding 75% or more in value of the shares in the
amalgamating co-operative bank (other than the shares held by the
amalgamated co-operative bank or its nominee or its subsidiar, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 65: Co-op merger = all A&L + 75% member votes + 75% share value; RBI conversion circular 27 Sep 2018.', 114, '65.	For the purposes of section 64,—
(a)	“amalgamation” means the merger of an amalgamating co-operative
bank with an amalgamated co-operative bank, if—
(i)	all the assets and liabilities of the amalgamating co-operative bank
or banks immediately before the merger (other than the assets
transferred, by sale or distribution on winding up, to the amalga­
mated co-operative bank) become the assets and liabilities of the
amalgamated co-operative bank;
(ii)	the members holding 75% or more voting rights in the amalgam­
ating co-operative bank become members of the amalgamated
co-operative bank; and
(iii)	the shareholders holding 75% or more in value of the shares in the
amalgamating co-operative bank (other than the shares held by the
amalgamated co-operative bank or its nominee or its subsidiary,
immediately before the merger) become shareholders of the amal­
gamated co-operative bank;
(b)	“amalgamating co-operative bank” means—
(i)	a co-operative bank which merges with another co-operative bank;
or
(ii)	every co-operative bank merging to form a new co-operative bank;
(c)	“amalgamated co-operative bank” means—
(i)	a co-operative bank with which one or more amalgamating co-op­
erative banks merge; or
(ii)	a co-operative bank formed as a result of merger of two or more
amalgamating co-operative banks;
(d)	“business reorganisation” means reorganisation of business involving
the amalgamation or demerger of a co-operative bank or conversion of
a primary co-operative bank;
(e)	“conversion” means transition of a primary co-operative bank to a
banking company under the scheme of the Reserve Bank of India as
may be notified vide its circular number DCBR. CO. LS. PCB. Cir. No.
5/07.01.000/2018-19, dated 27th September, 2018;
(f)	“converted banking company” means a banking company formed as a
result of conversion from primary co-operative bank;
(g)	“demerger” means the transfer by a demerged co-operative bank of one
or more of its undertakings to any resulting co-operative bank, in such
manner that—
(i)	all the assets and liabilities of the undertaking or undertakings
immediately before the transfer become the assets and liabilities
of the resulting co-operative bank;
(ii)	the assets and the liabilities are transferred to the resulting co-op­
erative bank at values (other than change in the value of assets
consequent to their revaluation) appearing in its books of account
immediately before the transfer;
(iii)	the resulting co-operative bank issues, in consideration of the trans­
fer, its membership to the members of the demerged co-operative
bank on a proportionate basis;
(iv)	the shareholders holding 75% or more in value of the shares in the
demerged co-operative bank (other than shares already held by the
resulting bank or its nominee or its subsidiary immediately before
the transfer), become shareholders of the resulting co-operative
bank, otherwise than as a result of the acquisition of the assets of
the demerged co-operative bank or any undertaking thereof by the
resulting co-operative bank;
(v)	the transfer of the undertaking is on a going concern basis; and
(vi)	the transfer is as per the conditions specified by the Central Gov­
ernment, by notification, having regard to the necessity to ensure
that the transfer is for genuine business purposes;
(h)	“demerged co-operative bank” means the co-operative bank whose
undertaking is transferred, pursuant to a demerger, to a resulting bank;
(i)	“predecessor co-operative bank” means the amalgamating co-operative
bank or the demerged co-operative bank, or the primary co-operative
bank, which has been succeeded as a result of conversion;
(j)	“primary co-operative bank” shall have the meaning assigned to it in
clause (ccv) of section 56 of the Banking Regulation Act, 1949 (10 of
1949);
(k)	“resulting co-operative bank” means—
(i)	one or more co-operative banks to which the undertaking of the
demerged co-operative bank is transferred in a demerger; or
(ii)	any co-operative bank formed as a result of demerger;
(l)	“successor co-operative bank” means the amalgamated co-operative bank
or the resulting bank.
Interpretation.', false, null, 'What it does — Defines core terms—amalgamation, amalgamating and amalgamated co-operative banks, business reorganisation, conversion, converted banking company, and demerger—for applying section 64.
Who it binds — Co-operative banks undergoing amalgamation, demerger, or conversion into a banking company, and primary co-operative banks converting under the Reserve Bank of India scheme.
When it bites — Whenever section 64 is applied to a reorganisation involving co-operative banks.
What happens — Amalgamation requires all pre-merger assets and liabilities (excluding those transferred by sale or winding-up distribution to the amalgamated bank) to pass over, members holding 75% or more voting rights to become members, and shareholders holding 75% or more in value of shares (excluding pre-merger holdings of the amalgamated bank, its nominee, or subsidiary) to become shareholders. Conversion follows the RBI circular dated 27th September, 2018.
The exception / carve-out — Assets transferred by sale or distribution on winding up to the amalgamated bank, and shares already held by the amalgamated bank, its nominee, or subsidiary before merger, are excluded from those tests.', 'Example 1 — Two co-operative banks merge in Tax Year 2026-27 under section 64. For the transaction to qualify as an amalgamation under section 65, all assets and liabilities must transfer, and at least 75% in voting rights of members and 75% in value of qualifying shares must continue in the amalgamated co-operative bank.', 'ICAI tests the dual 75% continuity thresholds (voting rights of members and value of shares) and the exact exclusions for pre-merger shares held by the amalgamated bank, its nominee, or subsidiary. Confusing the circular date or dropping one 75% test is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (541, 6, 'Sec 66', 'Interpretation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 66.For the purposes of Part D of this Chapter,—
(1)	“agreement”, for the purposes of section 26(2)(h), includes any
arrangement or understanding or action in concert,—
(A)	whether or not such arrangement, understanding or action is formal
or in writing; or
(B)	whether or not such arrangement, understanding or action is
intended to be enforceable by legal proceedings;
(2)	“banking company” means a company to which the Banking Regulation
Act, 1949 (10 of 1949) applies and includes any bank or banking institu­
tion referred to in section 51 of that Act;
(3)	“commission or brokerage” shall have the meaning assigned to it in
section 402(7);
9[(4)	“commodities transactions tax” and “commodity derivative” shall have
the same meanings as respectively assigned to them in Chapter VII of the
Finance , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 66: Agreement = oral/unenforceable too; link FTS 9(7)(b), comm 402(7), CTT FA 2013.', 116, '66.For the purposes of Part D of this Chapter,—
(1)	“agreement”, for the purposes of section 26(2)(h), includes any
arrangement or understanding or action in concert,—
(A)	whether or not such arrangement, understanding or action is formal
or in writing; or
(B)	whether or not such arrangement, understanding or action is
intended to be enforceable by legal proceedings;
(2)	“banking company” means a company to which the Banking Regulation
Act, 1949 (10 of 1949) applies and includes any bank or banking institu­
tion referred to in section 51 of that Act;
(3)	“commission or brokerage” shall have the meaning assigned to it in
section 402(7);
9[(4)	“commodities transactions tax” and “commodity derivative” shall have
the same meanings as respectively assigned to them in Chapter VII of the
Finance Act, 2013 (17 of 2013);]
(5)	“fees for technical services” shall have the meaning assigned to it in
section 9(7)(b);
(6)	“housing finance company” means a public company formed or registered
in India with the main object of carrying on the business of providing
long-term finance for construction or purchase of houses in India for
residential purposes;
(7)	“Indian Institute of Technology” shall have the same meaning as that
of “Institute” defined in section 3(g) of the Institutes of Technology Act,
1961 (59 of 1961);', false, null, 'What it does — Supplies cross-cutting statutory definitions for Part D of this Chapter of the Income-tax Act, 2025.
Who it binds — Taxpayers and authorities interpreting terms used across Part D provisions, including banking companies, housing finance companies, and recipients of fees for technical services or commission.
When it bites — Whenever defined expressions such as agreement, banking company, commission or brokerage, commodities transactions tax, commodity derivative, fees for technical services, housing finance company, or Indian Institute of Technology appear in Part D.
What happens — Agreement under section 26(2)(h) covers any arrangement, understanding, or action in concert, whether formal, written, or legally enforceable. Banking company refers to the Banking Regulation Act, 1949 (including section 51). Commission or brokerage links to section 402(7), FTS to section 9(7)(b), commodities transactions tax and commodity derivative to Chapter VII of the Finance Act, 2013, and IIT to section 3(g) of the Institutes of Technology Act, 1961.
The exception / carve-out — An agreement need not be formal, written, or enforceable by legal proceedings to be caught under section 26(2)(h).', 'Example 1 — For Part D computations in Tax Year 2026-27, an assessee argues an informal oral understanding is not an agreement under section 26(2)(h). Under section 66(1), any arrangement, understanding, or action in concert counts even if unwritten and not legally enforceable.', 'ICAI tests whether an unwritten or unenforceable arrangement counts as an agreement under section 26(2)(h) and checks exact statutory cross-references like section 9(7)(b) for fees for technical services and section 402(7) for commission or brokerage. Assuming written contracts are required is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (542, 9, 'Sec 67', 'Capital gains.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 67. (1) Any profits or gains arising from the transfer of a capital asset effected
in a tax year shall, save as otherwise provided in sections 82, 83, 84, 85, 86,
87, 88 and 89, be chargeable to income-tax under the head “Capital gains” and shall
be deemed to be the income of the tax year in which the transfer took place.
(2) Irrespective of anything contained in sub-section (1), if a person receives during
any tax year any money or other assets under an insurance from an insurer on
account of damage to, or destruction of, any capital asset, as a result of circumstances
mentioned in sub-section (3), then,—
(a)	any profits or gains arising from receipt of such money or other assets
shall be chargeable to income-tax under the head “Capital gains” and
shall be deemed to be the income of such , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 67: Transfer yr normally; insurance & non-exempt ULIP taxed in yr of receipt (4 disaster triggers).', 80, '67. (1) Any profits or gains arising from the transfer of a capital asset effected
in a tax year shall, save as otherwise provided in sections 82, 83, 84, 85, 86,
87, 88 and 89, be chargeable to income-tax under the head “Capital gains” and shall
be deemed to be the income of the tax year in which the transfer took place.
(2) Irrespective of anything contained in sub-section (1), if a person receives during
any tax year any money or other assets under an insurance from an insurer on
account of damage to, or destruction of, any capital asset, as a result of circumstances
mentioned in sub-section (3), then,—
(a)	any profits or gains arising from receipt of such money or other assets
shall be chargeable to income-tax under the head “Capital gains” and
shall be deemed to be the income of such person of the tax year in which
such money or other asset was received; and
(b)	for the purposes of section 72, the value of any money or the fair market
value of other assets on the date of such receipt shall be deemed to be
the full value of the consideration received or accruing as a result of the
transfer of such capital asset.
(3) The following shall be the circumstances referred to in sub-section (2):—
(a)	flood, typhoon, hurricane, cyclone, earthquake or any other convulsion
of nature; or
(b)	riot or civil disturbance; or
(c)	accidental fire or explosion; or
(d)	action by an enemy or action taken in combating an enemy (whether
with or without a declaration of war).
(4) In sub-section (2), “insurer” shall have the same meaning as assigned to it in
section 2(9) of the Insurance Act, 1938 (4 of 1938).
(5) Irrespective of anything contained in sub-section (1), if any profits or gains aris­
es to a person from receipt of any amount, including a bonus, under a unit linked
insurance policy to which the exemption specified at Schedule II (Table: Sl. No. 2)
does not apply, then,—
(a)	such profits and gains shall be chargeable to income-tax under the head
“Capital gains” and shall be deemed to be the income of such person in
the tax year in which such amount was received; and
(b)	the income taxable shall be calculated in such manner, as may be pre­
scribed.
(6) Irrespective of anything contained in sub-section (1), if the profits or gains arising
from the transfer by way of conversion of a capital asset into, or its treatment by
the owner as, stock-in-trade of a business carried on by him, then,—
(a)	such profits and gains shall be chargeable to income-tax as his income in
the tax year in which such stock-in-trade is sold or otherwise transferred
by him; and
(b)	for the purposes of section 72, the fair market value of the asset on the
date of such conversion or treatment shall be deemed to be the full value
of the consideration received or accruing as a result of the transfer of
such capital asset.
(7) If any person, at any time during the tax year, had any beneficial interest in any
securities and any profits or gains arise from transfer made by the depository or
participant of such beneficial interest in respect of securities, then,—
(a)	such profits and gains shall be chargeable to income-tax as the income
of the beneficial owner of the tax year in which such transfer took place;
(b)	such profits and gains shall not be regarded as income of the depository
who is deemed to be the registered owner of securities by virtue of section
10(1) of the Depositories Act, 1996 (22 of 1996); and
(c)	for the purposes of section 72 and section 2(101)(b), the cost of
acquisition and the period of holding of any securities shall be determined
on the basis of the first-in-first-out method.
(8) In sub-section (7), “beneficial owner”, “depository”and “security” shall have the
same meanings as respectively assigned to them in section 2(1)(a), (e) and (l) of the
Depositories Act, 1996 (22 of 1996).
(9) If any profits or gains arise from the transfer of a capital asset by a person, to a
firm or other association of persons or body of individuals (not being a company
or co-operative society) in which he is or becomes a partner or member, by way of
capital contribution or otherwise, then,—
(a)	such profits and gains shall be chargeable to tax as his income of the tax
year of such transfer; and
(b)	for the purposes of section 72 the amount recorded in the books of account
of the firm, association or body as the value of the capital asset shall be
deemed to be the full value of the consideration received or accruing as
a result of the transfer of such capital asset.
(10) Irrespective of anything contained in sub-section (1), if a specified person
receives during the tax year, any money or capital asset, or both, from a specified
entity in connection with the reconstitution of such specified entity, then,—
(a)	any profits or gains arising from such receipt shall be deemed as income
of the specified entity of the tax year of such receipt by the specified
person and chargeable to income-tax under the head “Capital gains”; and
(b)	such profits or gains shall be determined irrespective of anything to the
contrary contained in this Act as follows:—
A = B + C – D,
where,
A = income chargeable to income-tax under this sub-section as
income of the specified entity under the head “Capital gains”;
B = value of any money received by the specified person from the
specified entity on the date of such receipt;
C = amount of fair market value of the capital asset received by
the specified person from the specified entity on the date of such
receipt; and
D = amount of balance in the capital account (represented in any
manner) of the specified person in the books of account of the
specified entity at the time of its reconstitution;
(c)	for the purposes of clause (b),—
(i)	if the value of “A” as computed is negative, such value shall be
deemed to be zero;
(ii)	the balance in the capital account of the specified person in the
books of account of the specified entity shall be calculated without
considering any increase in the capital account of the specified
person due to revaluation of any asset or due to self-generated
goodwill or any other self-generated asset; and
(d)	the provisions of this sub-section shall operate in addition to the pro­
visions of section 8 and the taxation under the said section shall be
worked out independently, when a capital asset is received by a specified
person from a specified entity in connection with the reconstitution of
such specified entity.
(11) In sub-section (10),—
(a)	“reconstitution of the specified
[... provision continues in the bare Act ...]', false, null, 'What it does — Charging section for Capital gains, taxing transfers of capital assets plus specified insurance payouts and non-exempt unit linked insurance policies.
Who it binds — Any person transferring a capital asset, receiving insurer payouts for asset damage or destruction, or receiving amounts (including bonus) under a non-exempt ULIP.
When it bites — Standard transfers are taxed in the tax year of transfer; insurance payouts under sub-section (2) and ULIP receipts under sub-section (5) in the tax year of receipt.
What happens — Insurance payouts for damage or destruction from flood, typhoon, hurricane, cyclone, earthquake or other convulsion of nature, riot or civil disturbance, accidental fire or explosion, or enemy action treat money or fair market value on receipt date as full value of consideration under section 72. Non-exempt ULIP gains are also taxed under Capital gains.
The exception / carve-out — Sub-section (1) yields to sections 82 to 89; ULIPs exempt under Schedule II (Table: Sl. No. 2) are outside sub-section (5).', 'Example 1 — An accidental fire destroys a taxpayer''s capital asset in Tax Year 2026-27, and the insurer settles the claim by paying cash later. Under section 67(2), capital gains arise in the tax year in which the money is actually received, with that money treated as full value of consideration for section 72.', 'ICAI tests the year of chargeability for insurance compensation (year of receipt, not year of destruction) and the exact four disaster categories in sub-section (3). Another trap is taxing ULIP receipts that qualify for exemption under Schedule II (Table: Sl. No. 2).', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (543, 9, 'Sec 68', 'Capital gains on distribution of assets by companies in liquidation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 68.	(1) Irrespective of anything contained in section 67, where the assets of a
company are distributed to its shareholders on its liquidation, such distribu­
tion shall not be regarded as a transfer by the company for the purposes of the said
section.
(2) If a shareholder, on the liquidation of a company, receives any money or other
assets from the company, then,—
(a)	such shareholder shall be chargeable to income-tax under the head
“Capital gains”, in respect of the money so received or the market value
of the other assets on the date of distribution, as reduced by the amount
assessed as dividend within the meaning of section 2(40)(c); and
(b)	the sum so arrived at shall be deemed to be the full value of the consid­
eration for the purposes of section 72.
Capital gains on purchase by com, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 68: Liquidation = NO CG for company; shareholder CG = Cash + MV on date minus 2(40)(c) dividend.', 82, '68.	(1) Irrespective of anything contained in section 67, where the assets of a
company are distributed to its shareholders on its liquidation, such distribu­
tion shall not be regarded as a transfer by the company for the purposes of the said
section.
(2) If a shareholder, on the liquidation of a company, receives any money or other
assets from the company, then,—
(a)	such shareholder shall be chargeable to income-tax under the head
“Capital gains”, in respect of the money so received or the market value
of the other assets on the date of distribution, as reduced by the amount
assessed as dividend within the meaning of section 2(40)(c); and
(b)	the sum so arrived at shall be deemed to be the full value of the consid­
eration for the purposes of section 72.
Capital gains on purchase by company of its own shares or other specified
securities.', false, null, 'What it does — Splits the tax treatment of assets distributed by a company to its shareholders on liquidation so the company avoids capital gains while the shareholder is taxed.
Who it binds — Companies undergoing liquidation and their shareholders receiving money or other assets upon distribution.
When it bites — Whenever a company distributes its assets to shareholders on liquidation during a tax year.
What happens — Irrespective of section 67, the distribution is not regarded as a transfer by the company. For the shareholder, money received or market value of other assets on the date of distribution, reduced by the amount assessed as dividend under section 2(40)(c), is deemed to be full value of consideration for section 72 and charged under Capital gains.
The exception / carve-out — The portion assessed as dividend under section 2(40)(c) is deducted from the distribution value before computing capital gains, preventing double taxation of that amount.', 'Example 1 — A company in liquidation distributes cash and assets to a shareholder in Tax Year 2026-27. Under section 68, the company itself has no transfer for section 67. The shareholder computes Capital gains using cash plus market value of assets on the distribution date, minus the portion assessed as dividend under section 2(40)(c).', 'ICAI tests both sides of liquidation: no capital gains in the company''s hands on distribution, and capital gains in the shareholder''s hands after subtracting section 2(40)(c) dividend. Forgetting to deduct the dividend portion or using book value instead of market value on distribution date is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (544, 9, 'Sec 69', 'Capital gains on purchase by company of its own shares or other specified securities.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 69.	(1) If a shareholder or a holder of other specified securities receives any
consideration from any company for the purchase of its own shares or other
specified securities held by such shareholder or holder of other specified securi­
ties, then, subject to the provisions of section 72, the difference between the cost
of acquisition and the value of consideration so received shall be deemed to be the
“Capital gains” arising to such shareholder or the holder of other specified securities,
as the case may be, in the year in which the company purchases the shares or other
specified securities.
10[(2) In respect of capital gains referred to in sub-section (1), where a company pur­
chases its own shares or other specified securities in accordance with the provisions
of section 68 of the Comp, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 69: Buyback = CG (Consideration minus COA) in purchase yr; promoter pays extra tax per Table.', 84, '69.	(1) If a shareholder or a holder of other specified securities receives any
consideration from any company for the purchase of its own shares or other
specified securities held by such shareholder or holder of other specified securi­
ties, then, subject to the provisions of section 72, the difference between the cost
of acquisition and the value of consideration so received shall be deemed to be the
“Capital gains” arising to such shareholder or the holder of other specified securities,
as the case may be, in the year in which the company purchases the shares or other
specified securities.
10[(2) In respect of capital gains referred to in sub-section (1), where a company pur­
chases its own shares or other specified securities in accordance with the provisions
of section 68 of the Companies Act, 2013 (18 of 2013) and the shareholder or holder
of other specified securities is a promoter, the aggregate income-tax payable on such
capital gains shall be—
(a)	the income-tax payable on such capital gains in accordance with the pro­
visions of this Act; and
(b)	an additional income-tax in respect of capital gains specified in column B
of the Table below, computed at the rate specified in column C or column
D of the said Table:
TABLE
Sl.
No.
Income
Rate, where the
promoter is a
domestic company
Rate, where the pro­
moter is other than a
domestic company
A
B
C
D', false, null, 'What it does — Taxes gains when a company buys back its own shares or specified securities, charging the holder under Capital gains.
Who it binds — Shareholders or holders of specified securities receiving buyback consideration, with extra tax where a promoter sells under section 68 of the Companies Act, 2013.
When it bites — In the tax year the company purchases its own shares or other specified securities.
What happens — Subject to section 72, the difference between cost of acquisition and consideration received is deemed Capital gains. For a promoter in a Companies Act, 2013 section 68 buyback, aggregate tax equals regular income-tax on those gains plus additional income-tax from the sub-section (2) Table, distinguishing domestic company promoters from others.
The exception / carve-out — Additional income-tax in sub-section (2) applies only to promoter holders in buybacks under section 68 of the Companies Act, 2013.', 'Example 1 — A company buys back its own shares in Tax Year 2026-27 under section 68 of the Companies Act, 2013 from a promoter. Under section 69, the difference between cost of acquisition and consideration received is deemed Capital gains for that year, and the promoter pays regular income-tax plus the additional income-tax from the sub-section (2) Table.', 'ICAI tests both the year of taxability (year the company purchases the shares) and the additional income-tax applicable specifically to promoters under section 68 of the Companies Act, 2013 buybacks. Missing the distinction between domestic company promoters and other promoters in the Table is a key trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (545, 9, 'Sec 70', 'Transactions not regarded as transfer.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 70. (1) The provisions of section 67 shall not apply to transfer—
(a)	by way of distribution of capital assets on the total or partial partition
of a Hindu undivided family;
(b)	of a capital asset by an individual or a Hindu undivided family, under a
will or a gift or an irrevocable trust;
(c)	of a capital asset, not being stock-in-trade, by a company to its subsidiary
company, if—
(i)	the parent company or its nominees hold the whole of the share
capital of the subsidiary company; and
(ii)	the subsidiary company is an Indian company;
(d)	of a capital asset, not being stock-in-trade, by a subsidiary company to
the holding company, if—
(i)	the whole of the share capital of the subsidiary company is held by
the holding company; and
(ii)	the holding company is an Indian company;
(e)	in a sche, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 70: Exempt transfers—HUF partition, will/gift/trust, wholly owned Indian sub/hold (no SIT), 25% foreign merger.', 86, '70. (1) The provisions of section 67 shall not apply to transfer—
(a)	by way of distribution of capital assets on the total or partial partition
of a Hindu undivided family;
(b)	of a capital asset by an individual or a Hindu undivided family, under a
will or a gift or an irrevocable trust;
(c)	of a capital asset, not being stock-in-trade, by a company to its subsidiary
company, if—
(i)	the parent company or its nominees hold the whole of the share
capital of the subsidiary company; and
(ii)	the subsidiary company is an Indian company;
(d)	of a capital asset, not being stock-in-trade, by a subsidiary company to
the holding company, if—
(i)	the whole of the share capital of the subsidiary company is held by
the holding company; and
(ii)	the holding company is an Indian company;
(e)	in a scheme of amalgamation, of a capital asset by the amalgamating
company to the amalgamated company, if the amalgamated company
is an Indian company;
(f)	by a shareholder, in a scheme of amalgamation, of a capital asset being
a share or shares held by him in the amalgamating company, if—
(i)	the transfer is made in consideration of allotment to him of any
share or shares in the amalgamated company except when the
shareholder itself is the amalgamated company; and
(ii)	the amalgamated company is an Indian company;
(g)	in a scheme of amalgamation, to him of a capital asset being a share or
shares held in an Indian company by the amalgamating foreign company
to the amalgamated foreign company, if—
(i)	at least 25% of the shareholders of the amalgamating foreign com­
pany continue to remain shareholders of the amalgamated foreign
company; and
(ii)	such transfer does not attract tax on capital gains in the country,
in which the amalgamating company is incorporated;
(h)	in a scheme of amalgamation, of a capital asset, being a share of a for­
eign company, referred to in section 9(10)(a), which derives directly or
indirectly, its value substantially from the share or shares of an Indian
company, held by the amalgamating foreign company to the amalgamated
foreign company, if—
(i)	at least 25% of the shareholders of the amalgamating foreign com­
pany continue to remain shareholders of the amalgamated foreign
company; and
(ii)	such transfer does not attract tax on capital gains in the country
in which the amalgamating company is incorporated;
(i)	of a capital asset by a banking company to a banking institution under
a scheme of amalgamation of a banking company with a banking insti­
tution sanctioned and brought into force by the Central Government
under section 45(7) of the Banking Regulation Act, 1949 (10 of 1949);
(j)	in a demerger, of a capital asset by the demerged company to the resulting
company, if the resulting company is an Indian company;
(k)	of shares by the resulting company or issue of shares by such com­
pany, in a scheme of demerger to the shareholders of the demerged
company, if the transfer or issue is made in consideration of demerger of the
undertaking;
(l)	of a capital asset in a demerger, being a share or shares held in an Indi­
an company, by the demerged foreign company to the resulting foreign
company, if—
(i)	the shareholders holding not less than 75% in value of the shares
of the demerged foreign company continue to remain shareholders
of the resulting foreign company; and
(ii)	such transfer does not attract tax on capital gains in the country,
in which the demerged foreign company is incorporated,
and in such a case the provisions of sections 230 to 232 of the Companies
Act, 2013 (18 of 2013) shall not apply;
(m)	of a capital asset in a demerger, being a share of a foreign company,
referred to in section 9(10)(a), which derives directly or indirectly, its
value substantially from the share or shares of an Indian company, held
by the demerged foreign company to the resulting foreign company, if—
(i)	the shareholders, holding not less than 75% in value of the shares
of the demerged foreign company, continue to remain shareholders
of the resulting foreign company; and
(ii)	such transfer does not attract tax on capital gains in the country
in which the demerged foreign company is incorporated,
and in such a case the provisions of sections 230 to 232 of the Companies
Act, 2013 (18 of 2013) shall not apply;
(n)	in a business reorganisation, of a capital asset by the predecessor co-oper­
ative bank to the successor co-operative bank or to the converted banking
company;
(o)	by a shareholder, in a business reorganisation, of capital asset being
share or shares held by him in the predecessor co-operative bank, if the
transfer is made in consideration of the allotment to him of any share
or shares in the successor co-operative bank or the converted banking
company;
(p)	of a capital asset, being bonds or Global Depository Receipts as referred
to in section 209(1), made outside India by a non-resident to another
non-resident;
(q)	made outside India, of a capital asset, being rupee denominated bond of
an Indian company issued outside India, by a non-resident to another
non-resident;
(r)	of a capital asset made by a non-resident on a recognised stock exchange
located in any International Financial Services Centre, where the con­
sideration for such transaction is paid or payable in foreign currency,
and such capital asset is—
(i)	bond or Global Depository Receipt referred to in section 209(1); or
(ii)	rupee denominated bond of an Indian company; or
(iii)	derivative; or
(iv)	such other securities as may be notified by the Central Government;
(s)	of a capital asset, being a Government security carrying a periodic pay­
ment of interest, made outside India through an intermediary dealing
in settlement of securities, by a non-resident to another non-resident;
(t)	in a relocation, of a capital asset by the original fund to the resulting
fund;
(u)	by a shareholder or unit holder or interest holder, in a relocation, of a
capital asset being share or unit or interest held by him in the original
fund in consideration for the share or unit or interest in the resultant
fund;
(v)	of a capital asset by India Infrastructure Finance Company Limited to an
institution established for financing the infrastructure and development,
set up under an Act of Parliament and notified by the Central Government
for the purposes of this clause;
(w)	of a capital asset, under a plan approved by the Central Government, by
a public sector company, to—
(i)	another public sector company notified by the Central Government
for the pu
[... provision continues in the bare Act ...]', false, null, 'What it does — Lists transactions that are exempted from being treated as taxable transfers for section 67 Capital gains.
Who it binds — HUFs, individuals, holding and subsidiary companies, amalgamating and amalgamated companies (Indian or foreign), and their shareholders undertaking specified transfers.
When it bites — On HUF total or partial partition distributions; transfers by an individual or HUF under a will, gift, or irrevocable trust; capital asset (not stock-in-trade) transfers between an Indian wholly owned subsidiary and its holding company; and qualifying amalgamation transfers.
What happens — Section 67 does not apply to those transfers. For foreign company amalgamations transferring Indian company shares under clause (g), at least 25% of shareholders of the amalgamating foreign company must continue in the amalgamated foreign company and the transfer must not attract capital gains tax in the amalgamating company''s country of incorporation.
The exception / carve-out — Stock-in-trade transfers between holding and subsidiary companies do not qualify, and shareholder amalgamation relief under clause (f) excludes cases where the shareholder itself is the amalgamated company.', 'Example 1 — An Indian holding company transfers a capital asset (not stock-in-trade) to its wholly owned Indian subsidiary in Tax Year 2026-27. Because the holding company or its nominees hold the whole share capital and the subsidiary is an Indian company, section 70(1)(c) keeps the transfer outside section 67.', 'ICAI tests the hidden conditions: Indian company status for holding/subsidiary or amalgamated companies, exclusion of stock-in-trade, the 25% continuity rule for foreign amalgamations under clause (g), and tax neutrality in the foreign country. Dropping any single condition loses the exemption.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (546, 9, 'Sec 71', 'Withdrawal of exemption in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 71.	(1) The profits or gains arising from the transfer of capital asset not charged
under section 67 by virtue of section 70(1)(c) and (d) shall, irrespective of any­
thing contained in the said clauses, be deemed to be income chargeable under the
head “Capital gains” of the tax year in which such transfer took place, if at any time
before the expiry of eight years from the date of such transfer,—
(a)	the transferee company converts the capital asset into, or treats it as,
stock-in-trade of its business; or
(b)	the parent company or its nominees or the holding company, ceases or
cease to hold the whole of the share capital of the subsidiary company.
(2) If any of the conditions laid down in section 70(zd) or (zf) are not complied with,
the profits or gains arising from the transfer of such, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 71: Hold/sub 8-yr breach taxes ORIGINAL yr; (zd)/(ze)/(zf) breach taxes NON-COMPLIANCE yr.', 88, '71.	(1) The profits or gains arising from the transfer of capital asset not charged
under section 67 by virtue of section 70(1)(c) and (d) shall, irrespective of any­
thing contained in the said clauses, be deemed to be income chargeable under the
head “Capital gains” of the tax year in which such transfer took place, if at any time
before the expiry of eight years from the date of such transfer,—
(a)	the transferee company converts the capital asset into, or treats it as,
stock-in-trade of its business; or
(b)	the parent company or its nominees or the holding company, ceases or
cease to hold the whole of the share capital of the subsidiary company.
(2) If any of the conditions laid down in section 70(zd) or (zf) are not complied with,
the profits or gains arising from the transfer of such capital asset or intangible asset
not charged under section 67 by virtue of such conditions shall be deemed to be the
profits and gains chargeable to tax under the head “Capital gains” of the successor
company for the tax year in which such conditions are not complied with.
(3) If any of the conditions laid down in section 70(ze) are not complied with, the
profits or gains arising from the transfer of such capital asset or intangible assets or
share or shares not charged under section 67 by virtue of such conditions shall be
deemed to be the profits and gains chargeable to tax under the head “Capital gains”
of the successor limited liability partnership or the shareholder of the predecessor
company, for the tax year in which such conditions are not complied with.
Mode of computation of capital gains.', false, null, 'What it does — Claws back capital gains exemptions granted under section 70 when post-transfer conditions are breached.
Who it binds — Holding and subsidiary companies under section 70(1)(c) and (d), successor companies under section 70(zd) or (zf), and successor LLPs or predecessor shareholders under section 70(ze).
When it bites — For section 70(1)(c) and (d), if within eight years the transferee converts the asset into stock-in-trade, or the parent/nominees or holding company stops holding the whole share capital. For clauses (zd), (zf), and (ze), upon breach of any condition therein.
What happens — Under sub-section (1), the exempted gain is taxed in the tax year of the original transfer. Under sub-sections (2) and (3), the gain is taxed to the successor company, successor LLP, or shareholder in the tax year of non-compliance.
The exception / carve-out — After eight years pass without stock-in-trade conversion or loss of wholly owned status, sub-section (1) no longer claws back.', 'Example 1 — A wholly owned Indian subsidiary receives a capital asset from its holding company tax-neutrally under section 70(1)(c). Five years later, in Tax Year 2026-27, the subsidiary converts that asset into stock-in-trade. Under section 71(1), the exemption is withdrawn and the gain becomes taxable for the tax year of the original transfer.', 'ICAI tests the crucial timing difference: breach of holding-subsidiary rules within eight years reopens the tax year of the original transfer, whereas breach of section 70(zd), (ze), or (zf) taxes the gain in the tax year of non-compliance. Mixing those two years is the main trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (547, 9, 'Sec 72', 'Mode of computation of capital gains.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 72.	(1) Income chargeable under the head “Capital gains” shall be computed, by
deducting from the full value of the consideration received or accruing as a
result of the transfer of the capital asset, the following amounts:—
(a)	expenditure incurred wholly and exclusively in connection with such
transfer; and
(b)	the cost of acquisition of the asset and the cost of any improvement
thereto.
(2) For the purposes of item B of the formula in section 197(3), the provisions of
sub-section (1) shall have effect as if for the words “cost of acquisition” and “cost
of any improvement”, the words “indexed cost of acquisition” and “indexed cost of
any improvement” had respectively been substituted.
(3) In computing the income chargeable under the head “Capital gains”, the following
amounts shall not b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 72: FVC minus (transfer exp + COA + COI); NO STT, NO double interest; BT receipts cut COA.', 90, '72.	(1) Income chargeable under the head “Capital gains” shall be computed, by
deducting from the full value of the consideration received or accruing as a
result of the transfer of the capital asset, the following amounts:—
(a)	expenditure incurred wholly and exclusively in connection with such
transfer; and
(b)	the cost of acquisition of the asset and the cost of any improvement
thereto.
(2) For the purposes of item B of the formula in section 197(3), the provisions of
sub-section (1) shall have effect as if for the words “cost of acquisition” and “cost
of any improvement”, the words “indexed cost of acquisition” and “indexed cost of
any improvement” had respectively been substituted.
(3) In computing the income chargeable under the head “Capital gains”, the following
amounts shall not be allowed as a deduction:—
(a)	the interest claimed as deduction under section 22(1)(b) or under
Chapter VIII;
(b)	any sum paid as securities transaction tax under Chapter VII of the
Finance (No. 2) Act, 2004 (23 of 2004).
(4) If a unit holder receives any amount from a business trust with respect to a unit
that is not in the nature of income under Schedule V (Table: Sl. No. 3 or 4) and is
not chargeable to tax under section 92(2)(k) or 223(2), then,—
(a)	such amount shall be reduced from the cost of acquisition of such unit;
and
(b)	if the transaction of transfer of a unit is not considered as transfer
under section 70 and cost of acquisition of such unit is determined under
section 73, the amount received with respect to such unit before as well
as after such transaction, shall be reduced from the cost of acquisition.
(5) In case of value of any money or capital asset received by a specified person from
a specified entity, as referred to in section 67(10), the specified entity, in addition
to deductions under sub-section (1), shall also be entitled to a deduction calculated
in such manner, as may be prescribed for computing the amount chargeable to
income-tax in its hands under that sub-section which is attributable to the transfer
of such capital asset.
(6) In the case of an assessee, who is a non-resident, capital gains arising from the
transfer of a capital asset being shares in, or debentures of, an Indian company
(other than equity shares referred to in section 198) shall be computed—
(a)	by converting the cost of acquisition, expenditure incurred wholly and
exclusively in connection with such transfer and the full value of the
consideration received or accruing as a result of the transfer of the
capital asset into the same foreign currency as was initially utilised in
the purchase of the shares or debentures; and
(b)	the capital gains so computed in such foreign currency shall be reconverted
into Indian currency, so, however, that the said manner of computation
of capital gains shall be applicable in respect of capital gains accruing
or arising from every re-investment thereafter in, and sale of, shares in,
or debentures of, an Indian company.
(7) In the case of an assessee who is a non-resident, any gains arising on account of
appreciation of rupee against a foreign currency at the time of redemption of rupee
denominated bond of an Indian company held by the assessee, shall be ignored for
computing the full value of consideration under this section.
(8) For the purposes of this section,—
(a)	“Cost Inflation Index”, in relation to a tax year, means such Index as the
Central Government may, having regard to 75% of average rise in the
Consumer Price Index (urban) for the immediately preceding tax year
to such tax year, by notification, specify, in this behalf;
(b)	“indexed cost of acquisition” means an amount which bears to the cost
of acquisition, the same proportion as Cost Inflation Index for the year
in which the asset is transferred bears to the Cost Inflation Index for
the first year in which the asset was held by the assessee or for the year
beginning on 1st April, 2001, whichever is later;
(c)	“indexed cost of any improvement” means an amount which bears to
the cost of improvement, the same proportion as Cost Inflation Index
for the year in which the asset is transferred bears to the Cost Inflation
Index for the year in which the improvement to the asset took place;
and
(d)	the conversion of Indian currency into foreign currency and the recon­
version of foreign currency into Indian currency shall be at such rate of
exchange as may be prescribed in this behalf.
Cost with reference to certain modes of acquisition.', false, null, 'What it does — Sets the Capital gains formula, lists disallowed deductions, and governs business trust distributions and specified entity payouts.
Who it binds — Assessees computing Capital gains, including business trust unit holders and specified entities under section 67(10).
When it bites — Whenever income chargeable under Capital gains is computed for a tax year.
What happens — Deduct from full value of consideration: wholly and exclusively incurred transfer expenditure, cost of acquisition, and cost of improvement. For item B of section 197(3), indexed cost of acquisition and improvement apply instead. Business trust receipts not taxable under Schedule V (Table: Sl. No. 3 or 4) or sections 92(2)(k) or 223(2) reduce the unit''s cost of acquisition.
The exception / carve-out — Interest claimed under section 22(1)(b) or Chapter VIII and securities transaction tax paid under Chapter VII of the Finance (No. 2) Act, 2004 are disallowed.', 'Example 1 — An investor sells listed shares in Tax Year 2026-27 and pays brokerage plus securities transaction tax. Under section 72, brokerage incurred wholly and exclusively for the transfer is deductible from full value of consideration, but securities transaction tax cannot be deducted.', 'ICAI tests disallowing securities transaction tax and interest already claimed under section 22(1)(b) or Chapter VIII from Capital gains computation. For business trust units, students often forget to reduce cost of acquisition for non-taxable receipts both before and after a section 70 transfer.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (548, 9, 'Sec 73', 'Cost with reference to certain modes of acquisition.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 73.	(1) In the case of a capital asset specified in column B of the Table below,
the cost of acquisition of the asset shall be deemed to be the cost as mentioned
in column C of the said Table.
TABLE
Sl. No.
Description of the capital asset
Cost of acquisition
A
B
C, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 92, '73.	(1) In the case of a capital asset specified in column B of the Table below,
the cost of acquisition of the asset shall be deemed to be the cost as mentioned
in column C of the said Table.
TABLE
Sl. No.
Description of the capital asset
Cost of acquisition
A
B
C', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (549, 9, 'Sec 74', 'Special provision for computation of capital gains in case of depreciable assets.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 74.	(1) Irrespective of anything contained in section 2(101), for a capital asset
forming part of a block of assets on which depreciation has been allowed under
the Indian Income-tax Act, 1922 (11 of 1922) or under the Income-tax Act, 1961 (43
of 1961) or under this Act, the provisions of sections 72 and 73 shall be subject to
the provisions of sub-sections (2) and (3).
(2) If, during the tax year, the full value of consideration received or accruing for the
transfer of one or more assets in a block of assets exceeds the total of the following:—
(a)	expenditure incurred wholly and exclusively in connection with such
transfer;
(b)	the written down value of the block of assets at the start of the tax year;
and
(c)	the actual cost of any asset falling within the block of assets acquired
durin, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 74: Depreciable block = ALWAYS STCG; cost = opening WDV + additions (plus transfer exp).', 94, '74.	(1) Irrespective of anything contained in section 2(101), for a capital asset
forming part of a block of assets on which depreciation has been allowed under
the Indian Income-tax Act, 1922 (11 of 1922) or under the Income-tax Act, 1961 (43
of 1961) or under this Act, the provisions of sections 72 and 73 shall be subject to
the provisions of sub-sections (2) and (3).
(2) If, during the tax year, the full value of consideration received or accruing for the
transfer of one or more assets in a block of assets exceeds the total of the following:—
(a)	expenditure incurred wholly and exclusively in connection with such
transfer;
(b)	the written down value of the block of assets at the start of the tax year;
and
(c)	the actual cost of any asset falling within the block of assets acquired
during the tax year,
such excess shall be deemed to be capital gains arising from the transfer of short-
term capital assets.
(3) If any block of assets ceases to exist for the reason that all the assets in that block
are transferred during the tax year, then,—
(a)	the cost of acquisition of the block of assets shall be the written down
value of the block of assets at the beginning of the tax year, as increased
by the actual cost of any asset falling within that block of assets, acquired
by the assessee during the tax year; and
(b)	the income received or accruing as a result of such transfer or transfers
shall be deemed to be capital gains arising from the transfer of short-
term capital assets.
Special provision for cost of acquisition in case of depreciable asset.', false, null, 'What it does — Overrides section 2(101) and modifies sections 72 and 73 to treat gains from depreciable block assets as short-term capital gains.
Who it binds — Assessees transferring assets in a block on which depreciation was allowed under the 1922 Act, 1961 Act, or Income-tax Act, 2025.
When it bites — When transfer consideration exceeds transfer expenditure plus opening written down value plus actual cost of current-year additions, or when all assets in the block are transferred so the block ceases to exist.
What happens — Under sub-section (2), that excess is deemed short-term capital gains. Under sub-section (3), when the block ceases to exist, cost equals opening written down value plus current-year additions, and resulting income is deemed short-term capital gains.
The exception / carve-out — Regardless of actual holding period, section 74 always classifies the gain as short-term capital gains.', 'Example 1 — A firm sells all assets in a depreciable block in Tax Year 2026-27, so the block ceases to exist. Under section 74(3), the cost of acquisition is the opening written down value plus the actual cost of any asset acquired in that block during the year, and any resulting gain is deemed short-term capital gains.', 'ICAI tests both triggers—block excess remaining positive and block ceasing to exist—and whether long-term rates can apply to an old depreciable asset. Treating a depreciable block gain as long-term capital gain is the classic trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (550, 9, 'Sec 75', 'Special provision for cost of acquisition in case of depreciable asset.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 75.	If depreciation has been obtained under section 33(2)for a capital asset in any
tax year, the provisions of sections 72 and 73 shall apply subject to the
modification that the written down value, as defined in section 41, of the asset, as
adjusted, shall be taken as the cost of acquisition of the asset.
Special provision for computation of capital gains in case of Market Linked
Debenture., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 96, '75.	If depreciation has been obtained under section 33(2)for a capital asset in any
tax year, the provisions of sections 72 and 73 shall apply subject to the
modification that the written down value, as defined in section 41, of the asset, as
adjusted, shall be taken as the cost of acquisition of the asset.
Special provision for computation of capital gains in case of Market Linked
Debenture.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (551, 9, 'Sec 76', 'Special provision for computation of capital gains in case of Market Linked Debenture.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 76.	(1) Irrespective of anything contained in section 2(101) or section 72, the
gains on the transfer or redemption or maturity, of a capital asset as mentioned
in sub-section (2) shall be treated as short-term capital gains and shall be computed
as per sub-section (3).
(2) For the purposes of sub-section (1), the capital asset shall be—
(a)	a unit of a Specified Mutual Fund acquired on or after the 1st April, 2023
or a Market Linked Debenture; or
(b)	an unlisted bond or an unlisted debenture which is transferred or
redeemed or matures on or after the 23rd July, 2024.
(3) For the purposes of sub-section (1), the short-term capital gains shall be computed
as per the following formula:—
X = A – B – C,
where,—
X = short-term capital gains;
A = full value of consideration received or accruing , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 98, '76.	(1) Irrespective of anything contained in section 2(101) or section 72, the
gains on the transfer or redemption or maturity, of a capital asset as mentioned
in sub-section (2) shall be treated as short-term capital gains and shall be computed
as per sub-section (3).
(2) For the purposes of sub-section (1), the capital asset shall be—
(a)	a unit of a Specified Mutual Fund acquired on or after the 1st April, 2023
or a Market Linked Debenture; or
(b)	an unlisted bond or an unlisted debenture which is transferred or
redeemed or matures on or after the 23rd July, 2024.
(3) For the purposes of sub-section (1), the short-term capital gains shall be computed
as per the following formula:—
X = A – B – C,
where,—
X = short-term capital gains;
A = full value of consideration received or accruing as a result of
the transfer or redemption or maturity of the debenture or unit or
bond;
B = the cost of acquisition of the debenture or unit or bond; and
C = the expenditure incurred wholly and exclusively in connection
with such transfer or redemption or maturity.
(4) In computing capital gains under sub-section (3), no deduction shall be allowed
for any sum paid as securities transaction tax as per Chapter VII of the Finance
(No. 2) Act, 2004 (23 of 2004).
(5) For the purposes of this section,—
(a)	“Market Linked Debenture” means a security, by whatever name called,
which has an underlying principal component in the form of a debt
security and where the returns are linked to market returns on other
underlying securities or indices, and include any security classified or
regulated as a market linked debenture by the Securities and Exchange
Board of India;
(b)	“Specified Mutual Fund” means a Mutual Fund, by whatever name
called, which invests more than 65% of its total proceeds in debt and
money market instruments or a fund which invests 65% or more of its
total proceeds in units of such Mutual Fund, subject to the following:—
(i)	the percentage of investment in debt and money market instruments
or in units of a fund shall be computed with reference to the annual
average of the daily closing figures;
(ii)	“debt and money market instruments” shall include any securities,
by whatever name called, classified or regulated as debt and money
market instruments by the Securities and Exchange Board of India.
Special provision for computation of capital gains in case of slump sale.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (552, 9, 'Sec 77', 'Special provision for computation of capital gains in case of slump sale.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 77.	(1) Any profits or gains arising from the slump sale effected in the tax year
shall be chargeable to income-tax as long-term capital gains and shall be
deemed to be the income of the tax year in which the transfer took place, subject
to the provisions of sub-section (2).
(2) The profits and gains arising from a slump sale involving the transfer of a capital
asset, being one or more undertakings or divisions owned and held by an assessee
for thirty-six months or less, immediately before the date of its transfer, shall be
treated as short-term capital gains.
(3) In relation to capital assets, being an undertaking or division transferred by
way of slump sale,—
(a)	the “net worth” of the undertaking or division shall be deemed to be the
cost of acquisition and the cost of improvement for s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 77: Slump sale = FMV minus net worth (ignore reval); <=36m STCG; CA report by Sec 63.', 100, '77.	(1) Any profits or gains arising from the slump sale effected in the tax year
shall be chargeable to income-tax as long-term capital gains and shall be
deemed to be the income of the tax year in which the transfer took place, subject
to the provisions of sub-section (2).
(2) The profits and gains arising from a slump sale involving the transfer of a capital
asset, being one or more undertakings or divisions owned and held by an assessee
for thirty-six months or less, immediately before the date of its transfer, shall be
treated as short-term capital gains.
(3) In relation to capital assets, being an undertaking or division transferred by
way of slump sale,—
(a)	the “net worth” of the undertaking or division shall be deemed to be the
cost of acquisition and the cost of improvement for sections 72 and 73;
and
(b)	the fair market value of the capital assets on the date of transfer, calcu­
lated in such manner, as may be prescribed, shall be deemed to be the
full value of the consideration received or accruing as a result of such
transfer.
(4) Every assessee, in the case of a slump sale, shall furnish in the prescribed form
a report of an accountant, before the specified date referred to in section 63, and
the report shall—
(a)	include the computation of the net worth of the undertaking or division;
and
(b)	certify that the net worth has been correctly arrived at as per the provi­
sions of this section.
(5) For the purposes of this section,—
(a)	the “net worth” shall be the “aggregate value of total assets” of the under­
taking or division, as reduced by the value of its liabilities as appearing
in the books of account, and for computing net worth, any change in the
value of assets due to revaluation shall be ignored;
(b)	the “aggregate value of total assets” shall,—
(i)	for depreciable assets, be the written down value of the block of
assets determined under section 41(1)(c);
(ii)	for capital asset being goodwill of a business or profession, which
was not acquired by the assessee by purchase from a previous
owner, be nil;
(iii)	for capital assets for which the entire expenditure has been allowed
or is allowable as a deduction under section 46, be nil; and
(iv)	for other assets, be the book value.
Special provision for full value of consideration in certain cases.', false, null, 'What it does — Computes Capital gains on a slump sale of undertakings or divisions using deemed fair market value and net worth.
Who it binds — Any assessee transferring an undertaking or division by slump sale during a tax year.
When it bites — Upon a slump sale. Gains are long-term by default, or short-term if held thirty-six months or less immediately before transfer.
What happens — Prescribed fair market value on transfer date is deemed full value of consideration; net worth is deemed cost of acquisition and improvement. Net worth equals aggregate value of total assets minus book liabilities, ignoring revaluation. Depreciable assets enter at written down value under section 41(1)(c). An accountant''s report certifying net worth must be furnished before the specified date under section 63.
The exception / carve-out — Revaluation changes in asset value must be ignored when computing net worth.', 'Example 1 — A company transfers a division by slump sale in Tax Year 2026-27 after holding it for thirty-six months. Under section 77, the gain is short-term capital gain, full value of consideration is prescribed fair market value on transfer date, cost is net worth ignoring revaluation, and an accountant''s report must be filed before the section 63 specified date.', 'ICAI tests the thirty-six-month threshold for short-term versus long-term slump sale gains, ignoring revaluation in net worth, taking depreciable assets at WDV under section 41(1)(c), and the mandatory accountant''s report before the section 63 specified date. Using actual sale price instead of prescribed FMV is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:07'),
  (553, 9, 'Sec 79', 'Special provision for full value of consideration for transfer of share other than quoted share.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 79.	(1) If the consideration received or accruing from the transfer of a capital
asset, being share of a company other than a quoted share, is less than the fair
market value of such share determined in the manner as may be prescribed, the
value so determined shall be deemed to be the full value of consideration received
or accruing as a result of such transfer for the purposes of section 72.
(2) The provisions of sub-section (1) shall not apply to any consideration received
or accruing as a result of transfer by such class of persons and subject to such con­
ditions, as may be prescribed.
(3) For the purposes of this section, the expression “quoted share” means the share
quoted on any recognised stock exchange with regularity from time to time, where
the quotation of such share is based o, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 79: Unquoted share sold below prescribed FMV -> FMV becomes FVC under Sec 72.', 102, '79.	(1) If the consideration received or accruing from the transfer of a capital
asset, being share of a company other than a quoted share, is less than the fair
market value of such share determined in the manner as may be prescribed, the
value so determined shall be deemed to be the full value of consideration received
or accruing as a result of such transfer for the purposes of section 72.
(2) The provisions of sub-section (1) shall not apply to any consideration received
or accruing as a result of transfer by such class of persons and subject to such con­
ditions, as may be prescribed.
(3) For the purposes of this section, the expression “quoted share” means the share
quoted on any recognised stock exchange with regularity from time to time, where
the quotation of such share is based on current transaction made in the ordinary
course of business.
Fair market value deemed to be full value of consideration in certain cases.', false, null, 'What it does — Replaces understated transfer consideration for unquoted shares with prescribed fair market value for computing Capital gains.
Who it binds — Any assessee transferring a capital asset that is a share of a company other than a quoted share.
When it bites — Whenever the consideration received or accruing on transferring such share is less than its fair market value determined in the prescribed manner.
What happens — The prescribed fair market value is deemed to be the full value of consideration received or accruing for the purposes of section 72. A quoted share means a share quoted on a recognised stock exchange with regularity from time to time based on current transactions made in the ordinary course of business.
The exception / carve-out — Sub-section (1) does not apply to transfers by such class of persons and subject to such conditions as may be prescribed.', 'Example 1 — A shareholder transfers shares of an unlisted private company in Tax Year 2026-27 at a negotiated price below the fair market value determined under prescribed rules. Under section 79, the prescribed fair market value replaces the actual price as full value of consideration under section 72.', 'ICAI tests whether thinly traded shares without regular current ordinary-course quotations count as quoted shares, and whether actual price or prescribed FMV governs when actual price is lower. Using an arbitrary transaction price instead of prescribed FMV is the trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (554, 9, 'Sec 80', 'Fair market value deemed to be full value of consideration in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 80.	If the consideration received or accruing from the transfer of a capital asset
is not ascertainable or cannot be determined, its fair market value on the date
of transfer shall be deemed to be the full value of consideration received or accruing
as a result of such transfer for the purposes of computing income under the head
“Capital gains”.
Advance money received., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 104, '80.	If the consideration received or accruing from the transfer of a capital asset
is not ascertainable or cannot be determined, its fair market value on the date
of transfer shall be deemed to be the full value of consideration received or accruing
as a result of such transfer for the purposes of computing income under the head
“Capital gains”.
Advance money received.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (555, 9, 'Sec 81', 'Advance money received.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 81.	Where any capital asset was, on any previous occasion, the subject of nego-
tiations for its transfer, any advance or other money received and retained by
the assessee in respect of such negotiations—
(a)	shall be deducted from the cost for which the asset was acquired or
the written down value or the fair market value, as the case may be, in
computing the cost of acquisition;
(b)	shall not be deducted from the said cost, where such advance or other
money has been included in the total income of the assessee for any
tax year as per the provisions of section 92(2)(h) of this Act or section
56(2)(ix) of the Income-tax Act, 1961 (43 of 1961).
Profit on sale of property used for residence., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 81: Forfeited advance cuts COA/WDV/FMV ONLY if NOT already taxed u/s 92(2)(h) or 56(2)(ix).', 106, '81.	Where any capital asset was, on any previous occasion, the subject of nego-
tiations for its transfer, any advance or other money received and retained by
the assessee in respect of such negotiations—
(a)	shall be deducted from the cost for which the asset was acquired or
the written down value or the fair market value, as the case may be, in
computing the cost of acquisition;
(b)	shall not be deducted from the said cost, where such advance or other
money has been included in the total income of the assessee for any
tax year as per the provisions of section 92(2)(h) of this Act or section
56(2)(ix) of the Income-tax Act, 1961 (43 of 1961).
Profit on sale of property used for residence.', false, null, 'What it does — Adjusts the cost of acquisition of a capital asset when an assessee receives and retains forfeited advance or other money from earlier failed transfer negotiations.
Who it binds — Any assessee who previously negotiated the transfer of a capital asset and received and retained advance or other money in respect of those negotiations.
When it bites — When computing the cost of acquisition (or written down value or fair market value) upon subsequent computation of Capital gains on that asset.
What happens — The advance or other money received and retained is deducted from the cost of acquisition, written down value, or fair market value, as the case may be.
The exception / carve-out — No deduction from cost is made if that advance or other money has already been included in the assessee''s total income for any tax year under section 92(2)(h) of the Income-tax Act, 2025 or section 56(2)(ix) of the Income-tax Act, 1961.', 'Example 1 — A property owner forfeits an advance during Tax Year 2026-27 after a buyer backs out, and that forfeited sum is included in total income under section 92(2)(h). When the asset is later transferred, section 81(b) ensures that the forfeited amount is not deducted again from the cost of acquisition.', 'ICAI tests avoiding double taxation of forfeited advance money: reduce cost only if the advance was not already taxed under section 92(2)(h) or section 56(2)(ix) of the 1961 Act. Deducting a taxed advance from cost again is the main trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:08');
select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));

commit;
