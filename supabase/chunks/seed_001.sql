-- =============================================================================
-- ArthaRecall seed — 001  |  Subjects + Chapters
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Clear first so the seed can be re-run safely.
truncate table section_links, review_history, user_recall_state, study_notes,
                 recall_templates, sections, chapters, subjects
  restart identity cascade;

-- Subjects
insert into subjects (id, paper_code, name, paper_group, sort_order) values
  (1, 'PAPER_1', 'Paper 1: Advanced Accounting', 'GROUP_1', 0),
  (2, 'PAPER_2', 'Paper 2: Corporate and Other Laws', 'GROUP_1', 1),
  (3, 'PAPER_3A', 'Paper 3A: Income-tax Law (Income-tax Act, 2025)', 'GROUP_1', 2),
  (4, 'PAPER_3B', 'Paper 3B: Goods and Services Tax (CGST/IGST Act)', 'GROUP_1', 3),
  (5, 'PAPER_4', 'Paper 4: Cost and Management Accounting', 'GROUP_2', 4),
  (6, 'PAPER_5', 'Paper 5: Auditing and Ethics', 'GROUP_2', 5),
  (7, 'PAPER_6A', 'Paper 6A: Financial Management', 'GROUP_2', 6),
  (8, 'PAPER_6B', 'Paper 6B: Strategic Management', 'GROUP_2', 7);
select setval(pg_get_serial_sequence('subjects','id'), (select max(id) from subjects));

-- Chapters
insert into chapters (id, subject_id, chapter_number, title) values
  (1, 2, 1, 'Chapter I: Preliminary & Key Definitions (Sec 1 to 2)'),
  (2, 2, 2, 'Chapter II: Incorporation of Company and Matters Incidental (Sec 3 to 22)'),
  (3, 2, 3, 'Chapter III: Prospectus and Allotment of Securities (Sec 23 to 42)'),
  (4, 3, 1, 'Chapter 1: Basic Concepts & Tax Rates (New Default vs Concessional)'),
  (5, 3, 4, 'Chapter 4: Income from House Property'),
  (6, 3, 5, 'Chapter 5: Profits and Gains of Business or Profession (PGBP)'),
  (7, 4, 1, 'Chapter 1: GST in India - An Introduction'),
  (8, 4, 2, 'Chapter 2: Supply under GST (Sec 7 & 8, Schedule I, II, III)'),
  (9, 3, 6, 'Chapter 6: Capital Gains (2025 Act: Sec 67-91 / Legacy 54 Series)'),
  (10, 3, 7, 'Chapter 7: Income from Other Sources'),
  (11, 3, 8, 'Chapter 8: Clubbing of Income and Set-off / Carry Forward of Losses'),
  (12, 3, 9, 'Chapter 9: Deductions from Gross Total Income (Chapter VI-A / VIII)'),
  (13, 4, 3, 'Chapter 3: Charge of GST & E-Commerce Operator (Sec 9)'),
  (14, 4, 4, 'Chapter 4: Place of Supply (IGST Act)'),
  (15, 2, 4, 'Chapter IV: Share Capital and Debentures (Sec 43 to 72)'),
  (16, 2, 5, 'Chapter V: Acceptance of Deposits by Companies (Sec 73 to 76A)'),
  (17, 2, 6, 'Chapter VI: Registration of Charges (Sec 77 to 87)'),
  (18, 1, 1, 'Framework for Preparation and Presentation of Financial Statements'),
  (19, 6, 1, 'Chapter 1: Nature, Objective and Scope of Audit (SQC 1, SA 200, SA 210, SA 220)'),
  (20, 6, 2, 'Chapter 2: Audit Strategy, Planning and Programme (SA 300)'),
  (21, 6, 3, 'Chapter 3: Risk Assessment and Internal Control (SA 315, SA 320, SA 330, SA 265)'),
  (22, 6, 4, 'Chapter 4: Audit Evidence & Sampling (SA 500, SA 501, SA 505, SA 510, SA 520, SA 530, SA 550)'),
  (23, 6, 5, 'Chapter 5: Audit Documentation (SA 230)'),
  (24, 6, 6, 'Chapter 6: Completion and Review (SA 450, SA 560, SA 570, SA 580, SA 260)'),
  (25, 6, 7, 'Chapter 7: Audit Report and Opinions (SA 700, SA 701, SA 705, SA 706, SA 710, SA 720)'),
  (26, 2, 7, 'Chapter VII: Management and Administration (Sec 88 to 122)'),
  (27, 2, 8, 'Chapter VIII: Declaration and Payment of Dividend (Sec 123 to 127)'),
  (28, 2, 9, 'Chapter IX: Accounts of Companies & CSR (Sec 128 to 138)'),
  (29, 2, 10, 'Chapter X: Audit and Auditors (Sec 139 to 148)'),
  (30, 2, 11, 'The General Clauses Act, 1897'),
  (31, 2, 12, 'Interpretation of Statutes'),
  (32, 2, 13, 'Foreign Exchange Management Act, 1999 (FEMA)'),
  (34, 3, 10, 'Chapter 10: Advance Tax, TDS and TCS'),
  (35, 3, 11, 'Chapter 11: Provisions for Return Filing and Self-Assessment'),
  (36, 3, 12, 'TDS & TCS Rates & Thresholds Corner'),
  (37, 5, 1, 'Chapter 1: Standard Costing & Variances'),
  (38, 5, 2, 'Chapter 2: Marginal Costing & Decision Making'),
  (39, 5, 3, 'Chapter 3: Cost Sheet & Activity Based Costing'),
  (40, 7, 1, 'Chapter 1: Cost of Capital (Ke, Kd, Kp, WACC)'),
  (41, 7, 2, 'Chapter 2: Leverage & Capital Structure (DOL, DFL, DCL)'),
  (42, 8, 1, 'Chapter 1: Strategic Analysis & External Environment'),
  (43, 1, 2, 'Applicability of Accounting Standards (SMC vs Non-SMC)'),
  (44, 1, 3, 'Presentation and Disclosure Standards (AS 1, AS 3, AS 17, AS 18, AS 20, AS 24, AS 25)'),
  (45, 1, 4, 'Asset Based Standards (AS 2, AS 10, AS 13, AS 16, AS 19, AS 26, AS 28)'),
  (46, 1, 5, 'Liability and Revenue Standards (AS 7, AS 9, AS 15, AS 29)'),
  (47, 1, 6, 'Specialized Accounting Standards (AS 4, AS 5, AS 11, AS 12, AS 14, AS 22)'),
  (48, 1, 7, 'Consolidation Standards (AS 21, AS 23, AS 27)'),
  (49, 1, 8, 'Financial Statements of Companies (Schedule III Division I)'),
  (50, 1, 9, 'Buy Back of Securities & Differential Rights'),
  (51, 1, 10, 'Accounting for Internal Reconstruction'),
  (52, 1, 11, 'Branch Accounting'),
  (53, 3, 2, 'Chapter 2: Residential Status and Scope of Total Income'),
  (54, 3, 3, 'Chapter 3: Salaries (Computation & Exemptions Sec 10)'),
  (55, 4, 5, 'Chapter 5: Exemptions from GST'),
  (56, 4, 6, 'Chapter 6: Time and Value of Supply (Sec 12, 13, 15)'),
  (57, 4, 7, 'Chapter 7: Value of Supply & Secondary Discounts (Sec 15)'),
  (58, 4, 8, 'Chapter 8: Input Tax Credit & Restrictions (Sec 16, 17, Rule 86B)'),
  (59, 4, 9, 'Chapter 9: Registration & Automated Low-Risk Process (Sec 22-24, Rule 9A)'),
  (60, 4, 10, 'Chapter 10: Accounts, Records, Payment of Tax and Returns'),
  (61, 5, 4, 'Chapter 4: Overheads: Absorption Costing Method'),
  (62, 5, 5, 'Chapter 5: Activity Based Costing (ABC)'),
  (63, 5, 6, 'Chapter 6: Cost Sheet'),
  (64, 5, 7, 'Chapter 7: Cost Accounting Systems (Integrated & Non-Integrated)'),
  (65, 5, 8, 'Chapter 8: Unit & Batch Costing, Job Costing, Contract Costing'),
  (66, 5, 9, 'Chapter 9: Process Costing & Joint Products / By-Products'),
  (67, 5, 10, 'Chapter 10: Service / Operating Costing'),
  (68, 5, 11, 'Chapter 11: Standard Costing and Variance Analysis'),
  (69, 5, 12, 'Chapter 12: Marginal Costing and CVP Analysis'),
  (70, 5, 13, 'Chapter 13: Budget and Budgetary Control'),
  (71, 6, 8, 'Chapter 8: Special Audit & Joint Audit (SA 299, SA 610)'),
  (72, 6, 9, 'Chapter 9: Audit of Companies (Sec 139 to 148 of Companies Act, 2013)'),
  (73, 6, 10, 'Chapter 10: Audit of Banks'),
  (74, 6, 11, 'Chapter 11: Ethics and Terms of Audit Engagements'),
  (75, 7, 3, 'Chapter 3: Capital Budgeting & Working Capital Decisions'),
  (76, 7, 4, 'Chapter 4: Cost of Capital (Ke, Kd, Kp, WACC)'),
  (77, 7, 5, 'Chapter 5: Financing Decisions - Capital Structure'),
  (78, 7, 6, 'Chapter 6: Financing Decisions - Leverages (DOL, DFL, DCL)'),
  (79, 7, 7, 'Chapter 7: Investment Decisions - Capital Budgeting (NPV, PI, IRR)'),
  (80, 7, 8, 'Chapter 8: Dividend Decisions'),
  (81, 7, 9, 'Chapter 9: Management of Working Capital'),
  (82, 8, 2, 'Chapter 2: Strategic Portfolio Matrices & Frameworks'),
  (83, 8, 3, 'Chapter 3: Strategic Implementation & Lewin''s Change'),
  (84, 8, 4, 'Chapter 4: Strategic Choices: Portfolio Analysis (BCG Matrix, Ansoff Grid)'),
  (85, 8, 5, 'Chapter 5: Strategy Implementation and Control'),
  (86, 4, 15, 'Chapter 15: Returns & Annual Exemption (Sec 37-44)');
select setval(pg_get_serial_sequence('chapters','id'), (select max(id) from chapters));

commit;
