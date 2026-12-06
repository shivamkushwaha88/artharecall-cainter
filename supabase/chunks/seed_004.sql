-- =============================================================================
-- ArthaRecall seed — 004  |  Sections 362-548
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Sections 362..548
insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,
                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                       exam_priority, source_verified, item_type, mnemonic, sort_order,
                       bare_act_text, is_amended, amendment_note, decoder_text,
                       examples_text, exam_angle, created_at, updated_at) values
  (362, 28, 'Sec 132', 'Constitution of National Financial Reporting Authority (NFRA)', 'Companies Act, 2013', '2026-27', null, 'Central Govt constitutes **NFRA** to oversee auditing/accounting quality. Rules (Rule 3): Jurisdiction covers Listed cos, Insurance/Banking/Electricity cos, and Unlisted Public cos with Paid-up Capital >= **Rs. 500 Cr**, OR Turnover >= **Rs. 1,000 Cr**, OR Loans/Debentures/Deposits >= **Rs. 500 Cr**! Powers: Investigate professional/other misconduct of CAs/firms (NO other body can investigate once NFRA initiates!). Penalties: Individual CA: **Rs. 1 Lakh to 5x fees received** + debarment **6 months to 10 years**; Firm: **Rs. 5 Lakhs to 10x fees received** + debarment **6 months to 10 years**! Appeal lies to **NCLAT**.', null, 'ICAI Traps: (1) Thinking ICAI Disciplinary Committee can concurrently investigate a Big-4 audit case after NFRA takes cognizance — Sec 132(4) EXPRESSLY BARS any other institute from initiating/continuing proceedings! (2) Confusing individual 5x multiplier vs firm 10x multiplier!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 132 = NFRA Watchdog (500/1000/500): Individual 1L-5x, Firm 5L-10x, 6m-10yr Ban, NCLAT Appeal!', 4, 'Section 132. Constitution of Natural Financial Reporting Authority.— (1) The Central Government may,
by notification, constitute a National Financial Reporting Authority to provide for matters relating to
accounting and auditing standards under this Act.
(2) Notwithstanding anything contained in any other law for the time being in force, the National
Financial Reporting Authority shall—
(a) make recommendations to the Central Government on the formulation and laying down of
accounting and auditing policies and standards for adoption by companies or class of companies or
their auditors, as the case may be;
(b) monitor and enforce the compliance with accounting standards and auditing standards in such
manner as may be prescribed;
(c) oversee the quality of service of the professions associated with ensuring compliance with
such standards, and suggest measures required for improvement in quality of service and such other
related matters as may be prescribed; and
(d) perform such other functions relating to clauses (a), (b) and (c) as may be prescribed.
(3) The National Financial Reporting Authority shall consist of a chairperson, who shall be a person
of eminence and having expertise in accountancy, auditing, finance or law to be appointed by the Central
Government and such other members not exceeding fifteen consisting of part-time and full-time members
as may be prescribed:
Provided that the terms and conditions and the manner of appointment of the chairperson and
members shall be such as may be prescribed:
Provided further that the chairperson and members shall make a declaration to the Central
Government in the prescribed form regarding no conflict of interest or lack of independence in respect of
his or their appointment:
Provided also that the chairperson and members, who are in full-time employment with National
Financial Reporting Authority shall not be associated with any audit firm (including related consultancy
firms) during the course of their appointment and two years after ceasing to hold such appointment.
(4) Notwithstanding anything contained in any other law for the time being in force, the National
Financial Reporting Authority shall—
(a) have the power to investigate, either suo motu or on a reference made to it by the Central
Government, for such class of bodies corporate or persons, in such manner as may be pres', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (363, 28, 'Sec 133', 'Central Government to Prescribe Accounting Standards', 'Companies Act, 2013', '2026-27', null, 'Central Government may prescribe the standards of accounting or any addendum thereto, as recommended by **ICAI**, in consultation with and after examination of the recommendations made by **NFRA**.', null, 'Forgetting the mandatory two-stage statutory channel: ICAI recommends -> NFRA examines -> CG notifies.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 133 = Accounting Standards Formula: ICAI -> NFRA -> Central Govt Notification!', 5, 'Section 133. Central Government to prescribe accounting standards.— The Central Government may
prescribe the standards of accounting or any addendum thereto, as recommended by the Institute of
Chartered Accountants of India, constituted under section 3 of the Chartered Accountants Act, 1949 (38
of 1949), in consultation with and after examination of the recommendations made by the National
Financial Reporting Authority.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (364, 29, 'Sec 146', 'Auditors to Attend General Meeting', 'Companies Act, 2013', '2026-27', null, 'All notices of, and other communications relating to, any general meeting MUST be forwarded to the auditor of the company, AND the auditor SHALL, **unless otherwise exempted by the company**, attend either by himself or through his **authorised representative (who MUST also be qualified to be an auditor!)** any general meeting and shall have right to be heard on any part of business concerning him as auditor.', null, 'ICAI Exam Classic: Can a CA audit firm send an **articled clerk / semi-qualified audit manager** (not a practicing CA) to attend the AGM u/s 146? NO — the authorised representative MUST himself be **qualified to be an auditor**!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 146 = Auditor Must Get Notice & Attend GM (Rep MUST Be Qualified CA Unless Exempt)!', 7, 'Section 146. Auditors to attend general meeting.— All notices of, and other communications relating to,
any general meeting shall be forwarded to the auditor of the company, and the auditor shall, unless
otherwise exempted by the company, attend either by himself or through his authorised representative,
who shall also be qualified to be an auditor, any general meeting and shall have right to be heard at such
meeting on any part of the business which concerns him as the auditor.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (365, 29, 'Sec 147', 'Punishment for Contravention (Audit & Auditors Sec 139 to 146)', 'Companies Act, 2013', '2026-27', null, 'Non-compliance with Sec 139-146:
- Company: **Rs. 25,000 to Rs. 5,00,000**; Officer in Default: **Rs. 10,000 to Rs. 1,00,000** (imprisonment omitted post-2020).
- Auditor contravening Sec 139, 144 or 145: **Rs. 25,000 to Rs. 5,00,000 OR 4x remuneration** whichever is less. If knowing/willful with intent to deceive Co/shareholders/creditors/tax: Imprisonment up to **1 year** + Fine **Rs. 50,000 to Rs. 25,00,000 OR 8x remuneration** whichever is less + **Refund remuneration** + pay **damages** for loss!
- Audit Firm joint liability [Sec 147(5)]: Partner(s) who acted fraudulently are **jointly and severally** liable criminally & civilly along with the Firm (for civil damages; criminal jail applies ONLY to concerned fraudulent partner(s)!).', null, 'ICAI Traps: (1) Including **Sec 143(12) fraud failure** penalty under Sec 147 (Sec 143(15) has its own 5L/1L penalty; Sec 147(2) covers **Sec 139, 144, 145** + Rule checks); (2) Making non-guilty partners face **criminal imprisonment** in an audit firm — ONLY civil liability is joint & several for firm!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 147 = 4x Unintentional (25K-5L), 8x Intentional + 1Yr Jail + Refund! Civil Shared, Jail Only on Guilty Partner!', 8, 'Section 147. Punishment for contravention.— (1) If any of the provisions of sections 139 to 146 (both
inclusive) is contravened, the company shall be punishable with fine which shall not be less than twentyfive thousand rupees but which may extend to five lakh rupees and every officer of the company who is in
default shall be punishable with imprisonment for a term which may extend to one year or with fine
which shall not be less than ten thousand rupees but which may extend to one lakh rupees, or with both.
(2) If an auditor of a company contravenes any of the provisions of section 139, section 143, section
144 or section 145, the auditor shall be punishable with fine which shall not be less than twenty-five
thousand rupees but which may extend to five lakh rupees:
Provided that if an auditor has contravened such provisions knowingly or wilfully with the intention
to deceive the company or its shareholders or creditors or tax authorities, he shall be punishable with
imprisonment for a term which may extend to one year and with fine which shall not be less than one lakh
rupees but which may extend to twenty-five lakh rupees.
(3) Where an auditor has been convicted under sub-section (2), he shall be liable to—
(i) refund the remuneration received by him to the company; and
(ii) pay for damages to the company, statutory bodies or authorities or to any other persons for
loss arising out of incorrect or misleading statements of particulars made in his audit report.
(4) The Central Government shall, by notification, specify any statutory body or authority or an
officer for ensuring prompt payment of damages to the company or the persons under clause (ii) of subsection (3) and such body, authority or officer shall after payment of damages to such company or persons
file a report with the Central Government in respect of making such damages in such manner as may be
specified in the said notification.
(5) Where, in case of audit of a company being conducted by an audit firm, it is proved that the
partner or partners of the audit firm has or have acted in a fraudulent manner or abetted or colluded in any
fraud by, or in relation to or by, the company or its directors or officers, the liability, whether civil or
criminal as provided in this Act or in any other law for the time being in force, for such act shall be of the
partner or partn', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (366, 88, 'Sec 379', 'Application of Act to Foreign Companies', 'Companies Act, 2013', '2026-27', null, 'Sections **380 to 386 and 392 & 393** apply to ALL foreign companies (Sec 2(42)). **PROVISO [Sec 379(2)] — The 50% Rule**: Where **>= 50% of paid-up share capital** (equity + preference, or either!) of a foreign company is held by **one or more Indian citizens** OR **one or more Indian companies/bodies corporate** (singly or in aggregate), such foreign company MUST comply with the provisions of Chapter XXII AND **such other provisions of this Act as may be prescribed** as if it were a **company incorporated in India**!', null, 'ICAI Numerical Trap: Checking ONLY equity shares for the 50% Indian holding trigger — Sec 379(2) says **paid-up share capital, whether equity or preference or partly equity and partly preference**!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 379 = Foreign Co >=50% Owned by Indians (Eq+Pref) -> Treated as Indian Co!', 1, 'Section 379. Application of Act to foreign companies.— Where not less than fifty per cent. of the paid-up
share capital, whether equity or preference or partly equity and partly preference, of a foreign company is
held by one or more citizens of India or by one or more companies or bodies corporate incorporated in
India, or by one or more citizens of India and one or more companies or bodies corporate incorporated in
India, whether singly or in the aggregate, such company shall comply with the provisions of this Chapter
and such other provisions of this Act as may be prescribed with regard to the business carried on by it in
India as if it were a company incorporated in India.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (367, 88, 'Sec 380', 'Documents, etc., to be Delivered to Registrar by Foreign Companies', 'Companies Act, 2013', '2026-27', null, 'Every foreign company establishing a place of business in India MUST within **30 DAYS** deliver to **ROC (New Delhi)** in **Form FC-1** (authenticated English translation if foreign language): charter/statutes/MOA/AOA, full address of principal office, list of directors & secretary, name/address of resident Indian person(s) authorised to accept legal notice, Indian principal place of business, particulars of prior business places, and declaration that no director/rep is debarred.
Any **ALTERATION** in delivered documents must be filed in **Form FC-2** within **30 DAYS** of alteration!', null, 'ICAI Traps: (1) Filing FC-1 with state ROC instead of **Registrar at New Delhi** (Rule 3/8); (2) Missing that electronic mode (virtual server/e-commerce even without physical brick-and-mortar branch u/s 2(42)) ALSO triggers FC-1 within 30 days!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 380 = Land in India -> FC-1 to Delhi ROC in 30 Days; Change -> FC-2 in 30 Days!', 2, 'Section 380. Documents, etc., to be delivered to Registrar by foreign companies.— (1) Every foreign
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
registration, a return containing the particulars of the alteration in the prescribed form.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (368, 88, 'Sec 381', 'Accounts of Foreign Company', 'Companies Act, 2013', '2026-27', null, 'Every foreign company MUST every calendar/financial year prepare a Balance Sheet and P&L Account containing prescribed particulars (Schedule III format for Indian operations + global audited accounts with **certified English translation**) and deliver copies to ROC in **Form FC-3** within **6 MONTHS** of close of financial year (ROC may extend up to **3 months** for special reasons!). Audit of Indian business accounts must be done by a **Practicing Chartered Accountant in India** (or firm/LLP of CAs).', null, 'ICAI Traps: (1) Thinking Indian operations accounts of a foreign company can be audited solely by a **US CPA / UK Chartered Accountant** — Rule 5 STRICTLY requires audit by a **Practicing Chartered Accountant in India**; (2) Filing within 30 days of AGM instead of **6 months from FY close**!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 381 = FC-3 Within 6 Months (+3 Max) Audited by INDIAN CA!', 3, 'Section 381. Accounts of foreign company.— (1) Every foreign company shall, in every calendar year,—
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
sub-section (1) is made out.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (369, 88, 'Sec 382', 'Display of Name, etc., of Foreign Company', 'Companies Act, 2013', '2026-27', null, 'Foreign company must: (a) conspicuously exhibit its name and country of incorporation outside every Indian office/place of business in **English AND local vernacular letters**; (b) state same + whether **liability of members is limited** on all bill-heads, letter paper, notices, advertisements & official publications (in English).', null, 'Forgetting **vernacular (local language)** requirement applies ONLY to the office nameplate, whereas **limited liability** status must appear on stationery/prospectus in English.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 382 = Foreign Board: English + Local Language! Stationery: English + Limited Liability Notice!', 4, 'Section 382. Display of name, etc., of foreign company.— Every foreign company shall—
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
one of the languages in general use in the locality in which the office or place is situate.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (370, 88, 'Sec 383', 'Service on Foreign Company', 'Companies Act, 2013', '2026-27', null, 'Any process, notice, or document is deemed sufficiently served on a foreign company if addressed to the **authorised person whose name & address was delivered to ROC u/s 380** and left at/sent by post or electronic mode to that address. Even if the foreign company defaults in appointing/updating or the person refuses/dies, leaving it at/posting to **any place of business established by it in India** is valid service!', null, 'Thinking a foreign company can dodge Indian court summons by withdrawing its resident representative without notifying ROC u/s 380.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 383 = Serve Notice to FC-1 Rep OR Any Indian Office!', 5, 'Section 383. Service on foreign company.— Any process, notice, or other document required to be served
on a foreign company shall be deemed to be sufficiently served, if addressed to any person whose name
and address have been delivered to the Registrar under section 380 and left at, or sent by post to, the
address which has been so delivered to the Registrar or by electronic mode.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (371, 88, 'Sec 384', 'Debentures, Annual Return, Registration of Charges, Books of Account & Inspection', 'Companies Act, 2013', '2026-27', null, 'Mutatis mutandis applies to foreign companies: (1) **Section 71** (Debentures); (2) **Section 92** Annual Return -> file in **Form FC-4** within **60 DAYS** from last day of financial year; (3) **Section 135** (CSR — applies if foreign company Indian operations breach CSR thresholds!); (4) **Chapter VI** (Registration of Charges on Indian properties); (5) **Chapter IX (Sec 128)** Books of Account relating to **monies received/expended, sales/purchases & assets/liabilities in India**; (6) Section **159-162 / 206-229** Inspection/Inquiry!', null, 'ICAI Exam Classic: (1) Thinking CSR (Sec 135) applies ONLY to Indian domestic companies — **Sec 384/CSR Rules apply Sec 135 to Foreign Companies having branch/project offices in India**! (2) Mixing **FC-3** (6 months Accounts) with **FC-4** (60 days Annual Return)!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 384 = Foreign Co Must Do: 71 Deb, FC-4 in 60 Days, 135 CSR, Ch VI Charges, Sec 128 Indian Books!', 6, 'Section 384. Debentures, annual return, registration of charges, books of account and their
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
company as they apply to a company incorporated in India.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (372, 88, 'Sec 385', 'Fee for Registration of Documents', 'Companies Act, 2013', '2026-27', null, 'A foreign company shall pay to the Registrar such fee for registering any document required to be registered under Chapter XXII as may be prescribed (per Companies (Registration of Foreign Companies) Rules, 2014 fee table).', null, 'Assuming foreign companies enjoy Indian small company reduced fee slabs — foreign companies follow separate Rule fee schedule.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 385 = Foreign Co Statutory Filing Fees to ROC New Delhi!', 7, '385. Fee for registration of documents.— There shall be paid to the Registrar for registering any
document required by the provisions of this Chapter to be registered by him, such fee, as may be
prescribed.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (373, 88, 'Sec 386', 'Interpretation (Chapter XXII Definitions)', 'Companies Act, 2013', '2026-27', null, 'For Sections 379-385: (a) **''Certified''** means certified in prescribed manner to be a true copy or correct translation; (b) **''Director''** includes any person per whose directions/instructions Board is accustomed to act (Shadow Director included!); (c) **''Place of business''** includes a **share transfer or registration office**.', null, 'ICAI Trap: Treating a mere share-registration desk or Indian electronic hosting as NOT constituting a ''place of business'' u/s 386!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 386 = Foreign Co Definitions: Shadow Directors & Share Transfer Desk = Place of Business!', 8, 'Section 386. Interpretation.— For the purposes of the foregoing provisions of this Chapter,—
(a) the expression ―certified‖ means certified in the prescribed manner to be a true copy or a
correct translation;
(b) the expression ―director‖, in relation to a foreign company, includes any person in accordance
with whose directions or instructions the Board of Directors of the company is accustomed to act; and
(c) the expression ―place of business‖ includes a share transfer or registration office.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (374, 88, 'Sec 387', 'Dating of Prospectus & Particulars to be Contained Therein (Foreign Co)', 'Companies Act, 2013', '2026-27', null, 'No person shall issue/circulate in India any prospectus offering securities of a company incorporated outside India unless prospectus is **dated and signed**, states company''s **instrument of constitution, enactment, Indian address for inspection, date/country of incorporation, Indian business office**, and complies with Sec 26 disclosures!', null, 'Thinking a foreign company issuing securities in India can omit Indian inspection address for its foreign charter.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 387 = Foreign IPO Prospectus Needs Date, Sign, Charter Inspection Address in India & Sec 26!', 9, 'Section 387. Dating of prospectus and particulars to be contained therein.— (1) No person shall issue,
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
prospectus or form of application relating', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (375, 88, 'Sec 388', 'Provisions as to Expert''s Consent and Allotment (Foreign Co Prospectus)', 'Companies Act, 2013', '2026-27', null, 'No person shall issue in India a foreign company prospectus purporting to contain a statement by an expert UNLESS: (a) expert gave **written consent** and did not withdraw it before registration; AND (b) statement appears on prospectus saying expert gave and did not withdraw consent! ''Expert'' carries same Sec 2(38) meaning (engineer, valuer, CA, CS, CWA, etc.).', null, 'Issuing an Indian offer document quoting a foreign valuer/CA without prior unwithdrawn written consent u/s 388.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 388 = Foreign Prospectus Expert Consent Mirrors Domestic Sec 26(5)!', 10, '388. Provisions as to expert''s consent and allotment.— (1) No person shall issue, circulate or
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
therein or issued therewith.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (376, 88, 'Sec 389', 'Registration of Prospectus (Foreign Co)', 'Companies Act, 2013', '2026-27', null, 'No person shall issue/circulate in India a prospectus of a company incorporated outside India unless a **copy certified by Chairperson and two other directors** (approved by managing body resolution) is first delivered for registration to **ROC (New Delhi)** along with **expert''s written consent**, copies of **material contracts / underwriting agreements**, and power of attorney!', null, 'Forgetting the special **Chairperson + 2 Directors** certification signature rule (unlike regular Sec 26 signed by proposed/existing directors).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 389 = Deliver Foreign Prospectus to Delhi ROC Signed by Chair + 2 Directors!', 11, '389. Registration of prospectus.— No person shall issue, circulate or distribute in India any
prospectus offering for subscription in securities of a company incorporated or to be incorporated outside
India, whether the company has or has not established, or when formed will or will not establish, a place
of business in India, unless before the issue, circulation or distribution of the prospectus in India, a copy
thereof certified by the chairperson of the company and two other directors of the company as having
been approved by resolution of the managing body has been delivered for registration to the Registrar and
the prospectus states on the face of it that a copy has been so delivered, and there is endorsed on or
attached to the copy, any consent to the issue of the prospectus required by section 388 and such
documents as may be prescribed.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (377, 88, 'Sec 390', 'Offer of Indian Depository Receipts (IDR)', 'Companies Act, 2013', '2026-27', null, 'Central Government may make rules (read with Companies (Registration of Foreign Companies) Rules Rule 13 & SEBI ICDR) for offer of **Indian Depository Receipts (IDRs)**, disclosures in IDR prospectus/red herring prospectus, manner of sale/transfer/redemption, and applicability of Chapter XXII & Penalties!', null, 'Thinking IDRs are issued directly by foreign companies without a Domestic Depository and SEBI/CG rules.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 390 = Foreign Co Raises INR in India via Domestic Depository = IDR!', 12, '390. Offer of Indian Depository Receipts.— Notwithstanding anything contained in any other law
for the time being in force, the Central Government may make rules applicable for—
(a) the offer of Indian Depository Receipts;
(b) the requirement of disclosures in prospectus or letter of offer issued in connection with Indian
Depository Receipts;
(c) the manner in which the Indian Depository Receipts shall be dealt with in a depository mode
and by custodian and underwriters; and
(d) the manner of sale, transfer or transmission of Indian Depository Receipts,
by a company incorporated or to be incorporated outside India, whether the company has or has not
established, or will or will not establish, any place of business in India.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (378, 88, 'Sec 391', 'Application of Sections 34 to 36 and Chapter XX', 'Companies Act, 2013', '2026-27', null, 'Sec 34-36 (Criminal/Civil prospectus misstatement & fraudulent inducement u/s 447) apply to issue of prospectus/IDRs by foreign companies, AND **Chapter XX (Winding Up)** applies mutatis mutandis to foreign companies registered u/s 380 upon ceasing business/winding up in India!', null, 'Claiming a foreign company closing down Indian branch cannot be wound up under Companies Act 2013 in India — Sec 391(2) applies Chapter XX!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 391 = Foreign Co Defaults in IPO -> Sec 34-36 Fraud! Shutting Indian Office -> Ch XX Winding Up!', 13, 'Section 391. Application of sections 34 to 36 and Chapter XX.— (1) The provisions of sections 34 to 36
(both inclusive) shall apply to—
(i) the issue of a prospectus by a company incorporated outside India under section 389 as they
apply to prospectus issued by an Indian company;
(ii) the issue of Indian Depository Receipts by a foreign company.
(2) The provisions of Chapter XX shall apply mutatis mutandis for closure of the place of business of
a foreign company in India as if it were a company incorporated in India.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (379, 88, 'Sec 392', 'Punishment for Contravention (Foreign Companies)', 'Companies Act, 2013', '2026-27', null, 'Foreign company contravening ANY provision of Chapter XXII: **Company fine Rs. 1,00,000 to Rs. 3,00,000** + continuing default **up to Rs. 50,000 per day**! **Every Officer in Default**: Fine **Rs. 25,000 to Rs. 5,00,000** (imprisonment omitted by Companies Amendment Act 2020!).', null, 'ICAI Trap: Writing old pre-2020 **6-month imprisonment** for officers u/s 392 — Companies Amendment Act 2020 removed imprisonment; ONLY fine **₹25,000–₹5,00,000** applies!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 392 = Foreign Co Default: Co 1L-3L (+50K/day), Officer 25K-5L (Jail Deleted in 2020)!', 14, 'Section 392. Punishment for contravention.— Without prejudice to the provisions of section 391, if a
foreign company contravenes the provisions of this Chapter, the foreign company shall be punishable
with fine which shall not be less than one lakh rupees but which may extend to three lakh rupees and in
the case of a continuing offence, with an additional fine which may extend to fifty thousand rupees for
every day after the first during which the contravention continues and every officer of the foreign
company who is in default shall be punishable with imprisonment for a term which may extend to six
months or with fine which shall not be less than twenty-five thousand rupees but which may extend to
five lakh rupees, or with both.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (380, 88, 'Sec 393', 'Company''s Failure to Comply Not to Affect Validity of Contracts, etc.', 'Companies Act, 2013', '2026-27', null, 'Failure by a foreign company to comply with any provision of Chapter XXII does NOT affect the **validity of any contract, dealing or transaction** entered into by the company or its liability to be sued thereon; **HOWEVER**, the company shall **NOT be entitled to bring any suit, claim any set-off, make any counter-claim or institute any legal proceeding** in respect of such contract until it HAS complied with Chapter XXII!', null, 'ICAI Exam Favorite: Can an Indian vendor sue an unregistered foreign company (no FC-1 filed) for unpaid goods? **YES!** Can that unregistered foreign company sue the Indian customer to recover money? **NO — strictly barred until Chapter XXII compliance!**', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 393 = One-Way Lock: Defaulter Foreign Co Can Be Sued, CANNOT Sue Till It Complies!', 15, 'Section 393. Company''s failure to comply with provisions of this Chapter not to affect validity of
contracts, etc.— Any failure by a company to comply with the provisions of this Chapter shall not affect
the validity of any contract, dealing or transaction entered into by the company or its liability to be sued in
respect thereof, but the company shall not be entitled to bring any suit, claim any set-off, make any
counter-claim or institute any legal proceeding in respect of any such contract, dealing or transaction,
until the company has complied with the provisions of this Act applicable to it.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (381, 88, 'Sec 393A', 'Company''s Power of Central Government to Exempt Foreign Companies', 'Companies Act, 2013', '2026-27', null, 'Central Government may, by notification, **exempt any class of foreign companies** or companies incorporated/to be incorporated outside India from any of the provisions of Chapter XXII; copy of notification must be laid before each House of Parliament for **30 days**.', null, 'Assuming foreign companies enjoy blanket self-exemption without CG notification u/s 393A.', 'LOW', 'ICAI_MODULE_VERIFIED', 'SECTION', 'SEC 393A = CG Relief Valve for Classes of Foreign Companies!', 16, 'Section 393A of the Companies Act, 2013 — Company''s Power of Central Government to Exempt Foreign Companies:
Central Government may, by notification, **exempt any class of foreign companies** or companies incorporated/to be incorporated outside India from any of the provisions of Chapter XXII; copy of notification must be laid before each House of Parliament for **30 days**.', false, null, null, null, null, '2026-11-25 06:55:56', '2026-11-25 06:55:56'),
  (385, 4, 'Sec 3(18) & 196-201', 'Concept of Tax Year, Partial Integration of Agricultural Income & Surcharge', 'Income-tax Act, 2025', 'May 2027', 'Sec 2(45), 111A, 112, 112A', 'Under the Income-tax Act, 2025, ''Previous Year'' and ''Assessment Year'' are replaced by a single ''Tax Year'' (12-month financial year starting 1st April; for new business, from date of setting up to 31st March). Agricultural income is exempt under Sch II but partially integrated if: (i) Net agricultural income > Rs. 5,000 AND (ii) Non-agricultural total income > Basic Exemption Limit (Rs. 4L under Sec 202(1) / Rs. 2.5L old). Surcharge under Sec 202(1) is capped at 25% (10% >50L-1Cr, 15% >1Cr-2Cr, 25% >2Cr).', null, 'Writing ''A.Y. 2027-28'' or ''P.Y. 2026-27'' instead of ''Tax Year 2026-27'', or applying 37% surcharge under Sec 202(1) (37% applies only to old regime >5 Cr).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'One Year = Tax Year; Agri >5K + Non-Agri >BEL = Integrate!', 3, 'Under the Income-tax Act, 2025, ''Previous Year'' and ''Assessment Year'' are replaced by a single ''Tax Year'' (12-month financial year starting 1st April; for new business, from date of setting up to 31st March). Agricultural income is exempt under Sch II but partially integrated if: (i) Net agricultural income > Rs. 5,000 AND (ii) Non-agricultural total income > Basic Exemption Limit (Rs. 4L under Sec 202(1) / Rs. 2.5L old). Surcharge under Sec 202(1) is capped at 25% (10% >50L-1Cr, 15% >1Cr-2Cr, 25% >2Cr).', true, 'Dual concepts of Previous Year & Assessment Year are abolished and unified into ''Tax Year'' (Sec 3) effective 1-4-2026.', 'The Income-tax Act, 2025 uses one period where the old Act used two: the tax year.
What it does: a tax year is the 12-month financial year beginning on 1st April; for a person newly carrying on a business or profession, it runs from the date the business or profession is set up to the following 31st March.
Who it binds: every assessee, because every computation, return and due date is anchored to it.
Agricultural income: it is exempt under Schedule II, but it is partially integrated where net agricultural income is more than Rs. 5,000 and your non-agricultural total income is above the basic exemption limit (Rs. 4,00,000 under Sec 202(1), Rs. 2,50,000 under the old regime). Once both conditions hold, the agricultural income is brought in for the limited purpose of working out the rate of tax on your non-agricultural income, and it stays exempt.
Surcharge: under Sec 202(1) it is capped at 25 per cent, with 10 per cent above Rs. 50 lakh up to 1 crore, 15 per cent above 1 crore up to 2 crore and 25 per cent above 2 crore.
There is no 37 per cent surcharge under Sec 202(1).', 'Example 1 — Your tax year is 1st April 2026 to 31st March 2027, so you write Tax Year 2026-27 throughout your answer. An answer that still says previous year or assessment year will be marked wrong.
Example 2 — Net agricultural income of Rs. 60,000 with non-agricultural total income of Rs. 6,00,000 crosses both conditions (more than Rs. 5,000, and above the Rs. 4,00,000 basic exemption limit), so the agricultural income is partially integrated and your non-agricultural income is taxed at a higher rate than it would be on its own. If the same agricultural income came with non-agricultural income of only Rs. 3,50,000, there would be no integration at all.
Example 3 — Total income Rs. 2,50,00,000 under Sec 202(1). Slab tax is Rs. 70,80,000 (nil to Rs. 4,00,000, then 5% to 10% to 15% to 20% to 25% up to Rs. 24,00,000, and 30% on the Rs. 2,26,00,000 above it). Surcharge at the maximum 25 per cent is Rs. 17,70,000, and tax plus surcharge is Rs. 88,50,000.', 'ICAI tests whether you have absorbed the new vocabulary by asking you to state the tax year for a given period and to write Tax Year 2026-27 in place of P.Y. 2026-27 and A.Y. 2027-28. The second trap is applying 37 per cent surcharge, which does not exist under Sec 202(1), where the ceiling is 25 per cent.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (389, 9, 'Sec 196, 197 & 198', 'Special Capital Gains Tax Rates — 20% STCG, 12.5% LTCG & Rs. 1.25L Equity Exemption', 'Income-tax Act, 2025', 'May 2027', 'Sec 111A, 112, 112A', 'Sec 196 (legacy 111A): STCG on STT-paid listed equity shares / equity-oriented MF / business trust taxed at 20%. Sec 197 (legacy 112): General LTCG taxed at 12.5% (no indexation, EXCEPT resident Individuals/HUFs selling land/building acquired BEFORE 23rd July 2024 pay lower of 12.5% without indexation OR 20% with indexation under Sec 197(3)). Sec 198 (legacy 112A): LTCG on STT-paid equity shares / equity MF taxed at 12.5% ONLY on gains EXCEEDING Rs. 1,25,000. Chapter VIII deductions are NOT allowed from Sec 196/197/198 CG, and Sec 156 rebate is barred on Sec 198.', null, 'Using old 15%/10%/1L rates instead of 20%/12.5%/1.25L, or forgetting the pre-23 July 2024 resident immovable property grandfathering option under Sec 197(3).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '196 = 20% Short; 197 = 12.5% Long (23-Jul-24 Shield); 198 = 1.25L Free + 12.5%', 2, 'Sec 196 (legacy 111A): STCG on STT-paid listed equity shares / equity-oriented MF / business trust taxed at 20%. Sec 197 (legacy 112): General LTCG taxed at 12.5% (no indexation, EXCEPT resident Individuals/HUFs selling land/building acquired BEFORE 23rd July 2024 pay lower of 12.5% without indexation OR 20% with indexation under Sec 197(3)). Sec 198 (legacy 112A): LTCG on STT-paid equity shares / equity MF taxed at 12.5% ONLY on gains EXCEEDING Rs. 1,25,000. Chapter VIII deductions are NOT allowed from Sec 196/197/198 CG, and Sec 156 rebate is barred on Sec 198.', false, '', 'Sec 196, Sec 197 and Sec 198 give three special rates for capital gains, each tied to a different kind of asset.
What it does: Sec 196 taxes short-term capital gains on listed equity shares, units of equity-oriented funds and units of business trusts traded with securities transaction tax at 20 per cent. Sec 197 taxes long-term capital gains at 12.5 per cent on any asset, without indexation. Sec 198 taxes long-term capital gains on such listed equity shares and equity-oriented funds at 12.5 per cent, and that charge bites only on the gain exceeding Rs. 1,25,000.
Who it binds: any assessee who has such a gain.
When it bites: on the transfer that produces the gain.
What happens: the gain is taxed at the flat rate, and the Chapter VIII deductions are not allowed against any of these gains.
The exception: a resident individual or HUF who sold land or building acquired before 23rd July 2024 may, under Sec 197(3), choose the lower of 12.5 per cent without indexation and 20 per cent with indexation. The rebate under Sec 156 is barred against the tax under Sec 198.', 'Example 1 — Short-term capital gain on listed equity shares traded with securities transaction tax is Rs. 50,000, the sale consideration being Rs. 3,00,000 and the cost Rs. 2,50,000. The tax under Sec 196 is 20 per cent of Rs. 50,000, that is Rs. 10,000.
Example 2 — Long-term capital gain on units of an equity-oriented fund is Rs. 2,00,000. The first Rs. 1,25,000 is outside the charge under Sec 198, and 12.5 per cent of the remaining Rs. 75,000 is Rs. 9,375.
Example 3 — A resident individual sells land acquired on 1 March 2023. The gain is Rs. 22,00,000 without indexation and Rs. 30,00,000 with indexation. Without indexation the tax is 12.5 per cent of Rs. 22,00,000, that is Rs. 2,75,000; with indexation it is 20 per cent of Rs. 30,00,000, that is Rs. 6,00,000. Sec 197(3) lets him take the lower, that is Rs. 2,75,000.', 'ICAI asks you to identify which of the three sections applies to a gain and to compute the tax, then tests the grandfathering option for property bought before 23rd July 2024. The trap is quoting the old 15 per cent, 10 per cent and Rs. 1,00,000 figures, and allowing Chapter VIII deductions or the Sec 156 rebate against these gains.', '2026-11-26 15:45:49', '2026-12-04 16:35:08'),
  (390, 12, 'Sec 126 & 153', 'Health Insurance (Sec 126) & Consolidated Savings/Deposit Interest Deduction (Sec 153)', 'Income-tax Act, 2025', 'May 2027', 'Sec 80D, 80TTA, 80TTB', 'Available ONLY when opting out of Sec 202(1): Sec 126 (legacy 80D): Health insurance premium (non-cash) + preventive health check-up (Rs. 5,000 cash allowed within overall cap) up to Rs. 25,000 (Rs. 50,000 if senior citizen) for self/spouse/dependent children + separate Rs. 25,000 (Rs. 50,000 if senior citizen) for parents; medical expenditure up to Rs. 50,000 for uninsured senior citizens. Sec 153 (merges 80TTA & 80TTB): Non-senior Individual/HUF gets deduction up to Rs. 10,000 on savings account interest; Resident Senior Citizen (>=60 yrs) gets up to Rs. 50,000 on BOTH savings & time/FD deposits with banks, co-op banks, or post office.', null, 'Allowing Sec 126 or Sec 153 under the default Section 202(1) regime, or treating Rs. 5,000 preventive check-up as over and above Rs. 25,000.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '126 = 25K+25K (50K Sr) Medical; 153 = 10K Savings / 50K Senior FD+Savings', 3, 'Available ONLY when opting out of Sec 202(1): Sec 126 (legacy 80D): Health insurance premium (non-cash) + preventive health check-up (Rs. 5,000 cash allowed within overall cap) up to Rs. 25,000 (Rs. 50,000 if senior citizen) for self/spouse/dependent children + separate Rs. 25,000 (Rs. 50,000 if senior citizen) for parents; medical expenditure up to Rs. 50,000 for uninsured senior citizens. Sec 153 (merges 80TTA & 80TTB): Non-senior Individual/HUF gets deduction up to Rs. 10,000 on savings account interest; Resident Senior Citizen (>=60 yrs) gets up to Rs. 50,000 on BOTH savings & time/FD deposits with banks, co-op banks, or post office.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (391, 34, 'Sec 403-408 & 424', 'Advance Tax Liability (Rs. 10,000), 4 Instalments & Default Interest (234B/234C Eq)', 'Income-tax Act, 2025', 'May 2027', 'Sec 208, 211, 234B, 234C', 'Sec 404: Advance tax is payable if estimated tax liability (after TDS/TCS) >= Rs. 10,000 (Exempt: resident senior citizen >=60 years having NO PGBP income). Sec 408 Instalments: 15 June >= 15%; 15 Sept >= 45%; 15 Dec >= 75%; 15 March = 100% (No interest if >=12% by Jun 15 & >=36% by Sep 15). Presumptive taxpayers under Sec 58 pay 100% by 15th March. Sec 424/425 (legacy 234B/234C): 1% p.m. simple interest on shortfall (<90% of assessed tax for Sec 424; 3 months per quarter & 1 month for Mar 15 for Sec 425).', null, 'Forgetting the 12%/36% tolerance buffer for June/September instalments or taxing a senior citizen without business income for advance tax.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '15-45-75-100 (12-36 buffer); >=10K pay; Senior non-PGBP exempt!', 7, 'Sec 404: Advance tax is payable if estimated tax liability (after TDS/TCS) >= Rs. 10,000 (Exempt: resident senior citizen >=60 years having NO PGBP income). Sec 408 Instalments: 15 June >= 15%; 15 Sept >= 45%; 15 Dec >= 75%; 15 March = 100% (No interest if >=12% by Jun 15 & >=36% by Sep 15). Presumptive taxpayers under Sec 58 pay 100% by 15th March. Sec 424/425 (legacy 234B/234C): 1% p.m. simple interest on shortfall (<90% of assessed tax for Sec 424; 3 months per quarter & 1 month for Mar 15 for Sec 425).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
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
  (401, 90, 'Sec 51 & Sec 52', 'GST TDS (2% above Rs. 2.5 Lakh) & ECO TCS (0.5%)', 'CGST Act, 2017', 'May 2027', 'Sec 51, 52', 'Sec 51 (GST TDS): Deducted at 2% (1% CGST + 1% SGST or 2% IGST) by Government, Local Authority, Govt Agencies, PSUs when total contract value (excluding GST) exceeds Rs. 2,50,000. Deposited via GSTR-7 by 10th of next month (No TDS if location of supplier and POS are in a different State from recipient registration). Sec 52 (GST TCS): Collected by Electronic Commerce Operators at 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) on net value of taxable supplies made through it where consideration is collected by ECO (does not apply to Sec 9(5) supplies). Filed via GSTR-8 by 10th of next month.', null, 'Including GST in the Rs. 2,50,000 contract threshold for Sec 51, or deducting TCS on Sec 9(5) services (ECO pays full tax on 9(5), so no TCS!), or quoting old 1% TCS rate instead of 0.5%.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SECTION', 'TDS 51 = 2% above 2.5L (10th); TCS 52 = 0.5% Net Supply (not 9(5))!', 2, 'Sec 51 (GST TDS): Deducted at 2% (1% CGST + 1% SGST or 2% IGST) by Government, Local Authority, Govt Agencies, PSUs when total contract value (excluding GST) exceeds Rs. 2,50,000. Deposited via GSTR-7 by 10th of next month (No TDS if location of supplier and POS are in a different State from recipient registration). Sec 52 (GST TCS): Collected by Electronic Commerce Operators at 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) on net value of taxable supplies made through it where consideration is collected by ECO (does not apply to Sec 9(5) supplies). Filed via GSTR-8 by 10th of next month.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (402, 37, 'COST-CLASS-CORE', 'Cost Classification: Sunk, Opportunity, Imputed, Relevant & Responsibility Centres', 'Cost Accounting Standards', 'May 2027', '', 'Cost Classification for decision-making: • Relevant Costs: Future incremental cash flows (differential cost & opportunity cost). • Irrelevant Costs: Sunk costs (past historical expenditure) & committed fixed costs. • Imputed (Notional) Costs: Hypothetical cost involving no cash outflow (rent on own premises, interest on own capital). • Responsibility Centres: Cost Centre (cost control), Revenue Centre (sales), Profit Centre (profit = rev - cost), Investment Centre (ROI & Residual Income). • Controllable vs Uncontrollable Costs (depends on management level & time horizon).', null, 'Including historical book value/sunk cost of existing machinery in replacement decisions instead of salvage value (opportunity inflow).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'FIC = Relevant (Future, Incremental, Cash); Sunk = Dead/Ignore!', 1, 'Cost Classification for decision-making: • Relevant Costs: Future incremental cash flows (differential cost & opportunity cost). • Irrelevant Costs: Sunk costs (past historical expenditure) & committed fixed costs. • Imputed (Notional) Costs: Hypothetical cost involving no cash outflow (rent on own premises, interest on own capital). • Responsibility Centres: Cost Centre (cost control), Revenue Centre (sales), Profit Centre (profit = rev - cost), Investment Centre (ROI & Residual Income). • Controllable vs Uncontrollable Costs (depends on management level & time horizon).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (403, 38, 'COST-STOCK-LEVELS', 'Inventory Stock Levels (ROL, Max, Min, Danger) & ABC / VED / JIT Controls', 'Cost Accounting Standards', 'May 2027', '', 'Key Stock Level Formulas: • Re-Order Level (ROL) = Max Consumption × Max Re-order Period (or Min Stock + Avg Consumption × Avg Lead Time). • Minimum Stock Level = ROL - (Normal Consumption × Normal Re-order Period). • Maximum Stock Level = ROL + ROQ (or EOQ) - (Min Consumption × Min Re-order Period). • Average Stock = (Min + Max)/2 OR Min + 0.5×ROQ. • Danger Level = Avg/Min Consumption × Emergency Lead Time. • Inventory Turnover Ratio = Cost of Material Consumed / Avg Stock.', null, 'Subtracting Max×Max instead of Min×Min in Maximum Stock Level, or using Normal instead of Max in ROL.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'ROL = Max×Max; Min = ROL - Avg×Avg; Max = ROL + EOQ - Min×Min!', 2, 'Key Stock Level Formulas: • Re-Order Level (ROL) = Max Consumption × Max Re-order Period (or Min Stock + Avg Consumption × Avg Lead Time). • Minimum Stock Level = ROL - (Normal Consumption × Normal Re-order Period). • Maximum Stock Level = ROL + ROQ (or EOQ) - (Min Consumption × Min Re-order Period). • Average Stock = (Min + Max)/2 OR Min + 0.5×ROQ. • Danger Level = Avg/Min Consumption × Emergency Lead Time. • Inventory Turnover Ratio = Cost of Material Consumed / Avg Stock.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (404, 39, 'COST-LABOUR-INCENTIVE', 'Halsey (50%) vs Rowan Bonus Plans & Labour Turnover Ratios (Separation/Replacement/Flux)', 'Cost Accounting Standards', 'May 2027', '', 'Incentive Earnings (T = Time Taken, S = Time Allowed, R = Rate/hr, Time Saved = S - T): • Halsey Plan (50%): Earnings = (T × R) + 50% × (S - T) × R. • Rowan Plan: Earnings = (T × R) + (T / S) × (S - T) × R. Notice Rowan bonus > Halsey when T < 0.5×S; equal at T = 0.5×S; Halsey > Rowan when T > 0.5×S! • Labour Turnover (on Avg Workers): Separation = Separations/Avg; Replacement = Replacements (excl. expansion)/Avg; Flux = (Sep + Repl)/Avg (or Sep + Accessions/Avg).', null, 'Including new workers hired for business expansion in Replacement Rate (only workers replacing separated workers count!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Halsey = Half Saved; Rowan = Ratio (T/S) × Saved; Expansion != Replacement!', 1, 'Incentive Earnings (T = Time Taken, S = Time Allowed, R = Rate/hr, Time Saved = S - T): • Halsey Plan (50%): Earnings = (T × R) + 50% × (S - T) × R. • Rowan Plan: Earnings = (T × R) + (T / S) × (S - T) × R. Notice Rowan bonus > Halsey when T < 0.5×S; equal at T = 0.5×S; Halsey > Rowan when T > 0.5×S! • Labour Turnover (on Avg Workers): Separation = Separations/Avg; Replacement = Replacements (excl. expansion)/Avg; Flux = (Sep + Repl)/Avg (or Sep + Accessions/Avg).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (405, 61, 'COST-OH-REDISTRIBUTION', 'Secondary Distribution (Repeated vs Simultaneous Equation) & Machine Hour Rate', 'Cost Accounting Standards', 'May 2027', '', 'Service Dept Redistribution: • Non-Reciprocal: Direct or Step-Ladder (start with dept serving max others). • Reciprocal: Simultaneous Equation (solve X = OH_x + %Y, Y = OH_y + %X BEFORE distributing to Production), Repeated Distribution (iterate until negligible), or Trial & Error. Machine Hour Rate (MHR) = (Standing/Fixed Charges per period + Running/Variable Expenses per hour) / Effective Machine Hours (exclude normal idle/setup if non-productive, include if treated productive per question).', null, 'Charging normal setup time in MHR without checking whether the problem treats setup time as productive or unproductive, or forgetting abnormal under-absorption goes to Costing P&L.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Solve Reciprocal First (X = a + bY) -> Absorb -> Compare Actual vs Absorbed!', 2, 'Service Dept Redistribution: • Non-Reciprocal: Direct or Step-Ladder (start with dept serving max others). • Reciprocal: Simultaneous Equation (solve X = OH_x + %Y, Y = OH_y + %X BEFORE distributing to Production), Repeated Distribution (iterate until negligible), or Trial & Error. Machine Hour Rate (MHR) = (Standing/Fixed Charges per period + Running/Variable Expenses per hour) / Effective Machine Hours (exclude normal idle/setup if non-productive, include if treated productive per question).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (406, 64, 'COST-RECONCILE-INT', 'Non-Integrated Cost Ledger Control Accounts & Cost-Financial Profit Reconciliation', 'Cost Accounting Standards', 'May 2027', '', 'Non-Integrated System uses Cost Ledger Control A/c (General Ledger Adjustment A/c) instead of personal/cash accounts. Integrated System maintains one common ledger (no reconciliation needed). Reconciliation Rule (Starting with Costing Profit): ADD items that reduced Costing Profit more / increased Financial Profit (Over-absorption of OH, Opening Stock overvalued in Cost, Closing Stock undervalued in Cost, Pure Financial Incomes like dividend/rent). DEDUCT Under-absorption of OH, Pure Financial Expenses (goodwill written off, penalties, interest on debentures), Opening Stock undervalued / Closing Stock overvalued in Cost.', null, 'Reversing stock valuation signs: remember Higher Closing Stock INCREASES profit, so if Cost Closing Stock is higher, Cost Profit is overstated -> DEDUCT!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Cost Profit Base: Add (Over-Absorbed OH, Fin Income, High Open, Low Close)!', 1, 'Non-Integrated System uses Cost Ledger Control A/c (General Ledger Adjustment A/c) instead of personal/cash accounts. Integrated System maintains one common ledger (no reconciliation needed). Reconciliation Rule (Starting with Costing Profit): ADD items that reduced Costing Profit more / increased Financial Profit (Over-absorption of OH, Opening Stock overvalued in Cost, Closing Stock undervalued in Cost, Pure Financial Incomes like dividend/rent). DEDUCT Under-absorption of OH, Pure Financial Expenses (goodwill written off, penalties, interest on debentures), Opening Stock undervalued / Closing Stock overvalued in Cost.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (407, 65, 'COST-EBQ-BATCH', 'Economic Batch Quantity (EBQ) & Unit Costing Fundamentals', 'Cost Accounting Standards', 'May 2027', '', 'Batch Costing treats a homogenous lot/batch as the cost unit (pharma, garments, fasteners). Economic Batch Quantity (EBQ) = sqrt((2 × D × S) / C), where D = Annual Demand, S = Setup cost per batch, C = Carrying cost per unit per annum. Note: If production is gradual (production rate P > demand rate d), adjusted carrying cost uses C × (1 - d/P). Optimal number of batches = D / EBQ; Cycle time between setups = 365 / (D/EBQ).', null, 'Using monthly demand with annual carrying cost—both D and C must match the exact same time period (per annum).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'EBQ = EOQ twin: replace Ordering Cost (O) with Setup Cost (S)!', 1, 'Batch Costing treats a homogenous lot/batch as the cost unit (pharma, garments, fasteners). Economic Batch Quantity (EBQ) = sqrt((2 × D × S) / C), where D = Annual Demand, S = Setup cost per batch, C = Carrying cost per unit per annum. Note: If production is gradual (production rate P > demand rate d), adjusted carrying cost uses C × (1 - d/P). Optimal number of batches = D / EBQ; Cycle time between setups = 365 / (D/EBQ).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (408, 66, 'COST-CONTRACT-PROFIT', 'Contract Costing — Work Certified, Retention Money, Escalation & Notional Profit', 'Cost Accounting Standards', 'May 2027', '', 'Contract Account collects all direct costs, sub-contract charges, and plant depreciation for long-term site contracts. • Value of Work Certified = Contract Price × % Certified. • Cash Received = Work Certified - Retention Money. • Work Uncertified = Cost incurred after last certification (valued at COST, never includes profit!). • Notional Profit = (Work Certified + Work Uncertified) - Cost of Work to Date. • Escalation Clause protects contractor against price hikes in material/labour above base price for actual standard quantity.', null, 'Valuing Work Uncertified at selling/contract price instead of cost, or omitting abnormal plant loss from Credit side of Contract A/c.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Certified @ Contract %, Uncertified @ COST, Notional = Value - Cost!', 1, 'Contract Account collects all direct costs, sub-contract charges, and plant depreciation for long-term site contracts. • Value of Work Certified = Contract Price × % Certified. • Cash Received = Work Certified - Retention Money. • Work Uncertified = Cost incurred after last certification (valued at COST, never includes profit!). • Notional Profit = (Work Certified + Work Uncertified) - Cost of Work to Date. • Escalation Clause protects contractor against price hikes in material/labour above base price for actual standard quantity.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (409, 92, 'COST-BUDGET-FLEX', 'Flexible Budgets, Functional Budgets, Capacity Ratios & Zero-Based Budgeting (ZBB)', 'Cost Accounting Standards', 'May 2027', '', 'Flexible Budget separates Semi-Variable Costs using High-Low method: Variable Cost/unit = (Cost at High - Cost at Low) / (Units High - Units Low); Fixed Cost = Total Cost - (VC/unit × Units). Master Budget consolidates all functional budgets (Sales -> Production -> Material Purchase = Prod + Cl.FG - Op.FG, etc.). • Budget Ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity/Volume = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = Efficiency × Capacity. • ZBB justifies every rupee from zero base each cycle.', null, 'Mixing up Standard Hours for Actual Output vs Budgeted Hours in Capacity vs Efficiency ratios!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'E = SH/AH, C = AH/BH, Activity = SH/BH = E × C!', 1, 'Flexible Budget separates Semi-Variable Costs using High-Low method: Variable Cost/unit = (Cost at High - Cost at Low) / (Units High - Units Low); Fixed Cost = Total Cost - (VC/unit × Units). Master Budget consolidates all functional budgets (Sales -> Production -> Material Purchase = Prod + Cl.FG - Op.FG, etc.). • Budget Ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity/Volume = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = Efficiency × Capacity. • ZBB justifies every rupee from zero base each cycle.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (410, 70, 'COST-VAR-OH', 'Variable & Fixed Overhead Variances (Expenditure, Volume, Efficiency, Capacity, Calendar)', 'Cost Accounting Standards', 'May 2027', '', 'Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH = Expenditure Variance [(SR - AR)×AH] + Efficiency Variance [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH = Expenditure Variance [Budgeted FOH - Actual FOH] + Volume Variance [(SH - BH)×SR]. FOH Volume Variance splits into: • Efficiency = (SH - AH)×SR • Capacity = (AH - Revised Budget Hrs)×SR • Calendar = (Revised BH - Original BH)×SR = (Actual Days - Budget Days)×Std FOH/day.', null, 'Using FOH Recovery Rate per unit instead of per hour when computing Efficiency/Capacity variances, or forgetting sign convention (Standard/Recovered - Actual = +ve Favorable!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Always Recovered minus Actual! FOH Volume = Eff + Cap + Cal!', 3, 'Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH = Expenditure Variance [(SR - AR)×AH] + Efficiency Variance [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH = Expenditure Variance [Budgeted FOH - Actual FOH] + Volume Variance [(SH - BH)×SR]. FOH Volume Variance splits into: • Efficiency = (SH - AH)×SR • Capacity = (AH - Revised Budget Hrs)×SR • Calendar = (Revised BH - Original BH)×SR = (Actual Days - Budget Days)×Std FOH/day.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (411, 91, 'COST-KEY-FACTOR', 'Marginal Costing Short-Term Decisions — Limiting/Key Factor, Make-or-Buy & Shutdown', 'Cost Accounting Standards', 'May 2027', '', 'Short-Term Managerial Decisions: (1) Limiting (Key) Factor (e.g., scarce machine hours or raw material): Rank products by Contribution PER UNIT OF KEY FACTOR (not contribution per unit or P/V ratio!). (2) Make or Buy: Compare Variable Cost to Make + Opportunity Cost of lost capacity vs Purchase Price (ignore unavoidable fixed costs). (3) Export / Special Order (spare capacity): Accept if Offer Price > Incremental Variable Cost (+ incremental specific fixed cost). (4) Shutdown Point = (Total Fixed Cost - Unavoidable/Shutdown Fixed Cost) / Contribution per unit.', null, 'Ranking products by contribution per unit or P/V ratio when machine hours or material kg are scarce!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Scarce Resource -> Maximize Contribution PER Key Factor!', 3, 'Short-Term Managerial Decisions: (1) Limiting (Key) Factor (e.g., scarce machine hours or raw material): Rank products by Contribution PER UNIT OF KEY FACTOR (not contribution per unit or P/V ratio!). (2) Make or Buy: Compare Variable Cost to Make + Opportunity Cost of lost capacity vs Purchase Price (ignore unavoidable fixed costs). (3) Export / Special Order (spare capacity): Accept if Offer Price > Incremental Variable Cost (+ incremental specific fixed cost). (4) Shutdown Point = (Total Fixed Cost - Unavoidable/Shutdown Fixed Cost) / Contribution per unit.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (414, 21, 'SA 402', 'Audit Considerations Relating to an Entity Using a Service Organisation (Type 1 vs Type 2)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 402 applies when user entity outsources functions (like payroll, cloud IT, share registry) to a service organisation. User auditor obtains understanding of services & internal controls, and may use Service Auditor''s reports: • Type 1 Report: Report on description AND design of controls AT A SPECIFIC DATE (cannot be used as evidence of operating effectiveness!). • Type 2 Report: Report on description, design AND OPERATING EFFECTIVENESS of controls OVER A SPECIFIED PERIOD (supports reducing control risk). User auditor NEVER refers to the service auditor''s work in an unmodified report unless required by law.', null, 'Relying on a Type 1 report to conclude that controls operated effectively throughout the year (only Type 2 covers operating effectiveness!).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', 'Type 1 = Design at 1 Point; Type 2 = Tested Over Time (2nd step = Operating)!', 7, 'SA 402 applies when user entity outsources functions (like payroll, cloud IT, share registry) to a service organisation. User auditor obtains understanding of services & internal controls, and may use Service Auditor''s reports: • Type 1 Report: Report on description AND design of controls AT A SPECIFIC DATE (cannot be used as evidence of operating effectiveness!). • Type 2 Report: Report on description, design AND OPERATING EFFECTIVENESS of controls OVER A SPECIFIED PERIOD (supports reducing control risk). User auditor NEVER refers to the service auditor''s work in an unmodified report unless required by law.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (415, 22, 'SA 540', 'Auditing Accounting Estimates & Related Disclosures (Estimation Uncertainty & Bias)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 540 governs accounting estimates (bad debt provisions, warranty obligations, inventory obsolescence, fair values). Auditor evaluates: (1) How management makes estimates & underlying data/assumptions; (2) Subsequent events up to audit report date; (3) Testing management''s method/developing an auditor''s point estimate or range; (4) Reviewing prior-year estimates retrospectively for management bias; (5) Obtaining Written Representations on reasonableness of significant assumptions.', null, 'Skipping retrospective review of prior year''s estimates—it is mandatory under SA 540 to detect management bias.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', 'SA 540 Estimates = Review Past Bias + Test Method/Range + Check Subsequent Events!', 8, 'SA 540 governs accounting estimates (bad debt provisions, warranty obligations, inventory obsolescence, fair values). Auditor evaluates: (1) How management makes estimates & underlying data/assumptions; (2) Subsequent events up to audit report date; (3) Testing management''s method/developing an auditor''s point estimate or range; (4) Reviewing prior-year estimates retrospectively for management bias; (5) Obtaining Written Representations on reasonableness of significant assumptions.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (416, 23, 'CH5-FS-ITEMS', 'Audit of Items of Financial Statements — Assertions (Occurrence, Completeness, Existence, Valuation)', 'Auditing & ICAI Module', 'May 2027', '', 'Core Audit Assertions tested heavily in Paper 5 Ch 5: • Income Statement (Transactions): Occurrence (really happened), Completeness (all recorded), Accuracy, Cut-off (correct period), Classification. • Balance Sheet (Balances): Existence (physically exists), Rights & Obligations (entity owns/owes it), Completeness (no unrecorded liabilities), Valuation & Allocation (NRV/depreciation/impairment). • Key Checks: PPE (Title deeds, physical verification, AS 10 capitalization vs repairs), Inventory (SA 501 count, AS 2 lower of cost/NRV), Trade Receivables (Ageing, SA 505 confirmation, ECL/provision), Borrowings (Charge registration u/s 77, debt covenants).', null, 'Mixing up Existence (for Balance Sheet assets) with Occurrence (for P&L transactions like Sales/Purchases).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'P&L = O-C-A-C-C (Occurrence); BS = E-R-C-V (Existence & Valuation)!', 2, 'Core Audit Assertions tested heavily in Paper 5 Ch 5: • Income Statement (Transactions): Occurrence (really happened), Completeness (all recorded), Accuracy, Cut-off (correct period), Classification. • Balance Sheet (Balances): Existence (physically exists), Rights & Obligations (entity owns/owes it), Completeness (no unrecorded liabilities), Valuation & Allocation (NRV/depreciation/impairment). • Key Checks: PPE (Title deeds, physical verification, AS 10 capitalization vs repairs), Inventory (SA 501 count, AS 2 lower of cost/NRV), Trade Receivables (Ageing, SA 505 confirmation, ECL/provision), Borrowings (Charge registration u/s 77, debt covenants).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (417, 25, 'SA 710 & SA 720', 'Comparative Information (SA 710) & Other Information in Annual Report (SA 720)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 710: Two reporting frameworks: (1) Corresponding Figures (prior period numbers are part of current FS; audit opinion refers ONLY to current period unless prior misstatement unresolved/prior unaudited -> Other Matter para); (2) Comparative Financial Statements (audit opinion refers to EACH period presented). SA 720 (Revised): Auditor reads ''Other Information'' (Board Report, MD&A, CSR, Chairman''s message) for material inconsistency with FS or auditor''s knowledge. Dedicated ''Other Information'' section is mandatory in Auditor''s Report of listed entities (and others where obtained before report date) stating no assurance is expressed on it.', null, 'Stating that the auditor expresses an audit opinion on the Board''s Report under SA 720—the auditor only reads it for material inconsistency and disclaims assurance.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SA', '710 = Past Numbers (Corresponding = Current Opinion only); 720 = Board Report Read & Compare!', 5, 'SA 710: Two reporting frameworks: (1) Corresponding Figures (prior period numbers are part of current FS; audit opinion refers ONLY to current period unless prior misstatement unresolved/prior unaudited -> Other Matter para); (2) Comparative Financial Statements (audit opinion refers to EACH period presented). SA 720 (Revised): Auditor reads ''Other Information'' (Board Report, MD&A, CSR, Chairman''s message) for material inconsistency with FS or auditor''s knowledge. Dedicated ''Other Information'' section is mandatory in Auditor''s Report of listed entities (and others where obtained before report date) stating no assurance is expressed on it.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (418, 71, 'SA 600 & SA 620', 'Using Work of Another Auditor (SA 600) & Using Work of an Auditor''s Expert (SA 620)', 'Standards on Auditing (SAs)', 'May 2027', '', 'SA 600 (Branch/Component Auditors): Principal auditor evaluates professional competence of other auditor (if ICAI member, competence is generally presumed unless doubts exist), advises on significant accounting/auditing/reporting requirements, and states the division of responsibility (assets/revenue audited by other auditor) in an Other Matter paragraph. SA 620 (Auditor''s Expert — actuarial, valuation, engineering, legal): Auditor assesses competence, capabilities, and objectivity (COI) of expert; agrees scope/confidentiality in writing; evaluates adequacy of expert''s findings. Auditor retains SOLE responsibility for the audit opinion and never references an expert in an unmodified report.', null, 'Referencing the Auditor''s Expert in an unmodified audit report (prohibited under SA 620, whereas SA 600 division of responsibility IS disclosed in Other Matter para).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'SA', '600 = Branch Auditor (Share division in OMP); 620 = Expert (Never share responsibility!)', 5, 'SA 600 (Branch/Component Auditors): Principal auditor evaluates professional competence of other auditor (if ICAI member, competence is generally presumed unless doubts exist), advises on significant accounting/auditing/reporting requirements, and states the division of responsibility (assets/revenue audited by other auditor) in an Other Matter paragraph. SA 620 (Auditor''s Expert — actuarial, valuation, engineering, legal): Auditor assesses competence, capabilities, and objectivity (COI) of expert; agrees scope/confidentiality in writing; evaluates adequacy of expert''s findings. Auditor retains SOLE responsibility for the audit opinion and never references an expert in an unmodified report.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (419, 72, 'CH9-GOVT-NGO-ENTITIES', 'Audit of Special Entities — Government Audit (CAG), NGOs, LLPs, Hotels, Hospitals & Cinema', 'Auditing & ICAI Module', 'May 2027', '', 'Special Entity Audit Focus (Chapter 9): • Government Audit (CAG Art 148-151): Expenditure Audit covers (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit (wisdom, faithfulness & economy — no waste/private gain!), (5) Performance Audit (3Es: Economy, Efficiency, Effectiveness). • LLP Audit: Mandatory if Turnover > Rs. 40 Lakh OR Contribution > Rs. 25 Lakh (Form 8/11). • NGOs: Corpus vs earmarked grants, 80G/12AB compliance, FCRA foreign contributions. • Hospitals/Hotels/Cinema: Daily occupancy/room tariffs, advance bookings, entertainment tax/GST reconciliation, free bed charity compliance.', null, 'Writing ''AND'' instead of ''OR'' for LLP audit limits (Turnover > Rs. 40L OR Contribution > Rs. 25L triggers LLP audit!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'CAG = RSF-PP (Rules, Sanctions, Funds, Propriety, 3E Performance); LLP = 40L/25L OR!', 2, 'Special Entity Audit Focus (Chapter 9): • Government Audit (CAG Art 148-151): Expenditure Audit covers (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit (wisdom, faithfulness & economy — no waste/private gain!), (5) Performance Audit (3Es: Economy, Efficiency, Effectiveness). • LLP Audit: Mandatory if Turnover > Rs. 40 Lakh OR Contribution > Rs. 25 Lakh (Form 8/11). • NGOs: Corpus vs earmarked grants, 80G/12AB compliance, FCRA foreign contributions. • Hospitals/Hotels/Cinema: Daily occupancy/room tariffs, advance bookings, entertainment tax/GST reconciliation, free bed charity compliance.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (420, 73, 'CH10-BANK-NPA-CRAR', 'Audit of Banks — 90-Day NPA Classification, Asset Provisioning, Drawing Power & LFAR', 'RBI & Banking Reg Act', 'May 2027', '', 'RBI Prudential Norms for Bank Audit: • NPA Definition: Interest/principal overdue > 90 days (Term Loan); Cash Credit/OD ''out of order'' (outstanding > sanctioned/DP continuously for 90 days, or credits in 90 days insufficient to cover interest debited); Bills purchased/discounted overdue > 90 days; Agri loans: 2 crop seasons (short duration) or 1 crop season (long duration). • Asset Categories & Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard (<=12 months as NPA: 15% secured, 25% unsecured), Doubtful D1 (up to 1 yr: 25% sec), D2 (1–3 yrs: 40% sec), D3 (>3 yrs: 100%), Loss (100%). Unsecured portion of Doubtful = 100%! • Income Recognition: Recognise interest on NPA ONLY on cash/realisation basis. • Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin. • Long Form Audit Report (LFAR) submitted alongside statutory report.', null, 'Applying 25%/40% provisioning to the UNSECURED portion of a Doubtful asset (the unsecured portion is ALWAYS 100% provided!), or recognising accrued interest on NPA accounts.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', '90d NPA -> Sub(15/25) -> D1(25) D2(40) D3(100) -> Unsecured ALWAYS 100%!', 2, 'RBI Prudential Norms for Bank Audit: • NPA Definition: Interest/principal overdue > 90 days (Term Loan); Cash Credit/OD ''out of order'' (outstanding > sanctioned/DP continuously for 90 days, or credits in 90 days insufficient to cover interest debited); Bills purchased/discounted overdue > 90 days; Agri loans: 2 crop seasons (short duration) or 1 crop season (long duration). • Asset Categories & Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard (<=12 months as NPA: 15% secured, 25% unsecured), Doubtful D1 (up to 1 yr: 25% sec), D2 (1–3 yrs: 40% sec), D3 (>3 yrs: 100%), Loss (100%). Unsecured portion of Doubtful = 100%! • Income Recognition: Recognise interest on NPA ONLY on cash/realisation basis. • Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin. • Long Form Audit Report (LFAR) submitted alongside statutory report.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (421, 74, 'CH11-ETHICS-THREATS', 'Code of Ethics — 5 Fundamental Principles & 5 Threats to Auditor Independence', 'ICAI Code of Ethics', 'May 2027', '', '5 Fundamental Principles (ICAI Code of Ethics): (1) Integrity, (2) Objectivity, (3) Professional Competence & Due Care, (4) Confidentiality, (5) Professional Behaviour. Independence = Independence of Mind + Independence in Appearance. 5 Threats to Independence: • Self-Interest Threat (financial stake, overdue fees, contingent fees) • Self-Review Threat (auditing accounts/systems one''s own firm designed) • Advocacy Threat (promoting client''s shares or acting as legal advocate in court) • Familiarity Threat (close relative as director/CFO, long association) • Intimidation Threat (threat of replacement/litigation).', null, 'Confusing Self-Review (checking your own valuation/bookkeeping) with Advocacy (promoting client''s shares or legal defense).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Principles: I-O-PCC-B; Threats: S-S-A-F-I (Self-Int, Self-Rev, Adv, Fam, Intim)!', 2, '5 Fundamental Principles (ICAI Code of Ethics): (1) Integrity, (2) Objectivity, (3) Professional Competence & Due Care, (4) Confidentiality, (5) Professional Behaviour. Independence = Independence of Mind + Independence in Appearance. 5 Threats to Independence: • Self-Interest Threat (financial stake, overdue fees, contingent fees) • Self-Review Threat (auditing accounts/systems one''s own firm designed) • Advocacy Threat (promoting client''s shares or acting as legal advocate in court) • Familiarity Threat (close relative as director/CFO, long association) • Intimidation Threat (threat of replacement/litigation).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (422, 40, 'FM-SCOPE-WEALTH', 'Wealth Maximization vs Profit Maximization & Agency Problem', 'Financial Management Frameworks', 'May 2027', '', 'Two primary FM objectives: Profit Maximization (ignores timing/TVM, ignores risk, ambiguous definition) vs WEALTH MAXIMIZATION (maximizing Market Value of Equity = NPV of future cash flows; considers both timing & risk). Three core FM decisions: Financing (capital mix), Investment (capital budgeting), Dividend (retention vs payout). Agency Problem: conflict between Shareholders (Principals) and Managers (Agents), mitigated via ESOPs, performance-linked pay, independent board audit, and takeover threats.', null, 'Stating Profit Maximization is the superior goal (Wealth Maximization is always superior because it accounts for Time Value of Money and Risk).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Wealth > Profit because Wealth counts Time + Risk!', 1, 'Two primary FM objectives: Profit Maximization (ignores timing/TVM, ignores risk, ambiguous definition) vs WEALTH MAXIMIZATION (maximizing Market Value of Equity = NPV of future cash flows; considers both timing & risk). Three core FM decisions: Financing (capital mix), Investment (capital budgeting), Dividend (retention vs payout). Agency Problem: conflict between Shareholders (Principals) and Managers (Agents), mitigated via ESOPs, performance-linked pay, independent board audit, and takeover threats.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (423, 41, 'FM-FINANCING-SOURCES', 'Sources of Finance — Equity, Preference, Debentures, Euro/Masala Bonds, Lease & Seed/VC', 'Financial Management Frameworks', 'May 2027', '', 'Long-Term Sources: Equity (residual ownership, non-tax-deductible dividend), Preference Shares (fixed dividend, cumulative/convertible), Debentures/Bonds (tax-shielded interest, Deep Discount/Zero Coupon, Convertible). Lease Financing: Operating Lease (short-term, cancellable, lessor bears obsolescence) vs Finance Lease (long-term, non-cancellable, lessee bears maintenance & risks). International Sources: ADR/GDR, ECBs, Foreign Currency Convertible Bonds (FCCBs), Masala Bonds (Rupee-denominated offshore bonds—investor bears currency risk!). Bridge Finance & Venture Capital stages.', null, 'Stating the Indian issuer bears exchange-rate risk on Masala Bonds (because Masala Bonds are Rupee-denominated, the foreign investor bears the currency risk!).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Debt = Tax Shield; Masala Bond = Rupee (Investor holds FX risk)!', 1, 'Long-Term Sources: Equity (residual ownership, non-tax-deductible dividend), Preference Shares (fixed dividend, cumulative/convertible), Debentures/Bonds (tax-shielded interest, Deep Discount/Zero Coupon, Convertible). Lease Financing: Operating Lease (short-term, cancellable, lessor bears obsolescence) vs Finance Lease (long-term, non-cancellable, lessee bears maintenance & risks). International Sources: ADR/GDR, ECBs, Foreign Currency Convertible Bonds (FCCBs), Masala Bonds (Rupee-denominated offshore bonds—investor bears currency risk!). Bridge Finance & Venture Capital stages.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (424, 75, 'FM-RATIOS-DUPONT', 'Ratio Analysis Master Formulas — Liquidity, Solvency, Activity, Profitability & DuPont', 'Financial Management Formulas', 'May 2027', '', 'Core Ratios: • Current Ratio = CA/CL (Ideal 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (Ideal 1:1). • Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; DSCR = (PAT + Depr + Interest) / (Interest + Principal Instalment). • Inventory Turnover = COGS/Avg Inv; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365 / DTO). • ROE (DuPont 3-Step) = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity). • Capital Gearing = (Pref Cap + Debt) / Equity.', null, 'Using Sales instead of COGS in Inventory Turnover, or forgetting to add back Depreciation AND Interest in DSCR numerator!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'DuPont = Margin × Turnover × Leverage; DSCR adds Depr+Int to PAT!', 1, 'Core Ratios: • Current Ratio = CA/CL (Ideal 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (Ideal 1:1). • Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; DSCR = (PAT + Depr + Interest) / (Interest + Principal Instalment). • Inventory Turnover = COGS/Avg Inv; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365 / DTO). • ROE (DuPont 3-Step) = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity). • Capital Gearing = (Pref Cap + Debt) / Equity.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (425, 77, 'FM-CAP-STRUCTURE', 'Capital Structure Theories (NI, NOI, Traditional, MM) & EBIT-EPS Indifference Point', 'Financial Management Formulas', 'May 2027', '', 'Capital Structure Theories: • Net Income (NI) Approach (Durand): Ke and Kd stay constant -> increasing debt LOWERS WACC and MAXIMIZES Firm Value (100% debt optimal). • Net Operating Income (NOI) & MM (Without Taxes): WACC & Firm Value stay CONSTANT regardless of leverage (Ke rises linearly to offset cheaper debt). • MM (With Corporate Tax t): Value of Levered Firm (VL) = Value of Unlevered Firm (VU) + (Debt × Tax Rate t) — tax shield adds value! • EBIT-EPS Indifference Point: [(EBIT - I1)(1-t) - PD1] / N1 = [(EBIT - I2)(1-t) - PD2] / N2. (Above Indifference EBIT -> choose higher-debt plan!).', null, 'Choosing the lower-debt plan when expected EBIT is ABOVE the Indifference Point (higher EBIT magnifies EPS faster in the higher-leverage plan!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'NI = Debt Wins; NOI/MM0 = Irrelevant; MM-Tax = VU + Dt; Above Indiff = Debt!', 1, 'Capital Structure Theories: • Net Income (NI) Approach (Durand): Ke and Kd stay constant -> increasing debt LOWERS WACC and MAXIMIZES Firm Value (100% debt optimal). • Net Operating Income (NOI) & MM (Without Taxes): WACC & Firm Value stay CONSTANT regardless of leverage (Ke rises linearly to offset cheaper debt). • MM (With Corporate Tax t): Value of Levered Firm (VL) = Value of Unlevered Firm (VU) + (Debt × Tax Rate t) — tax shield adds value! • EBIT-EPS Indifference Point: [(EBIT - I1)(1-t) - PD1] / N1 = [(EBIT - I2)(1-t) - PD2] / N2. (Above Indifference EBIT -> choose higher-debt plan!).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (426, 81, 'FM-CASH-INV-CREDIT', 'Working Capital Sub-Units — Baumol Cash Model, Miller-Orr & Credit Policy Evaluation', 'Financial Management Formulas', 'May 2027', '', 'Cash Management: • Baumol Model Optimum Cash Balance (C) = sqrt((2 × A × T) / H), where A = Annual Cash Need, T = Transaction Cost per conversion, H = Holding/Opportunity Cost (interest rate). • Miller-Orr Model (uncertain cash flows): Spread (Z) = 3 × [ (3/4 × b × variance) / i ]^(1/3); Upper Limit = Lower Limit + Spread; Return Point = Lower Limit + (Spread / 3). • Receivables/Credit Policy: Compare Incremental Contribution on extra sales LESS Incremental Variable Cost, Bad Debts, Cash Discount, and Opportunity Cost on Receivables Investment (at Cost, NOT Selling Price!).', null, 'Computing opportunity cost of receivables on Credit Sales (Selling Price) instead of Cost of Sales (Total Cost / Variable Cost)!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Baumol = Cash EOQ; Miller-Orr = Lower + 1/3 Spread; Debtors Inv @ COST!', 2, 'Cash Management: • Baumol Model Optimum Cash Balance (C) = sqrt((2 × A × T) / H), where A = Annual Cash Need, T = Transaction Cost per conversion, H = Holding/Opportunity Cost (interest rate). • Miller-Orr Model (uncertain cash flows): Spread (Z) = 3 × [ (3/4 × b × variance) / i ]^(1/3); Upper Limit = Lower Limit + Spread; Return Point = Lower Limit + (Spread / 3). • Receivables/Credit Policy: Compare Incremental Contribution on extra sales LESS Incremental Variable Cost, Bad Debts, Cash Discount, and Opportunity Cost on Receivables Investment (at Cost, NOT Selling Price!).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (427, 42, 'SM-INTENT-LEVELS', 'Strategic Intent (Vision, Mission, Goals, Objectives) & Three Levels of Strategy', 'Strategic Management Frameworks', 'May 2027', '', 'Strategic Intent answers ''what an organization strives for'': • Vision: Future desired destination (''Where we want to go''). • Mission: Fundamental purpose & business scope (''Who we are and what we do''). • Goals (open-ended) vs Objectives (time-bound, SMART). • Three Strategy Levels: (1) Corporate Level (Board/CEO — portfolio, diversification, expansion/retrenchment); (2) Business/SBU Level (Divisional Heads — how to compete in a specific market via Cost Leadership/Differentiation); (3) Functional Level (Finance, HR, Ops, Marketing — operational execution). Proactive (planned) vs Reactive (adaptive) strategy.', null, 'Confusing Vision (future aspiration) with Mission (current purpose & customer scope), or placing SBU competitive strategy at Corporate level.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'V-M-G-O; Corp = Which Business, SBU = How to Win, Func = Daily Work!', 1, 'Strategic Intent answers ''what an organization strives for'': • Vision: Future desired destination (''Where we want to go''). • Mission: Fundamental purpose & business scope (''Who we are and what we do''). • Goals (open-ended) vs Objectives (time-bound, SMART). • Three Strategy Levels: (1) Corporate Level (Board/CEO — portfolio, diversification, expansion/retrenchment); (2) Business/SBU Level (Divisional Heads — how to compete in a specific market via Cost Leadership/Differentiation); (3) Functional Level (Finance, HR, Ops, Marketing — operational execution). Proactive (planned) vs Reactive (adaptive) strategy.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (428, 82, 'SM-PESTLE-GLOBAL', 'PESTLE Analysis, Key Success Factors (KSF), Product Life Cycle & Globalisation Drivers', 'Strategic Management Frameworks', 'May 2027', '', 'External Environment Analysis: • PESTLE: Political (stability, policy), Economic (GDP, inflation, interest), Social (demographics, lifestyle), Technological (AI, automation), Legal (regulations, taxes), Environmental (sustainability, carbon rules). • Product Life Cycle (PLC): Introduction (slow growth, high marketing), Growth (rapid sales, new rivals), Maturity (price competition, saturation), Decline (harvest/divest). • Key Success Factors (KSFs): 3–5 capabilities determining competitive survival in an industry. • Strategic Group Mapping plots rivals on two dimensions (e.g., Price vs Quality) to spot whitespace & direct competitors.', null, 'Treating competitors in DIFFERENT strategic groups as direct rivals instead of firms inside the same strategic group.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'PESTLE = Macro; PLC = I-G-M-D; Strategic Map = Who Competes Directly!', 2, 'External Environment Analysis: • PESTLE: Political (stability, policy), Economic (GDP, inflation, interest), Social (demographics, lifestyle), Technological (AI, automation), Legal (regulations, taxes), Environmental (sustainability, carbon rules). • Product Life Cycle (PLC): Introduction (slow growth, high marketing), Growth (rapid sales, new rivals), Maturity (price competition, saturation), Decline (harvest/divest). • Key Success Factors (KSFs): 3–5 capabilities determining competitive survival in an industry. • Strategic Group Mapping plots rivals on two dimensions (e.g., Price vs Quality) to spot whitespace & direct competitors.', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (429, 83, 'SM-SWOT-DRIVERS', 'Stakeholder Analysis (Mendelow Matrix), Strategic Drivers & SWOT / TOWS Matrix', 'Strategic Management Frameworks', 'May 2027', '', 'Internal & Stakeholder Analysis: • Mendelow''s Power-Interest Matrix: High Power + High Interest = Key Players (Manage Closely); High Power + Low Interest = Keep Satisfied; Low Power + High Interest = Keep Informed; Low/Low = Minimal Effort. • Four Strategic Drivers (Sep 2026 RTP!): Industry & Markets, Products & Services, Customers, Channels. • SWOT Analysis matches Internal Strengths/Weaknesses with External Opportunities/Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).', null, 'Classifying Opportunities/Threats as Internal factors (S & W are Internal; O & T are External!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'Mendelow: H/H Close, H/L Satisfied, L/H Informed, L/L Minimal; Drivers = I-P-C-C!', 2, 'Internal & Stakeholder Analysis: • Mendelow''s Power-Interest Matrix: High Power + High Interest = Key Players (Manage Closely); High Power + Low Interest = Keep Satisfied; Low Power + High Interest = Keep Informed; Low/Low = Minimal Effort. • Four Strategic Drivers (Sep 2026 RTP!): Industry & Markets, Products & Services, Customers, Channels. • SWOT Analysis matches Internal Strengths/Weaknesses with External Opportunities/Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (430, 84, 'SM-GRAND-GENERIC', 'Grand Strategies (Stability, Expansion, Retrenchment/Turnaround) & Porter''s Generic Strategies', 'Strategic Management Frameworks', 'May 2027', '', 'Glueck & Jauch''s Grand Strategies: (1) Stability (no-change, cautious pause); (2) Expansion via Concentration (Ansoff) OR Diversification (Vertically Integrated Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions & Strategic Alliances; (3) Retrenchment: Turnaround (internal recovery when sick), Divestment (sell a unit), Liquidation (last resort). • Porter''s Generic Strategies: Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, Focused Differentiation (narrow niche — tested in Sep 2026 RTP!). Beware getting ''Stuck in the Middle''!', null, 'Confusing Concentric (technologically/market-related) with Conglomerate (completely unrelated) diversification, or confusing Turnaround (saving business) with Divestment (selling a unit).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'S-E-R (Stability, Expansion, Retrenchment); Concentric = Related, Conglomerate = Unrelated!', 3, 'Glueck & Jauch''s Grand Strategies: (1) Stability (no-change, cautious pause); (2) Expansion via Concentration (Ansoff) OR Diversification (Vertically Integrated Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions & Strategic Alliances; (3) Retrenchment: Turnaround (internal recovery when sick), Divestment (sell a unit), Liquidation (last resort). • Porter''s Generic Strategies: Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, Focused Differentiation (narrow niche — tested in Sep 2026 RTP!). Beware getting ''Stuck in the Middle''!', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (431, 85, 'SM-BSC-LEADERSHIP', 'Balanced Scorecard (4 Perspectives), Transformational vs Transactional Leadership & Digital Change', 'Strategic Management Frameworks', 'May 2027', '', 'Strategy Implementation & Evaluation: • Kaplan & Norton Balanced Scorecard (4 Perspectives): (1) Financial, (2) Customer, (3) Internal Business Processes, (4) Learning & Growth. • Strategic Leadership (Sep 2026 RTP!): Transactional Leadership (systems, compliance, explicit rewards & penalties in stable environments) vs Transformational Leadership (charisma, inspiration, intellectual stimulation for turbulent change). • Strategy-Structure Fit (Chandler: ''Structure follows Strategy'' — Functional -> Divisional -> SBU -> Matrix -> Hourglass/Network).', null, 'Limiting performance evaluation to Financial ratios alone—Balanced Scorecard requires all four perspectives.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', 'BSC = F-C-I-L; Chandler = Structure Follows Strategy!', 3, 'Strategy Implementation & Evaluation: • Kaplan & Norton Balanced Scorecard (4 Perspectives): (1) Financial, (2) Customer, (3) Internal Business Processes, (4) Learning & Growth. • Strategic Leadership (Sep 2026 RTP!): Transactional Leadership (systems, compliance, explicit rewards & penalties in stable environments) vs Transformational Leadership (charisma, inspiration, intellectual stimulation for turbulent change). • Strategy-Structure Fit (Chandler: ''Structure follows Strategy'' — Functional -> Divisional -> SBU -> Matrix -> Hourglass/Network).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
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
  (433, 48, 'AS 23 & AS 27', 'Associates (AS 23 Equity Method) & Joint Ventures (AS 27 Proportionate Consolidation)', 'Accounting Standards', 'May 2027', '', 'AS 23 (Associates): Significant influence (>= 20% voting power unless disproved). Consolidated via EQUITY METHOD: Investment initially at cost (identify goodwill/capital reserve inside carrying amount), adjusted post-acquisition for investor''s share of profit/loss and dividends received (dividends reduce carrying value!). Eliminate unrealized profits on upstream/downstream transactions to investor''s share %. AS 27 (Joint Ventures): Jointly Controlled Operations (no separate books), Jointly Controlled Assets, Jointly Controlled Entities (accounted in CFS using PROPORTIONATE CONSOLIDATION line-by-line).', null, 'Consolidating an Associate line-by-line (only Subsidiaries under AS 21 use full line-by-line consolidation; Associates use 1-line Equity Method and JCEs use Proportionate Consolidation).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'AS', '21 Sub = Full Line; 23 Assoc = 1-Line Equity; 27 JV = Proportionate Line!', 3, 'AS 23 (Associates): Significant influence (>= 20% voting power unless disproved). Consolidated via EQUITY METHOD: Investment initially at cost (identify goodwill/capital reserve inside carrying amount), adjusted post-acquisition for investor''s share of profit/loss and dividends received (dividends reduce carrying value!). Eliminate unrealized profits on upstream/downstream transactions to investor''s share %. AS 27 (Joint Ventures): Jointly Controlled Operations (no separate books), Jointly Controlled Assets, Jointly Controlled Entities (accounted in CFS using PROPORTIONATE CONSOLIDATION line-by-line).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (434, 49, 'SCHEDULE-III-RATIOS', 'Schedule III Division I — Operating Cycle, Current/Non-Current & Share Capital Disclosures', 'Companies Act, 2013', 'May 2027', '', 'Schedule III Division I Rules: (1) Asset/Liability is Current if settled within 12 months OR within normal Operating Cycle (default 12 months if unidentifiable). (2) Trade Payables ageing (<1 yr, 1-2 yrs, 2-3 yrs, >3 yrs; MSME vs Others) & Trade Receivables ageing (<6m, 6m-1y, 1-2y, 2-3y, >3y) mandatory. (3) Share Capital Notes: Authorised, Issued, Subscribed & Paid-up, Reconciliation of shares, >5% shareholders, Promoter shareholding & % change. (4) Long-term borrowing maturing within 12 months moves to ''Short-term Borrowings'' (Current Liability)!', null, 'Showing Current Maturities of Long-Term Debt under ''Other Current Liabilities'' (ICAI Schedule III amendment moved it under ''Short-Term Borrowings''!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CONCEPT', '12m or Op Cycle; >5% Owners + Promoters; Current LT Debt -> ST Borrowings!', 2, 'Schedule III Division I Rules: (1) Asset/Liability is Current if settled within 12 months OR within normal Operating Cycle (default 12 months if unidentifiable). (2) Trade Payables ageing (<1 yr, 1-2 yrs, 2-3 yrs, >3 yrs; MSME vs Others) & Trade Receivables ageing (<6m, 6m-1y, 1-2y, 2-3y, >3y) mandatory. (3) Share Capital Notes: Authorised, Issued, Subscribed & Paid-up, Reconciliation of shares, >5% shareholders, Promoter shareholding & % change. (4) Long-term borrowing maturing within 12 months moves to ''Short-term Borrowings'' (Current Liability)!', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (435, 50, 'BUYBACK-TESTS', 'Buy-Back of Shares — Three Statutory Limits (25% Paid-up/Free Reserves & 2:1 Post Debt-Equity)', 'Companies Act, 2013', 'May 2027', '', 'Under Section 68 of Companies Act, 2013, Maximum Buy-back = LEAST of: (1) Shares Test: 25% of total paid-up EQUITY capital (number of equity shares); (2) Resource Test: 25% of aggregate of Paid-up Capital (Equity + Pref) + Free Reserves (including Securities Premium!); (3) Debt-Equity Ratio Test: Post buy-back Secured & Unsecured Debt / (Post buy-back Equity + Free Reserves incl. Sec Premium) <= 2 : 1 (remember CRR created out of Free Reserves/Sec Premium reduces available equity!).', null, 'Forgetting that transferring nominal value of bought-back shares to CRR reduces Free Reserves/Securities Premium in the Post-Buyback Debt-Equity Test! Let x = number of shares bought back and adjust denominator by BOTH (Buyback Outflow + CRR) if solving algebraically.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'FORMULA', 'Buyback = Least of (25% Shares, 25% Funds, 2:1 Debt-Equity); Always Transfer Nominal to CRR!', 2, 'Under Section 68 of Companies Act, 2013, Maximum Buy-back = LEAST of: (1) Shares Test: 25% of total paid-up EQUITY capital (number of equity shares); (2) Resource Test: 25% of aggregate of Paid-up Capital (Equity + Pref) + Free Reserves (including Securities Premium!); (3) Debt-Equity Ratio Test: Post buy-back Secured & Unsecured Debt / (Post buy-back Equity + Free Reserves incl. Sec Premium) <= 2 : 1 (remember CRR created out of Free Reserves/Sec Premium reduces available equity!).', false, '', null, null, null, '2026-11-26 15:45:49', '2026-11-26 15:45:49'),
  (437, 3, 'Sec 35', 'Civil Liability for Mis-statements in Prospectus', 'Companies Act, 2013', '2026-27', null, '["Who can sue: Any person who subscribed for securities acting on a misleading statement or omission in the prospectus and sustained loss/damage (only original allottee, not open-market buyer: Peek v. Gurney).", "Who is liable to compensate: (a) Company, (b) Directors at time of issue, (c) Persons named as directors/agreed to become directors, (d) Promoters, (e) Persons who authorised issue, and (f) Experts u/s 26(5).", "Defences u/s 35(2): (a) Withdrew consent before issue + issued without authority; (b) Issued without knowledge/consent + gave reasonable public notice forthwith; (c) Misleading statement by expert was fair copy/extract + reasonable belief in expert''s competence and unwithdrawn consent (2017 Amendment).", "Unlimited personal liability u/s 35(3): If prospectus issued with intent to defraud, every liable person is personally liable without limitation of liability."]', null, 'Allowing a secondary-market purchaser to claim compensation under Sec 35 — Peek v. Gurney restricts prospectus remedies to subscribers who took shares on the faith of the prospectus.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 35 Civil = 6 Liable (Co, Dir, Named-Dir, Promoter, Authoriser, Expert); Defences = Withdrew / Public Notice / Fair Expert Extract.', 13, '35. Civil liability for mis-statements in prospectus.—(1) Where a person has subscribed for securities of a company acting on any statement included, or the inclusion or omission of any matter, in the prospectus which is misleading and has sustained any loss or damage as a consequence thereof, the company and every person who—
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
  (438, 3, 'Sec 41', 'Global Depository Receipt (GDR)', 'Companies Act, 2013', '2026-27', null, '["A company may, after passing a Special Resolution in its general meeting, issue depository receipts in any foreign country in such manner and subject to such conditions as may be prescribed.", "Governed by Companies (Issue of Global Depository Receipts) Rules, 2014."]', null, 'Thinking an Ordinary Resolution suffices for issuing GDRs — Sec 41 expressly requires a Special Resolution.', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 41 GDR = Special Resolution + Foreign Depository Receipts.', 19, '41. Global depository receipt.— A company may, after passing a special resolution in its general
meeting, issue depository receipts in any foreign country in such manner, and subject to such conditions,
as may be prescribed.', false, '', 'Section 41 enables Indian companies to tap international capital markets by issuing Global Depository Receipts (GDRs) abroad. Before issuing depository receipts in any foreign country, the company must pass a Special Resolution in its general meeting and comply with the prescribed manner and conditions under the Companies (Issue of Global Depository Receipts) Rules, 2014.', 'Example 1 — Foreign capital raise: An Indian infrastructure company passes a Special Resolution at an EGM to issue USD-denominated GDRs on the Luxembourg Stock Exchange under Sec 41.', 'Quick MCQ testing the resolution required (Special Resolution) to issue GDRs under Sec 41.', '2026-12-04 15:57:54', '2026-12-06 13:37:19'),
  (439, 15, 'Sec 54', 'Issue of Sweat Equity Shares (Rule 8)', 'Companies Act, 2013', '2026-27', null, '["Sweat equity (Sec 2(88)): Equity shares issued to directors or employees at a discount or for non-cash consideration for providing know-how, IPRs, or value additions.", "Conditions u/s 54(1): Class already issued; Special Resolution (valid for allotment within 12 months) specifying number, current market price, consideration, and eligible classes; listed cos follow SEBI, unlisted follow Rule 8.", "No age bar: 1-year commencement-of-business condition (clause c) OMITTED in 2017!", "Rule 8 limits: Annual ceiling = HIGHER of 15% of existing paid-up equity capital OR Rs 5 crore issue value; Cumulative ceiling = 25% of paid-up equity capital at any time (50% for Startups up to 10 years from incorporation).", "Mandatory 3-year lock-in from allotment date; Registered Valuer report required for share price & IPR/know-how; Register in Form SH-3; holders rank pari passu with equity shareholders."]', null, 'Claiming a new company must wait 1 year after commencing business before issuing sweat equity — clause (c) was omitted w.e.f. 7 May 2018!', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sweat = No 1y Wait! SR (12m) | Yearly: Higher(15%, 5 Cr) | Total: 25% (Startup 50% for 10y) | 3y Lock-in | SH-3.', 12, '54. Issue of sweat equity shares.—(1) Notwithstanding anything contained in section 53, a company may issue sweat equity shares of a class of shares already issued, if the following conditions are fulfilled, namely:—
(a) the issue is authorised by a special resolution passed by the company;
(b) the resolution specifies the number of shares, the current market price, consideration, if any, and the class or classes of directors or employees to whom such equity shares are to be issued;
(c) [Omitted by the Companies (Amendment) Act, 2017]
(d) where the equity shares of the company are listed on a recognised stock exchange, the sweat equity shares are issued in accordance with the regulations made by the Securities and Exchange Board in this behalf and if they are not so listed, the sweat equity shares are issued in accordance with such rules as may be prescribed.
(2) The rights, limitations, restrictions and provisions as are for the time being applicable to equity shares shall be applicable to the sweat equity shares issued under this section and the holders of such shares shall rank pari passu with other equity shareholders.', true, 'Companies (Amendment) Act, 2017 (w.e.f. 7-5-2018) omitted Sec 54(1)(c), removing the 1-year waiting period since commencement of business.', 'Section 54 carves out the primary exception to Section 53 by allowing a company to issue sweat equity shares (Section 2(88)) to its permanent employees or directors (including holding/subsidiary) at a discount or for non-cash consideration in exchange for know-how, IPRs, or value additions. Conditions: the share class must already be issued, authorised by a Special Resolution (valid for 12 months) stating quantity, market price, consideration, and eligible classes, and compliant with SEBI (if listed) or Rule 8 (if unlisted). Crucially, the 2017 Amendment omitted the 1-year waiting period from commencement of business, so even a newly incorporated company can issue sweat equity. Under Rule 8, annual issuance cannot exceed the HIGHER of 15% of existing paid-up equity or Rs 5 crore, and cumulative sweat equity cannot exceed 25% of paid-up equity (50% for Startups up to 10 years). Shares carry a mandatory 3-year lock-in, require Registered Valuer reports, are recorded in Form SH-3, and rank pari passu with ordinary equity.', 'Example 1 — Newly incorporated company: Trisha Ltd commenced business 1 year ago and wants to issue sweat equity. Valid — there is no minimum age requirement after the 2017 omission of Sec 54(1)(c).
Example 2 — Annual vs cumulative cap: XYZ Ltd has Rs 20 Cr paid-up equity and proposes Rs 4 Cr sweat equity. Annual limit = higher of 15% (Rs 3 Cr) or Rs 5 Cr = Rs 5 Cr; cumulative limit = 25% of Rs 20 Cr = Rs 5 Cr. Rs 4 Cr is valid.', 'Very high-frequency question testing the omitted 1-year age bar, annual limit (higher of 15% or Rs 5 Cr), 25%/50% cumulative cap, and 3-year lock-in.', '2026-12-04 15:57:54', '2026-12-06 13:37:19'),
  (440, 26, 'Sec 90', 'Investigation of beneficial ownership of shares in certain cases', 'Companies Act, 2013', '2026-27', null, '1. Authority: the Central Government may appoint one or more competent persons to investigate and report as to beneficial ownership.
2. Condition: the power arises where it appears to the Central Government that there are reasons so to do.
3. Subject: the investigation and report are as to beneficial ownership with regard to any share or class of shares.
4. Procedure: the provisions of section 216 apply, as far as may be, to such investigation as if it were an investigation ordered under section 216.
5. Discretion: the power is not automatic and is not set in motion by a member of the company; it rests on the Central Government''s own view that reasons exist.
6. No carve-out: the section provides no exception or exemption for any class of company, holder or share.', null, null, 'MEDIUM', 'UNVERIFIED', 'SECTION', null, 35, '90. Investigation of beneficial ownership of shares in certain cases.—Where it appears to the 
Central Government that there are reasons so to do, it may appoint one or more competent persons to 
investigate and report as to beneficial ownership with regard to any share or class of shares and the 
provisions of section 216 shall, as far as may be, apply to such investigation as if it were an investigation 
ordered under that section.', false, null, 'What it does: It lets the Central Government find out who really owns a share or a class of shares, by appointing one or more competent persons to investigate and report on beneficial ownership.
Who it binds: The Central Government, which decides whether to act, and the competent persons it appoints to carry out the investigation; the company and its members become the subject of the inquiry.
When it bites: When it appears to the Central Government that there are reasons so to do. The trigger is a view of reasons to investigate, not a defined threshold.
What happens: The appointed persons investigate and report as to beneficial ownership, and the provisions of section 216 apply, as far as may be, to that investigation as if it were an investigation ordered under section 216.
The exception: There is no carve-out. Note, however, that the power is enabling rather than automatic - the Central Government must first be satisfied that reasons exist.', 'Example 1 - Shares in a company appear to be held through a chain of nominees that hides the real owner. The Central Government, being satisfied that there are reasons to do so, appoints a competent person to investigate beneficial ownership. The provisions of section 216 apply to that investigation as far as may be, as if it were an investigation ordered under section 216.
Example 2 - A shareholder writes to the Central Government asking it to find out who owns a particular class of shares. Unless the Central Government is satisfied that there are reasons to do so, section 90 does not oblige it to appoint any competent person, so no investigation follows from the request alone.
Example 3 - The Central Government appoints two competent persons to investigate beneficial ownership in a company. The company must accommodate the inquiry, and the report on beneficial ownership is what the Central Government proceeds on; the section itself provides no penalty for a company that obstructs.', 'A question here asks when the power arises and what happens once it is exercised. The trap is treating section 90 as a remedy a member can demand on application: it is a power of the Central Government exercised when reasons appear to it, and section 216 is applied to the investigation only as far as may be.', '2026-12-04 15:57:54', '2026-12-04 16:35:08'),
  (441, 26, 'Sec 92', 'Annual return', 'Companies Act, 2013', '2026-27', null, '1. Preparation: every company must prepare an annual return in the prescribed form, containing the particulars as they stood on the close of the financial year on the matters in section 92(1)(a) to (k).
2. Matters covered: registered office, principal business activities and particulars of holding, subsidiary and associate companies; shares, debentures, other securities and shareholding pattern; indebtedness; members and debenture-holders with changes since the previous financial year; promoters, directors and key managerial personnel with changes; meetings of members or a class, of the Board and of committees, with attendance; remuneration of directors and key managerial personnel; penalties or punishments, compounding and appeals; compliance certifications and disclosures as prescribed; Foreign Institutional Investor holdings; and other matters as prescribed.
3. Signature: by a director and the company secretary, or where there is no company secretary by a company secretary in practice; for a One Person Company and a small company, by the company secretary or, where there is none, by the director.
4. Certification: the return of a listed company, or of a company having the prescribed paid-up capital and turnover, must be certified by a company secretary in practice in the prescribed form, stating that it discloses the facts correctly and adequately and that the company has complied with the Act.
5. Board report: an extract of the annual return in the prescribed form forms part of the Board''s report.
6. Filing: with the Registrar within sixty days from the date on which the annual general meeting is held or, where no annual general meeting is held in a year, within sixty days from the date on which it should have been held, together with a statement of the reasons and the prescribed fees or additional fees, within the time specified under section 403.
7. Penalty on the company: where the company fails to file before the expiry of the section 403 period, even with additional fees, it is punishable with a fine of not less than fifty thousand rupees and up to five lakhs rupees, and every officer in default with imprisonment of up to six months or a fine of not less than fifty thousand rupees and up to five lakh rupees, or with both.
8. Penalty on the certifier: a company secretary in practice who certifies the annual return otherwise than in conformity with the section or the rules is punishable with a fine of not less than fifty thousand rupees and up to five lakh rupees.', null, null, 'MEDIUM', 'UNVERIFIED', 'SECTION', null, 40, '92. Annual return.—(1) Every company shall prepare a return (hereinafter referred to as the annual 
return) in the prescribed form containing the particulars as they stood on the close of the financial year 
regarding— 
(a) its registered office, principal business activities, particulars of its holding, subsidiary and 
associate companies; 
(b) its shares, debentures and other securities and shareholding pattern; 
(c) its indebtedness; 
(d) its members and debenture-holders along with changes therein since the close of the previous 
financial year; 
(e) its promoters, directors, key managerial personnel along with changes therein since the close 
of the previous financial year; 
(f) meetings of members or a class thereof, Board and its various committees along with 
attendance details; 
(g) remuneration of directors and key managerial personnel; 
(h) penalty or punishment imposed on the company, its directors or officers and details of 
compounding of offences and appeals made against such penalty or punishment; 
65 
 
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
(3) An extract of the annual return in such form as may be prescribed shall form part of the Board‘s 
report. 
(4) Every company shall file with the Registrar a copy of the annual return, within sixty days from the 
date on which the annual general meeting is held or where no annual general meeting is held in any year 
within sixty days from the date on which the annual general meeting should have been held together with 
the statement specifying the reasons for not holding the annual general meeting, with such fees or 
additional fees as may be prescribed, within the time as specified, under section 403. 
(5) If a company fails to file its annual return under sub-section (4), before the expiry of the period 
specified under section 403 with additional fees, the company shall be punishable with fine which shall 
not be less than fifty thousand rupees but which may extend to five lakhs rupees and every officer of the 
company who is in default shall be punishable with imprisonment for a term which may extend to six 
months or with fine which shall not be less than fifty thousand rupees but which may extend to five lakh 
rupees, or with both. 
(6) If a company secretary in practice certifies the annual return otherwise than in conformity with the 
requirements of this section or the rules made thereunder, he shall be punishable with fine which shall not 
be less than fifty thousand rupees but which may extend to five lakh rupees.', false, null, 'What it does: Every company must prepare an annual return in the prescribed form, with the particulars as they stood on the close of the financial year on the matters in section 92(1)(a) to (k).
Who it binds: The company signs it - a director and the company secretary, or a company secretary in practice where there is none; for a one person company or small company, the secretary or the director.
What happens: File with the Registrar within sixty days of the annual general meeting, or of the date it should have been held if none was held; an extract goes into the Board''s report.
Certification: A listed company, or one with the prescribed paid-up capital and turnover, must have it certified by a company secretary in practice.
On default: Failure to file before the section 403 period expires, even with additional fees, means a fine for the company and imprisonment of up to six months or a fine for the officers in default; the minimum fine is fifty thousand rupees.
The exception: None for preparing the return; a company secretary in practice certifying otherwise than in conformity with the section or the rules is punishable with a fine.', 'Example 1 - A company holds its annual general meeting on 30 September 2026 and files its annual return on 25 October 2026. The return is within the period allowed, since the sixty days run from the date of the annual general meeting and the filing is made on the twenty-fifth day after it. If the company instead files on 10 December 2026, the sixty-day period has run out and the company is in default under section 92(4).
Example 2 - A company did not hold an annual general meeting in the financial year although one should have been held on 30 September 2026. It must still file the annual return within sixty days of 30 September 2026, that is by 29 November 2026, together with a statement specifying the reasons for not holding the meeting, and with the prescribed fees.
Example 3 - A company has paid-up capital and turnover within the prescribed limits and is not listed, so its annual return needs no certification by a company secretary in practice; the return still has to be signed by a director and the company secretary. A listed company in the same position would have to obtain that certification in the prescribed form.', 'A question sets out a company that has missed the annual return and asks for the filing date, the consequences and who signs. The traps are the sixty-day clock from the annual general meeting, the statement of reasons where no meeting was held, and the differing signing and certification rules for listed companies and for one person or small companies.', '2026-12-04 15:57:54', '2026-12-04 16:35:08'),
  (442, 26, 'Sec 93', 'Return to be filed with Registrar in case promoters'' stake changes', 'Companies Act, 2013', '2026-27', null, '1. Applies to every listed company; an unlisted company is outside the section.
2. Subject of the return: a change in the number of shares held by the promoters of the company.
3. Subject of the return: a change in the number of shares held by the top ten shareholders of the company.
4. Form: the return is to be in the prescribed form.
5. Recipient: the return is filed with the Registrar.
6. Timing: within fifteen days of the change.
7. The section fixes only the return, the form, the recipient and the fifteen-day period; it states no separate penalty of its own.', null, null, 'MEDIUM', 'UNVERIFIED', 'SECTION', null, 45, '93. Return to be filed with Registrar in case promoters‘ stake changes.—Every listed company 
shall file a return in the prescribed form with the Registrar with respect to change in the number of shares 
held by promoters and top ten shareholders of such company, within fifteen days of such change.', false, null, 'What it does: It requires a listed company to report a change in the number of shares held by its promoters and by its top ten shareholders.
Who it binds: Every listed company, and only a listed company; an unlisted company is outside the section altogether.
When it bites: On a change in the number of shares held by the promoters of the company or by its top ten shareholders.
What happens: A return in the prescribed form is filed with the Registrar within fifteen days of the change.
The exception: There is no exception or exemption in the section; the only limit is that the duty is cast on listed companies.', 'Example 1 - A listed company issues 1,00,000 shares to a promoter, taking his holding from 2,00,000 shares to 3,00,000 shares. That is a change in the number of shares held by a promoter, so the company must file the return in the prescribed form with the Registrar within fifteen days of the change.
Example 2 - A listed company buys back 50,000 shares held by one of its top ten shareholders, reducing that holding from 4,00,000 shares to 3,50,000 shares. The change in the number of shares held by a top ten shareholder has to be reported within fifteen days of the change.
Example 3 - An unlisted private company transfers 5,000 shares from one promoter to the other. Section 93 does not apply, because the duty to file the return in the prescribed form with the Registrar is cast on every listed company; no return under this section is required.', 'A question usually gives a listed company whose promoter or top ten shareholder buys or sells shares, and asks for the form, the recipient and the time allowed. The traps are the fifteen-day clock, the coverage of top ten shareholders as well as promoters, and the restriction of the duty to listed companies only.', '2026-12-04 15:57:54', '2026-12-04 16:35:08'),
  (443, 26, 'Sec 110', 'Postal ballot', 'Companies Act, 2013', '2026-27', null, '1. Overrides the general rule: notwithstanding anything in the Act, the business of a company may be transacted by postal ballot.
2. Mandatory route: the Central Government may, by notification, declare items of business to be transacted only by means of postal ballot, and the company must do so.
3. Company''s option: the company may, in respect of any item of business, transact by means of postal ballot in the prescribed manner instead of transacting the business at a general meeting.
4. Carve-out: the option does not extend to ordinary business.
5. Carve-out: the option does not extend to any business in respect of which directors or auditors have a right to be heard at any meeting.
6. Deeming: a resolution assented to by the requisite majority of the shareholders by means of postal ballot is deemed to have been duly passed at a general meeting convened in that behalf.', null, null, 'MEDIUM', 'UNVERIFIED', 'SECTION', null, 50, '110. Postal ballot.—(1) Notwithstanding anything contained in this Act, a company— 
(a) shall, in respect of such items of business as the Central Government may, by notification, 
declare to be transacted only by means of postal ballot; and 
(b) may, in respect of any item of business, other than ordinary business and any business in 
respect of which directors or auditors have a right to be heard at any meeting, transact by means of 
postal ballot, 
in such manner as may be prescribed, instead of transacting such business at a general meeting. 
(2) If a resolution is assented to by the requisite majority of the shareholders by means of postal 
ballot, it shall be deemed to have been duly passed at a general meeting convened in that behalf.', false, null, 'What it does: It lets a company pass resolutions by postal ballot instead of transacting that business at a general meeting.
Who it binds: The company, and its members, whose assent by the requisite majority is what carries the resolution.
When it bites: Two ways. The Central Government may by notification declare an item of business to be transacted only by means of postal ballot. Or the company may choose postal ballot for any item of business other than ordinary business, and other than any business in respect of which directors or auditors have a right to be heard at any meeting.
What happens: The business is transacted in the prescribed manner, and a resolution assented to by the requisite majority of the shareholders by postal ballot is deemed to have been duly passed at a general meeting convened in that behalf.
The exception: The company''s own option does not extend to ordinary business, or to business on which directors or auditors have a right to be heard; the notified route in section 110(1)(a) carries no such carve-out in the text.', 'Example 1 - A company proposes to alter its objects clause. That is not ordinary business, and it is not a business on which directors or auditors have a right to be heard at a meeting. The company may put the resolution to the members by postal ballot in the prescribed manner, and if the requisite majority assents, the resolution is deemed to have been duly passed at a general meeting convened for that purpose.
Example 2 - The Central Government notifies that an item of business is to be transacted only by means of postal ballot. The company cannot take that item to a general meeting instead; the item goes to the members by postal ballot, and section 110 prevails over the general rule about transacting business at a meeting.
Example 3 - A company wants to transact a business at a meeting on which the auditors have a right to be heard, by postal ballot. Section 110 does not allow it, because that business is carved out of the option left to the company; the item must go to a meeting where the auditors can be heard.', 'Questions split the section into the mandatory notification route and the company''s own option, and then ask about the deemed-passed rule. The traps are the two carve-outs, ordinary business and business on which directors or auditors have a right to be heard, and the fact that the section overrides the ordinary rule about transacting business at a general meeting.', '2026-12-04 15:57:54', '2026-12-04 16:35:08'),
  (444, 26, 'Sec 118', 'Minutes of proceedings of general meeting, meeting of Board of Directors and other meeting', 'Companies Act, 2013', '2026-27', null, '1. Scope: minutes must be prepared for every general meeting of any class of shareholders or creditors, every resolution passed by postal ballot, and every meeting of the Board of Directors and of every committee of the Board.
2. Preparation: prepared and signed in the manner prescribed and kept within thirty days of the conclusion of the meeting or of the passing of the resolution by postal ballot, in books kept for the purpose with the pages consecutively numbered.
3. Contents: a fair and correct summary of the proceedings, and all appointments made at the meeting.
4. Board and committee meetings: the minutes must also contain the names of the directors present at the meeting and, for each resolution passed, the names of the directors, if any, dissenting from or not concurring with the resolution.
5. Exclusion: no matter may be included which, in the opinion of the Chairman, is or could reasonably be regarded as defamatory of any person, or is irrelevant or immaterial to the proceedings, or is detrimental to the interests of the company; the Chairman exercises absolute discretion on inclusion or non-inclusion.
6. Evidential value: minutes kept in accordance with sub-section (1) are evidence of the proceedings recorded in them, and until the contrary is proved the meeting is deemed duly called and held and resolutions passed by postal ballot duly passed, with all appointments of directors, key managerial personnel, auditors and company secretary in practice deemed valid.
7. Circulation and standards: no document purporting to be a report of the proceedings of a general meeting may be circulated or advertised at the expense of the company unless it includes the matters required to be in the minutes; the company must also observe the secretarial standards for general and Board meetings specified by the Institute of Company Secretaries of India under section 3 of the Company Secretaries Act, 1980 and approved by the Central Government.
8. Consequences: default in complying in respect of any meeting attracts a penalty of twenty-five thousand rupees for the company and five thousand rupees for every officer in default; a person found guilty of tampering with the minutes is punishable with imprisonment of up to two years and a fine of not less than twenty-five thousand rupees and up to one lakh rupees.', null, null, 'MEDIUM', 'UNVERIFIED', 'SECTION', null, 55, '118. Minutes of proceedings of general meeting, meeting of Board of Directors and other 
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
(11) If any default is made in complying with the provisions of this section in respect of any meeting, 
the company shall be liable to a penalty of twenty-five thousand rupees and every officer of the company 
who is in default shall be liable to a penalty of five thousand rupees. 
(12) If a person is found guilty of tampering with the minutes of the proceedings of meeting, he shall 
be punishable with imprisonment for a term which may extend to two years and with fine which shall not 
be less than twenty-five thousand rupees but which may extend to one lakh rupees.', false, null, 'What it does: The company must prepare, sign and keep minutes of every general meeting of members or creditors, every resolution passed by postal ballot, and every Board and committee meeting.
Who it binds: The company, and the Chairman, who decides what goes in.
When it bites: Within thirty days of the conclusion of the meeting or of the postal ballot resolution, in books with consecutively numbered pages.
What happens: The minutes must give a fair and correct summary of the proceedings and all appointments made there; for Board and committee meetings they must also name the directors present and, for each, those dissenting or not concurring.
Evidential effect: Minutes kept under sub-section (1) are evidence of the proceedings, and the meeting and its resolutions are deemed valid until the contrary is proved.
The Chairman''s discretion: Nothing defamatory, irrelevant or immaterial to the proceedings, or detrimental to the company''s interests, may be included; the Chairman has absolute discretion.
The exception: None to keeping minutes. Default attracts a penalty of twenty-five thousand rupees for the company and five thousand rupees for every officer in default; tampering with the minutes is punishable with imprisonment of up to two years.', 'Example 1 - A Board meeting concluded on 10 January 2027. The minutes, prepared and signed in the prescribed manner, must be kept within thirty days of the conclusion of the meeting, that is by 9 February 2027, in books kept for the purpose with consecutively numbered pages. If they record the directors present and the director who dissented from each resolution, the requirements of section 118(4) are met.
Example 2 - A resolution is passed by postal ballot on 15 March 2027. The minutes of that resolution must be prepared, signed and kept within thirty days of the passing of the resolution, that is by 14 April 2027, and the company also observes the secretarial standards specified by the Institute of Company Secretaries of India and approved by the Central Government.
Example 3 - A company circulates an advertisement describing the proceedings of its annual general meeting without including the matters required to be in the minutes. Section 118 does not allow the document to be circulated or advertised at the expense of the company unless it includes those matters.
Example 4 - The Chairman of the Board meeting excludes from the minutes a discussion he regards as detrimental to the interests of the company. Section 118 allows this: such matter may not be included, and the Chairman exercises absolute discretion on inclusion or exclusion.', 'A typical question asks what must be in the minutes of a Board meeting and when they must be kept. The traps are the thirty-day clock counted from the conclusion of the meeting, the extra contents required for Board and committee meetings, and the Chairman''s power to exclude defamatory, irrelevant or detrimental matter.', '2026-12-04 15:57:54', '2026-12-04 16:35:08'),
  (445, 87, 'Sec 2(1)(a)', 'Address', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Scope: the definition deals with the address of a partner of a limited liability partnership.
2. Individual partner: the address is his usual residential address.
3. Body corporate partner: the address is the address of its registered office.
4. No carve-out: the definition provides no exception for any kind of partner.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, ': “Address” in relation to a partner of a limited liability partnership, means— (i) if an individual, his usual residential address; and (ii) if a body corporate, the address of its registered office. 2. Body Corporate', false, null, 'What it does: It fixes whose address counts as the address of a partner, and it treats the two kinds of partner differently.
Who it binds: Partners of an LLP, and the LLP itself, since the partner''s address forms part of what the LLP''s records carry.
When it bites: Whenever the address of a partner has to be recorded or notified - on admission to the LLP, and on any subsequent change of address.
What happens: For a partner who is an individual, the address is his usual residential address. For a partner that is a body corporate, the address is the address of its registered office.
The exception: There is no carve-out in the definition. The two limbs are mutually exclusive, and the only question you have to ask is whether the partner is an individual or a body corporate.', 'Example 1 - A partner of an LLP is a salaried employee who owns a flat in Pune and works in Mumbai. The address of that partner is the Pune flat, because for an individual partner the address is the usual residential address.
Example 2 - One of the partners is a private limited company whose registered office is in Chennai. The address of that partner is the Chennai registered office, because a body corporate partner is addressed at its registered office.', 'ICAI sets an individual partner against a partner that is a company and asks which address goes into the records. The trap is applying the registered office rule to an individual partner, or the residential address rule to a company partner.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (446, 87, 'Sec 2(1)(e)', 'Business', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Inclusion: business includes every trade.
2. Inclusion: business includes every profession.
3. Inclusion: business includes every service.
4. Inclusion: business includes every occupation.
5. Exception: any activity which the Central Government may, by notification, exclude.
6. Form of the exception: the exclusion is made by notification of the Central Government; the clause itself names no excluded activity.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, ': “Business” includes every trade, profession, service and occupation except any activity which the Central Government may, by notification, exclude. Means A company & includes - LLP, foreign LLP, foreign company, Does not include – corporation sole; co- operative society & any other body corporate notified by Central Government. CORPORATE AND OTHER LAWS 12.6 4. Chartered Accountant', false, null, 'What it does: It defines business widely for the purposes of the LLP Act.
Who it binds: Every LLP, and every partner whose conduct has to be tested against what the LLP''s business is.
When it bites: Whenever a provision of the Act turns on the nature of the activity - for instance when deciding whether an act falls in the course of the LLP''s business.
What happens: Business includes every trade, every profession, every service and every occupation, so an LLP engaged in any of these is carrying on business within the meaning of the clause.
The exception: The Central Government may, by notification, exclude any activity. That is the only carve-out, and it operates through a notification rather than through the section itself.', 'Example 1 - An LLP runs a software consultancy and also takes on a teaching assignment. Teaching is a profession and so falls within business, unless the Central Government has excluded that activity by notification.
Example 2 - The Central Government notifies that the activity of running a certain class of lottery is excluded. An LLP carrying on only that activity is not carrying on business within the meaning of this clause, so the business-linked provisions of the Act do not bite on it.', 'ICAI uses this clause to test how wide the word business is, and to check the route by which an activity is carved out. The trap is reading the clause as a closed list, or forgetting that the only exclusion mechanism is a notification, which the Act itself does not specify.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (447, 87, 'Sec 2(1)(f)', 'Chartered Accountant', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. First limb: the person must be a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949.
2. Second limb: the person must have obtained a certificate of practice under sub-section (1) of section 6 of the Chartered Accountants Act, 1949.
3. Nature: the two requirements are cumulative and both must be met.
4. No carve-out: the definition provides no exception for any class of person.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, ': means a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949 and who has obtained a certificate of practice under sub-section (1) of section 6 of that Act. 5. Designated Partner', false, null, 'What it does: It defines the kind of Chartered Accountant that the LLP Act means, by adding a second requirement to the definition already contained in the Chartered Accountants Act.
Who it binds: Persons who wish to act as a Chartered Accountant for the purposes of the LLP Act, and the LLPs and engagements that need one.
When it bites: Whenever the Act refers to a Chartered Accountant - for instance in connection with the accounts of an LLP and the audit of those accounts.
What happens: The person must be a Chartered Accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949, and must also have obtained a certificate of practice under sub-section (1) of section 6 of that Act.
The exception: There is no carve-out. The two requirements are cumulative: enrolment as a Chartered Accountant by itself is not enough, because the certificate of practice is needed as well.', 'Example 1 - A firm appoints a Chartered Accountant who is enrolled with the institute but has not taken out a certificate of practice. He is not a Chartered Accountant for the purposes of the LLP Act, because clause (f) requires both conditions.
Example 2 - A Chartered Accountant holds a certificate of practice granted under sub-section (1) of section 6 of the Chartered Accountants Act, 1949 and appears for an LLP in connection with its accounts. He answers to this definition, and the LLP Act''s references to a Chartered Accountant reach him.', 'ICAI asks which person qualifies as a Chartered Accountant under the LLP Act. The trap is treating the definition as a bare cross-reference to the Chartered Accountants Act: the certificate of practice under section 6(1) is an additional requirement, and both limbs have to be satisfied.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (448, 87, 'Sec 2(1)(j)', 'Designated partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Definition: designated partner means any partner designated as such pursuant to section 7.
2. Source of the requirements: the number of designated partners, their individual status and the residency condition are all found in section 7.
3. No independent test: this clause adds no requirement of its own.
4. No carve-out: the definition provides no exception.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 14, ': “Designated partner” means any partner designated as such pursuant to section 7. 6. Entity', false, null, 'What it does: It is a short cross-reference that tells you where the concept of designated partner comes from.
Who it binds: The partners of an LLP, since section 7 decides which partners can be designated and on what conditions.
When it bites: Whenever the Act refers to a designated partner, and so whenever the section 7 conditions - two designated partners, at least one of them resident in India - have to be checked.
What happens: A designated partner is simply a partner who has been designated as such pursuant to section 7. The clause adds no separate test of its own, so whatever section 7 requires of a designated partner is what the term carries.
The exception: There is no carve-out in the clause. Note that the definition is by reference, so the requirements live in section 7 and this clause simply adopts them.', 'Example 1 - An LLP has four partners, all individuals, and designates two of them as designated partners under section 7, with one of the two resident in India. Those two are designated partners within the meaning of this clause, and the other two partners are not.
Example 2 - The partners of an LLP are all body corporate, and the nominees of two of them act as designated partners under the proviso to section 7. Those nominees are designated partners for the purposes of the LLP Act, since they are designated as such pursuant to section 7.', 'ICAI rarely tests this clause alone; it appears as the gateway to the section 7 conditions, especially the residency rule and the position where all partners are companies. The trap is reading the definition as creating a separate class of partner with its own rules, instead of a pointer to section 7.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (449, 87, 'Sec 2(1)(k)', 'Entity', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Core meaning: entity means any body corporate.
2. Extension: a firm set up under the Indian Partnership Act, 1932 is included as an entity.
3. Limit of the extension: the extension applies for the purposes of sections 18, 46, 47, 48, 49, 50, 52 and 53 only.
4. Outside the listed sections: entity means a body corporate and the firm is not included.
5. No carve-out: the clause provides no exception to the core meaning.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 16, ': “Entity” means any body corporate and includes, for the purposes of sections 18, 46, 47, 48, 49, 50, 52 and 53, a firm setup under the Indian Partnership Act, 1932. 7. Financial Year', false, null, 'What it does: It supplies the word entity for the Act and, for a listed set of provisions, widens that word to include a partnership firm.
Who it binds: Every LLP and its partners, and a partnership firm where one of the listed sections is in issue.
When it bites: Whenever one of sections 18, 46, 47, 48, 49, 50, 52 and 53 applies and the question is whether a firm set up under the Indian Partnership Act, 1932 is caught along with body corporates.
What happens: Entity means any body corporate. For the purposes of those eight sections, a firm set up under the Indian Partnership Act, 1932 is also an entity.
The exception: The extension to partnership firms is confined to those sections. In every other provision of the Act, entity means a body corporate and a firm falls outside it.', 'Example 1 - A firm set up under the Indian Partnership Act, 1932 is involved in a matter under section 48 of the LLP Act. For the purposes of that section the firm is treated as an entity along with body corporate, because section 48 is one of the listed sections.
Example 2 - The same firm is involved in a matter under a provision that is not among sections 18, 46, 47, 48, 49, 50, 52 and 53. The extension does not apply there, so in that provision entity means a body corporate and the firm is not included.', 'ICAI asks for the meaning of entity and, more often, whether a partnership firm is caught by a given section. The trap is treating the inclusion of a firm as general - it is tied to the eight listed sections and to nothing else.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (450, 87, 'Sec 2(1)(l)', 'Financial year', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Normal period: the financial year of a LLP runs from the 1st day of April of a year to the 31st day of March of the following year.
2. Proviso: where the LLP is incorporated after the 30th day of September of a year, its financial year may end on the 31st day of March of the year next following that year.
3. Effect of the proviso: the first financial year of such a LLP can run for more than twelve months.
4. First accounts: the period for which the first accounts of a LLP are prepared shall not exceed eighteen months.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 18, ': “Financial year”, in relation to a LLP, means the period from the 1st day of April of a year to the 31st day of March of the following year. However, in the case of a LLP incorporated after the 30th day of September of a year, the financial year may end on the 31st day of March of the year next following that year. Example: If a LLP has been incorporated on 15th October, 2022, then its financial year may be from 15th October, 2022 to 31st March, 2024. However, the LLP can always maintain its first accounts from 15th October, 2022 to 31st March, 2023 i.e. for a period of less than 12 months. The period for which the first accounts of LLP are prepared shall not exceed 18 months. The Income Tax department has prescribed uniform financial year from 1st April to 31st March of next year. In keeping with the Income tax law, the financial year for LLP should always be from 1st April to 31st March each year. 8. Foreign LLP [section 2(1)(m)]: It means a LLP formed, incorporated or registered outside India which establishes a place of business within India. 9. Limited liability partnership', false, null, 'What it does: It fixes the accounting year of an LLP and provides a special first-year rule for an LLP incorporated late in a year.
Who it binds: Every LLP, and every partner whose accounts are drawn up for a financial year.
When it bites: On incorporation, when the first financial year has to be fixed, and then on every 1 April.
What happens: The financial year runs from the 1st day of April of a year to the 31st day of March of the following year. Where the LLP is incorporated after the 30th day of September of a year, its financial year may end on the 31st day of March of the year next following that year, so the first period can be longer than twelve months.
The exception: The proviso for a LLP incorporated after 30 September is the only departure from the April to March year. Accounts prepared for the first period of an LLP shall not exceed eighteen months.', 'Example 1 - An LLP is incorporated on 15 October 2022. Its first financial year may run to 31 March 2024, that is from 15 October 2022 to 31 March 2024, because the LLP was incorporated after 30 September of 2022.
Example 2 - The same LLP prepares its first accounts for the period from 15 October 2022 to 31 March 2023, which is about five and a half months. It may instead carry the first financial year to 31 March 2024, which is about seventeen and a half months, and both periods are within the eighteen months allowed for the first accounts of an LLP.
Example 3 - An LLP incorporated on 1 August 2026 gets no late-incorporation concession, because 1 August falls before 30 September. Its first financial year runs to 31 March 2027, and every financial year thereafter runs from 1 April to 31 March.', 'ICAI gives an incorporation date and asks for the first financial year and the period of the first accounts, or asks for the filing date that follows from it. The traps are the 30 September cut-off in the proviso and the eighteen-month ceiling on the first accounts, which is a separate limit from the first financial year rule.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (451, 87, 'Sec 2(1)(n)', 'Limited Liability Partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP: a partnership formed and registered under the Limited Liability Partnership Act, 2008.
2. Two limbs: the arrangement must be both formed and registered under the Act.
3. Registration is essential: an arrangement of partners not registered under the Act is not an LLP within this definition.
4. Scope: the clause defines the entity only and does not itself state the liability of partners.
5. No carve-out: the definition provides no exception.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 20, ': Limited Liability Partnership means a partnership formed and registered under this Act. 10. Limited Liability partnership agreement', false, null, 'What it does: It states the central legal idea of the Act - the LLP is a partnership that is both formed and registered under the Act.
Who it binds: The LLP and its partners, and anyone who has to describe the entity they belong to.
When it bites: Whenever the status of the entity has to be established, for instance when a document has to say who is liable for an obligation.
What happens: A limited liability partnership is a partnership formed and registered under the Limited Liability Partnership Act, 2008. Registration is part of the definition, so an arrangement of partners that has not been registered is not an LLP under the Act.
The exception: There is no carve-out in the definition. Note that it says nothing about capital or liability; the limited liability of partners is worked out separately in section 28.', 'Example 1 - Two individuals and one company enter into a partnership agreement and carry on a consulting business, but they do not register the entity with the Registrar. The arrangement is a partnership in the general sense, but it is not a limited liability partnership within the meaning of this clause, because registration under the Act is part of the definition.
Example 2 - A partnership is formed and registered under the Limited Liability Partnership Act, 2008. It is a limited liability partnership within the meaning of this clause, and the limited liability of its partners is then worked out under section 28.', 'ICAI uses this clause to test whether a given arrangement is an LLP at all. The trap is reading it as the liability rule: the clause only says what an LLP is, and the limited liability itself comes from section 28.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (452, 87, 'Sec 2(1)(o)', 'LLP agreement', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. LLP agreement means any written agreement between the partners of the LLP or between the LLP and its partners.
2. It must be in writing.
3. It determines the mutual rights and duties of the partners.
4. It also determines the partners'' rights and duties in relation to that LLP.
5. The First Schedule shall be applicable for all matters not covered by the agreement.
6. The First Schedule is confined to the same subject, namely the mutual rights and duties of the partners and their rights and duties in relation to the LLP.
7. Where the agreement covers a matter, the agreement governs and the First Schedule is not called in.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 22, ': It means any written agreement between the partners of the LLP or between the LLP and its partners which determines the mutual rights and duties of the partners and their rights and duties in relation to that LLP. The First Schedule shall be applicable for all matters not covered by the Agreement w.r.t. the mutual rights and duties of the partners and their rights and duties in relation to the LLP. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.7 11. Name', false, null, 'What it does: it defines the LLP agreement as the written agreement between the partners, or between the LLP and its partners, that settles their mutual rights and duties.
Who it binds: the partners and the LLP itself - the agreement is the internal constitution of the firm.
When it bites: whenever the rights and duties of partners are in issue, and it is the first place a question of rights or duty is looked up.
What happens: the agreement determines the mutual rights and duties of the partners and their rights and duties in relation to that LLP. Where the agreement is silent, the First Schedule applies to all matters not covered by the agreement, on the same subject - the mutual rights and duties of the partners and their rights and duties in relation to the LLP.
The exception: there is none as such; the only fill-in is the First Schedule, and it applies to gaps in the agreement, not to matters the agreement deals with.', 'Example 1 - Two partners of an LLP agree in writing that profits are shared equally and that neither may borrow above a stated amount. That written document is the LLP agreement, and it determines their mutual rights and duties and their duties in relation to the LLP.
Example 2 - The LLP agreement deals with profit sharing but is silent on the manner in which a new partner is admitted. The First Schedule applies to that gap, because the First Schedule is applicable for all matters not covered by the agreement.
Example 3 - The LLP agreement sets out the voting ratio for decisions on the business of the LLP. On that matter the agreement itself governs; the First Schedule is not called in, since the matter is covered by the agreement.', 'ICAI frames this as the definition of the LLP agreement plus the rule that fills the gaps. The trap is treating the First Schedule as applying to all matters rather than only to matters the agreement does not cover, and forgetting that the agreement may run between the LLP and its partners and not only between the partners themselves.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (453, 87, 'Sec 2(1)(p)', 'Place of business', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Scope: the definition states the name of a partner of a limited liability partnership.
2. Individual partner: the name means his forename, middle name and surname.
3. Body corporate partner: the name means its registered name.
4. Only two classes: individual and body corporate are covered.
5. No exception: the definition provides no further carve-out.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 24, ': in relation to a partner of a limited liability partnership, means— (i) if an individual, his forename, middle name and surname; and (ii) if a body corporate, its registered name; 12. Partner', false, null, 'What it does: it states the name of a partner, in relation to a limited liability partnership, according to the kind of partner.
Who it binds: every partner of an LLP, and the LLP''s records wherever a partner''s name has to be stated.
When it bites: on any occasion a partner''s name is to be entered - on admission, on incorporation, or on a change in the partner list.
What happens: for a partner who is an individual, the name is his forename, middle name and surname; for a partner that is a body corporate, the name is its registered name.
The exception: none is stated. The definition simply divides partners into the two classes, and the limb that applies turns only on whether the partner is an individual or a body corporate.', 'Example 1 - An individual partner of an LLP is named Ramesh Kumar Sharma. His name for the purposes of the Act is his forename Ramesh, his middle name Kumar and his surname Sharma.
Example 2 - A partner of the same LLP is a body corporate whose registered name is Sunrise Analytics Private Limited. The name of that partner is Sunrise Analytics Private Limited, that is, its registered name, and the individual''s forename rule does not apply to it.', 'ICAI poses this as a short two-limb definition question, sometimes with a partner who is a company. The trap is giving only the surname for an individual partner, and expecting the registered office address of a body corporate partner - the definition deals with the registered name, not with the address.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (454, 87, 'Sec 2(1)(q)', 'Partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner, in relation to an LLP, means any person who becomes a partner in the LLP in accordance with the LLP agreement.
2. Source of the status: the partnership comes into being under the LLP agreement.
3. Wide class: the definition says any person, so it is not limited to individuals or bodies corporate.
4. No exception: the definition contains no carve-out.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 26, ': Partner, in relation to a LLP, means any person who becomes a partner in the LLP in accordance with the LLP agreement. 13. Regional Director', false, null, 'What it does: it defines a partner of an LLP by reference to how that person became one.
Who it binds: any person asserting partner status in an LLP, and the LLP that has to accept or reject the claim.
When it bites: the moment a question is raised whether a particular person is a partner of a particular LLP - on admission, on a change in the partner list, or in a dispute.
What happens: a partner, in relation to an LLP, is any person who becomes a partner in the LLP in accordance with the LLP agreement. Status follows the agreement; a person who has not come in under the LLP agreement has not become a partner.
The exception: none. The definition carries no carve-out, and by saying any person it is not confined to individuals or bodies corporate.', 'Example 1 - A person whose name is entered as a partner in the LLP agreement, and who has executed that agreement, becomes a partner of the LLP in accordance with the LLP agreement and is a partner under this definition.
Example 2 - A person signs a separate deed of partnership with the partners of an LLP, but the LLP agreement does not admit him. He has not become a partner in accordance with the LLP agreement, so he is not a partner of the LLP for the purposes of the Act.', 'ICAI usually asks in one line who is a partner of an LLP, sometimes with a person who has agreed to join but is not named in the agreement. The trap is reading partner to include anyone who has contractually agreed to join - the Act ties the status to the LLP agreement.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (455, 87, 'Sec 2(1)(ra)', 'Prescribed officer', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Prescribed officer means a person appointed as such by the Central Government.
2. Appointing authority: the Central Government.
3. Purpose of appointment: for the purpose of this Act or the Companies Act 2013, as the case may be.
4. Both Acts covered: the appointment may be made for either Act.
5. No exception: the definition contains no carve-out.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 28, ': means a person appointed as such by the Central Government for the purpose of this Act or the Companies Act 2013, as the case may be. 14. Registrar', false, null, 'What it does: it identifies the officer appointed by the Central Government who carries out the functions the Act assigns to the prescribed officer.
Who it binds: the Central Government, which makes the appointment, and the appointee, who then performs the duties cast on that office by the Act.
When it bites: whenever a function under the Act is to be performed by the prescribed officer.
What happens: a prescribed officer is a person appointed as such by the Central Government for the purpose of this Act or the Companies Act 2013, as the case may be. The same person may therefore be appointed under either Act, and the definition follows the appointment, not the designation used in it.
The exception: none. There is no carve-out and no further condition attached to the appointment.', 'Example 1 - The Central Government appoints an officer for the purposes of the LLP Act, 2008. He is the prescribed officer for that Act, and the functions the Act casts on the prescribed officer are performed by him.
Example 2 - The Central Government appoints an officer for the purpose of the Companies Act, 2013 alone. He is still a prescribed officer as the case may be, so the office covers an appointment made under the other Act as well.', 'ICAI treats this as a one-line definition to be reproduced with its two limbs. The trap is assuming the prescribed officer and the Registrar are the same appointment, and forgetting that the definition is not confined to appointments made under the LLP Act.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (456, 87, 'Sec 2(1)(s)', 'Registrar', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Appointment: by the Central Government, for the purpose of this Act or the Companies Act, 2013, as the case may be.
2. Registrar is within the definition.
3. Additional Registrar is within the definition.
4. Joint Registrar is within the definition.
5. Deputy Registrar is within the definition.
6. Assistant Registrar is within the definition.
7. No exception: all five designations qualify, irrespective of grade.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 30, ': means a person appointed by Central Government as Registrar, an Additional Registrar, a Joint Registrar, a Deputy Registrar or an Assistant Registrar, for the purpose of this Act or the Companies Act, 2013, as the case may be. 15. Small limited liability partnership', false, null, 'What it does: it lists the offices in the registry hierarchy that count as the Registrar for the purposes of the Act.
Who it binds: the Central Government in making the appointments, and every LLP and partner that files with, or appears before, these officers.
When it bites: on every filing directed to the Registrar, and whenever a provision of the Act speaks of the Registrar.
What happens: a person appointed by the Central Government as Registrar, an Additional Registrar, a Joint Registrar, a Deputy Registrar or an Assistant Registrar, for the purpose of this Act or the Companies Act, 2013, as the case may be, is a Registrar for the purposes of the Act.
The exception: none. All five designations qualify, whatever the grade of appointment, and the definition works for either Act.', 'Example 1 - An LLP files its incorporation document with the Joint Registrar of the State in which its registered office is to be situated. The Joint Registrar is a Registrar for the purposes of the Act, so the filing is good.
Example 2 - An LLP''s annual return reaches an Assistant Registrar who is receiving papers for the Registrar. Since the definition expressly includes an Assistant Registrar, the acceptance of the filing is not defective on that ground.', 'ICAI asks for the designations included in the word Registrar, and sometimes asks who a document was filed with. The trap is listing only the Registrar and the Additional Registrar, and forgetting that the same definition serves the Companies Act, 2013 as well.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (457, 87, 'Sec 2(1)(ta)', 'Small limited liability partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Contribution: must not exceed twenty-five lakh rupees, or such higher amount not exceeding five crore rupees as may be prescribed.
2. Turnover: must not exceed forty lakh rupees, as per the Statement of Account and Solvency for the immediately preceding financial year, or such higher amount not exceeding fifty crore rupees as may be prescribed.
3. Both tests together: the contribution limb and the turnover limb have to be satisfied together.
4. Alternative route: an LLP which meets such other requirements as may be prescribed and fulfils such terms and conditions as may be prescribed is a small LLP.
5. Ceiling on prescription: the higher contribution figure cannot exceed Rs. 5 crore and the higher turnover figure cannot exceed Rs. 50 crore.
6. Reference year: the turnover is taken from the Statement of Account and Solvency for the immediately preceding financial year.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 32, ': It means a limited liability partnership— (i) the contribution of which, does not exceed twenty-five lakh rupees or such higher amount, not exceeding five crore rupees, as may be prescribed; and (ii) the turnover of which, as per the Statement of Accounts and Solvency for the immediately preceding financial year, does not exceed forty lakh rupees or such higher amount, not exceeding fifty crore rupees, as may be prescribed; or (iii) which meets such other requirements as may be prescribed, and fulfils such terms and conditions as may be prescribed; Criteria Requirement for Small LLP Contribution Does not exceed ₹25 lakh, or such higher amount (not exceeding ₹5 crore) as may be prescribed. Turnover As per the Statement of Account and Solvency for the immediately preceding financial year, does not exceed ₹40 lakh, or such higher amount (not exceeding ₹50 crore) as may be prescribed. Other Requirements Meets such other prescribed requirements and fulfils such terms and conditions as may be prescribed. CORPORATE AND OTHER LAWS 12.8 16. Tribunal', false, null, 'What it does: it defines a small limited liability partnership by size, measured on contribution and turnover, with an alternative route for LLPs that meet prescribed requirements.
Who it binds: LLPs claiming to be small, and the authorities applying the smaller-LLP rules to them.
When it bites: each time the LLP''s size is assessed, with the turnover taken from the Statement of Account and Solvency for the immediately preceding financial year.
What happens: the contribution must not exceed twenty-five lakh rupees, or such higher amount, not exceeding five crore rupees, as may be prescribed; and the turnover, as per the Statement of Account and Solvency for the immediately preceding financial year, must not exceed forty lakh rupees, or such higher amount, not exceeding fifty crore rupees, as may be prescribed. Alternatively, an LLP which meets such other requirements as may be prescribed and fulfils such terms and conditions as may be prescribed is a small LLP.
The exception: there is no carve-out; the only flexibility is the power to prescribe a higher amount within the stated ceiling and the alternative route under the third limb.', 'Example 1 - An LLP has a total contribution of Rs. 25 lakh and a turnover of Rs. 40 lakh as per the Statement of Account and Solvency for the immediately preceding financial year. Both limbs are satisfied, since Rs. 25 lakh does not exceed Rs. 25 lakh and Rs. 40 lakh does not exceed Rs. 40 lakh. The LLP is a small LLP.
Example 2 - An LLP has a contribution of Rs. 30 lakh and a turnover of Rs. 20 lakh. The contribution limb fails, because Rs. 30 lakh exceeds the Rs. 25 lakh ceiling, and the definition requires the contribution test and the turnover test together, so the LLP is not a small LLP on size - unless it qualifies through the alternative route of meeting such other requirements as may be prescribed and fulfilling such terms and conditions as may be prescribed.
Example 3 - An LLP has a contribution of Rs. 26 lakh, which is above the Rs. 25 lakh figure and below the Rs. 5 crore ceiling. The contribution limb can only be satisfied for such an LLP where a higher amount has been prescribed, and the highest amount that can ever be prescribed is Rs. 5 crore; the turnover limb has to be satisfied as well, on the Rs. 40 lakh figure or on a prescribed figure not above Rs. 50 crore.', 'ICAI asks for the three heads of the definition with their figures and ceilings. The trap is reading the contribution test and the turnover test as alternatives when they have to be satisfied together, and quoting the higher amounts as if they were already fixed rather than dependent on prescription.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (458, 87, 'Sec 2(1)(u)', 'Tribunal', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Tribunal means the National Company Law Tribunal.
2. Constituted under: section 408 of the Companies Act, 2013.
3. No separate forum: the LLP Act does not create a Tribunal of its own.
4. Note on applicability: words and expressions used and not defined in this Act but defined in the Companies Act, 2013 have the meanings respectively assigned to them in that Act.
5. Scope of the note: it applies only to expressions left undefined by this Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 34, ': means the National Company Law Tribunal constituted u/s 408 of Companies Act, 2013. Note: Applicability of the Companies Act, 2013: Words and expressions used and not defined in this Act but defined in the Companies Act, 2013 shall have the meanings respectively assigned to them in that Act.', false, null, 'What it does: it points the Tribunal of the Act to the National Company Law Tribunal, and carries the note on expressions the Act leaves undefined.
Who it binds: everyone who has to approach the Tribunal under the LLP Act, and every reader of the Act who meets an expression not defined there.
When it bites: when a matter under the Act goes to the Tribunal, and whenever the Act uses a word or expression that it does not itself define.
What happens: the Tribunal means the National Company Law Tribunal constituted under section 408 of the Companies Act, 2013 - the LLP Act creates no separate forum of its own. Under the note, words and expressions used and not defined in this Act but defined in the Companies Act, 2013 have the meanings respectively assigned to them in that Act.
The exception: none as such; the note is the saving rule, and it reaches only the expressions that this Act leaves undefined.', 'Example 1 - A winding-up application under the LLP Act is presented before the National Company Law Tribunal constituted under section 408 of the Companies Act, 2013, since that is what the Tribunal means in this Act.
Example 2 - The LLP Act uses an expression that it does not define for itself but that is defined in the Companies Act, 2013. The expression is read with the meaning assigned to it in the Companies Act, 2013, because of the note attached to this definition.', 'ICAI expects two answers - the National Company Law Tribunal under section 408 of the Companies Act, 2013, and the note on Companies Act definitions. The trap is naming a Tribunal set up under the LLP Act itself, and quoting the note as if it imported every definition in the Companies Act, not just those the LLP Act leaves undefined.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (459, 87, 'Sec 2(2)', 'Application of the Indian Partnership Act, 1932', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Non-applicability: the provisions of the Indian Partnership Act, 1932 shall not apply to a LLP.
2. Qualification: the rule is subject to the opening words save as otherwise provided.
3. Effect: the LLP Act, 2008 governs LLPs in place of the Indian Partnership Act, 1932.
4. Carve-out: where a matter is provided otherwise, that other provision prevails.
5. No exceptions are listed: the section names no specific excluded partnership rule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 36, 'Non-applicability of the Indian Partnership Act, 1932: Save as otherwise provided, the provisions of the Indian Partnership Act, 1932 shall not apply to a LLP.', false, null, 'What it does: it switches off the Indian Partnership Act, 1932 for limited liability partnerships, subject to a saving.
Who it binds: every LLP, its partners, and anyone who would otherwise reach for the Partnership Act to answer a question about an LLP.
When it bites: whenever Partnership Act rules would otherwise apply - for instance the rules on mutual agency between partners, or the rights a partner has in a firm.
What happens: save as otherwise provided, the provisions of the Indian Partnership Act, 1932 do not apply to an LLP. The LLP Act, 2008 governs the LLP instead, and the Partnership Act cannot be read in alongside it as a default.
The exception: the section is qualified by its own opening words, save as otherwise provided. So where something is provided otherwise, that other provision prevails over the general rule of non-applicability.', 'Example 1 - A question arises whether the Partnership Act rule about a partner''s right to withdraw from a firm applies to an LLP. It does not, because the provisions of the Indian Partnership Act, 1932 do not apply to an LLP, and the LLP Act, 2008 governs the question.
Example 2 - A matter under the LLP Act is one on which the Act itself provides otherwise. In that case the LLP Act''s own provision applies, and the Partnership Act is not brought in, since the opening words save as otherwise provided carry the exception.', 'ICAI treats this as a one-liner with the saving words attached, and sometimes asks which Act governs a LLP. The trap is quoting it as an absolute bar with no qualification and losing the words save as otherwise provided.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (460, 87, 'Sec 8', 'Duties of designated partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Opening condition: the duties apply unless expressly provided otherwise in this Act.
2. Duty: the designated partner is responsible for doing all acts, matters and things required to be done by the LLP for compliance with the provisions of the Act.
3. Filings included: this covers filing any document, return, statement and the like report pursuant to the Act.
4. LLP agreement: the duty also extends to the acts specified in the limited liability partnership agreement.
5. Penalty liability: the designated partner is liable to all penalties imposed on the LLP for any contravention of those provisions.
6. Two separate heads: responsibility for compliance and liability for penalties.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 38, 'Unless expressly provided otherwise in this Act, a designated partner shall be— (a) responsible for the doing of all acts, matters and things as are required to be done by the limited liability partnership in respect of compliance of the provisions of this Act including filing of any document, return, statement and the like report pursuant to the provisions of this Act and as may be specified in the limited liability partnership agreement; and (b) liable to all penalties imposed on the limited liability partnership for any contravention of those provisions. Changes in Designated Partners', false, null, 'What it does: it puts the compliance burden on the designated partner and makes that partner answer for the penalties the LLP suffers.
Who it binds: the designated partners of every LLP, unless the Act expressly provides otherwise.
When it bites: whenever the LLP has to do something under the Act, such as filing a document, return, statement or the like report, and again when a penalty is imposed on the LLP.
What happens: the designated partner is responsible for doing all acts, matters and things required to be done by the LLP for compliance with the provisions of the Act, including the filing of any document, return, statement and the like report under the Act and the acts specified in the LLP agreement. The designated partner is also liable to all penalties imposed on the LLP for contravention of those provisions.
The exception: the section opens with unless expressly provided otherwise in this Act, so a specific provision of the Act that places the duty elsewhere displaces this general rule.', 'Example 1 - The LLP fails to file the return required under the Act and a penalty is imposed on the LLP. The designated partner is liable for that penalty, because the duty of filing and the penalties flowing from a contravention both fall on the designated partner.
Example 2 - The LLP agreement requires the designated partner also to file a monthly statement of accounts with the partners. That additional duty is within the designated partner''s responsibility, because the section covers the acts specified in the LLP agreement as well as those required by the Act.
Example 3 - A contravention of the Act attracts a penalty of Rs. 10,000 on the LLP under section 10. The designated partner is liable to that Rs. 10,000 as well, since the liability extends to all penalties imposed on the LLP for contravention of the provisions.', 'ICAI sets up a missed filing and asks who answers for the penalty. The trap is thinking the LLP alone pays, when the designated partner is liable to all penalties imposed on the LLP, and ignoring the opening words unless expressly provided otherwise in this Act.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (461, 87, 'Sec 9', 'Appointment of designated partner to fill a vacancy', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Right to fill vacancy: an LLP may appoint a designated partner when a vacancy arises for any reason.
2. Time limit: the appointment must be made within 30 days of the vacancy arising.
3. Carried-over requirements: sub-section (4) and sub-section (5) of section 7 apply in respect of the new designated partner.
4. Deemed appointment: if no designated partner is appointed, each partner is deemed to be a designated partner.
5. Single designated partner: if at any time there is only one designated partner, each partner is deemed to be a designated partner.
6. Status of the proviso: the deeming is a fallback, not a substitute for the 30-day appointment.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 40, 'A limited liability partnership may appoint a designated partner within 30 days of a vacancy arising for any reason and provisions of sub-section (4) and sub-section CORPORATE AND OTHER LAWS 12.14 (5) of section 7 shall apply in respect of such new designated partner, provided that if no designated partner is appointed, or if at any time there is only one designated partner, each partner shall be deemed to be a designated partner. Punishment for contravention of sections 7 and 9', false, null, 'What it does: it lets the LLP fill a vacancy among designated partners, and puts a safety net in place when it does not.
Who it binds: the LLP, and the partners who are appointed or deemed to be designated partners.
When it bites: when a vacancy among designated partners arises, for any reason, and while the LLP is short of the statutory number of designated partners.
What happens: an LLP may appoint a designated partner within 30 days of a vacancy arising for any reason, and the provisions of sub-section (4) and sub-section (5) of section 7 apply in respect of the new designated partner. If no designated partner is appointed, or if at any time there is only one designated partner, each partner is deemed to be a designated partner.
The exception: there is no exemption; the proviso is a fallback rather than a way out, and it does not extend the 30-day window for the LLP to make its own appointment.', 'Example 1 - A designated partner of an LLP resigns on 1 April and the LLP appoints a replacement on 25 April. The appointment is within 30 days of the vacancy arising, and the requirements of section 7(4) and section 7(5) apply to the new designated partner.
Example 2 - A vacancy arises on 1 April and the LLP makes no appointment. Since no designated partner is appointed, each partner is deemed to be a designated partner, so the LLP is not left running without the statutory number of designated partners.
Example 3 - A vacancy arises on 1 April and the LLP waits until 2 May before appointing a new designated partner. More than 30 days have run from the vacancy, so the appointment falls outside the window in this section and the LLP is exposed to the penalty for contravention of section 9.', 'ICAI asks for the time limit for filling a vacancy and the consequence of not filling it. The trap is forgetting the 30-day limit and assuming the LLP simply carries on with one designated partner, and missing that the new designated partner inherits the section 7(4) and section 7(5) requirements.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (462, 87, 'Sec 10', 'Penalty for contravention of Section 7', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. First limb, default: contravention of section 7(1), meaning the number of designated partners is less than two or none of the designated partners is a resident in India.
2. First limb, penalty: Rs. 10,000 on the LLP and on every partner.
3. First limb, continuing contravention: a further Rs. 100 per day, subject to a maximum of Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.
4. Second limb, default: contravention of section 7(4), failure to file the consent of appointment of a designated partner within 30 days of his appointment.
5. Second limb, penalty: Rs. 5,000 on the LLP and on every designated partner, with a further Rs. 100 per day up to Rs. 50,000 for the LLP and Rs. 25,000 for every designated partner.
6. Third limb, default: contravention of section 7(5) or of section 9.
7. Third limb, penalty: Rs. 10,000 on the LLP and on every partner, with a further Rs. 100 per day up to Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 42, '1. If the LLP contravenes the provisions of sub-section (1) of section 7 (meaning that the number of designated partners are less than two or none of the designated partner is a resident in India), the LLP and its every partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `1,00,000 for LLP and `50,000 for every partner of such LLP. 2. If the LLP contravenes the provisions of sub-section (4) of section 7 (failure to file the consent of appointment of designated partner within 30 days of his appointment), the LLP and its every designated partner shall be liable to a penalty of `5,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `50,000 for LLP and `25,000 for every designated partner. 3. If the LLP contravenes the provisions of sub-section (5) of section 7 or section 9, the LLP and its every partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 per day subject to maximum `1,00,000 for LLP and `50,000 for its every partner. 3. INCORPORATION OF LLP STEPS TO INCORPORATE LLP Step1 Reservation of name of LLP: Applicant has to file e-Form RUN-LLP, for ascertaining availability and reservation of the name of a LLP. File e- Form FiLLiP for incorporating a new LLP: contains the details of proposed LLP, details of partners/designated partners and their consent. Execution of LLP Agreement is mandatory as per Section 23 of Act. It will be filed within 30 days of incorporation of LLP. Step2 Step3 THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.15 Incorporation Document', false, null, 'What it does: it attaches money penalties to three defaults about designated partners, and keeps a daily penalty running while it lasts.
Who it binds: the LLP itself and, per the limb, every partner or every designated partner.
When it bites: on a contravention of section 7(1), 7(4), 7(5) or section 9, and for every day it continues.
What happens: a breach of section 7(1), fewer than two designated partners or none resident in India, costs the LLP and every partner Rs. 10,000, plus Rs. 100 per day while it continues, capped at Rs. 1,00,000 for the LLP and Rs. 50,000 for each partner. A breach of section 7(4), failure to file the consent of appointment within 30 days, costs the LLP and every designated partner Rs. 5,000, plus Rs. 100 per day capped at Rs. 50,000 for the LLP and Rs. 25,000 for each designated partner. A breach of section 7(5) or section 9 attracts the same Rs. 10,000 and Rs. 100 per day, with the same caps.
The exception: there is no carve-out; each limb has its own figure and ceiling, and the daily penalty runs only while the contravention continues.', 'Example 1 - An LLP has only one designated partner, which contravenes section 7(1). The LLP and every partner are liable to a penalty of Rs. 10,000, and if the contravention continues a further penalty of Rs. 100 per day applies, subject to a maximum of Rs. 1,00,000 for the LLP and Rs. 50,000 for every partner.
Example 2 - An LLP fails to file the consent of appointment of a designated partner within 30 days of his appointment, which contravenes section 7(4). The LLP and every designated partner are liable to Rs. 5,000, with a further Rs. 100 per day in case of continuing contravention, up to a maximum of Rs. 50,000 for the LLP and Rs. 25,000 for every designated partner.
Example 3 - A section 7(1) contravention continues for 500 days. The daily penalty is 500 x Rs. 100 = Rs. 50,000, which is within the Rs. 1,00,000 ceiling for the LLP; it takes a further 500 days, that is 1,000 days in all, to reach the Rs. 1,00,000 maximum for the LLP. For a partner the ceiling of Rs. 50,000 is reached after 500 days, because 500 x Rs. 100 = Rs. 50,000.', 'ICAI asks for the penalty under one specified limb and expects the fixed amount, the daily rate and the maximum. The trap is using the section 7(1) figures against a section 7(4) default, which is lower, and forgetting that the Rs. 100 per day applies only for a continuing contravention.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (463, 87, 'Sec 11', 'Incorporation document', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Subscribers: two or more persons associated for carrying on a lawful business with a view to earn profit shall subscribe their names to an incorporation document.
2. Filing: with the Registrar of the State in which the registered office of the LLP is to be situated, in the prescribed manner and with the prescribed fees.
3. Statement: a statement in the prescribed form shall be filed along with the incorporation document.
4. Statement maker, first class: an advocate, company secretary, chartered accountant or cost accountant engaged in the formation of the LLP.
5. Statement maker, second class: any one who subscribed his name to the incorporation document.
6. Statement content: that all requirements of the Act and the rules made thereunder have been complied with in respect of incorporation and matters precedent and incidental thereto.
7. Mandatory contents: the prescribed form, the name of the LLP, the proposed business, the address of the registered office, the name and address of each person who is to be a partner on incorporation, the name and address of the persons who are to be designated partners on incorporation, and any other information prescribed.
8. False statement: punishable with imprisonment for a term which may extend to 2 years and with a fine of not less than Rs. 10,000 which may extend to Rs. 5 lakhs.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 44, 'The most important document needed for registration is the incorporation document. (1) For a LLP to be incorporated: (a) two or more persons associated for carrying on a lawful business with a view to earn profit shall subscribe their names to an incorporation document; (b) the incorporation document shall be filed in such manner and with such fees, as may be prescribed with the Registrar of the State in which the registered office of the LLP is to be situated (Incorporation documents are now processed electronically by Registrar, Central Registration Centre); and (c) Statement to be filed:  there shall be filed along with the incorporation document, a statement in the prescribed form: o made by either an advocate, or a Company Secretary or a Chartered Accountant or a Cost Accountant, who is engaged in the formation of the LLP and o by any one who subscribed his name to the incorporation document, o that all the requirements of this Act and the rules made thereunder have been complied with, o in respect of incorporation and matters precedent and incidental thereto. (2) The incorporation document shall— (a) be in a form as may be prescribed; (b) state the name of the LLP; (c) state the proposed business of the LLP; (d) state the address of the registered office of the LLP; CORPORATE AND OTHER LAWS 12.16 (e) state the name and address of each of the persons who are to be partners of the LLP on incorporation; (f) state the name and address of the persons who are to be designated partners of the LLP on incorporation; (g) contain such other information concerning the proposed LLP as may be prescribed. (3) If a person makes a statement as discussed above which he— (a) knows to be false; or (b) does not believe to be true, shall be punishable (Penalty for false declaration)  with imprisonment for a term which may extend to 2 years and  with fine which shall not be less than `10,000 but which may extend to `5 Lakhs. Incorporation by Registration', false, null, 'What it does: it prescribes the incorporation document, the statement filed with it, who signs it, and the penalty for a false statement.
Who it binds: the persons forming the LLP, the professionals engaged in the formation, and every subscriber signing the statement.
When it bites: at incorporation, when the document and statement are filed with the Registrar of the State where the registered office is to be.
What happens: two or more persons associated for carrying on a lawful business with a view to earn profit subscribe their names to the incorporation document, filed in the prescribed manner.
The statement: in the prescribed form, made by an advocate, company secretary, chartered accountant or cost accountant engaged in the formation and by any one who subscribed his name, confirming that the Act and the rules have been complied with in respect of incorporation.
The contents: the LLP''s name, proposed business, registered office address, and the names and addresses of the partners and designated partners on incorporation.
The exception: there is none; but a false statement attracts imprisonment for a term which may extend to 2 years and a fine of at least Rs. 10,000 up to Rs. 5 lakhs.', 'Example 1 - Two persons associated for carrying on a lawful business with a view to earn profit subscribe their names to an incorporation document and file it with the Registrar of the State in which the registered office is to be situated, together with the statement in the prescribed form made by a chartered accountant engaged in the formation of the LLP. Since all requirements of the Act and the rules have been complied with, the statement is true.
Example 2 - A person signs the statement knowing that the incorporation document does not state the names and addresses of the designated partners. He makes a statement which he knows to be false, and is punishable with imprisonment for a term which may extend to 2 years and with a fine of not less than Rs. 10,000 which may extend to Rs. 5 lakhs.', 'ICAI asks for the contents of the incorporation document, the two classes of person who must make the statement, and the penalty for a false statement. The trap is listing only the professional who certifies and forgetting the subscriber who must also make the statement, and omitting the imprisonment, since the fine alone is not the whole punishment.', '2026-12-04 16:07:32', '2026-12-04 16:35:08'),
  (464, 87, 'Sec 12', 'Certificate of incorporation', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) When the requirements imposed by clauses (b) and (c) of sub-section (1) of section 11 have been complied with, the Registrar shall retain the incorporation document and, unless the requirement imposed by clause (a) of that sub-section has not been complied with, he shall, within a period of 14 days— (a) register the incorporation document; and (b) give a certificate that the LLP is incorporated by the name specified therein. (2) The Registrar may accept the statement delivered under clause (c) of sub- section (1) of section 11 as sufficient evidence that the requirement imposed by clause (a) of that sub-section has been complied with. (3) The certificate issued under clause (b) of sub-section (1) shall be signed by the Registrar and authenticated by his official seal. (4) The certifica, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 46, '(1) When the requirements imposed by clauses (b) and (c) of sub-section (1) of section 11 have been complied with, the Registrar shall retain the incorporation document and, unless the requirement imposed by clause (a) of that sub-section has not been complied with, he shall, within a period of 14 days— (a) register the incorporation document; and (b) give a certificate that the LLP is incorporated by the name specified therein. (2) The Registrar may accept the statement delivered under clause (c) of sub- section (1) of section 11 as sufficient evidence that the requirement imposed by clause (a) of that sub-section has been complied with. (3) The certificate issued under clause (b) of sub-section (1) shall be signed by the Registrar and authenticated by his official seal. (4) The certificate shall be conclusive evidence that the LLP is incorporated by the name specified therein. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.17 Registered Office of LLP and Change therein', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (465, 87, 'Sec 13', 'Registered office of limited liability partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Every LLP shall have a registered office to which all communications and notices may be addressed and where they shall be received. (2) A document may be served on a LLP or a partner or designated partner thereof by sending it by post under a certificate of posting or by registered post or by any other manner, as may be prescribed, at the registered office and any other address specifically declared by the LLP for the purpose in such form and manner as may be prescribed. (3) A LLP may change the place of its registered office and file the notice of such change with the Registrar in such form and manner and subject to such conditions as may be prescribed and any such change shall take effect only upon such filing. (4) If the LLP contravenes any provisions of this section, the LLP and it, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 48, '(1) Every LLP shall have a registered office to which all communications and notices may be addressed and where they shall be received. (2) A document may be served on a LLP or a partner or designated partner thereof by sending it by post under a certificate of posting or by registered post or by any other manner, as may be prescribed, at the registered office and any other address specifically declared by the LLP for the purpose in such form and manner as may be prescribed. (3) A LLP may change the place of its registered office and file the notice of such change with the Registrar in such form and manner and subject to such conditions as may be prescribed and any such change shall take effect only upon such filing. (4) If the LLP contravenes any provisions of this section, the LLP and its every partner shall be punishable with penalty of ` 500 per day subject to maximum ` 50,000. Effect of registration', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (466, 87, 'Sec 14', 'Rights and liabilities of the LLP on incorporation', 'Limited Liability Partnership Act, 2008', '2026-27', null, On Registration, LLP shall by its name, be capable of - i. Suing and being sued; ii. Acquiring, owning, holding and developing or disposing of property, whether movable or immovable, tangible or intangible; iii. Having a common seal, if it decides to have one; and iv. Doing and suffering other acts and things as bodies corporate may lawfully do and suffer. Name, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 50, 'On Registration, LLP shall by its name, be capable of - i. Suing and being sued; ii. Acquiring, owning, holding and developing or disposing of property, whether movable or immovable, tangible or intangible; iii. Having a common seal, if it decides to have one; and iv. Doing and suffering other acts and things as bodies corporate may lawfully do and suffer. Name', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (467, 87, 'Sec 15', 'Name of limited liability partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Every limited liability partnership shall have either the words “limited liability partnership” or the acronym “LLP” as the last words of its name. (2) No LLP shall be registered by a name which, in the opinion of the Central Government is— (a) undesirable; or CORPORATE AND OTHER LAWS 12.18 (b) identical or too nearly resembles to that of any other LLP or a company or a registered trademark of any other person under the Trade Marks Act, 1999. Reservation of name, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 52, '(1) Every limited liability partnership shall have either the words “limited liability partnership” or the acronym “LLP” as the last words of its name. (2) No LLP shall be registered by a name which, in the opinion of the Central Government is— (a) undesirable; or CORPORATE AND OTHER LAWS 12.18 (b) identical or too nearly resembles to that of any other LLP or a company or a registered trademark of any other person under the Trade Marks Act, 1999. Reservation of name', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (468, 87, 'Sec 16', 'Change of name of limited liability partnership', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) A person may apply in such form and manner and accompanied by such fee as may be prescribed to the Registrar for the reservation of a name set out in the application as— (a) the name of a proposed LLP; or (b) the name to which a LLP proposes to change its name. (2) Upon receipt of an application under sub-section (1) and on payment of the prescribed fee, the Registrar may, if he is satisfied, subject to the rules prescribed by the Central Government in the matter, that the name to be reserved is not one which may be rejected on any ground referred to in sub- section (2) of section 15, reserve the name for a period of 3 months from the date of intimation by the Registrar. Rectification of name of LLP, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 54, '(1) A person may apply in such form and manner and accompanied by such fee as may be prescribed to the Registrar for the reservation of a name set out in the application as— (a) the name of a proposed LLP; or (b) the name to which a LLP proposes to change its name. (2) Upon receipt of an application under sub-section (1) and on payment of the prescribed fee, the Registrar may, if he is satisfied, subject to the rules prescribed by the Central Government in the matter, that the name to be reserved is not one which may be rejected on any ground referred to in sub- section (2) of section 15, reserve the name for a period of 3 months from the date of intimation by the Registrar. Rectification of name of LLP', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (469, 87, 'Sec 17', 'Certificate of correction', 'Limited Liability Partnership Act, 2008', '2026-27', null, 1. Notwithstanding anything contained in sections 15 and 16, if through inadvertence, or otherwise, the LLP, on its first registration or on its registration by new name, is registered by a name which is identical with or too nearly resembles to- (a) that of any other LLP or a company; or (b) a registered trade mark of a proprietor under the Trade Marks Act, 1999 as likely to be mistaken, then on an application of such LLP or proprietor referred to in clauses (a) and (b) respectively or a company, the Central Government may direct such LLP to change its name or new name within a period of 3 months from the date of issue of such direction, Provided that an application of the proprietor of the registered trade marks shall be maintainable within a period of 3 years from the date of incorporat, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 56, '1. Notwithstanding anything contained in sections 15 and 16, if through inadvertence, or otherwise, the LLP, on its first registration or on its registration by new name, is registered by a name which is identical with or too nearly resembles to- (a) that of any other LLP or a company; or (b) a registered trade mark of a proprietor under the Trade Marks Act, 1999 as likely to be mistaken, then on an application of such LLP or proprietor referred to in clauses (a) and (b) respectively or a company, the Central Government may direct such LLP to change its name or new name within a period of 3 months from the date of issue of such direction, Provided that an application of the proprietor of the registered trade marks shall be maintainable within a period of 3 years from the date of incorporation or registration or change of name of the LLP under this Act. 2. Where an LLP changes its name or obtains new name, it shall within a period of 15 days from the date of such change, give notice of the change to Registrar along with the order of the Central Government, who shall carry out THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.19 necessary changes in the certificate of incorporation and within 30 days of such change in the certificate of incorporation, such LLP shall change its name in the LLP agreement. 3. If the LLP is in default in complying with any direction given under sub-section (1), the Central Government shall allot a new name to the LLP and the Registrar shall enter the new name in the register of LLP in place of the old name and issue a fresh certificate of incorporation with new name. Provided that nothing contained in this sub-section shall prevent a LLP from subsequently changing its name. Change of registered name', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (470, 87, 'Sec 19', 'Change of registered name', 'Limited Liability Partnership Act, 2008', '2026-27', null, Any limited liability partnership may change its name registered with the Registrar by filing with him a notice of such change in such form and manner and on payment of such fees as may be prescribed. Penalty for improper use of words "limited liability partnership" or "LLP", null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 58, 'Any limited liability partnership may change its name registered with the Registrar by filing with him a notice of such change in such form and manner and on payment of such fees as may be prescribed. Penalty for improper use of words "limited liability partnership" or "LLP"', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (471, 87, 'Sec 20', 'Penalty for improper use of LLP name', 'Limited Liability Partnership Act, 2008', '2026-27', null, If any person or persons carry on business under any name or title of which the words "Limited Liability Partnership" or "LLP" or any contraction or imitation thereof is or are the last word or words, that person or each of those persons shall, unless duly incorporated as limited liability partnership, be punishable with fine which shall not be less than fifty thousand rupees but which may extend to five lakh rupees. Publication of name and limited liability, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 60, 'If any person or persons carry on business under any name or title of which the words "Limited Liability Partnership" or "LLP" or any contraction or imitation thereof is or are the last word or words, that person or each of those persons shall, unless duly incorporated as limited liability partnership, be punishable with fine which shall not be less than fifty thousand rupees but which may extend to five lakh rupees. Publication of name and limited liability', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (472, 87, 'Sec 21', 'Publication of name and limited liability', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Every limited liability partnership shall ensure that its invoices, official correspondence and publications bear the following, namely: (a) the name, address of its registered office and registration number of the limited liability partnership; and (b) a statement that it is registered with limited liability. (2) If the limited liability partnership contravenes the provisions of this section, the limited liability partnership shall be liable to a penalty of ten thousand rupees. CORPORATE AND OTHER LAWS 12.20 4. PARTNERS AND THEIR RELATIONS Eligibility to be partners, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 62, '(1) Every limited liability partnership shall ensure that its invoices, official correspondence and publications bear the following, namely: (a) the name, address of its registered office and registration number of the limited liability partnership; and (b) a statement that it is registered with limited liability. (2) If the limited liability partnership contravenes the provisions of this section, the limited liability partnership shall be liable to a penalty of ten thousand rupees. CORPORATE AND OTHER LAWS 12.20 4. PARTNERS AND THEIR RELATIONS Eligibility to be partners', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (473, 87, 'Sec 22', 'Eligibility to be partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, On the incorporation of a LLP, the persons who subscribed their names to the incorporation document shall be its partners and any other person may become a partner of the LLP by and in accordance with the LLP agreement. Relationship of partners, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 64, 'On the incorporation of a LLP, the persons who subscribed their names to the incorporation document shall be its partners and any other person may become a partner of the LLP by and in accordance with the LLP agreement. Relationship of partners', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (474, 87, 'Sec 23', 'Agreement between partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Save as otherwise provided by this Act, the mutual rights and duties of the partners of a LLP, and the mutual rights and duties of a LLP and its partners, shall be governed by the LLP agreement between the partners, or between the LLP and its partners. (2) The LLP agreement and any changes, if any, made therein shall be filed with the Registrar in such form, manner and accompanied by such fees as may be prescribed. (3) An agreement in writing made before the incorporation of a LLP between the persons who subscribe their names to the incorporation document may impose obligations on the LLP, provided such agreement is ratified by all the partners after the incorporation of the LLP. (4) In the absence of agreement as to any matter, the mutual rights and duties of the partners and the mutu, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 66, '(1) Save as otherwise provided by this Act, the mutual rights and duties of the partners of a LLP, and the mutual rights and duties of a LLP and its partners, shall be governed by the LLP agreement between the partners, or between the LLP and its partners. (2) The LLP agreement and any changes, if any, made therein shall be filed with the Registrar in such form, manner and accompanied by such fees as may be prescribed. (3) An agreement in writing made before the incorporation of a LLP between the persons who subscribe their names to the incorporation document may impose obligations on the LLP, provided such agreement is ratified by all the partners after the incorporation of the LLP. (4) In the absence of agreement as to any matter, the mutual rights and duties of the partners and the mutual rights and duties of the LLP and the partners shall be determined by the provisions relating to that matter as are set-out in the First Schedule. Cessation of partnership interest', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (475, 87, 'Sec 24', 'Nature of partner''s relationship', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) A person may cease to be a partner of a LLP in accordance with an agreement with the other partners or, in the absence of agreement with the other partners as to cessation of being a partner, by giving a notice in writing of not less than 30 days to the other partners of his intention to resign as partner. (2) A person shall cease to be a partner of a LLP— (a) on his death or dissolution of the LLP; or THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.21 (b) if he is declared to be of unsound mind by a competent court; or (c) if he has applied to be adjudged as an insolvent or declared as an insolvent. (3) Where a person has ceased to be a partner of a LLP (hereinafter referred to as “former partner”), the former partner is to be regarded (in relation to any person dealing with the LLP) a, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 68, '(1) A person may cease to be a partner of a LLP in accordance with an agreement with the other partners or, in the absence of agreement with the other partners as to cessation of being a partner, by giving a notice in writing of not less than 30 days to the other partners of his intention to resign as partner. (2) A person shall cease to be a partner of a LLP— (a) on his death or dissolution of the LLP; or THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.21 (b) if he is declared to be of unsound mind by a competent court; or (c) if he has applied to be adjudged as an insolvent or declared as an insolvent. (3) Where a person has ceased to be a partner of a LLP (hereinafter referred to as “former partner”), the former partner is to be regarded (in relation to any person dealing with the LLP) as still being a partner of the LLP unless— (a) the person has notice that the former partner has ceased to be a partner of the LLP; or (b) notice that the former partner has ceased to be a partner of the LLP has been delivered to the Registrar. (4) The cessation of a partner from the LLP does not by itself discharge the partner from any obligation to the LLP or to the other partners or to any other person which he incurred while being a partner. (5) Where a partner of a LLP ceases to be a partner, unless otherwise provided in the LLP agreement, the former partner or a person entitled to his share in consequence of the death or insolvency of the former partner, shall be entitled to receive from the LLP— (a) an amount equal to the capital contribution of the former partner actually made to the LLP; and (b) his right to share in the accumulated profits of the LLP, after the deduction of accumulated losses of the LLP, determined as at the date the former partner ceased to be a partner. (6) A former partner or a person entitled to his share in consequence of the death or insolvency of the former partner shall not have any right to interfere in the management of the LLP. Registration of changes in partners', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (476, 87, 'Sec 25', 'Rights and duties of partners', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Every partner shall inform the LLP of any change in his name or address within a period of 15 days of such change. CORPORATE AND OTHER LAWS 12.22 (2) A LLP shall— (a) where a person becomes or ceases to be a partner, file a notice with the Registrar within 30 days from the date he becomes or ceases to be a partner; and (b) where there is any change in the name or address of a partner, file a notice with the Registrar within 30 days of such change. (3) A notice filed with the Registrar under sub-section (2)— (a) shall be in such form and accompanied by such fees as may be prescribed; (b) shall be signed by the designated partner of the LLP and authenticated in a manner as may be prescribed; and (c) if it relates to an incoming partner, shall contain a statement by such partner that he c, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 70, '(1) Every partner shall inform the LLP of any change in his name or address within a period of 15 days of such change. CORPORATE AND OTHER LAWS 12.22 (2) A LLP shall— (a) where a person becomes or ceases to be a partner, file a notice with the Registrar within 30 days from the date he becomes or ceases to be a partner; and (b) where there is any change in the name or address of a partner, file a notice with the Registrar within 30 days of such change. (3) A notice filed with the Registrar under sub-section (2)— (a) shall be in such form and accompanied by such fees as may be prescribed; (b) shall be signed by the designated partner of the LLP and authenticated in a manner as may be prescribed; and (c) if it relates to an incoming partner, shall contain a statement by such partner that he consents to becoming a partner, signed by him and authenticated in the manner as may be prescribed. (4) If the LLP contravenes the provisions of sub-section (2), the LLP and every designated partner of the LLP shall be liable to penalty of `10,000. (5) If any partner contravenes the provisions of sub-section (1), such partner shall be liable to penalty of `10,000. (6) Any person who ceases to be a partner of a LLP may himself file with the Registrar the notice referred to in sub-section (3) if he has reasonable cause to believe that the LLP may not file the notice with the Registrar and in case of any such notice filed by a partner, the Registrar shall obtain a confirmation to this effect from the LLP unless the LLP has also filed such notice. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.23 However, where no confirmation is given by the LLP within 15 days, the registrar shall register the notice made by a person ceasing to be a partner under this section. EXTENT AND LIMITATION OF LIABILITY OF LLP AND PARTNER Partner as agent', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (477, 87, 'Sec 27', 'Liability of LLP for partner''s act', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) A LLP, is not bound by anything done by a partner in dealing with a person if— (a) the partner in fact has no authority to act for the LLP in doing a particular act; and (b) the person knows that he has no authority or does not know or believe him to be a partner of the LLP. (2) The LLP is liable if a partner of a LLP is liable to any person as a result of a wrongful act or omission on his part in the course of the business of the LLP or with its authority. (3) An obligation of the LLP whether arising in contract or otherwise, shall be solely the obligation of the LLP. (4) The liabilities of the LLP shall be met out of the property of the LLP. Extent of liability of partner, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 72, '(1) A LLP, is not bound by anything done by a partner in dealing with a person if— (a) the partner in fact has no authority to act for the LLP in doing a particular act; and (b) the person knows that he has no authority or does not know or believe him to be a partner of the LLP. (2) The LLP is liable if a partner of a LLP is liable to any person as a result of a wrongful act or omission on his part in the course of the business of the LLP or with its authority. (3) An obligation of the LLP whether arising in contract or otherwise, shall be solely the obligation of the LLP. (4) The liabilities of the LLP shall be met out of the property of the LLP. Extent of liability of partner', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (478, 87, 'Sec 29', 'Liability of LLP for partner''s fraud or misrepresentation', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Any person, • who by words spoken or written or by conduct, • represents himself, or knowingly permits himself to be represented to be a partner in a LLP • is liable to any person • who has on the faith of any such representation • given credit to the LLP, whether the person representing himself or represented to be a partner does or does not know that the representation has reached the person so giving credit. However, • where any credit is received by the LLP as a result of such representation, • the LLP shall, • without prejudice to the liability of the person so representing himself or represented to be a partner, • be liable to the extent of credit received by it or any financial benefit derived thereon. (2) Where after a partner’s death the business is continued in the same LLP n, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 74, '(1) Any person, • who by words spoken or written or by conduct, • represents himself, or knowingly permits himself to be represented to be a partner in a LLP • is liable to any person • who has on the faith of any such representation • given credit to the LLP, whether the person representing himself or represented to be a partner does or does not know that the representation has reached the person so giving credit. However, • where any credit is received by the LLP as a result of such representation, • the LLP shall, • without prejudice to the liability of the person so representing himself or represented to be a partner, • be liable to the extent of credit received by it or any financial benefit derived thereon. (2) Where after a partner’s death the business is continued in the same LLP name, the continued use of that name or of the deceased partner’s name as a part thereof shall not by itself make his legal representative or his estate liable for any act of the LLP done after his death. Unlimited liability in case of fraud', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (479, 87, 'Sec 31', 'Power to reduce or waive penalty', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) The Court or Tribunal may reduce or waive any penalty leviable against any partner or employee of a LLP, if it is satisfied that— • such partner or employee of an LLP has provided useful information during investigation of such LLP; or • when any information given by any partner or employee (whether or not during investigation) leads to LLP or any partner or employee of such LLP being convicted under this Act or any other Act. (2) No partner or employee of any LLP may be discharged, demoted, suspended, threatened, harassed or in any other manner discriminated against the terms and conditions of his LLP or employment merely because of his providing information or causing information to be provided pursuant to sub-section (1). CORPORATE AND OTHER LAWS 12.26 CONTRIBUTIONS Form of contribu, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 76, '(1) The Court or Tribunal may reduce or waive any penalty leviable against any partner or employee of a LLP, if it is satisfied that— • such partner or employee of an LLP has provided useful information during investigation of such LLP; or • when any information given by any partner or employee (whether or not during investigation) leads to LLP or any partner or employee of such LLP being convicted under this Act or any other Act. (2) No partner or employee of any LLP may be discharged, demoted, suspended, threatened, harassed or in any other manner discriminated against the terms and conditions of his LLP or employment merely because of his providing information or causing information to be provided pursuant to sub-section (1). CORPORATE AND OTHER LAWS 12.26 CONTRIBUTIONS Form of contribution', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (480, 87, 'Sec 32', 'Contribution of a partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) A contribution of a partner may consist of tangible, movable or immovable or intangible property or other benefit to the limited liability partnership, including money, promissory notes, other agreements to contribute cash or property, and contracts for services performed or to be performed. (2) The monetary value of contribution of each partner shall be accounted for and disclosed in the accounts of the limited liability partnership in the manner as may be prescribed. Obligation to contribute, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 78, '(1) A contribution of a partner may consist of tangible, movable or immovable or intangible property or other benefit to the limited liability partnership, including money, promissory notes, other agreements to contribute cash or property, and contracts for services performed or to be performed. (2) The monetary value of contribution of each partner shall be accounted for and disclosed in the accounts of the limited liability partnership in the manner as may be prescribed. Obligation to contribute', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (481, 87, 'Sec 33', 'Obligation of a partner to contribute money or property', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) The obligation of a partner to contribute money or other property or other benefit or to perform services for a limited liability partnership shall be as per the limited liability partnership agreement. (2) A creditor of a limited liability partnership, which extends credit or otherwise acts in reliance on an obligation described in that agreement, without notice of any compromise between partners, may enforce the original obligation against such partner. 5. FINANCIAL DISCLOSURES 1. Maintain proper books of account in prescribed manner. 2. File Statement of Account and Solvency within 6 months from end of each F.Y. 3. Statement of Account and Solvency shall be filed with the Registrar every year in prescribed form and manner and with prescribed fees. 4. Audit of Accounts. Central Gover, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 80, '(1) The obligation of a partner to contribute money or other property or other benefit or to perform services for a limited liability partnership shall be as per the limited liability partnership agreement. (2) A creditor of a limited liability partnership, which extends credit or otherwise acts in reliance on an obligation described in that agreement, without notice of any compromise between partners, may enforce the original obligation against such partner. 5. FINANCIAL DISCLOSURES 1. Maintain proper books of account in prescribed manner. 2. File Statement of Account and Solvency within 6 months from end of each F.Y. 3. Statement of Account and Solvency shall be filed with the Registrar every year in prescribed form and manner and with prescribed fees. 4. Audit of Accounts. Central Government may exempt. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.27 Maintenance of books of account, other records and audit, etc.', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (482, 87, 'Sec 55', 'Conversion of firm into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, : A firm may convert into an LLP in accordance with the provisions of this Chapter and the Second Schedule. Conversion from private company into LLP, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 82, ': A firm may convert into an LLP in accordance with the provisions of this Chapter and the Second Schedule. Conversion from private company into LLP', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (483, 87, 'Sec 56', 'Conversion of private company into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, : A private company may convert into an LLP in accordance with the provisions of this Chapter and the Third Schedule. Conversion from unlisted public company into LLP, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 84, ': A private company may convert into an LLP in accordance with the provisions of this Chapter and the Third Schedule. Conversion from unlisted public company into LLP', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (484, 87, 'Sec 57', 'Conversion of unlisted public company into LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, : An unlisted public company may convert into an LLP in accordance with the provisions of this Chapter and the Fourth Schedule. Registration and effect of conversion, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 86, ': An unlisted public company may convert into an LLP in accordance with the provisions of this Chapter and the Fourth Schedule. Registration and effect of conversion', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (485, 87, 'Sec 58', 'Certificate of conversion', 'Limited Liability Partnership Act, 2008', '2026-27', null, (i) The Registrar, on satisfying that a firm, private company or an unlisted public company, as the case may be, has complied with the respective Schedules, provisions of this Act and the rules made thereunder, register the documents submitted under such schedules and issue a certificate of registration in such form as the Registrar may determine stating that the LLP is, on and from the date specified in the certificate, registered under this Act. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.33 (ii) The LLP shall, within 15 days of the date of registration, inform the concerned Registrar of Firms or Registrar of Companies, as the case may be, with which it was registered under the provisions of the Indian Partnership Act, 1932 or the Companies Act, 1956 (Now Companies Act, 2013) as the c, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 88, '(i) The Registrar, on satisfying that a firm, private company or an unlisted public company, as the case may be, has complied with the respective Schedules, provisions of this Act and the rules made thereunder, register the documents submitted under such schedules and issue a certificate of registration in such form as the Registrar may determine stating that the LLP is, on and from the date specified in the certificate, registered under this Act. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.33 (ii) The LLP shall, within 15 days of the date of registration, inform the concerned Registrar of Firms or Registrar of Companies, as the case may be, with which it was registered under the provisions of the Indian Partnership Act, 1932 or the Companies Act, 1956 (Now Companies Act, 2013) as the case may be, about the conversion and of the particulars of the LLP in such form and manner as may be prescribed. (iii) Upon such conversion, the partners of the firm, the shareholders of private company or unlisted public company, as the case may be, the LLP to which such firm or such company has converted, and the partners of the LLP shall be bound by the respective Schedules, as the case may be, applicable to them. (iv) Upon such conversion, on and from the date of certificate of registration, the effects of the conversion shall be such as specified in the respective schedules, as the case may be. Effect of Registration: Notwithstanding anything contained in any other law for the time being in force, on and from the date of registration specified in the certificate of registration issued under the respective Schedule, as the case may be,— (a) there shall be a LLP by the name specified in the certificate of registration registered under this Act; (b) all tangible (movable or immovable) and intangible property vested in the firm or the company, as the case may be, all assets, interests, rights, privileges, liabilities, obligations relating to the firm or the company, as the case may be, and the whole of the undertaking of the firm or the company, as the case may be, shall be transferred to and shall vest in the limited liability partnership without further assurance, act or deed; and (c) the firm or the company, as the case may be, shall be deemed to be dissolved and removed from the records of the Registrar of Firms or Registrar of Companies, as the case may be. FOREIGN LLP Foreign limited liability partnerships', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (486, 87, 'Sec 59', 'Rules for establishment of place of business', 'Limited Liability Partnership Act, 2008', '2026-27', null, The Central Government may make rules for provisions in relation to establishment of place of business by foreign LLP within India and carrying on their business therein by applying or incorporating, with such modifications, as appear appropriate, the provisions of the Companies Act, 2013 or such regulatory mechanism with such composition as may be prescribed. CORPORATE AND OTHER LAWS 12.34 8. COMPROMISE, ARRANGEMENT OR RECONSTRUCTION OF LIMITED LIABILITY PARTNERSHIPS Compromise or arrangement of limited liability partnerships, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 90, 'The Central Government may make rules for provisions in relation to establishment of place of business by foreign LLP within India and carrying on their business therein by applying or incorporating, with such modifications, as appear appropriate, the provisions of the Companies Act, 2013 or such regulatory mechanism with such composition as may be prescribed. CORPORATE AND OTHER LAWS 12.34 8. COMPROMISE, ARRANGEMENT OR RECONSTRUCTION OF LIMITED LIABILITY PARTNERSHIPS Compromise or arrangement of limited liability partnerships', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (487, 87, 'Sec 60', 'Power of Tribunal to sanction compromise or arrangement', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Where a compromise or arrangement is proposed— (a) between a limited liability partnership and its creditors; or (b) between a limited liability partnership and its partners, the Tribunal may, on the application of the limited liability partnership or of any creditor or partner of the limited liability partnership, or, in the case of a limited liability partnership which is being wound up, of the liquidator, order a meeting of the creditors or of the partners, as the case may be, to be called, held and conducted in such manner as may be prescribed or as the Tribunal directs. (2) If a majority representing three-fourths in value of the creditors, or partners, as the case may be, at the meeting, agree to any compromise or arrangement, the compromise or arrangement shall, if sanctioned by, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 92, '(1) Where a compromise or arrangement is proposed— (a) between a limited liability partnership and its creditors; or (b) between a limited liability partnership and its partners, the Tribunal may, on the application of the limited liability partnership or of any creditor or partner of the limited liability partnership, or, in the case of a limited liability partnership which is being wound up, of the liquidator, order a meeting of the creditors or of the partners, as the case may be, to be called, held and conducted in such manner as may be prescribed or as the Tribunal directs. (2) If a majority representing three-fourths in value of the creditors, or partners, as the case may be, at the meeting, agree to any compromise or arrangement, the compromise or arrangement shall, if sanctioned by the Tribunal, by order be binding on all the creditors or all the partners, as the case may be, and also on the limited liability partnership, or in the case of a limited liability partnership which is being wound up, on the liquidator and contributories of the limited liability partnership: Provided that no order sanctioning any compromise or arrangement shall be made by the Tribunal unless the Tribunal is satisfied that the limited liability partnership or any other person by whom an application has been made under sub-section (1) has disclosed to the Tribunal, by affidavit or otherwise, all material facts relating to the limited liability partnership, including the latest financial position of the limited liability partnership and the pendency of any investigation proceedings in relation to the limited liability partnership. (3) An order made by the Tribunal under sub-section (2) shall be filed by the limited liability partnership with the Registrar within thirty days after making such an order and shall have effect only after it is so filed. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.35 (4) If default is made in complying with the provisions of sub-section (3), the LLP and its every designated partner shall be liable to a penalty of `10,000 and in case of continuing default, with further penalty of `100 for each day after the first during which such default continues, subject to maximum `1,00,000 for LLP and `50,000 for every designated partner. (5) The Tribunal may, at any time after an application has been made to it under this section, stay the commencement or continuation of any suit or proceeding against the limited liability partnership on such terms as the Tribunal thinks fit, until the application is finally disposed of. Power of Tribunal to enforce compromise or arrangement (Section 61) (1) Where the Tribunal makes an order under section 60 sanctioning a compromise or an arrangement in respect of a limited liability partnership, it— (a) shall have power to supervise the carrying out of the compromise or an arrangement; and (b) may, at the time of making such order or at any time thereafter, give such directions in regard to any matter or make such modifications in the compromise or arrangement as it may consider necessary for the proper working of the compromise or arrangement. (2) If the Tribunal aforesaid is satisfied that a compromise or an arrangement sanctioned under section 60 cannot be worked satisfactorily with or without modifications, it may, either on its own motion or on the application of any person interested in the affairs of the limited liability partnership, make an order for winding up the limited liability partnership, and such an order shall be deemed to be an order made under section 64 of this Act. Provisions for facilitating reconstruction or amalgamation of limited liability partnerships', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (488, 87, 'Sec 62', 'Procedure for winding up by the Tribunal', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) Where an application is made to the Tribunal under section 60 for sanctioning of a compromise or arrangement proposed between a limited liability partnership and any such persons as are mentioned in that section, and it is shown to the Tribunal that— (a) compromise or arrangement has been proposed for the purposes of, or CORPORATE AND OTHER LAWS 12.36 in connection with, a scheme for the reconstruction of any limited liability partnership or limited liability partnerships, or the amalgamation of any two or more limited liability partnerships; and (b) under the scheme the whole or any part of the undertaking, property or liabilities of any limited liability partnership concerned in the scheme (in this section referred to as a "transferor limited liability partnership") is to be transfer, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 94, '(1) Where an application is made to the Tribunal under section 60 for sanctioning of a compromise or arrangement proposed between a limited liability partnership and any such persons as are mentioned in that section, and it is shown to the Tribunal that— (a) compromise or arrangement has been proposed for the purposes of, or CORPORATE AND OTHER LAWS 12.36 in connection with, a scheme for the reconstruction of any limited liability partnership or limited liability partnerships, or the amalgamation of any two or more limited liability partnerships; and (b) under the scheme the whole or any part of the undertaking, property or liabilities of any limited liability partnership concerned in the scheme (in this section referred to as a "transferor limited liability partnership") is to be transferred to another limited liability partnership (in this section referred to as the "transferee limited liability partnership"), the Tribunal may, either by the order sanctioning the compromise or arrangement or by a subsequent order, make provisions for all or any of the following matters, namely:— (i) the transfer to the transferee limited liability partnership of the whole or any part of the undertaking, property or liabilities of any transferor limited liability partnership; (ii) the continuation by or against the transferee limited liability partnership of any legal proceedings pending by or against any transferor limited liability partnership; (iii) the dissolution, without winding up, of any transferor limited liability partnership; (iv) the provision to be made for any person who, within such time and in such manner as the Tribunal directs, dissent from the compromise or arrangement; and (v) such incidental, consequential and supplemental matters as are necessary to secure that the reconstruction or amalgamation shall be fully and effectively carried out: Provided that no compromise or arrangement proposed for the purposes of, or in connection with, a scheme for the amalgamation of a limited liability partnership, which is being wound up, with any other limited liability partnership or limited liability partnerships, shall be sanctioned by the Tribunal unless the Tribunal has received a report from the Registrar that the affairs of the limited liability partnership have not been conducted in a manner prejudicial to the interests of its partners or to public interest: THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.37 Provided further that no order for the dissolution of any transferor limited liability partnership under clause (iii) shall be made by the Tribunal unless the Official Liquidator has, on scrutiny of the books and papers of the limited liability partnership, made a report to the Tribunal that the affairs of the limited liability partnership have not been conducted in a manner prejudicial to the interests of its partners or to public interest. (2) Where an order under this section provides for the transfer of any property or liabilities, then, by virtue of the order, that property shall be transferred to and vest in, and those liabilities shall be transferred to and become the liabilities of, the transferee limited liability partnership; and in the case of any property, if the order so directs, freed from any charge which is, by virtue of the compromise or arrangement, to cease to have effect. (3) Within thirty days after the making of an order under this section, every limited liability partnership in relation to which the order is made shall cause a certified copy thereof to be filed with the Registrar for registration. (4) If default is made in complying with the provisions of sub-section (3), the LLP and its every designated partner shall be liable to a penalty of `10,000 and in case of continuing contravention, with further penalty of `100 for each day after the first during which such default continues, subject to maximum `1,00,000 for LLP and `50,000 for every designated partner. Explanation: (i) In this section "property" includes property, rights and powers of every description; and "liabilities" includes duties of every description. (ii) a LLP shall not be amalgamated with a company. 9. WINDING UP AND DISSOLUTION Winding up and dissolution', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (489, 87, 'Sec 63', 'Voluntary winding up of LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, : The winding up of a LLP may be either voluntary or by the Tribunal and LLP, so wound up may be dissolved. Circumstances in which LLP may be wound up by Tribunal, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 96, ': The winding up of a LLP may be either voluntary or by the Tribunal and LLP, so wound up may be dissolved. Circumstances in which LLP may be wound up by Tribunal', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (490, 87, 'Sec 64', 'Winding up by the Tribunal', 'Limited Liability Partnership Act, 2008', '2026-27', null, : A LLP may be wound up by the Tribunal: (a) if the LLP decides that LLP be wound up by the Tribunal; (b) if, for a period of more than six months, the number of partners of the LLP is reduced below two; CORPORATE AND OTHER LAWS 12.38 (c) if the LLP has acted against the interests of the sovereignty and integrity of India, the security of the State or public order2; (d) if the LLP has made a default in filing with the Registrar the Statement of Account and Solvency or annual return for any five consecutive financial years; or (e) if the Tribunal is of the opinion that it is just and equitable that the LLP be wound up. Rules for winding up and dissolution, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 98, ': A LLP may be wound up by the Tribunal: (a) if the LLP decides that LLP be wound up by the Tribunal; (b) if, for a period of more than six months, the number of partners of the LLP is reduced below two; CORPORATE AND OTHER LAWS 12.38 (c) if the LLP has acted against the interests of the sovereignty and integrity of India, the security of the State or public order2; (d) if the LLP has made a default in filing with the Registrar the Statement of Account and Solvency or annual return for any five consecutive financial years; or (e) if the Tribunal is of the opinion that it is just and equitable that the LLP be wound up. Rules for winding up and dissolution', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (491, 87, 'Sec 65', 'Rules for winding up and dissolution', 'Limited Liability Partnership Act, 2008', '2026-27', null, : The Central Government may make rules for the provisions in relation to winding up and dissolution of LLP. 10. MISCELLANEOUS Business Transactions of Partner with LLP, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 100, ': The Central Government may make rules for the provisions in relation to winding up and dissolution of LLP. 10. MISCELLANEOUS Business Transactions of Partner with LLP', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (492, 87, 'Sec 66', 'Rules of mutual agency', 'Limited Liability Partnership Act, 2008', '2026-27', null, : A partner may lend money to and transact other business with the LLP and has the same rights and obligations with respect to the loan or other transactions as a person who is not a partner. Application of the Provisions of the Companies Act, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 102, ': A partner may lend money to and transact other business with the LLP and has the same rights and obligations with respect to the loan or other transactions as a person who is not a partner. Application of the Provisions of the Companies Act', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (493, 87, 'Sec 67', 'Power of Central Government to dissolve LLP', 'Limited Liability Partnership Act, 2008', '2026-27', null, (1) The Central Government may, by notification in the Official Gazette, direct that any of the provisions of the Companies Act, 2013 specified in the notification— • shall apply to any LLP; or • shall apply to any LLP with such exception, modification and adaptation, as may be specified, in the notification. (2) A copy of every notification proposed to be issued under sub-section (1) • shall be laid in draft before each House of Parliament, while it is in session, • for a total period of 30 days which may be comprised in one session or in two or more successive sessions, and • if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in disapproving the issue of the notification or both Houses agree in making any modific, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 104, '(1) The Central Government may, by notification in the Official Gazette, direct that any of the provisions of the Companies Act, 2013 specified in the notification— • shall apply to any LLP; or • shall apply to any LLP with such exception, modification and adaptation, as may be specified, in the notification. (2) A copy of every notification proposed to be issued under sub-section (1) • shall be laid in draft before each House of Parliament, while it is in session, • for a total period of 30 days which may be comprised in one session or in two or more successive sessions, and • if, before the expiry of the session immediately following the session or the successive sessions aforesaid, both Houses agree in disapproving the issue of the notification or both Houses agree in making any modification in the notification, 2 Omitted by the Insolvency and Bankruptcy Code, 2016 (w.e.f. 15.11.2016) THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.39 • the notification shall not be issued or, as the case may be, shall be issued only in such modified form as may be agreed upon by both the Houses. Payment of Additional Fee', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (494, 87, 'Sec 69', 'Offences and penalties', 'Limited Liability Partnership Act, 2008', '2026-27', null, Any document or return required to be registered or filed under this Act with Registrar, if, is not registered or filed in time provided therein, may be registered or filed after that time, on payment of such additional fee as may be prescribed in addition to any fee as is payable for filing of such document or return: Provided that such document or return shall be filed after the due date of filing, without prejudice to any other action or liability under this Act: Provided further that a different fee or additional fee may be prescribed for different classes of limited liability partnerships or for different documents or returns required to be filed under this Act or rules made thereunder. Enhanced Punishment, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 106, 'Any document or return required to be registered or filed under this Act with Registrar, if, is not registered or filed in time provided therein, may be registered or filed after that time, on payment of such additional fee as may be prescribed in addition to any fee as is payable for filing of such document or return: Provided that such document or return shall be filed after the due date of filing, without prejudice to any other action or liability under this Act: Provided further that a different fee or additional fee may be prescribed for different classes of limited liability partnerships or for different documents or returns required to be filed under this Act or rules made thereunder. Enhanced Punishment', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (495, 87, 'Sec 70', 'Cumulative penalty', 'Limited Liability Partnership Act, 2008', '2026-27', null, In case a limited liability partnership or any partner or designated partner of such limited liability partnership commits any offence, the limited liability partnership or any partner or designated partner shall, for the second or subsequent offence, be punishable with imprisonment as provided, but in case of offences for which fine is prescribed either along with or exclusive of imprisonment, with fine which shall be twice the amount of fine for such offence. 11. DIFFERENCES WITH OTHER FORMS OF ORGANISATION Distinction between LLP and Partnership Firm: The points of distinction between a limited liability partnership and partnership firm are tabulated as follows: Basis LLP Partnership firm 1. Regulating Act The Limited Liability Partnership Act, 2008. The Indian Partnership Act, 1932. 2., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 108, 'In case a limited liability partnership or any partner or designated partner of such limited liability partnership commits any offence, the limited liability partnership or any partner or designated partner shall, for the second or subsequent offence, be punishable with imprisonment as provided, but in case of offences for which fine is prescribed either along with or exclusive of imprisonment, with fine which shall be twice the amount of fine for such offence. 11. DIFFERENCES WITH OTHER FORMS OF ORGANISATION Distinction between LLP and Partnership Firm: The points of distinction between a limited liability partnership and partnership firm are tabulated as follows: Basis LLP Partnership firm 1. Regulating Act The Limited Liability Partnership Act, 2008. The Indian Partnership Act, 1932. 2. Body corporate It is a body corporate. It is not a body corporate, 3. Separate legal entity It is a legal entity separate from its members. It is a group of persons with no separate legal entity. CORPORATE AND OTHER LAWS 12.40 4. Creation It is created by a legal process called registration under the LLP Act, 2008. It is created by an agreement between the partners. 5. Registration Registration is mandatory. LLP can sue and be sued in its own name. Registration is voluntary. Only the registered partnership firm can sue the third parties. 6. Perpetual succession The death, insanity, retirement or insolvency of the partner(s) does not affect its existence of LLP. Members may join or leave but its existence continues forever. The death, insanity, retirement or insolvency of the partner(s) may affect its existence. It has no perpetual succession. 7. Name Name of the LLP to contain the word limited liability partners (LLP) as suffix. No guidelines. The partners can have any name as per their choice. 8. Liability Liability of each partner limited to the extent to agreed contribution except in case of willful fraud. Liability of each partner is unlimited. It can be extended up to the personal assets of the partners. 9. Mutual agency Each partner can bind the LLP by his own acts but not the other partners. Each partner can bind the firm as well as other partners by his own acts. 10. Designated partners At least two designated partners and at least one of them shall be resident in India. There is no provision for such partners under the Indian Partnership Act, 1932. 11. Common seal It may have its common seal as its official signatures. There is no such concept in partnership. 12. Legal compliances Only designated partners are responsible for all the compliances and penalties under this Act. All partners are responsible for all the compliances and penalties under the Act. THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.41 13. Annual filing of documents LLP is required to file: (i) Statement of accounts and solvency (to be filed annually) (ii) Annual return with the registration of LLP every year. Partnership firm is not required to file any annual document with the registrar of firms. 14. Foreign partnership Foreign nationals can become a partner in a LLP. Foreign nationals cannot become a partner in a partnership firm. 15. Minor as partner Minor cannot be admitted to the benefits of LLP. Minor can be admitted to the benefits of the partnership with the prior consent of the existing partners. DISTINCTION BETWEEN LLP AND LIMITED LIABILITY COMPANY Basis LLP Limited Liability Company 1. Regulating Act The LLP Act, 2008. The Companies Act, 2013. 2. Members/ Partners The persons who contribute to LLP are known as partners of the LLP. The persons who invest the money in the shares are known as members of the company. 3. Internal governance structure The internal governance structure of a LLP is governed by contract agreement between the partners. The internal governance structure of a company is regulated by statute (i.e., Companies Act, 2013). 4. Name Name of the LLP to contain the word “Limited Liability partnership” or “LLP” as suffix. Name of the public company to contain the word “limited” and Pvt. Co. to contain the word “Private limited” as suffix. CORPORATE AND OTHER LAWS 12.42 5. No. of members/ partners Minimum – 2 members Maximum – No such limit on the members in the Act. The members of the LLP can be individuals/or body corporate through the nominees. Private company: Minimum – 2 members Maximum 200 members Public company: Minimum – 7 members Maximum – No such limit on the members. Members can be organizations, trusts, another business form or individuals. 6. Liability of members/ partners Liability of a partners is limited to the extent of agreed contribution in case of intention is fraud. Liability of a member is limited to the amount unpaid on the shares held by them. 7. Management The business of the company is managed by the partners including the designated partners authorized in the agreement. The affairs of the company are managed by board of directors elected by the shareholders. 8. Minimum number of directors/ designated partners Minimum 2 designated partners Pvt. Co. – 2 directors Public co. – 3 directors THE LIMITED LIABILITY PARTNERSHIP ACT, 2008 12.43 SUMMARY ♦ Applicability: From 31st March, 2009 (Extends whole of India) ♦ Non- Applicability: The Indian Partnership Act, 1932 to LLPs. ♦ Who can be a partner in LLP: Any individual or body corporate may be a partner in a LLP. But not, person of unsound mind, undischarged insolvent; or who has applied to be adjudicated as an insolvent. ♦ Minimum partners: 1. Two partners. 2. If LLP carries on business for more than 6 months with only one partner, he shall be liable personally for the obligations of the LLP incurred during that period. ♦ Designated Partners: 1. At least two designated partners who are individuals and at least one of them shall be a resident in India. 2. Resident in India: a person who has stayed in India for a period of not less than 120 days during the financial year. ♦ Registration of conversion to LLP 1. Registrar, on satisfying, will register the documents and issue a certificate of registration. 2. Information of conversion to Registrar of Firms or Companies by LLP, within 15 days from registration. 3. Upon such conversion, provisions of LLP will be applicable. ♦ Effect of Registration of conversion 1. There shall be a LLP by name specified in certificate of registration. 2. All tangible (movable or immovable) and intangible property of firm or the company, shall vest in LLP 3. Firm or company shall be deemed to be dissolved. CORPORATE AND OTHER LAWS 12.44 ♦ Name of LLP: 1. Use of words “limited liability partnership” or “LLP” as the last words of its name. 2. No LLP registration by a name which, in the opinion of the CG is— a) undesirable; or b) identical or too nearly resembles to any other partnership firm or LLP or company or a registered trade mark. ♦ Change of name of LLP: If name of registered LLP is identical or too nearly resembles to any other partnership firm or LLP or company or a registered t [...provision continues in the bare Act...]', false, null, null, null, null, '2026-12-04 16:07:32', '2026-12-04 16:07:32'),
  (496, 4, 'Sec 4', 'Charge of Income-tax.', 'Income-tax Act, 2025', '2026-27', null, '1. Section 4 is the charging provision: income-tax is charged only in accordance with and subject to the provisions of the Act.
2. The rate or rates are those enacted by a Central Act for the tax year in question.
3. The charge is on the total income of the tax year of every person, as per the provisions of the Act.
4. Income-tax includes any additional income-tax levied under the Act, by whatever name called.
5. Where the Act provides that income-tax is to be charged in respect of income of a period other than the tax year, it is charged accordingly.
6. For the income chargeable under the section, income-tax is deducted or collected at source or paid in advance as the Act provides.
7. Section 4 itself fixes no rate, grants no exemption and creates no exception; it points to the rate enacted by a Central Act and to the rest of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 5, '4.	(1) Where any Central Act enacts that income-tax shall be charged for any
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
Example 2 - Under the Act, income of a period other than the tax year is chargeable to income-tax in certain cases. That income is taxed for that period and not for the tax year in which it is received. Further, any additional income-tax levied under the Act forms part of income-tax, so it is not a separate levy sitting outside the charge.', 'ICAI opens with the charging section. The trap is that Section 4 states no rate at all, so do not quote a slab under it; remember also that additional income-tax forms part of income-tax and that the charge follows the total income of the tax year.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (497, 53, 'Sec 10', 'Code.', 'Income-tax Act, 2025', '2026-27', null, '1. Applies only where a husband and wife are governed by the community of property system (COMMUNIAO DOS BENS under the Portuguese Civil Code of 1860) in force in the State of Goa and the Union Territories of Dadra and Nagar Haveli and Daman and Diu.
2. Their income under any head of income shall not be assessed together as that of such community of property, whether treated as an association of persons or a body of individuals.
3. The income mentioned in clause (a) under each head of income other than Salaries is divided equally between the husband and the wife.
4. The income so divided is included separately in the total income of the husband and the wife respectively, and the remaining provisions of the Act apply accordingly.
5. Where either spouse has income under the head Salaries, that income is included in the total income of the spouse who has actually earned it.
6. The code carries no other carve-out, and it does not apply to couples outside the specified system and territories.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '10.	If a husband and wife are governed by the community of property system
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
Example 2 - In the same year the wife actually earns a salary of Rs. 3,60,000. This salary is not divided; it is included in the total income of the wife alone because she earned it. The business income continues to be divided equally.', 'Expect a question on Goan spouses, or a request to compare the position under Section 10 with ordinary husband-and-wife assessment. The trap is clause (d): salary income is not divided equally, it stays with the spouse who actually earned it, while every other head is split equally.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (498, 53, 'Sec 11', 'Incomes not included in total income.', 'Income-tax Act, 2025', '2026-27', null, '1. In computing the total income of any person for a tax year, any income enumerated in Schedules II, III, IV, V and VI shall not be included, subject to fulfilment of the conditions specified therein.
2. Where the conditions referred to in those Schedules are not satisfied in any tax year, the income is charged to tax under the Act on the total income for that tax year.
3. The persons enumerated in Schedule VII shall, subject to fulfilment of the conditions specified therein, not be chargeable to tax under the Act on the total income for a tax year.
4. Where the Schedule VII conditions are not satisfied in any tax year, the income of such person is charged to tax under the Act for that tax year.
5. The Central Government may make rules or issue notifications for the purposes of this section as specified in Schedules II, III, IV, V, VI and VII.
6. The section grants no exclusion of its own; every benefit runs through a Schedule and the conditions specified in that Schedule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, '11.	(1) In computing the total income of any person for a tax year under this Act,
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
Example 3 - A person enumerated in Schedule VII satisfies the conditions in that Schedule. He is not chargeable to tax under the Act on his total income for that tax year; if the conditions are not satisfied in any tax year, his income is charged to tax under the Act for that tax year.', 'A standard question asks you to state the incomes not included in total income and the consequence of a failed condition. The trap is sub-section (2): a condition failure does not merely reduce the exclusion, that income is charged to tax on the total income for the year. Note also that Schedule VII deals with persons, not streams of income.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (499, 53, 'Sec 12', 'Incomes not included in total income of political parties and electoral trusts.', 'Income-tax Act, 2025', '2026-27', null, '1. Applies to the total income of a political party or an electoral trust for a tax year.
2. Any income enumerated in Schedule VIII shall not be included, subject to fulfilment of the conditions specified in that Schedule.
3. Where the conditions referred to in Schedule VIII are not satisfied in any tax year, such income is charged to tax under the Act on the total income for that tax year.
4. The Central Government may make rules or issue notifications for the purposes of this section as specified in Schedule VIII.
5. The section confers no independent exclusion; the Schedule and the conditions specified in it are the only source of the benefit.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '12.	(1) In computing the total income of any political party or an electoral trust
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
Example 2 - The same political party fails to satisfy the conditions in Schedule VIII for the next tax year. The income of Rs. 5,00,000 is charged to tax under the Act on the total income for that tax year.', 'Questions on political parties and electoral trusts ask which incomes are excluded and what happens when a condition fails. The trap is sub-section (2): failure of the Schedule VIII conditions does not leave the income outside the charge, it is charged to tax on the total income for that tax year.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (500, 53, 'Sec 13', 'Heads of income.', 'Income-tax Act, 2025', '2026-27', null, '1. Subject to anything otherwise provided in the Act, all incomes are classified for the purposes of charge of income-tax and computation of total income.
2. The five heads are Salaries, income from house property, profits and gains of business or profession, capital gains, and income from other sources.
3. The classification governs both the charge of income-tax and the computation of total income.
4. The opening words save as otherwise provided in this Act mean that a specific provision elsewhere in the Act overrides the default classification.
5. Classification under a head does not by itself bring an income into total income; incomes not included in total income are dealt with separately under the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 14, '13.	Save as otherwise provided in this Act, all incomes shall, for the purposes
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
Example 2 - Where a specific provision of the Act directs that a particular income is to be dealt with in a stated manner, that provision prevails, because Section 13 applies only save as otherwise provided in the Act. So the five heads are a default and not an absolute rule.', 'Section 13 is usually the framework question: list the five heads and note the saving clause. The trap is forgetting the words save as otherwise provided in this Act. The classification governs both the charge and the computation of total income, and putting an income under a head does not itself bring it into total income.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (501, 53, 'Sec 14', 'income.', 'Income-tax Act, 2025', '2026-27', null, '1. Irrespective of anything to the contrary contained in the Act, no deduction is allowed for expenditure incurred by the assessee in relation to income which does not form part of the total income.
2. The rule applies for the purposes of computing total income under the Chapter.
3. Where the Assessing Officer, having regard to the accounts of the assessee, is not satisfied with the claim of expenditure incurred, or with the claim that no expenditure has been incurred, he determines the amount of expenditure in accordance with any method as may be prescribed.
4. The section applies where expenditure is incurred during a tax year in relation to income which does not form part of the total income, but such income has not accrued or arisen, or has not been received, during that tax year.
5. There is no exception to the rule; the opening words in sub-sections (1) and (3) place it beyond any contrary provision of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 16, '14.(1) Irrespective of anything to the contrary contained in this Act, for the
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
Example 3 - The assessee incurred expenditure of Rs. 1,20,000 during the tax year in relation to such income, but that income did not accrue or arise, and was not received, during the year. Section 14 still applies, so the deduction is not allowed.', 'Expect a question where expenditure is claimed against income excluded from total income, and the Assessing Officer''s power when he is not satisfied with the claim. The trap is sub-section (3): the rule bites even when the income has not accrued, arisen or been received in that year, and you must state the power under sub-section (2).', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (502, 54, 'Sec 15', 'Salaries.', 'Income-tax Act, 2025', '2026-27', null, '1. Chargeable under the head Salaries: any salary due from an employer to an assessee in the tax year, whether paid or not.
2. Also chargeable: any salary paid or allowed in the tax year by or on behalf of an employer, though it was not due or was paid before it became due.
3. Also chargeable: any arrears of salary paid or allowed in the tax year, if not charged to income-tax for any earlier tax year.
4. Employer includes a former employer.
5. If salary paid in advance is included in the total income of any person for a tax year, it is not included again when the salary becomes due.
6. Salary, bonus, commission or remuneration, by whatever name called, due to or received by a partner of a firm from the firm is not regarded as salary for the purposes of this section.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '15.(1) The following income shall be chargeable to income-tax under the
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
Example 3 - The employer pays Rs. 3,00,000 in advance in the tax year. Include the Rs. 3,00,000 once, when it is paid in advance. When that salary becomes due in the next year, sub-section (3) stops it being included again.', 'Questions test the timing rules: due but unpaid, paid before due, arrears paid now but not taxed earlier, and salary paid in advance. The trap is taxing advance salary twice; include it once when paid in advance and not again when it becomes due. Remember too that a partner''s remuneration from the firm is not salary.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (503, 54, 'Sec 16', 'Income from salary.', 'Income-tax Act, 2025', '2026-27', null, '1. Salary includes wages, any annuity or pension, any gratuity, any fees or commission, perquisites, profits in lieu of or in addition to any salary or wages, any advance of salary, and any payment received by an employee in respect of any period of leave not availed of by him.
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
  (504, 5, 'Sec 23', 'Arrears of rent and unrealised rent received subsequently.', 'Income-tax Act, 2025', '2026-27', null, '1. Arrears of rent received from a tenant, and unrealised rent realised subsequently from a tenant, are deemed to be income from house property for the tax year in which such rent is received or realised.
2. The amount so deemed is included in the total income of the assessee under the head Income from house property.
3. The inclusion applies whether or not the assessee is the owner of the property in that tax year.
4. A sum equal to 30% of the arrears of rent or of the unrealised rent referred to in sub-section (1) is allowed as deduction.
5. The charge follows receipt or realisation, and not the period to which the rent relates.
6. The section provides no other deduction and no exception to the deeming rule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 26, '23.	(1) The amount of arrears of rent received by an assessee from a tenant,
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
Example 3 - The assessee receives arrears of rent of Rs. 3,00,000 but is not the owner of the property in that tax year. The amount is still included in his total income under Income from house property, with the same deduction of Rs. 90,000.', 'A question gives arrears of rent or unrealised rent and asks for the year of charge and the allowable deduction. The trap is the year: the amount is taxed in the year of receipt or realisation, not in the year the rent became due, and the deduction is 30% of that amount with nothing further under this section.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (505, 5, 'Sec 24', 'Property owned by co-owners.', 'Income-tax Act, 2025', '2026-27', null, '1. Applies to property co-owned with definite and ascertainable share.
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
  (506, 5, 'Sec 25', 'Interpretation.', 'Income-tax Act, 2025', '2026-27', null, '1. For the purposes of sections 20 to 24, owner in relation to a property or any part thereof includes the categories in clauses (a) to (e), and not merely the person holding title.
2. Clause (a): an individual who transfers without adequate consideration any property to the spouse, except under an agreement to live apart, or to a minor child, other than a married daughter.
3. Clause (b): the holder of an impartible estate, deemed to be an individual owner in respect of all the properties comprised in the estate.
4. Clause (c): a member of a co-operative society, company or other association of persons to whom a building or part thereof is allotted or leased under a house building scheme of the society, company or association.
5. Clause (d): a person allowed to take or retain possession of any building in part performance of a contract of the nature referred to in section 53A of the Transfer of Property Act, 1882 (4 of 1882).
6. Clause (e): a person acquiring rights in or with respect to a building, excluding rights by way of a lease from month to month or for a period not exceeding one year, by transfer by way of sale or exchange or original or extendible lease for a term of not less than twelve years, or by any other transaction having the effect of enabling the enjoyment of the property.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 30, '25.	For the purposes of sections 20 to 24, the “owner” in relation to a property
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
Example 3 - A person takes a building on a lease from month to month. The rights limb excludes a lease from month to month or for a period not exceeding one year, so he is not an owner under clause (e) for the purposes of sections 20 to 24.', 'Questions ask whether a particular person is the owner for sections 20 to 24 and therefore taxable on the property income. The traps are the carve-outs: a month-to-month lease, or a lease not exceeding one year, is excluded, a married daughter is excluded from the no-consideration transfer limb, and a spouse under an agreement to live apart is also excluded.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (507, 5, 'Sec 26', 'Income under head “Profits and gains of business or profession”.', 'Income-tax Act, 2025', '2026-27', null, '1. Income referred to in sub-section (2) is chargeable to income-tax under the head Profits and gains of business or profession.
2. The list in sub-section (2) includes profits and gains of any business or profession carried on by the assessee at any time during the tax year.
3. It includes compensation or other payment received by a person managing the affairs of an Indian company or of a company in India, holding an agency in India, or holding a contract relating to business, in connection with termination of management, office, agency or contract, or with modification of the terms and conditions relating to it.
4. It includes the value of any benefit or perquisite arising from business or the exercise of a profession, whether convertible into money or not and whether in cash, in kind or partly both.
5. It includes interest, salary, bonus, commission or remuneration received by a partner from the firm to the extent allowed under section 35(e), and sums received or receivable under agreements not to carry on any activity in relation to a business or profession, or not to share any know-how, patent, copyright, trade-mark, licence, franchise or business or commercial right, subject to the stated carve-outs.
6. It includes any sum received under a Keyman insurance policy including the bonus allocated on it, and the fair market value of inventory on the date it is converted into, or treated as, a capital asset.
7. It includes money received on demolition, destruction, discarding or transfer of a capital asset other than land, goodwill or financial instrument, where the whole expenditure on it was allowed as a deduction under section 46 of this Act.
8. Speculative business is deemed distinct and separate from any other business, and income from letting out a residential house or part of it by the owner is excluded from this head.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 32, '26.	(1) The incomes referred to in sub-section (2) shall be chargeable to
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
Example 3 - A business converts its closing stock into a fixed asset. The fair market value of the inventory on the date of conversion is included under this head, and from that date the asset is dealt with under the capital asset rules.', 'ICAI usually tests Section 26 through classification: a payment of compensation on termination of management, a receipt under a Keyman policy, or the fair market value of stock converted into a capital asset. The trap is treating house property income as business income when sub-section (4) sends it to the house property head.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (508, 5, 'Sec 27', 'Manner of computing profits and gains of business or profession.', 'Income-tax Act, 2025', '2026-27', null, '1. The income referred to in section 26 shall be computed as per the provisions of sections 28 to 60.
2. Section 58 is expressly excluded from that computation chain.
3. The chain applies to income chargeable under the head Profits and gains of business or profession.
4. Section 28 provides for rent, rates, taxes, repairs and insurance, which are the first items in that chain.
5. Section 27 carries no addition or deduction of its own; it only points to sections 28 to 60.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 34, '27.	The income referred to in section 26 shall be computed as per the provisions
of sections 28 to 60, except section 58.
Rent, rates, taxes, repairs and insurance.', false, null, 'Section 27 is a pointer section: the income chargeable under Section 26 is computed as per the provisions of sections 28 to 60, except section 58.
Who it binds: every assessee claiming income under the business head.
When it bites: at the stage of computing that income, after the items included by Section 26 have been settled.
What happens: the whole computation chain runs through sections 28 to 60 in order, so business income is not computed on any basis of its own. The additions, the deductions and the order in which they are applied are fixed by those sections.
The carve-out: section 58 is expressly excluded, and section 58 deals with presumptive taxation for business and for professionals, where income is deemed rather than computed through the sections 28 to 60 chain.
Read it with Section 26: Section 26 tells you what enters the head and Section 27 tells you how that income is worked out.', 'Example 1 - A trading company with sales of Rs. 60,00,000 and sundry expenses of Rs. 22,00,000 must route every addition and deduction through sections 28 to 60, because Section 27 makes that chain mandatory for income chargeable under Section 26.
Example 2 - A professional whose income is covered by presumptive taxation under section 58 does not walk through sections 28 to 60. The words except section 58 in Section 27 keep that section outside the chain.', 'Short question, short answer: name the range of sections used to compute business income and the one section left out. Students lose marks by writing that business income is computed under the Act generally, or by forgetting that section 58 on presumptive taxation sits outside sections 28 to 60.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (509, 6, 'Sec 29', 'Deductions related to employee welfare.', 'Income-tax Act, 2025', '2026-27', null, '1. Applies to an assessee who is an employer, claiming deduction in computing income chargeable under section 26.
2. Contribution towards a recognised provident fund or an approved superannuation fund is allowed, subject to prescribed limits and to conditions specified by the Board where contributions are not made annually as fixed amounts or on a definite basis.
3. Contribution towards a pension scheme referred to in section 124 is allowed up to 14 per cent of the salary of the employee in the tax year, where the salary includes dearness allowance if the terms of employment so provide, and excludes all other allowances and perquisites.
4. Contribution towards an approved gratuity fund created by the assessee for the exclusive benefit of his employees under an irrevocable trust is allowed.
5. Any provision made for contributing to an approved gratuity fund or for payment of a gratuity that has become payable during the tax year is allowed, irrespective of sub-section (2).
6. The amount of contribution received from an employee to which section 2(49)(o) applies is allowed if it is credited by the assessee to the account.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 52, '29.(1) The following sums, in the case of an assessee being an employer,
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
Example 3 - A company sets aside Rs. 3,00,000 in the books as a provision for a gratuity that has become payable during the tax year. Clause (d) allows that provision irrespective of anything contained in sub-section (2).', 'The usual question gives a salary, a dearness allowance, other allowances and a contribution, and asks how much is deductible. The trap is computing 14 per cent on total salary including all allowances and perquisites, and forgetting that the contribution must actually be paid to the fund or scheme.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (510, 6, 'Sec 30', 'Deduction on certain premium.', 'Income-tax Act, 2025', '2026-27', null, '1. Premium paid by any assessee for insurance against risk of damage or destruction of stocks or stores used for the purposes of the business or profession is deductible.
2. Premium paid by a federal milk co-operative society to effect or to keep in force insurance on the life of cattle owned by a member of a primary society engaged in supplying milk raised by its members to that federal society is deductible.
3. Premium paid by an employer, through any mode of payment other than cash, to effect or to keep in force insurance on the health of its employees under a scheme framed by the General Insurance Corporation of India approved by the Central Government, or by any other insurer approved by the Insurance Regulatory and Development Authority, is deductible.
4. The deduction is allowed in computing income chargeable under section 26.
5. No percentage or ceiling on the premium is stated in this section; the conditions are those in the three limbs.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 54, '30.	The following sums shall be allowed as deduction in computing income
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
Example 3 - The same company pays the same health premium in cash. That payment does not qualify, because the employer limb requires a mode of payment other than cash.', 'ICAI frames this as a list of qualifying premium payments: stock insurance by a business, cattle insurance by a federal milk co-operative society, and employer health insurance under a scheme framed by an approved insurer. The trap is paying the health premium in cash and still claiming the deduction.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (511, 6, 'Sec 31', 'Deduction for bad debt and provision for bad and doubtful debt.', 'Income-tax Act, 2025', '2026-27', null, '1. The amount stated in column C of the Table is allowed as a deduction in computation of income chargeable under section 26.
2. The deduction is available to the assessees specified in column B of the Table.
3. The deduction is on account of a provision for bad and doubtful debts made by that assessee.
4. Column B is read first, because it decides whether the assessee can claim at all, and column C then supplies the amount.
5. The operative words of this section state no percentage; the Table carries the amount of deduction.
6. Recovery of an amount in respect of a bad debt for which a deduction was allowed is taxed under section 38.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 56, '31.(1) The amount mentioned in column C of the Table below, in respect of any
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
Example 3 - Where an amount is later recovered on a debt for which a deduction was allowed under this section, the excess over the amount allowed is taxed under section 38, so the provision is not a permanent tax saving.', 'Expect a short answer: the amount in column C of the Table for the assessee described in column B is deductible against business income. The trap is quoting a flat percentage of receivables from memory, and forgetting that a later recovery is taxed under section 38.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (512, 6, 'Sec 32', 'Other deductions.', 'Income-tax Act, 2025', '2026-27', null, '1. The listed amounts are allowed as deductions in computing income chargeable under section 26.
2. Bonus or commission paid to an employee for services rendered is deductible only where it would not have been payable to the employee as profits or dividend but for being paid as bonus or commission.
3. Interest on capital borrowed for business or profession is deductible, but it excludes interest on capital borrowed for acquisition of an asset, whether capitalised in the books or not, for the period from the date the capital was borrowed until the asset is first put to use; recurring subscriptions by shareholders or subscribers in qualifying Mutual Benefit Societies are deemed to be capital borrowed.
4. Contribution paid by a public financial institution to the credit guarantee fund trust for small industries, as specified by Central Government notification, and the pro rata amount of discount on a zero coupon bond having regard to the period of life of the bond, are deductible.
5. The amount carried to a special reserve created and maintained by a specified entity is deductible, subject to the cap of 20 per cent of the profits of the eligible business computed before any deduction under that clause, and no deduction is allowable on the excess of the aggregate carried over twice the amount of the paid-up share capital and of the general reserves of that entity.
6. Specified entity covers a public financial institution, a financial corporation which is a public sector company, a banking company, a co-operative bank other than a primary agricultural credit society or a primary co-operative agricultural and rural development bank, a housing finance company, and any other financial corporation including a public company; eligible business and infrastructure facility are defined in the clause.
7. Capital expenditure on promoting family planning amongst employees is deductible, with one fifth deducted in the year of incurrence and the balance in equal instalments for the four immediately succeeding tax years, and sections 33(11) and 112(3) applying as they do to depreciation.
8. The other limbs cover expenditure of a notified corporation or body corporate for the objects of its Act, sugarcane purchases by a sugar manufacturing co-operative society at or below the Government price, marked to market loss or other expected loss computed as per the notified income computation and disclosure standards, the difference between actual cost and carcass realisation on animals that died or became permanently useless, and securities transaction tax or commodities transaction tax.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 58, '32.	The following amounts shall be allowed as deduction in computing income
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
Example 3 - A business borrows capital on 1 January to buy a machine, which is first put to use on 1 September. Interest from 1 January to 31 August is interest on capital borrowed for acquisition of the asset and is not deductible under clause (b); interest for the period from 1 September onwards is.', 'Questions on this section are limb by limb: identify the clause and apply its conditions. The two traps are quoting the special reserve percentage without applying the paid-up capital and general reserves cap, and forgetting the five-year spread for capital family planning expenditure.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (513, 6, 'Sec 34', 'General conditions for allowable deductions.', 'Income-tax Act, 2025', '2026-27', null, '1. Revenue expenditure laid out or expended wholly and exclusively for the purposes of the business or profession is allowed in computing income chargeable under the head Profits and gains of business or profession.
2. Expenditure of the nature specified in sections 28 to 33, 44 to 49, 51 and 52 is outside this general condition, as are capital expenditure and personal expenses of the assessee.
3. Expenditure incurred for any purpose which is an offence or is prohibited by law is not deductible.
4. Expenditure incurred on activities relating to corporate social responsibility referred to in section 135 of the Companies Act, 2013 is not deductible.
5. Expenditure incurred on advertisement in any souvenir, brochure, tract, pamphlet or the like published by a political party is not deductible.
6. The excluded expenditure for an unlawful purpose includes a purpose prohibited by law in or outside India, a benefit or perquisite offered where acceptance would violate the law, rule, regulation or guideline governing the conduct of the recipient, compounding an offence, and settling proceedings for contravention of a law notified by the Central Government.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 60, '34.	(1) Any expenditure (not being an expenditure of the nature specified in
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
Example 3 - A firm pays Rs. 40,000 to advertise in a souvenir published by a political party. The amount falls within Section 34(2)(c) and is not deductible, whereas advertising in the firm''s own channels passes the sub-section (2) test and is allowed if it is revenue and wholly and exclusively for business.', 'ICAI asks you to test an expenditure: is it revenue, is it wholly and exclusively for business, and is it caught by the sub-section (2) list? The trap is allowing corporate social responsibility spend or a political party advertisement because the firm called it business promotion.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (514, 6, 'Sec 35', 'Amounts not deductible in certain circumstances.', 'Income-tax Act, 2025', '2026-27', null, '1. The listed amounts are not allowed as deduction in computing income chargeable under the head Profits and gains of business or profession, irrespective of any other provision of Chapter IV-D.
2. Income tax paid, including tax paid by the employer referred to in Schedule III and tax paid in another country for which relief is eligible under section 159 or 160, together with any surcharge or cess, is disallowed.
3. 30 per cent of a sum payable to a resident on which tax is deductible at source under Chapter XIX-B is disallowed where the tax was not deducted, or was deducted and not paid up to the due date specified in section 263(1); it is allowed in the year in which the tax is paid.
4. The same disallowance applies to interest, royalty, fees for technical services or other sum payable outside India or in India to a non-resident which is not a company or to a foreign company, and to a payment chargeable under Salaries payable outside India or to a non-resident.
5. A payment to a provident or other fund for the benefit of employees is disallowed unless the assessee has made effective arrangements to secure that tax is deducted at source from payments made from the fund which are chargeable under Salaries.
6. Amounts levied exclusively on, or appropriated directly or indirectly from, a State Government undertaking by the State Government are disallowed.
7. Remuneration to a partner who is not a working partner is disallowed, and working partner remuneration or partner interest not authorised by the partnership deed, or relating to a period before the applicable deed, is disallowed.
8. Aggregate working partner remuneration is disallowed to the extent it exceeds the amount computed on the first Rs. 6,00,000 of book profit or, in case of a loss, Rs. 3,00,000 or 90 per cent of book profit, whichever is higher, plus 60 per cent of the balance of book profit; interest to a partner is disallowed to the extent it exceeds 12 per cent simple interest per annum, with the representative capacity carve-out.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 62, '35.	Irrespective of any other provision of Chapter IV-D, the following amounts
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
Example 3 - A company pays Rs. 10,00,000 to a resident professional on which tax was deductible at source under Chapter XIX-B, but no tax was deducted during the year. The disallowance is 30 per cent of Rs. 10,00,000, that is Rs. 3,00,000. If the tax is deducted and paid in a subsequent year, 30 per cent of the sum becomes deductible in that year.', 'A Section 35 question usually hands you a firm''s book profit and working partner remuneration, or a payment on which tax was not deducted at source. The traps are missing the two-step remuneration computation on book profit and forgetting that the 30 per cent disallowance on unpaid tax at source is allowed back in the year the tax is paid.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (515, 6, 'Sec 38', 'Certain sums deemed as profits and gains of business or profession.', 'Income-tax Act, 2025', '2026-27', null, '1. The listed sums are deemed to be profits and gains of business or profession and are chargeable to income-tax, subject to sub-section (2).
2. Where an allowance or deduction was allowed for a loss, expenditure or trading liability, the benefit of cessation or remission of that trading liability, including a unilateral act of write-off in accounts, is taxable in the year the benefit accrues.
3. Any amount obtained later in respect of such loss or expenditure is taxable in the year it is obtained, whether or not the business still exists.
4. For a tangible asset sold, discarded, demolished or destroyed, the charge is A minus C where A, being money payable plus scrap value, is less than actual cost B, and B minus C in any other case, with C being the written down value, in the year the money becomes due.
5. For a scientific research capital asset sold without being used for other purposes, the charge is the excess of sale proceeds plus deductions allowed over the capital expenditure, or the deduction allowed, whichever is less.
6. Recovery of a bad debt in excess of the difference between the debt and the amount allowed, and any withdrawal of a special reserve created under section 32(e), are taxable in the year of recovery or withdrawal.
7. Conditions: the allowance must have been made in assessment, the asset must have been used for business with depreciation allowed under section 33(2), and the research asset must not have been used for other purposes.
8. Where the business has ceased to exist, its loss for that year is set off against the deemed income so far as possible; where the benefit accrues to a successor in business the successor is taxed on it; sold includes exchange or compulsory acquisition but not a transfer in a scheme of amalgamation to an Indian company.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 64, '38.	(1) The following sums shall be deemed to be profits and gains of business or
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
Example 3 - A debt of Rs. 4,00,000 on which a deduction of Rs. 2,00,000 was allowed is later recovered to the tune of Rs. 3,00,000. The excess over the difference between the debt and the amount allowed, that is Rs. 3,00,000 less Rs. 2,00,000, is Rs. 1,00,000, taxable in the year of recovery.', 'Section 38 questions give a loss allowed earlier and a later recovery, or an asset sale with actual cost, written down value and scrap value. The trap is applying A minus C when A is more than actual cost B, where the section gives B minus C instead.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (516, 6, 'Sec 39', 'Computation of actual cost.', 'Income-tax Act, 2025', '2026-27', null, '1. Actual cost of an asset used for the business or profession means the actual cost to the assessee, as reduced by the amounts listed in sub-section (1).
2. Reduction includes part of the cost met by any other person or authority, directly or indirectly, and goods and services tax in respect of which credit of input tax has been claimed and allowed under the relevant law.
3. Reduction includes duty of excise or additional duty on which a claim of credit has been made and allowed under the Central Excise Rules, 1944.
4. Reduction includes any subsidy, grant or reimbursement relatable to the acquisition of the asset, received directly or indirectly from the Central Government, a State Government, any authority established under law or any other person.
5. A payment or aggregate of payments exceeding Rs. 10,000 in a day for acquisition of an asset or part of it, made otherwise than by specified banking or online mode, is excluded from the actual cost of that asset.
6. Where the subsidy, grant or reimbursement is not directly relatable to the asset, the reduction is A multiplied by B over C, that is the total amount of such receipt multiplied by the cost of the asset acquired and divided by the cost of all the assets in respect of which it was received.
7. In the circumstances set out in the Table, the actual cost is as specified in column C of that Table.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 66, '39.(1) The actual cost of an asset used for the purposes of the business or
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
Example 3 - A payment of Rs. 12,000 in a day for the asset is made in cash. Since it exceeds Rs. 10,000 in a day and is made in a mode other than specified banking or online mode, that payment is excluded from the actual cost of the asset.', 'Section 39 questions test the starting figure: which receipts are knocked off from cost, and how a subsidy that is not asset-specific is spread. The trap is forgetting that input tax credit and excise duty credit also reduce actual cost, and misreading the A over B over C proportion.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (517, 6, 'Sec 40', 'Special provision for computation of cost of acquisition of certain assets.', 'Income-tax Act, 2025', '2026-27', null, '1. Applies to computation of income under the head Profits and gains of business or profession where the asset is sold as stock-in-trade.
2. Covered assets are those that become the property of an amalgamated company under a scheme of amalgamation, or of an assessee under a gift, a will, an irrevocable trust, or on a total or partial partition of a Hindu undivided family.
3. The cost of acquisition is the sum of the cost of acquisition of the asset in the hands of the amalgamating company or of the transferor or donor, any cost of improvement made, and any expenditure incurred by the amalgamating company or transferor or donor wholly and exclusively in connection with the transfer.
4. This section does not apply to an asset referred to in section 67(6).', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 68, '40.	(1) For the purposes of computation of income under the head “Profits and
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
Example 2 - An asset comes to an amalgamated company under a scheme of amalgamation, having cost the amalgamating company Rs. 8,00,000, and the amalgamating company spent Rs. 1,50,000 wholly and exclusively in connection with the transfer. When the amalgamated company later sells the asset as stock-in-trade, the cost of acquisition is Rs. 9,50,000, being Rs. 8,00,000 plus Rs. 1,50,000.', 'The question gives an asset received by gift, will, trust, partition or amalgamation and asks for the cost of acquisition on a later stock-in-trade sale. The trap is stopping at the donor''s original cost and leaving out the cost of improvement and the expenditure on the transfer.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (518, 6, 'Sec 41', 'Written down value of depreciable asset.', 'Income-tax Act, 2025', '2026-27', null, '1. For an asset acquired in the tax year, written down value is the actual cost to the assessee.
2. For an asset acquired before the tax year, written down value is actual cost less depreciation actually allowed under this Act or under the Income-tax Act, 1961.
3. For a block of assets, written down value is (A minus D) plus B minus C, minus E, where A is the written down value of the block in the immediately preceding tax year, B the actual cost of assets acquired in the block during the year, C the money payable together with scrap value on assets sold, transferred, demolished, destroyed or discarded during the year, D the depreciation actually allowed for the preceding year, and E the slump sale deduction.
4. C cannot exceed (A minus D) plus B.
5. E, in a slump sale, is the actual cost of the asset reduced by depreciation actually allowed for the tax year commencing on 1 April 1986 or any earlier tax year and depreciation allowable from 1 April 1987 onwards, as if that asset were the only asset in the block.
6. On the listed transfers between a holding company, a subsidiary company and an amalgamated company, on a demerger, on conversion of a private or unlisted public company into a limited liability partnership, on corporatisation of a recognised stock exchange, and on succession in business, the transferee takes a cost fixed by this section irrespective of section 39.
7. Any depreciation allowance carried forward under section 33(11) is deemed to be depreciation actually allowed, and where the assessee was not required to compute total income for earlier years, book depreciation is treated as depreciation actually allowed with a revaluation adjustment.
8. Where income is derived partly from agriculture and partly from business, depreciation for assets acquired before the year is computed as if the entire income were business income; and sold has the meaning given in section 38(6)(a).', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 70, '41.	(1) For the purposes of computation of income under the head “Profits and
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
Example 3 - A machine acquired in an earlier year cost Rs. 10,00,000 and depreciation of Rs. 2,50,000 has been allowed on it. The written down value is Rs. 10,00,000 less Rs. 2,50,000, that is Rs. 7,50,000.', 'Written down value questions come either as a single asset or as a block. The traps are misplacing D in the block formula, forgetting that E is deducted only in a slump sale, and overlooking that the sale proceeds figure cannot exceed opening value plus additions.', '2026-12-04 16:15:38', '2026-12-04 16:35:08'),
  (519, 6, 'Sec 42', 'Capitalising impact of foreign exchange fluctuation.', 'Income-tax Act, 2025', '2026-27', null, '1. The section applies, irrespective of anything contained in any other provision of the Act, where at the time of making payment during the tax year there is a variation in the liability of an assessee expressed in Indian currency, due to a change in the rate of exchange, in relation to an asset acquired for the purpose of business or profession from a country outside India.
2. The variation in liability is computed as A = B - C, where B is the payment expressed in Indian currency at the time it is made, towards the whole or part of the cost of the asset or towards repayment of the whole or part of the moneys borrowed, directly or indirectly, along with interest, in foreign currency specifically for acquiring the asset, and C is the corresponding liability in Indian currency at the time of acquisition of the asset.
3. The liability excludes any part met directly or indirectly by any other person or authority.
4. The variation is added to or reduced from the actual cost referred to in section 39, the expenditure of capital nature referred to in section 32(i) or 45(1)(a)(i), or the cost of acquisition of a capital asset, not being one referred to in section 74, for the purpose of section 72, and the amount so arrived at is taken to be that cost.
5. Where the assessee has entered into a contract with an authorised dealer as defined in section 2 of the Foreign Exchange Management Act, 1999 for a specified sum in a foreign currency on or after a stipulated future date at the rate of exchange specified in the contract, the addition or deduction is computed with reference to the rate of exchange specified in that contract.
6. The section deals with the capital side of the transaction; gains and losses on foreign currency transactions are dealt with separately under section 43.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 72, '42.	(1) Irrespective of anything contained in any other provision of this Act,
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
Example 3 - The assessee had entered into a forward contract with an authorised dealer for USD 10,000 at a fixed rate, so the rupee liability on payment does not move with the market. The section then computes the addition or deduction with reference to the rate of exchange specified in that contract.', 'ICAI usually tests this section as a computation: B minus C, then the result is capitalised. The trap is treating the exchange difference as a revenue gain or loss, and the second trap is forgetting that any part of the liability met directly or indirectly by another person or authority is excluded before the comparison.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (520, 6, 'Sec 43', 'Taxation of foreign exchange fluctuation.', 'Income-tax Act, 2025', '2026-27', null, '1. Subject to the provisions of section 42, any gain or loss arising on account of change in foreign exchange rates on foreign currency transactions is to be treated as income or loss, as the case may be.
2. The gain or loss is computed as per the income computation and disclosure standards notified under section 276(2).
3. Sub-section (2) applies the provision to all foreign currency transactions, including monetary items and non-monetary items.
4. It applies to the translation of financial statements of foreign operations.
5. It applies to forward exchange contracts.
6. It applies to foreign currency translation reserves.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 74, '43.	(1) Subject to the provisions of section 42, any gain or loss arising on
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
Example 2 - A parent company translates the financial statements of its foreign operation for the year and a translation difference arises on that translation. Sub-section (2)(b) brings translation of financial statements of foreign operations within the section, so the difference is treated as income or loss and is not left outside the computation.', 'ICAI frames this section as a scope question: which exchange differences are income or loss, and which stay in the capital account. The traps are treating every exchange movement as a business loss, ignoring that section 42 takes the capital side first, and ignoring that the section expressly covers translation of financial statements, forward contracts and translation reserves.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (521, 6, 'Sec 44', 'Amortisation of certain preliminary expenses.', 'Income-tax Act, 2025', '2026-27', null, '1. A deduction is allowed to an Indian company, or a person other than a company who is resident in India, for expenditure specified in sub-section (2), incurred before the commencement of its business or, after commencement, in connection with the extension of its undertaking or the setting up of a new unit.
2. The deduction is an amount equal to one-fifth of such expenditure for each of the five successive tax years beginning with the tax year in which the business commences, or the tax year in which the extension of the undertaking is completed or the new unit commences production or operation.
3. Qualifying expenditure includes preparation of a feasibility report or a project report, conducting a market survey or any other survey necessary for the business, engineering services, and legal charges for drafting an agreement for the setting up or conduct of the business; a company also gets legal charges for drafting and printing the Memorandum and Articles of Association, fees for registering the company under the Companies Act, 2013, expenditure on a public subscription of shares or debentures, and any other prescribed item not eligible for a deduction under any other provision.
4. A statement containing the particulars of the expenditure specified in sub-section (2)(a) must be furnished in the prescribed form and manner.
5. The allowable deduction on the aggregate of expenditure referred to in sub-section (2) is restricted to 5% of the cost of the project or, at the option of an Indian company, 5% of the capital employed in the business of the company.
6. Cost of the project is the actual cost of the fixed assets, being land, buildings, leaseholds, plant, machinery, furniture, fittings and railway sidings including development of land and buildings, shown in the books on the last day of the relevant tax year so far as acquired or developed for the extension or the new unit; capital employed is the aggregate of issued share capital, debentures and long-term borrowings shown in the books on that date.
7. A person other than a company or a co-operative society can claim only if the accounts for the years in which the expenditure is incurred carry an audit by an accountant before the specified date referred to in section 63 and the audit report is furnished for the first year in which the deduction is claimed.
8. If the undertaking of an Indian company is transferred before the expiry of the five years in a scheme of amalgamation or demerger, no deduction is allowed to the amalgamating or demerged company for the year of the transfer, and the provisions of the section continue to apply to the amalgamated or resulting company as if the transfer had not taken place.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 76, '44.(1) If an assessee, being an Indian company or a person (other than a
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
Example 3 - An Indian company opts to measure the ceiling by capital employed in the business. If the aggregate of issued share capital, debentures and long-term borrowings shown in the books on the last day of the relevant tax year is Rs. 1,00,00,000, the ceiling is 5% of that, namely Rs. 5,00,000, so expenditure of Rs. 30,00,000 can be spread only to the extent of Rs. 5,00,000 over the five years.', 'Expect a computation: identify the qualifying expenditure, divide it by five, apply the 5% ceiling of cost of project or capital employed, then check the year from which the five years run. The traps are taking the ceiling as 5% of the expenditure, forgetting the audit-report condition for a person other than a company, and missing the amalgamation and demerger continuity rule.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (522, 6, 'Sec 45', 'Expenditure on scientific research.', 'Income-tax Act, 2025', '2026-27', null, '1. A deduction is allowed for capital expenditure, not on the acquisition of land acquired as such or as part of any property, and for revenue expenditure, incurred on scientific research related to the business of the assessee, subject to the provisions of the section.
2. Salary to an employee engaged in scientific research and purchase of materials used in such research, incurred within three years immediately preceding the commencement of business and certified by the prescribed authority, are deductible and are deemed incurred in the tax year in which the business commences.
3. Capital expenditure incurred within the three years immediately preceding the commencement of business is deemed incurred in the tax year in which the business commences.
4. A company engaged in the business of bio-technology, or in the manufacture or production of any article or thing not specified in Schedule XIII, is allowed a deduction for expenditure on scientific research, other than the cost of any land or building, on an in-house research and development facility approved by the prescribed authority, subject to prescribed conditions and documents.
5. For a company in drugs and pharmaceuticals, expenditure on scientific research includes expenditure on clinical drug trial, on obtaining approval from a regulatory authority under a Central, State or Provincial Act, and on filing an application for a patent under the Patents Act, 1970.
6. A deduction is allowed for sums paid to a research association, a university, college or institution for scientific research or for social science or statistical research, to a company registered in India whose main object is scientific research and development and which is approved in the prescribed manner, or to a national laboratory, a university, an Indian Institute of Technology or a specified person, with a specific direction that the sum be used for scientific research under an approved programme.
7. The deduction is not to be denied merely on the ground that the approval granted to the donee, or the approval of the programme, is withdrawn after the payment.
8. Where a deduction is allowed in respect of expenditure represented wholly or partly by an asset, no deduction is allowed under section 33(3) for that asset for the same or any other tax year; expenditure under sub-section (2)(i) and sums under sub-section (3)(c) cannot be allowed under any other provision of the Act; and questions whether an activity constitutes scientific research are referred to the Central Government or the prescribed authority, whose decision is final.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 78, '45. (1)(a) A deduction shall be allowed for any expenditure, being in the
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
Example 3 - For a company in drugs and pharmaceuticals, expenditure of Rs. 12,00,000 on a clinical drug trial, Rs. 8,00,000 on obtaining approval from a regulatory authority and Rs. 10,00,000 on filing an application for a patent all fall within expenditure on scientific research, Rs. 30,00,000 in all.', 'ICAI tests this section through three limbs: own research expenditure, sums paid to research bodies, and the in-house research deduction for a bio-technology or specified manufacturing company. The traps are claiming the same expenditure twice, forgetting that pre-commencement expenditure must be certified and is deemed incurred in the year of commencement, and missing that an asset on which the deduction is taken cannot also carry depreciation.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (523, 6, 'Sec 46', 'Capital expenditure of specified business.', 'Income-tax Act, 2025', '2026-27', null, '1. An assessee, at his option, is allowed a deduction of the whole of the capital expenditure incurred wholly and exclusively for the purposes of any specified business carried on by him during the tax year in which the expenditure is incurred.
2. Where the expenditure is incurred prior to the commencement of operations and is capitalised in the books of account as on the date of commencement of operations, it is allowed during the tax year in which the business commences.
3. The section applies to the specified business only if it is not set up by splitting up or the reconstruction of an already existing business.
4. The section applies to the specified business only if it is not set up by the transfer of machinery or plant previously used for any purpose to the specified business.
5. The gas pipeline and infrastructure businesses carry additional conditions of ownership by a company formed and registered in India or a consortium of such companies or an authority, board or corporation, an agreement with the Central or State Government or a local authority, and, for the pipeline business, the specified proportion of total pipeline capacity made available for common carrier use to any person other than the assessee or an associated person.
6. No deduction under the provisions of Chapter VIII-C is allowed in relation to such specified business for the same or any other tax year if a deduction under sub-section (1) is claimed and allowed.
7. Where the deduction under sub-section (1) is claimed and allowed, no deduction in respect of that expenditure is allowed to the assessee under any other section in any tax year or under this section in any other tax year.
8. The section applies to the specified businesses listed in column B of the Table if they commence operations as specified in column C of that Table.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 80, '46.	(1) An assessee, at his option, shall be allowed a deduction of the whole of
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
Example 3 - The assessee proposes to set up the business by transferring machinery and plant that it has already been using. Sub-section (3)(b) blocks this, so the whole-of-expenditure deduction is not available for that business.', 'The question is usually a single-year computation: take the capital expenditure on the specified business, allow it in full in the year of incurrence or in the year the business commences, then show that Chapter VIII-C and any parallel claim fall away. The traps are allowing a part and putting the rest through depreciation, and missing the conditions on how the business must have been set up.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (524, 6, 'Sec 47', 'Expenditure on agricultural extension project and skill development project.', 'Income-tax Act, 2025', '2026-27', null, '1. Any expenditure, excluding the cost of any land or building, incurred on an agricultural extension project by any assessee, or on any skill development project by a company, is allowed as a deduction.
2. The deduction is allowed in the tax year in which the expenditure is incurred.
3. The project must be notified by the Board in accordance with the guidelines issued by it.
4. Where a deduction under this section is claimed and allowed for any tax year, no deduction is allowed for that expenditure under any other provision of the Act for the same or any other tax year.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 82, '47.	(1) Any expenditure (excluding cost of any land or building) incurred, on—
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
Example 3 - The same assessee shows the project expenditure of Rs. 6,00,000 as a business expense in the books and tries to claim it again under the general provisions. Once the deduction under this section is claimed and allowed, no deduction for that expenditure is available under any other provision for the same or any other tax year.', 'This is a short-answer provision: state the conditions for the deduction and the year of the claim. The traps are claiming the cost of land or building, claiming the deduction without the notification by the Board, and then claiming the same expenditure again under the general provisions.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (525, 6, 'Sec 48', 'development account.', 'Income-tax Act, 2025', '2026-27', null, '1. An assessee carrying on the business of growing and manufacturing tea or coffee or rubber in India is allowed a deduction on the basis of deposits into the special account or the deposit account, computed as per the provisions of Schedule IX.
2. Any amount withdrawn or utilised or released from those accounts at the time of closure or otherwise is charged to tax as per the provisions of Schedule IX.
3. Where any asset acquired under the special scheme or the deposit scheme referred to in Schedule IX is sold or otherwise transferred in any tax year, it is charged to tax in accordance with the provisions of that Schedule.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 84, '48.	(1) Where an assessee is carrying on business of growing and manufac-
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
Example 3 - An asset of Rs. 7,00,000 bought under the deposit scheme is sold during the year. The asset is charged to tax in accordance with Schedule IX, and the assessee cannot treat the sale as an ordinary business receipt and leave it there.', 'ICAI asks you to set out the three steps: the deposit that gives the deduction, the charge on withdrawal or release, and the charge on the sale of an asset bought under the scheme. The trap is treating the deposit as a permanent deduction and forgetting that money withdrawn at closure and assets sold under the scheme both come back into charge as per Schedule IX.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (526, 6, 'Sec 49', 'Site Restoration Fund.', 'Income-tax Act, 2025', '2026-27', null, '1. An assessee carrying on a business of prospecting for, extracting or producing petroleum or natural gas, or both, in India, and having an agreement with the Central Government for this business, is allowed a deduction on the basis of deposit to a special account or site restoration account, computed as per the provisions of Schedule X.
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
  (527, 6, 'Sec 50', 'Special provision in case of trade, profession or similar association.', 'Income-tax Act, 2025', '2026-27', null, '1. If, during the tax year, the amount received by a specified association from its members falls short of the expenditure incurred by the association solely for the protection or advancement of the common interest of its members, the amount so falling short is allowed as a deduction from the income of the association under the head Profits and gains of business or profession, and the remaining amount, if any, is allowed as a deduction from its income under any other head.
2. A specified association means any trade, professional or similar association not covered in Schedule III, Table Sl. No. 24, whose income or its part is not distributed to its members, other than as grants to any associations or institutions affiliated to it.
3. The amount received from members includes any amount by way of subscription or otherwise, and does not include remuneration received by the association for rendering any specific services to such members.
4. The expenditure excludes any expenditure deductible under another provision of the Act and any capital expenditure.
5. The effect of the provisions of the Act relating to carry forward and set off of brought forward losses or allowances is to be given before allowing the deduction under sub-section (1).
6. The maximum allowable deduction under this section cannot exceed 50% of the total income computed before allowing the deduction.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 88, '50.	(1) Irrespective of anything to the contrary contained in this Act, if, during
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
Example 3 - The association also receives Rs. 2,00,000 as remuneration for rendering specific services to members. That amount is excluded from the amount received from members, so the receipts for the shortfall computation are Rs. 38,00,000 and the shortfall becomes Rs. 55,00,000 - Rs. 38,00,000 = Rs. 17,00,000.', 'ICAI usually asks you to compute the shortfall and then apply the ceiling. The traps are counting remuneration for services as receipts from members, forgetting to exclude capital expenditure and amounts deductible elsewhere from the expenditure, and missing the limit of 50% of total income and the order in which brought forward losses are given effect.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (528, 6, 'Sec 51', 'Amortisation of expenditure for prospecting certain minerals.', 'Income-tax Act, 2025', '2026-27', null, '1. An Indian company, or a person other than a company who is resident in India, engaged in operations relating to prospecting for, or extraction or production of, any mineral, is allowed a deduction of an amount equal to one-tenth of the qualifying expenditure in each of the relevant tax years.
2. The qualifying expenditure is that incurred at any time during the year of commercial production and any one or more of the four tax years immediately preceding that year, wholly and exclusively on operations relating to prospecting for minerals or groups of associated minerals specified in Part A or Part B of Schedule XII, or on the development of a mine or other natural deposit.
3. The expenditure is reduced by any expenditure met directly or indirectly by any other person or authority, and by any sale, salvage, compensation or insurance moneys realised in respect of property or rights brought into existence by the expenditure.
4. Excluded from the expenditure are expenditure on acquiring the site of the source of the mineral or rights in or over that site, expenditure on acquiring the deposits or rights in or over them, and expenditure of a capital nature on buildings, machinery, plant or furniture for which depreciation is admissible under section 33.
5. The deduction for a relevant tax year is one-tenth of the expenditure as reduced, or the amount sufficient to reduce to nil the income of that year arising from the commercial exploitation of the mine or deposit, whichever is less.
6. An instalment not fully allowed is carried forward to the subsequent tax year and may continue to carry forward, but not beyond the tenth tax year from the year in which commercial production began; the relevant tax years are the ten tax years beginning with that year.
7. A person other than a company or a co-operative society can claim only if the accounts for the tax years in which the expenditure is incurred carry an audit by an accountant before the specified date referred to in section 63 and the audit report is furnished for the first tax year in which the deduction is claimed.
8. If the undertaking is transferred before the ten years are over in a scheme of amalgamation or demerger to another Indian company, no deduction is allowed to the amalgamating or demerged company for the year of the transfer and the section continues to apply to the amalgamated or resulting company; and the same expenditure cannot be allowed under any other provision of the Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 90, '51.	(1) An assessee, being an Indian company or a person (other than a company)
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
Example 3 - The assessee had also incurred expenditure of Rs. 50,00,000 on acquiring the site of the mineral deposit. That expenditure is excluded, so it does not enter the pool from which the one-tenth instalment is computed.', 'The section is examined as a pool and spread computation: build the admissible expenditure pool, deduct what is met by others and what is excluded, take one-tenth subject to the income limitation, then carry forward the unallowed part within ten years. The traps are forgetting the insurance or salvage reduction, allowing expenditure on acquiring the site or the deposits, and carrying the instalment beyond the tenth tax year.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (529, 6, 'Sec 52', 'demerger, scheme of voluntary retirement, etc.', 'Income-tax Act, 2025', '2026-27', null, '1. Where an expenditure of the nature specified in column B of the Table is incurred during the tax year, a deduction, or part of it, is allowed in equal instalments in each of the successive tax years mentioned in column D of the Table.
2. The instalments begin from the initial tax year specified in column C of the Table.
3. The Table sets out the nature of the expenditure in column B, the initial tax year in column C and the number of tax years over which the deduction of the expenditure is allowable in equal instalments in column D.
4. The heading to the section records the expenditure covered as expenditure for telecommunications services, amalgamation, demerger, scheme of voluntary retirement and other items of that kind.
5. Only part of the expenditure is allowable where the Table so provides, so the instalment is not always the whole expenditure divided by the number of years.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 92, '52.	(1) Where an expenditure of the nature specified in column B of the Table given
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
Example 2 - The assessee incurred expenditure of Rs. 18,00,000 during the tax year but the initial tax year under column C falls in a later year. The five successive tax years are counted from that initial tax year and not from the year of expenditure, so the first instalment falls in the initial tax year.', 'A question on this section asks you to read the Table, find the initial tax year in column C and the number of years in column D, and then spread the expenditure in equal instalments from the initial tax year. The trap is starting the spread from the year of expenditure instead of the initial tax year, and ignoring that only part of the expenditure may be allowable.', '2026-12-04 16:15:38', '2026-12-04 16:43:39'),
  (530, 6, 'Sec 54', 'Business of prospecting for mineral oils.', 'Income-tax Act, 2025', '2026-27', null, '1. Deductions under sub-sections (3) and (4) are allowed while computing the income of an assessee who undertakes a specified oil exploration business, under the head Profits and gains of business or profession.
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
  (531, 6, 'Sec 55', 'Insurance business.', 'Income-tax Act, 2025', '2026-27', null, 55.Irrespective of anything to the contrary contained in the provisions of
this Act for computing income under the head “Income from house property”,
“Capital gains” or “Income from other sources”, or in section 390(5) and (6), or
in sections 26 to 54, the profits and gains of any business of insurance, including
any such business carried on by a mutual insurance company or by a co-operative
society, shall be computed as per the provisions of Schedule XIV.
Special provision in case of interest income of specified financial institutions., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 96, '55.Irrespective of anything to the contrary contained in the provisions of
this Act for computing income under the head “Income from house property”,
“Capital gains” or “Income from other sources”, or in section 390(5) and (6), or
in sections 26 to 54, the profits and gains of any business of insurance, including
any such business carried on by a mutual insurance company or by a co-operative
society, shall be computed as per the provisions of Schedule XIV.
Special provision in case of interest income of specified financial institutions.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (532, 6, 'Sec 56', 'Special provision in case of interest income of specified financial institutions.', 'Income-tax Act, 2025', '2026-27', null, 56.(1) Irrespective of anything to the contrary contained in this Act, the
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
(vi)	any such cla, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 98, '56.(1) Irrespective of anything to the contrary contained in this Act, the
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
Revenue recognition for construction and service contracts.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (533, 6, 'Sec 57', 'Revenue recognition for construction and service contracts.', 'Income-tax Act, 2025', '2026-27', null, 57.	(1) The profits and gains arising from a construction contract or a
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
or straight line method under this section,, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 100, '57.	(1) The profits and gains arising from a construction contract or a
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
on presumptive basis in case of certain residents.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (534, 6, 'Sec 59', 'residents.', 'Income-tax Act, 2025', '2026-27', null, 59.	(1) Income in the nature of royalty or fees for technical services received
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
establishment or fi, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 102, '59.	(1) Income in the nature of royalty or fees for technical services received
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
(1) in respect of the following amounts:—', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (535, 6, 'Sec 60', 'Deduction of head office expenditure in case of non-residents.', 'Income-tax Act, 2025', '2026-27', null, 60. (1) Irrespective of anything to the contrary contained in sections 26 to 54, in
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
(a)	“adjusted total income” means the to, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 104, '60. (1) Irrespective of anything to the contrary contained in sections 26 to 54, in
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
of certain business activities of certain non-residents.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (536, 6, 'Sec 61', 'of certain business activities of certain non-residents.', 'Income-tax Act, 2025', '2026-27', null, 61.	(1) The provisions of sections 26 to 54, to the extent contrary to this section,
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
D, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 106, '61.	(1) The provisions of sections 26 to 54, to the extent contrary to this section,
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
D', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (537, 6, 'Sec 62', 'Maintenance of books of account.', 'Income-tax Act, 2025', '2026-27', null, 62. (1)(a) Any person carrying on specified profession; or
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
from busine, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 108, '62. (1)(a) Any person carrying on specified profession; or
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
Tax audit.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (538, 6, 'Sec 63', 'Tax audit.', 'Income-tax Act, 2025', '2026-27', null, 63.	(1) Every person, carrying on the business or profession fulfilling any of the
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
B', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (539, 6, 'Sec 64', 'of co-operative banks.', 'Income-tax Act, 2025', '2026-27', null, 64.	(1) The deduction under section 33 or 44 or 52(1) (Table: Sl. No. 1 or 2) shall, in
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
Interpretation for purposes of section 64.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (540, 6, 'Sec 65', 'Interpretation for purposes of section 64.', 'Income-tax Act, 2025', '2026-27', null, 65.	For the purposes of section 64,—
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
amalgamated co-operative bank or its nominee or its subsidiar, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 114, '65.	For the purposes of section 64,—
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
Interpretation.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (541, 6, 'Sec 66', 'Interpretation.', 'Income-tax Act, 2025', '2026-27', null, 66.For the purposes of Part D of this Chapter,—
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
Finance , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 116, '66.For the purposes of Part D of this Chapter,—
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
1961 (59 of 1961);', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (542, 9, 'Sec 67', 'Capital gains.', 'Income-tax Act, 2025', '2026-27', null, 67. (1) Any profits or gains arising from the transfer of a capital asset effected
in a tax year shall, save as otherwise provided in sections 82, 83, 84, 85, 86,
87, 88 and 89, be chargeable to income-tax under the head “Capital gains” and shall
be deemed to be the income of the tax year in which the transfer took place.
(2) Irrespective of anything contained in sub-section (1), if a person receives during
any tax year any money or other assets under an insurance from an insurer on
account of damage to, or destruction of, any capital asset, as a result of circumstances
mentioned in sub-section (3), then,—
(a)	any profits or gains arising from receipt of such money or other assets
shall be chargeable to income-tax under the head “Capital gains” and
shall be deemed to be the income of such , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 80, '67. (1) Any profits or gains arising from the transfer of a capital asset effected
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
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (543, 9, 'Sec 68', 'Capital gains on distribution of assets by companies in liquidation.', 'Income-tax Act, 2025', '2026-27', null, 68.	(1) Irrespective of anything contained in section 67, where the assets of a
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
Capital gains on purchase by com, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 82, '68.	(1) Irrespective of anything contained in section 67, where the assets of a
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
securities.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (544, 9, 'Sec 69', 'securities.', 'Income-tax Act, 2025', '2026-27', null, 69.	(1) If a shareholder or a holder of other specified securities receives any
consideration from any company for the purchase of its own shares or other
specified securities held by such shareholder or holder of other specified securi­
ties, then, subject to the provisions of section 72, the difference between the cost
of acquisition and the value of consideration so received shall be deemed to be the
“Capital gains” arising to such shareholder or the holder of other specified securities,
as the case may be, in the year in which the company purchases the shares or other
specified securities.
10[(2) In respect of capital gains referred to in sub-section (1), where a company pur­
chases its own shares or other specified securities in accordance with the provisions
of section 68 of the Comp, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 84, '69.	(1) If a shareholder or a holder of other specified securities receives any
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
D', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (545, 9, 'Sec 70', 'Transactions not regarded as transfer.', 'Income-tax Act, 2025', '2026-27', null, 70. (1) The provisions of section 67 shall not apply to transfer—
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
(e)	in a sche, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 86, '70. (1) The provisions of section 67 shall not apply to transfer—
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
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (546, 9, 'Sec 71', 'Withdrawal of exemption in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 71.	(1) The profits or gains arising from the transfer of capital asset not charged
under section 67 by virtue of section 70(1)(c) and (d) shall, irrespective of any­
thing contained in the said clauses, be deemed to be income chargeable under the
head “Capital gains” of the tax year in which such transfer took place, if at any time
before the expiry of eight years from the date of such transfer,—
(a)	the transferee company converts the capital asset into, or treats it as,
stock-in-trade of its business; or
(b)	the parent company or its nominees or the holding company, ceases or
cease to hold the whole of the share capital of the subsidiary company.
(2) If any of the conditions laid down in section 70(zd) or (zf) are not complied with,
the profits or gains arising from the transfer of such, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 88, '71.	(1) The profits or gains arising from the transfer of capital asset not charged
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
Mode of computation of capital gains.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (547, 9, 'Sec 72', 'Mode of computation of capital gains.', 'Income-tax Act, 2025', '2026-27', null, 72.	(1) Income chargeable under the head “Capital gains” shall be computed, by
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
amounts shall not b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 90, '72.	(1) Income chargeable under the head “Capital gains” shall be computed, by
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
Cost with reference to certain modes of acquisition.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (548, 9, 'Sec 73', 'Cost with reference to certain modes of acquisition.', 'Income-tax Act, 2025', '2026-27', null, 73.	(1) In the case of a capital asset specified in column B of the Table below,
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
C', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38');
select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));

commit;
