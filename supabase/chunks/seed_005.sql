-- =============================================================================
-- ArthaRecall seed — 005  |  Sections 516-678
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Sections 516..678
insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,
                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                       exam_priority, source_verified, item_type, mnemonic, sort_order,
                       bare_act_text, is_amended, amendment_note, decoder_text,
                       examples_text, exam_angle, created_at, updated_at) values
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
C', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (549, 9, 'Sec 74', 'assets.', 'Income-tax Act, 2025', '2026-27', null, 74.	(1) Irrespective of anything contained in section 2(101), for a capital asset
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
durin, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 94, '74.	(1) Irrespective of anything contained in section 2(101), for a capital asset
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
Special provision for cost of acquisition in case of depreciable asset.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (550, 9, 'Sec 75', 'Special provision for cost of acquisition in case of depreciable asset.', 'Income-tax Act, 2025', '2026-27', null, 75.	If depreciation has been obtained under section 33(2)for a capital asset in any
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
  (551, 9, 'Sec 76', 'Debenture.', 'Income-tax Act, 2025', '2026-27', null, 76.	(1) Irrespective of anything contained in section 2(101) or section 72, the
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
Special provision for computation of capital gains in case of slump sale.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (552, 9, 'Sec 77', 'Special provision for computation of capital gains in case of slump sale.', 'Income-tax Act, 2025', '2026-27', null, 77.	(1) Any profits or gains arising from the slump sale effected in the tax year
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
cost of acquisition and the cost of improvement for s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 100, '77.	(1) Any profits or gains arising from the slump sale effected in the tax year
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
Special provision for full value of consideration in certain cases.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (553, 9, 'Sec 79', 'than quoted share.', 'Income-tax Act, 2025', '2026-27', null, 79.	(1) If the consideration received or accruing from the transfer of a capital
asset, being share of a company other than a quoted share, is less than the fair
market value of such share determined in the manner as may be prescribed, the
value so determined shall be deemed to be the full value of consideration received
or accruing as a result of such transfer for the purposes of section 72.
(2) The provisions of sub-section (1) shall not apply to any consideration received
or accruing as a result of transfer by such class of persons and subject to such con­
ditions, as may be prescribed.
(3) For the purposes of this section, the expression “quoted share” means the share
quoted on any recognised stock exchange with regularity from time to time, where
the quotation of such share is based o, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 102, '79.	(1) If the consideration received or accruing from the transfer of a capital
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
Fair market value deemed to be full value of consideration in certain cases.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (554, 9, 'Sec 80', 'Fair market value deemed to be full value of consideration in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 80.	If the consideration received or accruing from the transfer of a capital asset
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
  (555, 9, 'Sec 81', 'Advance money received.', 'Income-tax Act, 2025', '2026-27', null, 81.	Where any capital asset was, on any previous occasion, the subject of nego-
tiations for its transfer, any advance or other money received and retained by
the assessee in respect of such negotiations—
(a)	shall be deducted from the cost for which the asset was acquired or
the written down value or the fair market value, as the case may be, in
computing the cost of acquisition;
(b)	shall not be deducted from the said cost, where such advance or other
money has been included in the total income of the assessee for any
tax year as per the provisions of section 92(2)(h) of this Act or section
56(2)(ix) of the Income-tax Act, 1961 (43 of 1961).
Profit on sale of property used for residence., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 106, '81.	Where any capital asset was, on any previous occasion, the subject of nego-
tiations for its transfer, any advance or other money received and retained by
the assessee in respect of such negotiations—
(a)	shall be deducted from the cost for which the asset was acquired or
the written down value or the fair market value, as the case may be, in
computing the cost of acquisition;
(b)	shall not be deducted from the said cost, where such advance or other
money has been included in the total income of the assessee for any
tax year as per the provisions of section 92(2)(h) of this Act or section
56(2)(ix) of the Income-tax Act, 1961 (43 of 1961).
Profit on sale of property used for residence.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (556, 9, 'Sec 83', 'charged in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 83.	(1) Where an assessee, being an individual or a Hindu undivided family,—
(a)	has capital gains arising from the transfer of a capital asset, being land,
which was used by the assessee or his parent, or the Hindu undivided
family for agricultural purposes (original asset), in two years immediately
preceding the date of transfer; and
(b)	has, within two years after that date, purchased any other land for being
used for agricultural purposes (new asset),
then, instead of the capital gains being charged to income-tax as income of the tax
year in which the transfer took place, it shall be dealt with as follows:—
(i)	if the capital gains exceed the cost of the new asset, such excess shall be
charged under section 67, and for computing any capital gains arising
from the transfer of the new as, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 108, '83.	(1) Where an assessee, being an individual or a Hindu undivided family,—
(a)	has capital gains arising from the transfer of a capital asset, being land,
which was used by the assessee or his parent, or the Hindu undivided
family for agricultural purposes (original asset), in two years immediately
preceding the date of transfer; and
(b)	has, within two years after that date, purchased any other land for being
used for agricultural purposes (new asset),
then, instead of the capital gains being charged to income-tax as income of the tax
year in which the transfer took place, it shall be dealt with as follows:—
(i)	if the capital gains exceed the cost of the new asset, such excess shall be
charged under section 67, and for computing any capital gains arising
from the transfer of the new asset within three years of its purchase, the
cost shall be nil; or
(ii)	if the capital gains is equal to or less than the cost of the new asset, no
capital gains shall be charged under section 67, and for computing any
capital gains arising from the transfer of the new asset within three years
of its purchase, the cost shall be reduced by the amount of the capital
gains.
(2) If the capital gains referred to in sub-section (1) is not utilised by the assessee to
purchase the new asset before filing the return of income under section 263, then—
(a)	the unutilised amount shall be deposited in a specified bank or institution
and utilised as per the scheme notified by the Central Government;
(b)	such deposit shall be made before the filing of the return and not later
than the due date applicable in the case of the assessee for filing the
return of income under section 263(1); and
(c)	the proof of deposit shall be submitted along with such return.
(3) For the purposes of sub-section (1), the amount already utilised for purchasing
the new asset together with the deposited amount under sub-section (2), shall be
deemed to be the cost of the new asset.
(4) If the amount deposited under sub-section (2) is not fully utilised for purchase
of the new asset within the period specified in sub-section (1), then,—
(a)	the unutilised amount shall be charged under section 67 as the income
of the tax year in which two years from the date of the transfer of the
original asset expires; and
(b)	the assessee shall be entitled to withdraw such unutilised amount in
accordance with the scheme referred to in sub-section (2).
Capital gains on compulsory acquisition of lands and buildings not to be
charged in certain cases.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (557, 9, 'Sec 84', 'charged in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 84.	(1) Where an assessee has—
(a)	capital gains arising from the transfer by way of compulsory acquisition
under any law, of a capital asset being land or building or any right in
land or building, forming part of an industrial undertaking belonging to
him, which was being used by the assessee for the business of the said
undertaking in the two years immediately preceding the date of transfer
(original asset); and
(b)	within three years after that date, purchased any other land or building or
any right in any other land or building or constructed any other building
for shifting or re-establishing the said undertaking or setting up another
industrial undertaking (new asset),
then, instead of the capital gain being charged to income-tax as income of the tax
year in which the transfer took p, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 110, '84.	(1) Where an assessee has—
(a)	capital gains arising from the transfer by way of compulsory acquisition
under any law, of a capital asset being land or building or any right in
land or building, forming part of an industrial undertaking belonging to
him, which was being used by the assessee for the business of the said
undertaking in the two years immediately preceding the date of transfer
(original asset); and
(b)	within three years after that date, purchased any other land or building or
any right in any other land or building or constructed any other building
for shifting or re-establishing the said undertaking or setting up another
industrial undertaking (new asset),
then, instead of the capital gain being charged to income-tax as income of the tax
year in which the transfer took place, it shall be dealt with as follows:—
(i)	if the capital gains exceeds the cost of new asset, such excess shall be
charged under section 67, and for computing any capital gains arising
from the transfer of the new asset within three years of its purchase or
construction, the cost shall be nil; or
(ii)	if the capital gains is equal to or less than the cost of new asset, no capital
gains shall be charged under section 67 and for computing capital gains
from the transfer of the new asset within three years of its purchase or
construction, the cost shall be reduced by the amount of the capital gains.
(2) If the capital gains referred to in sub-section (1) is not utilised by the assessee to
purchase the new asset before filing the return of income under section 263, then—
(a)	the unutilised amount shall be deposited in a specified bank or institution
and utilised as per the scheme notified by the Central Government;
(b)	such deposit shall be made before the filing of the return not later than
the due date applicable in the case of the assessee for filing the return
of income under section 263(1); and
(c)	the proof of deposit shall be submitted along with such return.
(3) For the purposes of sub-section (1), the amount already utilised for purchas-
ing or constructing the new asset together with the deposited amount under sub-
section (2), shall be deemed to be the cost of the new asset.
(4) If the amount deposited under sub-section (2) is not fully utilised for the purchase
or construction of the new asset within the period specified in sub-section (1), then,—
(a)	the unutilised amount shall be charged under section 67 as the income
of the tax year in which three years from the date of the transfer of the
original asset expires; and
(b)	the assessee shall be entitled to withdraw such unutilised amount in
accordance with the scheme referred to in sub-section (2).
Capital gains not to be charged on investment in certain bonds.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (558, 9, 'Sec 87', 'undertaking from urban area.', 'Income-tax Act, 2025', '2026-27', null, 87.	(1) If the assessee has—
(a)	capital gains arising from the transfer of capital asset, being machinery
or plant or building or land or any rights in building or land used for the
business of an industrial undertaking situated in an urban area, effected
in the case of shifting of an industrial undertaking situated in an urban
area (original asset) to any area [other than an urban area (new area)];
and
(b)	within one year before or three years after the date of such transfer,—
(i)	purchased new machinery or plant for business of the industrial
undertaking in the new area;
(ii)	acquired building or land or constructed building for his business
in the said area;
(iii)	shifted the original asset and transferred the establishment of such
undertaking to such area; and
(iv)	incurred expenses o, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 112, '87.	(1) If the assessee has—
(a)	capital gains arising from the transfer of capital asset, being machinery
or plant or building or land or any rights in building or land used for the
business of an industrial undertaking situated in an urban area, effected
in the case of shifting of an industrial undertaking situated in an urban
area (original asset) to any area [other than an urban area (new area)];
and
(b)	within one year before or three years after the date of such transfer,—
(i)	purchased new machinery or plant for business of the industrial
undertaking in the new area;
(ii)	acquired building or land or constructed building for his business
in the said area;
(iii)	shifted the original asset and transferred the establishment of such
undertaking to such area; and
(iv)	incurred expenses on such other purpose as specified in a scheme
notified by the Central Government for this section,
then, instead of the capital gains being charged to income-tax as income of the tax
year in which the transfer took place, it shall be dealt with as follows:—
(A)	if the cost and expenses incurred on all or any of the purposes mentioned
in sub-clauses (i) to (iv) referred to as “new asset”,—
(I)	is less than the capital gains, the difference shall be charged under
section 67 as the income of the tax year; or
(II)	is equal to or more than the capital gain, no capital gain shall be
charged under section 67; and
(B)	for computing any capital gain arising from transfer of the new asset
within three years of its being purchased, acquired, constructed or
transferred, the cost shall be nil in case of sub-clause (A)(II) or shall be
reduced by the amount of the capital gain in case of sub-clause (A)(I).
(2) If the capital gain is not used by the assessee for the new asset within one year
before the date of transfer of the original asset, or before filing the return of income
under section 263, then—
(a)	the unutilised amount shall be deposited in a specified bank or institution
and utilised as per the scheme notified by the Central Government;
(b)	such deposit shall be made before the filing of the return and not later
than the due date applicable in the case of the assessee for filing the
return of income under section 263(1); and
(c)	the proof of deposit shall be submitted along with such return.
(3) For the purposes of sub-section (1), the amount already utilised for purchasing
or constructing the new asset together with the deposited amount under sub-section
(2) shall be deemed to be the cost of the new asset.
(4) If the amount deposited under sub-section (2) is not wholly or partly utilised for
the new asset within the period specified in sub-section (1), then,—
(a)	the unutilised amount shall be charged under section 67 as the income
of the tax year in which the period of three years from the date of the
transfer of the original asset expires; and
(b)	the assessee shall be entitled to withdraw such unutilised amount in
accordance with the scheme referred to in sub-section (2).
(5) For the purposes of this section, the expression “urban area” means any area
within the limits of a municipal corporation or municipality, declared to be an urban
area by the Central Government for the purposes of this section, having regard to—
(a)	the population;
(b)	concentration of industries; and
(c)	need for proper planning of the area and other relevant factors.
Exemption of capital gains on transfer of assets in cases of shifting of industrial
undertaking from urban area to any Special Economic Zone.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (559, 9, 'Sec 88', 'undertaking from urban area to any Special Economic Zone.', 'Income-tax Act, 2025', '2026-27', null, 88.	(1) Irrespective of anything contained in section 87, if the assessee has—
(a)	capital gains arising from the transfer of a capital asset, being machin­
ery or plant or building or land or any rights in building or land used
for the business of an industrial undertaking situated in an urban area,
effected in the course of or in consequence of shifting of such industrial
undertaking (original asset) to any Special Economic Zone in any urban
or any other area; and
(b)	has within one year before or three years after the date of such transfer,—
(i)	purchased machinery or plant for the business of the industrial
undertaking in such Special Economic Zone;
(ii)	acquired building or land or constructed building for his business
in such Special Economic Zone;
(iii)	shifted the original asset an, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 114, '88.	(1) Irrespective of anything contained in section 87, if the assessee has—
(a)	capital gains arising from the transfer of a capital asset, being machin­
ery or plant or building or land or any rights in building or land used
for the business of an industrial undertaking situated in an urban area,
effected in the course of or in consequence of shifting of such industrial
undertaking (original asset) to any Special Economic Zone in any urban
or any other area; and
(b)	has within one year before or three years after the date of such transfer,—
(i)	purchased machinery or plant for the business of the industrial
undertaking in such Special Economic Zone;
(ii)	acquired building or land or constructed building for his business
in such Special Economic Zone;
(iii)	shifted the original asset and transferred the establishment of such
undertaking to such Special Economic Zone; and
(iv)	incurred expenses on such other purposes specified by a scheme
notified by the Central Government in this behalf,
then, instead of capital gain being charged to income-tax as income of the tax year
in which the transfer took place, it shall be dealt with as follows:—
(A)	if the cost and expenses incurred in on all or any of the purposes men­
tioned sub-clauses (i) to (iv) referred to as “new asset”,—
(I)	is less than the capital gains, the difference shall be charged under
section 67 as the income of the tax year; or
(II)	is equal to or more than the capital gains, no capital gain shall be
charged under section 67;
(B)	for computing any capital gain arising from transfer of the new asset
within three years of its being purchased, acquired, constructed or
transferred, the cost shall be nil in case of sub-clause (A)(II), or shall be
reduced by the amount of the capital gain in case of sub-clause (A)(I).
(2) If the capital gain referred to in sub-section (1) is not utilised by the assessee
for the new asset within one year before the transfer of the original asset, or before
filing the return of income under section 263, then,—
(a)	the unutilised amount shall be deposited in a specified bank or institution
and utilised as per the scheme notified by the Central Government;
(b)	such deposit shall be made before the filing of the return and not later
than the due date applicable in the case of the assessee for filing the
return of income under section 263(1); and
(c)	the proof of deposit shall be submitted along with such return.
(3) For the purposes of sub-section (1), the amount already utilised for purchasing
or constructing the new asset together with the deposited amount under sub-section
(2) shall be deemed to be the cost of the new asset.
(4) If the amount deposited under sub-section (2) is not wholly or partly utilised for
the new asset within the period specified in sub-section (1), then,—
(a)	the unutilised amount shall be charged under section 67 as the income
of the tax year in which the period of three years from the date of the
transfer of the original asset expires; and
(b)	the assessee shall be entitled to withdraw such unutilised amount in
accordance with the scheme referred to in sub-section (2).
(5) For the purpose of this section, the expression “urban area” shall have the mean­
ing assigned to it in section 87.
Extension of time for acquiring new asset or depositing or investing amount
of capital gains.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (560, 9, 'Sec 89', 'of capital gains.', 'Income-tax Act, 2025', '2026-27', null, 89.	Irrespective of anything contained in sections 82, 83, 84, 85 and 86,—
(a)	if the transfer of the original asset mentioned in those sections is by way
of compulsory acquisition under any law; and
(b)	if the compensation awarded for such acquisition is not received by the
assessee on the date of transfer, then, the period available to him under
those sections for acquisition of the new asset or investment or deposit
of capital gain in specified bank or institution shall be reckoned from
the date of receipt of compensation.
Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 116, '89.	Irrespective of anything contained in sections 82, 83, 84, 85 and 86,—
(a)	if the transfer of the original asset mentioned in those sections is by way
of compulsory acquisition under any law; and
(b)	if the compensation awarded for such acquisition is not received by the
assessee on the date of transfer, then, the period available to him under
those sections for acquisition of the new asset or investment or deposit
of capital gain in specified bank or institution shall be reckoned from
the date of receipt of compensation.
Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (561, 9, 'Sec 90', 'Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”.', 'Income-tax Act, 2025', '2026-27', null, 90.	(1) For the purposes of sections 72 and 73, “cost of improvement”,—
(a)	in relation to a capital asset being goodwill or any intangible asset of a
business, or a right to manufacture, produce or process any article or
thing, or right to carry on any business or profession, or any other right,
shall be taken to be nil; and
(b)	in relation to any other capital asset,—
(i)	if the capital asset became the property of the previous owner or
the assessee before the 1st April, 2001, means all expenditure of
a capital nature incurred on or after the said date in making any
additions or alterations to the capital asset by the previous owner
or the assessee; and
(ii)	in any other case, means all expenditure of a capital nature incurred
in making any additions or alterations to the capital asset b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 118, '90.	(1) For the purposes of sections 72 and 73, “cost of improvement”,—
(a)	in relation to a capital asset being goodwill or any intangible asset of a
business, or a right to manufacture, produce or process any article or
thing, or right to carry on any business or profession, or any other right,
shall be taken to be nil; and
(b)	in relation to any other capital asset,—
(i)	if the capital asset became the property of the previous owner or
the assessee before the 1st April, 2001, means all expenditure of
a capital nature incurred on or after the said date in making any
additions or alterations to the capital asset by the previous owner
or the assessee; and
(ii)	in any other case, means all expenditure of a capital nature incurred
in making any additions or alterations to the capital asset by the
assessee after it became his property, and, where the capital asset
became the property of the assessee by any of the modes specified
in section 73 (Table: Sl. No. 1), by the previous owner.
(2) For the purposes of sub-section (1)(b), the cost of improvement does not include
any expenditure which is deductible in computing the income chargeable under the
head “Income from house property”, “Profits and gains of business or profession”
or “Income from other sources”.
(3) For the purposes of sections 72 and 73, “cost of acquisition” of a capital
asset (being goodwill of a business or profession, or a trade mark or brand name
associated with a business or profession, or any other intangible asset, or a right
to manufacture, produce or process any article or thing, or a right to carry on any
business or profession, or tenancy rights, or stage carriage permits, or loom hours,
or any other right) means—
(a)	the purchase price, if acquisition of such asset by the assessee is by
purchase from the previous owner; and
(b)	the purchase price for the previous owner, in the case covered in section
73 (Table: Sl. No. 1), where such asset was acquired by purchase by
the previous owner as defined in sub-section (2) of the said section; and
(c)	nil, in any other case.
(4) For the purposes of sub-section (3)(a) or (b), if—
(a)	the capital asset is goodwill of a business or profession; and
(b)	the assessee has obtained a deduction on account of depreciation
under section 32(1) of the Income-tax Act, 1961 (43 of 1961) in a tax year
preceding the tax year commencing on the 1st April, 2020,
then the total amount of depreciation obtained before the tax year commencing on
the 1st April, 2020 shall be reduced from the amount of purchase price.
(5) For the purposes of sections 72 and 73, and subject to the provisions of sub-
section (9)(a) and (b), “cost of acquisition” shall be as per sub-section (6), in a case
where, by virtue of holding a capital asset, being a share or any other security, within
the meaning of section 2(h) of the Securities Contracts (Regulation) Act, 1956 (42
of 1956) (herein referred to as the financial asset), the assessee—
(a)	becomes entitled to subscribe to any additional financial asset; or
(b)	is allotted any additional financial asset without any payment.
(6) In a case referred to in sub-section (5), “cost of acquisition”, in relation to—
(a)	the original financial asset, on the basis of which the assessee becomes
entitled to any additional financial asset, means the amount actually
paid for acquiring the original financial asset;
(b)	any right to renounce the said entitlement to subscribe to the financial
asset, when such right is renounced by the assessee in favour of any
person, shall be taken to be nil in the case of such assessee;
(c)	the financial asset, to which the assessee has subscribed on the basis of
the said entitlement, means the amount actually paid by him for acquiring
such asset;
(d)	the financial asset allotted to the assessee without any payment and on
the basis of holding of any other financial asset, shall be taken to be nil;
and
(e)	any financial asset purchased by any person in whose favour the right
to subscribe to such asset has been renounced, means the total amount
of the purchase price paid by him to the person renouncing such right
and the amount paid by him to the company or institution, for acquiring
such financial asset.
(7) For the purposes of sections 72 and 73, “cost of acquisition”, subject to
sub-section (9)(a) and (b), in relation to a long-term capital asset, being an equity
share in a company or a unit of an equity oriented fund or a unit of a business trust
referred to in section 198, acquired before the 1st February, 2018, shall be higher of—
(a)	the cost of acquisition of such asset; and
(b)	lower of—
(i)	the fair market value of such asset; and
(ii)	the full value of consideration received or accruing as a result of
the transfer of the capital asset.
(8) For the purposes of sub-section (7),—
(a)	“Cost Inflation Index”, shall have the meaning assigned to it in section
72(8)(a);
(b)	“fair market value” means,—
(i)	in a case where the capital asset is listed on any recognised stock
exchange as on the 31st January, 2018, the highest price of the
capital asset quoted on such exchange on that date;
(ii)	in a case where there is no trading in such asset on such exchange
on the 31st January, 2018, as mentioned in sub-clause (i) the high­
est price of such asset on such exchange on a date immediately
preceding the 31st January, 2018 when such asset was traded on
such exchange shall be the fair market value;
(iii)	if the capital asset is a unit which is not listed on a recognised stock
exchange as on the 31st January, 2018, the net asset value of such
unit as on that date;
(iv)	if the capital asset is an equity share in a company which is—
(A)	not listed on a recognised stock exchange as on the 31st Janu­
ary, 2018 but listed on such exchange on the date of transfer;
(B)	not listed on a recognised stock exchange as on the 31st Jan­
uary, 2018, or which became the property of the assessee in
consideration of share which is not listed on such exchange as
on the 31st January, 2018 by way of transaction not regarded
as transfer mentioned in section 70, but listed on such excha-
nge subsequent to the date of transfer (where such transfer is
in respect of sale of unlisted equity shares under an offer for
sale to the public included in an initial public offer);
(C)	listed on a recognised stock exchange on the date of transfer
and which became the property of the assessee in consideration
of share which is not listed on such exchange as on the 31st
January, 2
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (562, 9, 'Sec 91', 'Reference to Valuation Officer.', 'Income-tax Act, 2025', '2026-27', null, 91.	(1) For ascertaining the fair market value of a capital asset for this
Chapter, the Assessing Officer may refer the valuation of the capital asset to a
Valuation Officer,—
(a)	if the value of the asset claimed by the assessee is as per the estimate by
a registered valuer, but the Assessing Officer is of the opinion that the
value so claimed is at variance with its fair market value;
(b)	in any other case, if the Assessing Officer is of the opinion that—
(i)	the fair market value of the asset exceeds the value claimed by
the assessee by more than the percentage of value of such asset or
amount, as may be prescribed; or
(ii)	having regard to the nature of the asset and other relevant circum­
stances, it is necessary so to do.
(2) The provisions of section 269(3) to (8) shall, with necess, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 120, '91.	(1) For ascertaining the fair market value of a capital asset for this
Chapter, the Assessing Officer may refer the valuation of the capital asset to a
Valuation Officer,—
(a)	if the value of the asset claimed by the assessee is as per the estimate by
a registered valuer, but the Assessing Officer is of the opinion that the
value so claimed is at variance with its fair market value;
(b)	in any other case, if the Assessing Officer is of the opinion that—
(i)	the fair market value of the asset exceeds the value claimed by
the assessee by more than the percentage of value of such asset or
amount, as may be prescribed; or
(ii)	having regard to the nature of the asset and other relevant circum­
stances, it is necessary so to do.
(2) The provisions of section 269(3) to (8) shall, with necessary modifications,
apply in relation to such reference made under sub-section (1).
F.—Income from other sources
Income from other sources.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (563, 10, 'Sec 93', 'Deductions.', 'Income-tax Act, 2025', '2026-27', null, 93.	(1) The income chargeable under the head “Income from other sources”
shall be computed after making the following deductions:—
10b[(a)	for interest on securities, any reasonable sum paid as commission or
remuneration to a banker or any other person for the purpose of realising
such interest on behalf of the assessee;]
(b)	for income of the nature referred to in section 92(2)(c), so far as may be,
an amount as per section 29(1)(e);
(c)	for income of the nature referred to in section 92(2)(f) and (g), so far
as may be, an amount as per section 28(1)(a), (b), (d), section 33, and
subject to the provisions of section 28(2);
(d)	for income in the nature of family pension (a regular monthly amount
payable by the employer to a family member of an employee upon the
death of such employee),—
(i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '93.	(1) The income chargeable under the head “Income from other sources”
shall be computed after making the following deductions:—
10b[(a)	for interest on securities, any reasonable sum paid as commission or
remuneration to a banker or any other person for the purpose of realising
such interest on behalf of the assessee;]
(b)	for income of the nature referred to in section 92(2)(c), so far as may be,
an amount as per section 29(1)(e);
(c)	for income of the nature referred to in section 92(2)(f) and (g), so far
as may be, an amount as per section 28(1)(a), (b), (d), section 33, and
subject to the provisions of section 28(2);
(d)	for income in the nature of family pension (a regular monthly amount
payable by the employer to a family member of an employee upon the
death of such employee),—
(i)	an amount equal to one-third of such income or ` 25000, whichever
is less, where income-tax is computed under section 202(1); and
(ii)	an amount equal to one-third of such income or ` 15000, whichever
is less, in any other case;
10b.	Substituted by the Finance Act, 2026, w.e.f. 1-4-2026. Prior to its substitution, clause (a)
read as under :
“(a)	for dividends [excluding those referred to in section 2(40)(f)] or interest on securi­
ties, any reasonable sum paid as commission or remuneration to a banker or any
other person for the purpose of realising such dividend or interest on behalf of the
assessee;”
(e)	any other expenditure (not being in the nature of capital expenditure)
laid out or expended wholly and exclusively for making or earning such
income;
(f)	for income of the nature referred to in section 92(2)(i), an amount equal
to 50% of such income and no other deduction shall be allowed under
this section;
(g)	for income in the nature of commutation of pension received from a
fund as specified in Schedule VII (Table: Sl. No. 3), the entire amount;
(h)	for income in the nature of gratuity as referred in section 19(2)(g), re­
ceived on the death of the employee, the entire amount.
10c[(2) Irrespective of anything contained in sub-section (1), in respect of any dividend
income or income from units of a Mutual Fund specified under Schedule VII (Table:
Sl. No. 20 or 21) or income from units of a specified company as referred to in section
2(h) of the Unit Trust of India (Transfer of Undertaking and Repeal) Act, 2002 (58 of
2002), no deduction shall be allowed.]
Amounts not deductible.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (564, 10, 'Sec 94', 'Amounts not deductible.', 'Income-tax Act, 2025', '2026-27', null, 94.	(1) Irrespective of anything contained in section 93, the following amounts
shall not be deductible in computing the income of any assessee chargeable
under the head “Income from other sources”:—
(a)	any personal expenses of the assessee; or
(b)	any interest chargeable under this Act, payable outside India, on which
tax has not been paid or deducted under Chapter XIX-B; or
(c)	any payment chargeable under the head “Salaries”, if it is payable outside
India, unless tax has been paid or deducted under Chapter XIX-B.
(2) The provisions of sections 29, 35(b)(i), and 36 shall apply in computing the
income chargeable under the head “Income from other sources” as they apply in
computing the income chargeable under the head “Profits and gains of business
or profession”.
(3) For an assessee, be, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, '94.	(1) Irrespective of anything contained in section 93, the following amounts
shall not be deductible in computing the income of any assessee chargeable
under the head “Income from other sources”:—
(a)	any personal expenses of the assessee; or
(b)	any interest chargeable under this Act, payable outside India, on which
tax has not been paid or deducted under Chapter XIX-B; or
(c)	any payment chargeable under the head “Salaries”, if it is payable outside
India, unless tax has been paid or deducted under Chapter XIX-B.
(2) The provisions of sections 29, 35(b)(i), and 36 shall apply in computing the
income chargeable under the head “Income from other sources” as they apply in
computing the income chargeable under the head “Profits and gains of business
or profession”.
(3) For an assessee, being a foreign company, the provisions of section 59 shall apply
in computing the income chargeable under the head “Income from other sources”,
as they apply in computing the income chargeable under the head “Profits and gains
of business or profession”.
10c.	Substituted by the Finance Act, 2026, w.e.f. 1-4-2026. Prior to its substitution, sub-section
(2) read as under :
“(2) In respect of—
(a)	dividend income of the nature referred to in section 2(40)(f), no deduction shall be
allowed;
(b)	any other dividend income [other than in clause (a)], or income from units of a
Mutual Fund specified under Schedule VII (Table: Sl. No. 20 or 21) or income
from units of a specified company as referred to in section 2(h) of the Unit Trust of
India (Transfer of Undertaking and Repeal) Act, 2002 (58 of 2002), only deduction
allowed shall be interest expense which, for any tax year, shall be limited to 20% of
such income (included in the total income for that year, without deduction under
this section).”
(4) In computing the income from winnings from lotteries, crossword puzzles, races
including horse races, card games and other games of any sort, or from gambling
or betting of any form or nature, no deduction for any expenditure or allowance
related to such income shall be allowed under this Act.
(5) Sub-section (4) shall not apply in computing the income of an assessee, being the
owner of horses maintained for running in horse races, from the activity of owning
and maintaining such horses.
(6) For the purposes of this section, the expression “horse race” means a horse race
upon which wagering or betting may be lawfully made.
Profits chargeable to tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (565, 10, 'Sec 95', 'Profits chargeable to tax.', 'Income-tax Act, 2025', '2026-27', null, 95.	The provision of section 38(1), (2), (3) and (4) shall apply in computing the
income of an assessee under section 92, as they apply in computing the income
of an assessee under the head “Profits and gains of business or profession”.
CHAPTER V
INCOME OF OTHER PERSONS INCLUDED
IN TOTAL INCOME OF ASSESSEE
Transfer of income without transfer of assets., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '95.	The provision of section 38(1), (2), (3) and (4) shall apply in computing the
income of an assessee under section 92, as they apply in computing the income
of an assessee under the head “Profits and gains of business or profession”.
CHAPTER V
INCOME OF OTHER PERSONS INCLUDED
IN TOTAL INCOME OF ASSESSEE
Transfer of income without transfer of assets.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (566, 11, 'Sec 96', 'Transfer of income without transfer of assets.', 'Income-tax Act, 2025', '2026-27', null, 96.	All income arising to any person by virtue of a transfer,—
(a)	whether revocable or not, and whether effected before or after the com­
mencement of this Act; and
(b)	where there is no transfer of assets from which such income arises,
shall be chargeable to income-tax as the income of the transferor and shall be
included in his total income.
Chargeability of income in transfer of assets., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '96.	All income arising to any person by virtue of a transfer,—
(a)	whether revocable or not, and whether effected before or after the com­
mencement of this Act; and
(b)	where there is no transfer of assets from which such income arises,
shall be chargeable to income-tax as the income of the transferor and shall be
included in his total income.
Chargeability of income in transfer of assets.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (567, 11, 'Sec 97', 'Chargeability of income in transfer of assets.', 'Income-tax Act, 2025', '2026-27', null, 97.	(1) All income arising to any person by virtue of a revocable transfer of assets
shall be chargeable to income-tax as income of the transferor and shall be
included in his total income.
(2) The provisions of sub-section (1) shall not apply,—
(a)	where a transfer is by way of trust which is not revocable during the life­
time of the beneficiary and in case of any other transfer, is not revocable
during the lifetime of the transferee; and
(b)	the transferor does not derive any direct or indirect benefit from such
income in cases referred to in clause (a).
(3) Irrespective of the provisions of sub-section (2), all income arising to any per­
son by virtue of such transfer shall be chargeable to income-tax as income of the
transferor as and when the power to revoke such transfer arises, and, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, '97.	(1) All income arising to any person by virtue of a revocable transfer of assets
shall be chargeable to income-tax as income of the transferor and shall be
included in his total income.
(2) The provisions of sub-section (1) shall not apply,—
(a)	where a transfer is by way of trust which is not revocable during the life­
time of the beneficiary and in case of any other transfer, is not revocable
during the lifetime of the transferee; and
(b)	the transferor does not derive any direct or indirect benefit from such
income in cases referred to in clause (a).
(3) Irrespective of the provisions of sub-section (2), all income arising to any per­
son by virtue of such transfer shall be chargeable to income-tax as income of the
transferor as and when the power to revoke such transfer arises, and shall then be
included in his total income.
“Transfer” and “revocable transfer” defined.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (568, 11, 'Sec 98', '“Transfer” and “revocable transfer” defined.', 'Income-tax Act, 2025', '2026-27', null, 98.	For the purposes of sections 96 and 97, and this section,—
(a)	“transfer” includes any settlement, trust, covenant, agreement or
arrangement;
(b)	a transfer shall be deemed to be revocable, if—
(i)	it contains any provision for the direct or indirect re-transfer of the
whole or any part of the income or assets to the transferor; or
(ii)	it, in any way, gives the transferor a right to re-assume power directly
or indirectly over the whole or any part of the income or assets.
Income of individual to include income of spouse, minor child, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '98.	For the purposes of sections 96 and 97, and this section,—
(a)	“transfer” includes any settlement, trust, covenant, agreement or
arrangement;
(b)	a transfer shall be deemed to be revocable, if—
(i)	it contains any provision for the direct or indirect re-transfer of the
whole or any part of the income or assets to the transferor; or
(ii)	it, in any way, gives the transferor a right to re-assume power directly
or indirectly over the whole or any part of the income or assets.
Income of individual to include income of spouse, minor child, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (569, 11, 'Sec 100', 'Liability of person in respect of income included in income of another person.', 'Income-tax Act, 2025', '2026-27', null, 100. Where, income of a person, other than the assessee, arising from any
asset, or income from membership of a firm, is included in the total income of
the assessee under this Chapter or under section 25(a), then, irrespective of anything
to the contrary contained in any other law in force,—
(a)	such person, in whose name such asset stands, or who is a member of the
firm, shall be liable to pay, that portion of the tax levied on the assessee
which is attributable to the income so included, upon service of notice
of demand by the Assessing Officer in this behalf;
(b)	where any such asset is held jointly by more than one person, they shall
be jointly and severally liable to pay such tax; and
(c)	the provisions of Chapter XIX-D shall apply accordingly.
CHAPTER VI
AGGREGATION OF INCOME
Total , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, '100. Where, income of a person, other than the assessee, arising from any
asset, or income from membership of a firm, is included in the total income of
the assessee under this Chapter or under section 25(a), then, irrespective of anything
to the contrary contained in any other law in force,—
(a)	such person, in whose name such asset stands, or who is a member of the
firm, shall be liable to pay, that portion of the tax levied on the assessee
which is attributable to the income so included, upon service of notice
of demand by the Assessing Officer in this behalf;
(b)	where any such asset is held jointly by more than one person, they shall
be jointly and severally liable to pay such tax; and
(c)	the provisions of Chapter XIX-D shall apply accordingly.
CHAPTER VI
AGGREGATION OF INCOME
Total income.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (570, 11, 'Sec 101', 'Total income.', 'Income-tax Act, 2025', '2026-27', null, 101. In computing the total income of an assessee, there shall be included all income
on which no income-tax is payable under Chapter XVII-A4.
Unexplained credits., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '101. In computing the total income of an assessee, there shall be included all income
on which no income-tax is payable under Chapter XVII-A4.
Unexplained credits.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (571, 11, 'Sec 102', 'Unexplained credits.', 'Income-tax Act, 2025', '2026-27', null, 102.(1) Where any sum is found credited in the books of an assessee
maintained for any tax year, and—
(a)	the assessee offers no explanation about the nature and source of such
credit; or
(b)	the explanation offered about the nature and source of such credit by
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the sum so credited shall be charged to income-tax as income of the assessee
of that tax year.
(2) For the purposes of sub-section (1), where the sum so credited consists of loan
or borrowing or any such amount, by whatever name called, the explanation offered
by such assessee shall be deemed to be not satisfactory, unless,—
(a)	the person in whose name such credit is recorded in the books of such
assessee also offers an explanation about the nature and sour, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 14, '102.(1) Where any sum is found credited in the books of an assessee
maintained for any tax year, and—
(a)	the assessee offers no explanation about the nature and source of such
credit; or
(b)	the explanation offered about the nature and source of such credit by
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the sum so credited shall be charged to income-tax as income of the assessee
of that tax year.
(2) For the purposes of sub-section (1), where the sum so credited consists of loan
or borrowing or any such amount, by whatever name called, the explanation offered
by such assessee shall be deemed to be not satisfactory, unless,—
(a)	the person in whose name such credit is recorded in the books of such
assessee also offers an explanation about the nature and source of such
sum so credited; and
(b)	such explanation in the opinion of the Assessing Officer has been found
to be satisfactory.
(3) For the purposes of sub-section (1), where the assessee is a company (not
being a company in which the public are substantially interested), and the sum so
credited consists of share application money, share capital, share premium or any
such amount, by whatever name called, the explanation offered by such assessee
company shall be deemed to be not satisfactory, unless—
(a)	the person, being a resident in whose name such credit is recorded in
the books of such company also offers an explanation about the nature
and source of such sum so credited; and
(b)	such explanation, in the opinion of the Assessing Officer has been found
to be satisfactory.
(4) Nothing contained in sub-section (2) or (3) shall apply if the person, in whose
name the sum referred to in those sub-sections is recorded, is a venture capital
fund or a venture capital company as referred to in Schedule V (Table: Sl. No. 6).
Unexplained investment.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (572, 11, 'Sec 103', 'Unexplained investment.', 'Income-tax Act, 2025', '2026-27', null, 103. Where in any tax year, any investment has been made by the assessee
which is not recorded in the books of account, if any, maintained by such
assessee for any source of income, or, the Assessing Officer finds that the amount
of such investment exceeds the amount recorded in such books of account and—
(a)	the assessee offers no explanation about the nature and source of such
investment, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of such investment
by the assessee, is not satisfactory in the opinion of the Assessing Officer,
then, the value of such investment, or such excess amount, as the case may be, shall
be deemed to be the income of the assessee of that tax year.
Unexplained asset., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 16, '103. Where in any tax year, any investment has been made by the assessee
which is not recorded in the books of account, if any, maintained by such
assessee for any source of income, or, the Assessing Officer finds that the amount
of such investment exceeds the amount recorded in such books of account and—
(a)	the assessee offers no explanation about the nature and source of such
investment, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of such investment
by the assessee, is not satisfactory in the opinion of the Assessing Officer,
then, the value of such investment, or such excess amount, as the case may be, shall
be deemed to be the income of the assessee of that tax year.
Unexplained asset.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (573, 11, 'Sec 104', 'Unexplained asset.', 'Income-tax Act, 2025', '2026-27', null, 104. (1) Where in any tax year, any asset has been found to be owned by or belong-
ing to the assessee which is not recorded in the books of account, if any, main­
tained by such assessee for any source of income, or the Assessing Officer finds that
the amount expended in acquiring such asset exceeds the amount recorded in such
books of account and—
(a)	the assessee offers no explanation about the nature and source of acqui­
sition of such asset, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of acquisition of such
asset by the assessee, is not satisfactory in the opinion of the Assessing
Officer,
then, the value of such asset, or such excess amount, as the case may be, shall be
deemed to be the income of the assessee of the tax year i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 18, '104. (1) Where in any tax year, any asset has been found to be owned by or belong-
ing to the assessee which is not recorded in the books of account, if any, main­
tained by such assessee for any source of income, or the Assessing Officer finds that
the amount expended in acquiring such asset exceeds the amount recorded in such
books of account and—
(a)	the assessee offers no explanation about the nature and source of acqui­
sition of such asset, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of acquisition of such
asset by the assessee, is not satisfactory in the opinion of the Assessing
Officer,
then, the value of such asset, or such excess amount, as the case may be, shall be
deemed to be the income of the assessee of the tax year in which such asset has
been found to be owned by, or belonging to, the assessee.
(2) For the purposes of this section, “asset” includes money, bullion, jewellery, virtual
digital asset or other valuable article.
Unexplained expenditure.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (574, 11, 'Sec 105', 'Unexplained expenditure.', 'Income-tax Act, 2025', '2026-27', null, 105.(1) Where any expenditure has been incurred by the assessee in any tax
year, and—
(a)	the assessee offers no explanation about the source of such expenditure
or part thereof; or
(b)	the explanation offered about the source of such expenditure by the
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the amount covered by such expenditure or part thereof, shall be deemed to
be the income of the assessee for that tax year.
(2) Irrespective of any other provision of this Act, the amount deemed as income in
sub-section (1) shall not be allowed as a deduction under this Act.
Amount borrowed or repaid through negotiable instrument, hundi, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 20, '105.(1) Where any expenditure has been incurred by the assessee in any tax
year, and—
(a)	the assessee offers no explanation about the source of such expenditure
or part thereof; or
(b)	the explanation offered about the source of such expenditure by the
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the amount covered by such expenditure or part thereof, shall be deemed to
be the income of the assessee for that tax year.
(2) Irrespective of any other provision of this Act, the amount deemed as income in
sub-section (1) shall not be allowed as a deduction under this Act.
Amount borrowed or repaid through negotiable instrument, hundi, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (575, 11, 'Sec 106', 'Amount borrowed or repaid through negotiable instrument, hundi, etc.', 'Income-tax Act, 2025', '2026-27', null, 106.(1) Where any amount (including interest thereof) is borrowed or repaid
through a negotiable instrument or on a hundi, otherwise than an account
payee cheque, or through any mode as specified by the Board in this behalf, the
amount so borrowed or repaid (including interest paid on the borrowed amount)
shall be deemed to be the income of the person borrowing or repaying, as the case
may be, for the tax year in which the amount was borrowed or repaid.
(2) Where the amount borrowed under sub-section (1) has been deemed to be the
income of any person, such person shall not be liable to be assessed again in respect
of such amount under that sub-section on repayment of such amount.
Charge of tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 22, '106.(1) Where any amount (including interest thereof) is borrowed or repaid
through a negotiable instrument or on a hundi, otherwise than an account
payee cheque, or through any mode as specified by the Board in this behalf, the
amount so borrowed or repaid (including interest paid on the borrowed amount)
shall be deemed to be the income of the person borrowing or repaying, as the case
may be, for the tax year in which the amount was borrowed or repaid.
(2) Where the amount borrowed under sub-section (1) has been deemed to be the
income of any person, such person shall not be liable to be assessed again in respect
of such amount under that sub-section on repayment of such amount.
Charge of tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (576, 11, 'Sec 107', 'Charge of tax.', 'Income-tax Act, 2025', '2026-27', null, 107. Income referred to in sections 102, 103, 104, 105 and 106 shall be charged
to tax as per the provisions of section 195.
CHAPTER VII
SET OFF, OR CARRY FORWARD AND SET OFF OF LOSSES
Set off of losses under same head of income., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 24, '107. Income referred to in sections 102, 103, 104, 105 and 106 shall be charged
to tax as per the provisions of section 195.
CHAPTER VII
SET OFF, OR CARRY FORWARD AND SET OFF OF LOSSES
Set off of losses under same head of income.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (577, 11, 'Sec 110', 'Carry forward and set off of loss from house property.', 'Income-tax Act, 2025', '2026-27', null, 110. (1) Where for any tax year, loss computed under the head “Income from
house property” cannot be wholly set off against the income under any other
head as per section 109, so much of the loss not so set off or the whole loss, as the
case may be, shall be carried forward to the following tax year and—
(a)	be set off only against the income from house property, if any, assessable
for that tax year; and
(b)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
Carry forward and set off of loss from Capital gains., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 26, '110. (1) Where for any tax year, loss computed under the head “Income from
house property” cannot be wholly set off against the income under any other
head as per section 109, so much of the loss not so set off or the whole loss, as the
case may be, shall be carried forward to the following tax year and—
(a)	be set off only against the income from house property, if any, assessable
for that tax year; and
(b)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
Carry forward and set off of loss from Capital gains.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (578, 11, 'Sec 111', 'Carry forward and set off of loss from Capital gains.', 'Income-tax Act, 2025', '2026-27', null, 111. (1)(a) Where for any tax year, loss computed under the head “Capital gains”
cannot be wholly set off against the income under the head “Capital gains”
as per section 108, so much of the loss not so set off or the whole loss, as the case
may be, shall be carried forward to the following tax year and shall be set off in the
following manner—
(i)	if such loss relates to a short-term capital asset, it shall be set off only
against the income under the head “Capital gains”, if any, assessable for
that tax year in respect of any other capital asset;
(ii)	if such loss relates to a long-term capital asset, it shall be set off only
against the income under the head “Capital gains”, if any, assessable for
that tax year in respect of any other long-term capital asset; and
(b) if the loss cannot , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 28, '111. (1)(a) Where for any tax year, loss computed under the head “Capital gains”
cannot be wholly set off against the income under the head “Capital gains”
as per section 108, so much of the loss not so set off or the whole loss, as the case
may be, shall be carried forward to the following tax year and shall be set off in the
following manner—
(i)	if such loss relates to a short-term capital asset, it shall be set off only
against the income under the head “Capital gains”, if any, assessable for
that tax year in respect of any other capital asset;
(ii)	if such loss relates to a long-term capital asset, it shall be set off only
against the income under the head “Capital gains”, if any, assessable for
that tax year in respect of any other long-term capital asset; and
(b) if the loss cannot be wholly so set off under clause (a), the amount of loss not so
set off shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
Carry forward and set off of business loss.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (579, 11, 'Sec 112', 'Carry forward and set off of business loss.', 'Income-tax Act, 2025', '2026-27', null, 112. (1) Where for any tax year, loss computed under the head “Profits and gains
of business or profession” (not being a loss sustained in a speculation business)
cannot be wholly set off against the income under any other head as per section
109, so much of the loss not so set off or the whole loss, as the case may be, shall
be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any business or profes­
sion carried on by him for that tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first co, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 30, '112. (1) Where for any tax year, loss computed under the head “Profits and gains
of business or profession” (not being a loss sustained in a speculation business)
cannot be wholly set off against the income under any other head as per section
109, so much of the loss not so set off or the whole loss, as the case may be, shall
be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any business or profes­
sion carried on by him for that tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
(3) Where any allowance of part thereof under section 33(11) or 45(7) is to be carried
forward, effect shall first be given to the provision of this section.
Set off and carry forward of losses computed in respect of speculation
business.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (580, 11, 'Sec 113', 'business.', 'Income-tax Act, 2025', '2026-27', null, 113.(1) Any loss, computed in respect of a speculation business carried on by
the assessee shall be set off only against profits and gains of another spec­
ulation business.
(2) Where for any tax year, loss computed in respect of a speculation business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any speculation business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(3) No loss shall be carried forward under this section for more than four tax years
immediately succeed, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 32, '113.(1) Any loss, computed in respect of a speculation business carried on by
the assessee shall be set off only against profits and gains of another spec­
ulation business.
(2) Where for any tax year, loss computed in respect of a speculation business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any speculation business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(3) No loss shall be carried forward under this section for more than four tax years
immediately succeeding the tax year for which the loss was first computed.
(4) Where any allowance of part thereof under section 33(11) or 45(7) related to
the speculation business is to be carried forward, effect shall first be given to the
provision of this section.
(5) In this section, where any part of the business of the assessee (being a compa­
ny) consists of purchase and sale of shares of other companies, then the assessee
shall be deemed to be carrying on a speculation business, to the extent to which its
business consists of purchase and sale of such shares.
(6) The provisions of sub-section (5) shall not apply to an assessee, being a company,
if—
(a)	its gross total income consists mainly of income which is chargeable
under the heads “Income from house property”, “Capital gains” or
“Income from other sources”; or
(b)	its principal business is of trading in shares or banking or the granting
of loans and advances.
Set off and carry forward of losses computed in respect of specified business.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (581, 11, 'Sec 114', 'Set off and carry forward of losses computed in respect of specified business.', 'Income-tax Act, 2025', '2026-27', null, 114. (1) Any loss, computed in respect of a specified business, referred to in section
46, shall be set off only against profits and gains of another specified business.
(2) Where for any tax year, loss computed in respect of a specified business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any specified business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
Set off and carry forward of losses from specified activity., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 34, '114. (1) Any loss, computed in respect of a specified business, referred to in section
46, shall be set off only against profits and gains of another specified business.
(2) Where for any tax year, loss computed in respect of a specified business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any specified business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
Set off and carry forward of losses from specified activity.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (582, 11, 'Sec 115', 'Set off and carry forward of losses from specified activity.', 'Income-tax Act, 2025', '2026-27', null, 115. (1) Any loss incurred by the assessee in specified activity in any tax year shall
be set off only against income from specified activity.
(2) Where for any tax year, loss computed in respect of a specified activity cannot be
wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the income, if any, of the specified activity carried on
by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(3) No loss shall be carried forward under this section for more than four tax years
immediately succeeding the tax year for which the loss was first , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 36, '115. (1) Any loss incurred by the assessee in specified activity in any tax year shall
be set off only against income from specified activity.
(2) Where for any tax year, loss computed in respect of a specified activity cannot be
wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the income, if any, of the specified activity carried on
by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(3) No loss shall be carried forward under this section for more than four tax years
immediately succeeding the tax year for which the loss was first computed.
(4) For the purposes of this section—
(a)	“horse race” means a horse race upon which wagering or betting may
be lawfully made;
(b)	“income by way of stake money” means the gross amount of prize money
received on a race horse or race horses by the owner thereof on account
of the horse or horses or any one or more of the horses winning a par­
ticular position in horse race;
(c)	“loss incurred by the assessee in specified activity” means the amount
by which the income by way of stake money, if any, falls short of the
expenditure, not being capital expenditure, incurred wholly and exclu­
sively for maintaining race horses;
(d)	“race horses” means horses owned and maintained by assessee for run­
ning in a horse race;
(e)	“specified activity” means the activity of owning and maintaining race
horses.
Treatment of accumulated losses and unabsorbed depreciation in amalgamation
or demerger, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (583, 11, 'Sec 116', 'or demerger, etc.', 'Income-tax Act, 2025', '2026-27', null, 116. (1) Where there has been an amalgamation of,—
(a)	a company owning an industrial undertaking or a ship or a hotel with
another company; or
(b)	a banking company referred to in section 5(c) of the Banking Regulation
Act, 1949 (10 of 1949) with a specified bank; or
(c)	one or more public sector company with one or more other public sector
company; or
(d)	an erstwhile public sector company with one or more company or com­
panies, if the share purchase agreement entered into under strategic
disinvestment restricted immediate amalgamation of the said public
sector company and the amalgamation is carried out within five years
from the end of the tax year in which the restriction on amalgamation
in the share purchase agreement ends,
then, irrespective of anything contained in any other provi, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 38, '116. (1) Where there has been an amalgamation of,—
(a)	a company owning an industrial undertaking or a ship or a hotel with
another company; or
(b)	a banking company referred to in section 5(c) of the Banking Regulation
Act, 1949 (10 of 1949) with a specified bank; or
(c)	one or more public sector company with one or more other public sector
company; or
(d)	an erstwhile public sector company with one or more company or com­
panies, if the share purchase agreement entered into under strategic
disinvestment restricted immediate amalgamation of the said public
sector company and the amalgamation is carried out within five years
from the end of the tax year in which the restriction on amalgamation
in the share purchase agreement ends,
then, irrespective of anything contained in any other provision of this Act, the accu­
mulated loss and unabsorbed depreciation of the amalgamating company shall be
deemed to be the loss or, allowance for unabsorbed depreciation of the amalgam­
ated company for the tax year in which the amalgamation was effected, and other
provisions of this Act relating to set off and carry forward of loss and allowance for
depreciation shall apply accordingly.
(2) The accumulated loss and the unabsorbed depreciation of the amalgamating
company, in case of an amalgamation referred to in sub-section (1)(d), which is
deemed to be the loss or, as the case may be, the unabsorbed depreciation of the
amalgamated company, shall not exceed the accumulated loss and unabsorbed
depreciation of the public sector company as on the date on which it ceases to be
a public sector company due to such strategic disinvestment.
(3) For the purposes of sub-section (1)(d),—
(a)	“control” shall have the same meaning as assigned to it in section 2(27)
of the Companies Act, 2013 (18 of 2013);
(b)	“erstwhile public sector company” means a company which was a public
sector company in earlier tax years and ceases to be so due to strategic
disinvestment by the Government;
(c)
(i)	“strategic disinvestment” means sale of shareholding by the Central
Government or State Government or a public sector company, in
a public sector company or in a company, which results in—
(A)	reduction of its shareholding to below 51%; and
(B)	transfer of control to the buyer;
(ii)	for clause (c)(i)(A), the reduction of shareholding shall apply
only where shareholding of the Central Government or the State
Government or the public sector company exceeded 51% before
the sale of shareholding;
(iii)	the transfer of control referred to in clause (c)(i)(B) may be effected
by the Central Government or the State Government or the public
sector company or any two or all of them.
(4) Irrespective of anything contained in sub-sections (1), (2) and (3), the accumulated
loss shall not be set off or carried forward and the unabsorbed depreciation shall
not be allowed in the assessment of the amalgamated company unless,—
(a)	the amalgamating company—
(i)	has been engaged in the business, in which the accumulated loss
occurred or depreciation remains unabsorbed, for three or more
years;
(ii)	has held continuously as on the date of the amalgamation, at least
three-fourths of the book value of fixed assets held by it two years
preceding the date of amalgamation;
(b)	the amalgamated company—
(i)	holds continuously for a minimum of five years from the date of
amalgamation at least three-fourths of the book value of fixed assets
of the amalgamating company acquired in a scheme of amalgama­
tion;
(ii)	continues the business of the amalgamating company for a mini­
mum of five years from the date of amalgamation;
(iii)	fulfils such other conditions as may be prescribed to ensure the
revival of the business of the amalgamating company or to ensure
that the amalgamation is for genuine business purpose.
(5) If any of the conditions laid down in sub-section (4) are not complied with, the
set off of loss or allowance of depreciation made in any tax year in the hands of
the amalgamated company shall be deemed to be the income of the amalgamated
company chargeable to tax for the year in which the non-compliance occurs.
(6) Irrespective of anything contained in any other provisions of this Act, in the case
of a demerger, the accumulated loss and the allowance for unabsorbed depreciation
of the demerged company shall,—
(a)	if directly relatable to the undertakings transferred to the resulting com­
pany, be allowed to be carried forward and set off in the hands of the
resulting company;
(b)	if not directly relatable to the undertakings transferred to the resulting
company, be apportioned between the demerged company and the
resulting company in the same proportion in which the assets of the
undertakings have been retained by the demerged company and trans­
ferred to the resulting company, and shall be allowed to be carried for­
ward and set off in the hands of the demerged company or the resulting
company, as applicable.
(7) The Central Government may, by notification, specify such conditions to ensure
that the demerger is for genuine business purposes.
(8) If there has been reorganisation of business where, a firm is succeeded by a
company fulfilling the conditions laid down in section 70(1)(zd) or a proprietary
concern is succeeded by a company fulfilling the conditions laid down in section
70(1)(zf), then, irrespective of anything contained in any other provision of this Act,
the accumulated loss and the unabsorbed depreciation of the predecessor firm or
the proprietary concern, shall be deemed to be the loss or allowance for depreci­
ation of the successor company for the tax year in which business reorganisation
was effected and other provisions of this Act relating to set off and carry forward
of loss and allowance for depreciation shall apply accordingly, subject to provisions
of sub-section (9).
(9) If any of the conditions laid down in section 70(1)(zd) or (zf), as the case may be,
are not complied with, the set off of loss or allowance of depreciation made in any
tax year in the hands of the successor company, shall be deemed to be the income
of the company chargeable to tax in the year in which the non-compliance occurs.
(10) If there has been reorganisation of business whereby a private company or
unlisted public company is succeeded by a limited liability partnership fulfilling the
conditions laid down in section 70(1)(ze), then, irrespective of anything contained
in any other provision of this Act, the accumulated loss and the unabsorbed 
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (584, 11, 'Sec 117', 'amalgamation in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 117. (1) Irrespective of anything contained in section 2(6)(a) to (c) or section 116,
where there has been an amalgamation of,—
(a)	one or more banking company with—
(i)	any other banking institution under a scheme sanctioned and
brought into force by the Central Government under section 45(7)
of the Banking Regulation Act, 1949 (10 of 1949); or
(ii)	any other banking institution or a company following a strategic
disinvestment, wherein the amalgamation occurs within five years
from the end of the tax year during which such disinvestment is
carried out; or
(b)	one or more corresponding new bank or banks with any other corre­
sponding new bank under a scheme brought into force by the Central
Government under section 9 of the Banking Companies (Acquisition
and Transfer of Undertakings) Act, , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 40, '117. (1) Irrespective of anything contained in section 2(6)(a) to (c) or section 116,
where there has been an amalgamation of,—
(a)	one or more banking company with—
(i)	any other banking institution under a scheme sanctioned and
brought into force by the Central Government under section 45(7)
of the Banking Regulation Act, 1949 (10 of 1949); or
(ii)	any other banking institution or a company following a strategic
disinvestment, wherein the amalgamation occurs within five years
from the end of the tax year during which such disinvestment is
carried out; or
(b)	one or more corresponding new bank or banks with any other corre­
sponding new bank under a scheme brought into force by the Central
Government under section 9 of the Banking Companies (Acquisition
and Transfer of Undertakings) Act, 1970 (5 of 1970) or under section 9
of the Banking Companies (Acquisition and Transfer of Undertakings)
Act, 1980 (40 of 1980), or both; or
(c)	one or more Government company or companies with any other Gov­
ernment company under a scheme sanctioned and brought into force
by the Central Government under section 16 of the General Insurance
Business (Nationalisation) Act, 1972 (57 of 1972),
the accumulated loss and unabsorbed depreciation of such banking company or
companies or amalgamating corresponding new bank or banks or amalgamating
Government company or companies, shall be deemed to be the loss or, allowance
for depreciation of the banking institution or company or amalgamated corres-
ponding new bank or amalgamated Government company for the tax year in which
the scheme of amalgamation was brought into force and other provisions of this
Act relating to set off and carry forward of loss and allowance for depreciation shall
apply accordingly.
(2) Where any scheme of amalgamation as referred to in sub-section (1) is brought
into force on or after the 1st April, 2025, any loss forming part of the accumulated
loss of the predecessor entity, being—
(i)	the banking company or companies;
(ii)	the amalgamating corresponding new bank or banks; or
(iii)	the amalgamating Government company or companies,
as the case may be, which is deemed to be the loss of the successor entity, being—
(a)	the banking institution or company; or
(b)	the amalgamated corresponding new bank or banks; or
(c)	the amalgamated Government company or companies,
as the case may be, shall be carried forward in the hands of the successor entity for
not more than eight tax years immediately succeeding the tax year for which such
loss was first computed for original predecessor entity.
(3) For the purposes of this section,—
(a)	“accumulated loss” means so much of the loss of the amalgamating
banking company or companies or amalgamating corresponding new
bank or banks or amalgamating Government company or companies
under the head “Profits and gains of business or profession” (excluding
losses of a speculation business) which such predecessor entity would
have been entitled to carry forward and set off under section 112 had
the amalgamation not occurred;
(b)	“banking company” shall have the same meaning as assigned to it in
section 5(c) of the Banking Regulation Act, 1949 (10 of 1949);
(c)	“banking institution” shall have the same meaning as assigned to it in
section 45(15) of the Banking Regulation Act, 1949 (10 of 1949);
(d)	“corresponding new bank” shall have the same meaning as assigned to
it in section 2(d) of the Banking Companies (Acquisition and Transfer
of Undertakings) Act, 1970 (5 of 1970), or section 2(b) of the Banking
Companies (Acquisition and Transfer of Undertakings) Act, 1980 (40 of
1980);
(e)	“general insurance business” shall have the same meaning as assigned
to it in section 3(g) of the General Insurance Business (Nationalisation)
Act, 1972 (57 of 1972);
(f)	“Government company” means a Government company as defined in
section 2(45) of the Companies Act, 2013 (18 of 2013), engaged in the
general insurance business and established under section 4 or 5 or 16 of
the General Insurance Business (Nationalisation) Act, 1972 (57 of 1972);
(g)	“original predecessor entity” means predecessor entity in respect of the
first amalgamation;
(h)	“strategic disinvestment” shall have the meaning assigned to it in section
116(3)(c)(i);
(i)	“unabsorbed depreciation” means the allowance for depreciation of the
amalgamating banking company or companies or amalgamating corre­
sponding new bank or banks or amalgamating Government company
or companies which remains to be allowed and which would have been
allowed to such predecessor entity, had the amalgamation not occurred.
Carry forward and set off of losses and unabsorbed depreciation in business
reorganization of co-operative banks.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (585, 11, 'Sec 118', 'reorganization of co-operative banks.', 'Income-tax Act, 2025', '2026-27', null, 118. (1) The assessee, being a successor co-operative bank, shall, in a case where the
amalgamation has taken place during the tax year, be allowed to set off the
accumulated loss and the unabsorbed depreciation, if any, of the predecessor
co-operative bank as if the amalgamation had not taken place, and all the other
provisions of this Act relating to set off and carry forward of loss and allowance for
depreciation shall apply accordingly.
(2) In case of a co-operative bank where demerger takes place during the tax year,
and where the accumulated loss or unabsorbed depreciation of the demerged
co-operative bank—
(a)	is directly relatable to the undertaking transferred, the whole of such
accumulated loss or unabsorbed depreciation shall be allowed to be car­
ried forward and set off agains, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 42, '118. (1) The assessee, being a successor co-operative bank, shall, in a case where the
amalgamation has taken place during the tax year, be allowed to set off the
accumulated loss and the unabsorbed depreciation, if any, of the predecessor
co-operative bank as if the amalgamation had not taken place, and all the other
provisions of this Act relating to set off and carry forward of loss and allowance for
depreciation shall apply accordingly.
(2) In case of a co-operative bank where demerger takes place during the tax year,
and where the accumulated loss or unabsorbed depreciation of the demerged
co-operative bank—
(a)	is directly relatable to the undertaking transferred, the whole of such
accumulated loss or unabsorbed depreciation shall be allowed to be car­
ried forward and set off against the income of the resulting co-operative
bank; and
(b)	is not directly relatable to the undertaking transferred, then such accumu­
lated loss or unabsorbed depreciation shall first be apportioned between
the demerged co-operative bank and the resulting co-operative bank in
the same proportion in which assets of the undertaking are distributed
between the demerged co-operative bank and the resulting co-operative
bank, and be allowed to be carried forward and set off against their
respective incomes.
(3) The provisions of this section shall apply, if—
(a)	the predecessor co-operative bank—
(i)	has been engaged in the business of banking for three or more
years; and
(ii)	has held at least three-fourths of the book value of fixed assets as
on the date of the business reorganisation, continuously for two
years before the date of business reorganisation;
(b)	the successor co-operative bank,—
(i)	holds at least three-fourths of the book value of fixed assets of the
predecessor co-operative bank acquired through business reor­
ganisation, continuously for a minimum five years immediately
succeeding the date of business reorganisation;
(ii)	continues the business of the predecessor co-operative bank for a
minimum five years from the date of business reorganisation; and
(iii)	fulfils such other conditions, as may be prescribed, to ensure the
revival of the business of the predecessor co-operative bank or to
ensure that the business reorganisation is for genuine business
purpose.
(4) The Central Government may, by notification, specify such other conditions as
it may consider necessary, other than the condition referred to in sub-section (3)
(b)(iii), for the purposes of ensuring that the business reorganisation is for genuine
business purposes.
(5) In a case where any of the conditions referred to in sub-section (3) or notified
under sub-section (4) are not complied with, the set off of accumulated business
loss or unabsorbed depreciation made in any tax year in the hands of the successor
co-operative bank shall be deemed to be the income of the successor co-operative
bank chargeable to tax for the year in which such conditions are not complied with.
(6) The period commencing from the beginning of the tax year and ending on the
date immediately preceding the date of business reorganisation, and the period
commencing from the date of such business reorganisation and ending with the
tax year, shall be deemed to be two different tax years for the purposes of set off
and carry forward of loss and allowance for depreciation.
(7) For the purposes of this section,—
(a)	“accumulated loss” means so much of the loss of amalgamating co-op­
erative bank or demerged co-operative bank as referred to in section 112
in the hands of predecessor co-operative bank, which such predecessor
co-operative bank would have been entitled to carry forward and set off
under the said section, as if the business reorganisation had not taken
place;
(b)	“amalgamated co-operative bank”, “amalgamating co-operative bank”,
“amalgamation”, “business reorganisation”, “demerged co-operative
bank”, “demerger”, “predecessor co-operative bank”, “successor co-op­
erative bank” and “resulting co-operative bank” shall have the meanings
respectively assigned to them in section 65;
(c)	“unabsorbed depreciation” means so much of the allowance for depre­
ciation in the hands of amalgamating co-operative bank or demerged
co-operative bank, which remains to be allowed and which would have
been allowed to such banks, if the business reorganisation had not taken
place.
Carry forward and set off of losses not permissible in certain cases.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (586, 11, 'Sec 119', 'Carry forward and set off of losses not permissible in certain cases.', 'Income-tax Act, 2025', '2026-27', null, 119. (1) In case of change in constitution of a firm during a tax year, nothing in
this Chapter shall entitle the firm to have carried forward and set off so much
of the loss proportionate to the share of a retired or deceased partner as exceeds
his share of profits, if any, in the firm in respect of the tax year.
(2) If any person carrying on any business or profession has been succeeded in such
capacity by another person, otherwise than by inheritance, nothing in this Chapter
shall entitle any person other than the person incurring the loss to have it carried
forward and set off against his income.
(3) Irrespective of anything contained in this Chapter, in case of a change in share­
holding during the tax year of a company (not being a company in which the public
are substantially intere, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 44, '119. (1) In case of change in constitution of a firm during a tax year, nothing in
this Chapter shall entitle the firm to have carried forward and set off so much
of the loss proportionate to the share of a retired or deceased partner as exceeds
his share of profits, if any, in the firm in respect of the tax year.
(2) If any person carrying on any business or profession has been succeeded in such
capacity by another person, otherwise than by inheritance, nothing in this Chapter
shall entitle any person other than the person incurring the loss to have it carried
forward and set off against his income.
(3) Irrespective of anything contained in this Chapter, in case of a change in share­
holding during the tax year of a company (not being a company in which the public
are substantially interested),—
(a)	no loss incurred in any year prior to the tax year shall be carried forward
and set off against the income of the tax year unless on the last day of
the tax year, the shares of the company carrying not less than 51% of the
voting power were beneficially held by the persons who beneficially held
shares of the company carrying not less than 51% of the voting power
on the last day of the year or years in which the loss was incurred; and
(b)	regardless of the change in percentage of shareholding, where the com­
pany is an eligible start up referred to in section 140, the loss incurred
in any year prior to the tax year shall be allowed to be carried forward
and set off against the income of the tax year, if—
(i)	all the shareholders of such company who held shares carrying
voting power on the last day of the year or years in which the loss
was incurred, continue to hold those shares on the last day of such
tax year; and
(ii)	such loss has been incurred during the period of ten years beginning
from the year in which such company is incorporated.
(4) The provisions of sub-section (3) shall not apply—
(a)	where a change in the voting power and shareholding takes place in the
tax year referred to in that sub-section due to death of shareholder or
transfer of shares by way of gift to any relative of the shareholder; or
(b)	where change in shareholding of Indian company, being a subsidiary of
foreign company, takes place due to amalgamation or demerger of the
foreign company and 51% of the shareholders of amalgamating or de­
merged foreign company are shareholders of amalgamated or resulting
foreign company; or
(c)	where change in shareholding takes place in a tax year consequent to a
resolution plan approved under the Insolvency and Bankruptcy Code,
2016 (31 of 2016) and a reasonable opportunity of being heard was
afforded to the jurisdictional Principal Commissioner or Commissioner;
or
(d)	to a company, its subsidiary and subsidiary of such subsidiary, if—
(i)	the Board of Directors of such company were suspended by the
Tribunal on an application moved by the Central Government
under section 241 of the Companies Act, 2013 (18 of 2013) and new
directors were appointed by the Central Government under section
242 of the said Act; and
(ii)	the change in shareholding of such company and its subsidiary,
and subsidiary of such subsidiary has taken place consequent to a
resolution plan approved by the Tribunal under section 242 of the
Companies Act, 2013 (18 of 2013) and a reasonable opportunity of
being heard was afforded to the jurisdictional Principal Commis­
sioner or Commissioner; or
(e)	to a company to the extent that a change in the shareholding has taken
place during the tax year on account of relocation referred to in section
70(2) (Table: Sl. No. 5.C); or
(f)	to an erstwhile public sector company where ultimate holding company
of such company, immediately after the completion of strategic disinvest­
ment, continues to hold, directly or through its subsidiary or subsidiaries,
at least 51% of the voting power of such company in aggregate.
(5) Irrespective of anything contained in sub-section (4), if the conditions specified
in sub-section (4)(f) is not complied with in any tax year after the completion of
strategic disinvestment, the provisions of sub-section (3) shall apply for such tax
year and subsequent tax years.
(6) For the purposes of this section,—
(a)	a company shall be a subsidiary of another company, if such other com­
pany holds more than half in nominal value of the equity share capital
of the company;
(b)	the expression “erstwhile public sector company” shall have the meaning
assigned to it in section 116(3)(b);
(c)	“strategic disinvestment” shall have the meaning assigned to it in section
116(3)(c)(i);
(d)	“Tribunal” shall have the same meaning as assigned to it in section
2(90) of the Companies Act, 2013 (18 of 2013).
No set off of losses against undisclosed income consequent to search, requi-
sition and survey.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (587, 11, 'Sec 120', 'sition and survey.', 'Income-tax Act, 2025', '2026-27', null, 120. (1) Irrespective of anything contained in any other provision of this Act,
any loss, whether brought forward or otherwise or unabsorbed depreciation,
shall not be allowed to be set off against any undisclosed income which is included
in the total income of any tax year, consequent to a search conducted under section
247 or a requisition under section 248 or a survey conducted under section 253, not
being a survey under section 253(4).
(2) For the purposes of this section, the expression “undisclosed income” for any
tax year shall have the meaning as referred to in section 301.
Submission of return for losses., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 46, '120. (1) Irrespective of anything contained in any other provision of this Act,
any loss, whether brought forward or otherwise or unabsorbed depreciation,
shall not be allowed to be set off against any undisclosed income which is included
in the total income of any tax year, consequent to a search conducted under section
247 or a requisition under section 248 or a survey conducted under section 253, not
being a survey under section 253(4).
(2) For the purposes of this section, the expression “undisclosed income” for any
tax year shall have the meaning as referred to in section 301.
Submission of return for losses.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (588, 11, 'Sec 121', 'Submission of return for losses.', 'Income-tax Act, 2025', '2026-27', null, 121. Irrespective of anything contained in this Chapter, no loss which has not been
determined in pursuance of a return filed under section 263(1), shall be
carried forward and set off under section 111(1) or 112(1) or 113(2) or 114(2) or
115(2).
CHAPTER VIII
DEDUCTIONS TO BE MADE IN COMPUTING TOTAL INCOME
A.—General
Deductions to be made in computing total income., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 48, '121. Irrespective of anything contained in this Chapter, no loss which has not been
determined in pursuance of a return filed under section 263(1), shall be
carried forward and set off under section 111(1) or 112(1) or 113(2) or 114(2) or
115(2).
CHAPTER VIII
DEDUCTIONS TO BE MADE IN COMPUTING TOTAL INCOME
A.—General
Deductions to be made in computing total income.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (589, 12, 'Sec 122', 'Deductions to be made in computing total income.', 'Income-tax Act, 2025', '2026-27', null, 122. (1) In computing the total income of an assessee, the deductions specified in
this Chapter shall be allowed from his gross total income, as per and subject
to the provisions of this Chapter.
(2) The aggregate amount of the deductions under this Chapter shall not, in any
case, exceed the gross total income of the assessee.
(3) If the deduction under section 133 or 135 or 137 or 138 or 141 or 142 or 143 is
admissible in computing the total income of an association of persons or a body of
individuals, no deduction under the same section shall be made in relation to the
share of income of a member of such association of persons or body of individuals
in computing the total income of such member.
(4) Irrespective of anything to the contrary contained in any of the provisions of
Part C of t, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 127, '122. (1) In computing the total income of an assessee, the deductions specified in
this Chapter shall be allowed from his gross total income, as per and subject
to the provisions of this Chapter.
(2) The aggregate amount of the deductions under this Chapter shall not, in any
case, exceed the gross total income of the assessee.
(3) If the deduction under section 133 or 135 or 137 or 138 or 141 or 142 or 143 is
admissible in computing the total income of an association of persons or a body of
individuals, no deduction under the same section shall be made in relation to the
share of income of a member of such association of persons or body of individuals
in computing the total income of such member.
(4) Irrespective of anything to the contrary contained in any of the provisions of
Part C of this Chapter, where, in the case of an assessee, any amount of profits and
gains of an undertaking or unit or enterprise or eligible business is claimed and
allowed as a deduction under those provisions for any tax year,—
(a)	deduction in respect of, and to the extent of, such profits and gains shall
not be allowed under any other provision of this Act for such tax year;
and
(b)	shall in no case exceed the profits and gains of such undertaking or unit
or enterprise or eligible business, as the case may be.
(5) Deduction under the provisions of Part C of this Chapter shall not be allowed
to an assessee, who fails to—
(a)	furnish a return of income on or before the due date specified under
section 263(1); or
(b)	make a claim of deduction in a return furnished under section 263(1).
(6) For the purposes of any deduction under this Chapter, irrespective of anything
to the contrary contained in Part C of this Chapter, if any goods or services held
for the purposes of—
(a)	the undertaking, unit, enterprise or eligible business carried on by the
assessee are transferred to any other business carried on by the assessee;
or
(b)	any other business carried on by the assessee are transferred to the
undertaking or unit or enterprise or eligible business of the assessee,
and the consideration, if any, for such transfer as recorded in the accounts of the
undertaking or unit or enterprise or eligible business does not correspond to the
market value of such goods or services as on the date of transfer, then the profits
and gains of such undertaking or unit or enterprise or eligible business carried on
by the assessee shall be computed as if the transfer, in clause (a) or (b), had been
made at the market value of such goods or services as on that date.
(7) For the purposes of sub-section (6), “market value”,—
(a)	in relation to any goods or services sold or supplied, means the price that
such goods or services would fetch if these were sold by the undertaking
or unit or enterprise or eligible business in the open market, subject to
statutory or regulatory restrictions, if any;
(b)	in relation to any goods or services acquired, means the price that such
goods or services would cost if these were acquired by the undertaking
or unit or enterprise or eligible business from the open market, subject
to statutory or regulatory restrictions, if any; and
(c)	in relation to any goods or services sold, supplied or acquired, means the
arm’s length price of such goods or services as defined in section 173(a),
if it is a specified domestic transaction referred to in section 164.
(8) Where a deduction under Part C of this Chapter, is claimed and allowed in
respect of profits of a specified business as referred to in section 46(11)(d) for any
tax year, no deduction shall be allowed for such specified business under section
46 for the same or any other tax year.
(9) Where any deduction is required to be made or allowed under Part C of this
Chapter, in respect of any income of the nature specified in that section and included
in the gross total income of the assessee, then, irrespective of anything contained
in that section, for the purpose of computing the deduction under that section,
the amount of income of that nature as computed under the provisions of this Act
(before making any deduction under this Chapter) shall alone be deemed to be the
amount of income of that nature which is derived or received by the assessee and
which is included in his gross total income.
(10) For the purposes of this Chapter, the expression “gross total income” means the
total income computed as per the provisions of this Act, before making deduction
under this Chapter.
B.—Deductions in respect of certain payments
Deduction for life insurance premia, deferred annuity, contributions to pro-
vident fund, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (590, 12, 'Sec 125', 'Deduction in respect of contribution to Agnipath Scheme.', 'Income-tax Act, 2025', '2026-27', null, 125. (1) An assessee, being an individual who has enrolled in the Agnipath Scheme
and subscribes to the Agniveer Corpus Fund on or after the 1st November,
2022, shall be allowed a deduction in the computation of his total income, of the
whole of the amount paid or deposited in his account in the said Fund during the
tax year.
(2) Where the Central Government makes any contribution to the account of an
assessee in the Fund referred to in sub-section (1), the assessee shall be allowed a
deduction in the computation of his total income of the whole of the amount so
contributed.
(3) For the purposes of this section,—
(a)	“Agnipath Scheme” means the scheme for enrolment in the Indian Armed
Forces introduced vide letter No. 1(23)2022/D(Pay/Services), dated the
29th December, 2022, of the Governm, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 129, '125. (1) An assessee, being an individual who has enrolled in the Agnipath Scheme
and subscribes to the Agniveer Corpus Fund on or after the 1st November,
2022, shall be allowed a deduction in the computation of his total income, of the
whole of the amount paid or deposited in his account in the said Fund during the
tax year.
(2) Where the Central Government makes any contribution to the account of an
assessee in the Fund referred to in sub-section (1), the assessee shall be allowed a
deduction in the computation of his total income of the whole of the amount so
contributed.
(3) For the purposes of this section,—
(a)	“Agnipath Scheme” means the scheme for enrolment in the Indian Armed
Forces introduced vide letter No. 1(23)2022/D(Pay/Services), dated the
29th December, 2022, of the Government of India in the Ministry of
Defence;
(b)	“Agniveer Corpus Fund” means a fund in which consolidated contri­
butions of all the Agniveers and matching contributions of the Central
Government along with interest on both these contributions are held.
Deduction in respect of health insurance premia.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (591, 12, 'Sec 127', 'dependant who is a person with disability.', 'Income-tax Act, 2025', '2026-27', null, 127. (1) An assessee being an individual or a Hindu undivided family, who is a
resident in India, shall be allowed a deduction up to ` 75000 from his gross
total income of a tax year, subject to the provisions of this section, if during that
year he has—
(a)	incurred expenditure for the medical treatment (including nursing),
training and rehabilitation of a dependant, being a person with disability;
or
(b)	paid or deposited any amount under a scheme framed by the Life
Insurance Corporation or any other insurer or the Administrator, or the
specified company, for the maintenance of a dependant, being a person
with disability, subject to the conditions specified in sub-section (2) and
approved by the Board in this behalf.
(2) The deduction under sub-section (1)(b) shall be allowed only if the, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 131, '127. (1) An assessee being an individual or a Hindu undivided family, who is a
resident in India, shall be allowed a deduction up to ` 75000 from his gross
total income of a tax year, subject to the provisions of this section, if during that
year he has—
(a)	incurred expenditure for the medical treatment (including nursing),
training and rehabilitation of a dependant, being a person with disability;
or
(b)	paid or deposited any amount under a scheme framed by the Life
Insurance Corporation or any other insurer or the Administrator, or the
specified company, for the maintenance of a dependant, being a person
with disability, subject to the conditions specified in sub-section (2) and
approved by the Board in this behalf.
(2) The deduction under sub-section (1)(b) shall be allowed only if the following
conditions are fulfilled:—
(a)	the scheme referred to in sub-section (1)(b) provides for payment of an
annuity or lump sum amount for the benefit of a dependant, being a
person with disability—
(i)	on the death of the individual or the member of the Hindu undivided
family, in whose name the scheme was subscribed; or
(ii)	on attaining the age of sixty years or more by such individual or
the member of the Hindu undivided family, and the payment or
deposit to such scheme has been discontinued;
(b)	the assessee nominates the dependant, being a person with disability or
any other person or a trust to receive the payments on behalf of and for
the benefit of such dependant.
(3) If the dependant as referred to in sub-section (1) is a person with severe disability,
the amount of deduction as referred to in sub-section (1) shall be substituted with
“` 125000” for “` 75000”.
(4) In the event of death of the dependant, being a person with disability, before the
individual or the member of the Hindu undivided family mentioned in sub-section
(2), the amount paid or deposited under sub-section (1)(b) shall be deemed to be the
income of the assessee of the tax year in which it is received and shall accordingly
be chargeable to tax.
(5) The provisions of sub-section (4) shall not apply to the amount received by the
dependant, being a person with disability, before his death, as an annuity or lump
sum by application of the condition referred to in sub-section (2)(a)(ii).
(6) The assessee claiming deduction under this section, shall furnish a copy of the
medical certificate issued by the medical authority in such form and manner as
may be prescribed, along with the return of income under section 263 for the tax
year in which the deduction is claimed.
(7) If the certificate referred to in sub-section (6), specifies that the condition of
disability requires reassessment of its extent after a period stipulated in it, the
deduction under this section shall not be allowed for any tax year succeeding the tax
year in which the said certificate expires, unless a new certificate is obtained from
the medical authority in such form and manner as may be prescribed, and a copy
thereof is submitted along with the return of income under section 263.
(8) The dependant mentioned in this section shall not include a person who has
claimed deduction under section 154 in computing his total income for the tax year.
(9) For the purposes of this section,—
(a)	“Administrator” means the Administrator as referred to in section 2(a)
of the Unit Trust of India (Transfer of Undertaking and Repeal) Act, 2002
(58 of 2002);
(b)	“dependant” means—
(i)	in the case of an individual, the spouse, children, parents, brothers
and sisters of the individual or any of them;
(ii)	in the case of a Hindu undivided family, a member of the Hindu
undivided family,
dependant wholly or mainly on such individual or Hindu undivided
family for his support and maintenance;
(c)	“disability” shall have the same meaning as assigned to it in section
2(i) of the Persons with Disabilities (Equal Opportunities, Protection
of Rights and Full Participation) Act, 1995 (1 of 1996) and includes
“autism”, “cerebral palsy” and “multiple disability” respectively referred
to in section 2(a), (c) and (h) of the National Trust for Welfare of Persons
with Autism, Cerebral Palsy, Mental Retardation and Multiple Disabilities
Act, 1999 (44 of 1999);
(d)	“Life Insurance Corporation” means the Life Insurance Corporation of
India established under the Life Insurance Corporation Act, 1956 (31 of
1956);
(e)	“medical authority” means the medical authority as referred to in section
2(p) of the Persons with Disabilities (Equal Opportunities, Protection of
Rights and Full Participation) Act, 1995 (1 of 1996) or such other medical
authority as may, by notification, be specified by the Central Government
for certifying “autism”, “cerebral palsy”, “multiple disabilities”, “person
with disability” and “severe disability” respectively referred to in section
2(a), (c), (h), (j) and (o) of the National Trust for Welfare of Persons with
Autism, Cerebral Palsy, Mental Retardation and Multiple Disabilities Act,
1999 (44 of 1999);
(f)	“person with disability” means a person as referred to in section 2(t)
of the Persons with Disabilities (Equal Opportunities, Protection of
Rights and Full Participation) Act, 1995 (1 of 1996) or section 2(j) of the
National Trust for Welfare of Persons with Autism, Cerebral Palsy, Mental
Retardation and Multiple Disabilities Act, 1999 (44 of 1999);
(g)	“person with severe disability” means—
(i)	a person with 80% or more of one or more disabilities, as referred
to in section 56(4) of the Persons with Disabilities (Equal Oppor­
tunities, Protection of Rights and Full Participation) Act, 1995
(1 of 1996); or
(ii)	a person with severe disability referred to in section 2(o) of the
National Trust for Welfare of Persons with Autism, Cerebral
Palsy, Mental Retardation and Multiple Disabilities Act, 1999
(44 of 1999);
(h)	“specified company” means a company as referred to section 2(h) of the
Unit Trust of India (Transfer of Undertaking and Repeal) Act, 2002 (58
of 2002).
Deduction in respect of medical treatment, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (592, 12, 'Sec 128', 'Deduction in respect of medical treatment, etc.', 'Income-tax Act, 2025', '2026-27', null, 128. (1) An assessee who is resident in India, shall be allowed a deduction of the
amount actually paid during the tax year or a sum of ` 40000, whichever is
less, from income chargeable to tax of that tax year, for the medical treatment of
such disease or ailment as may be prescribed—
(a)	for himself or a dependant, in case the assessee is an individual; or
(b)	for any member of a Hindu undivided family, in case the assessee is a
Hindu undivided family.
(2) A deduction shall be allowed under this section only if the assessee obtains the
prescription for the medical treatment from a neurologist, oncologist, urologist,
haematologist, immunologist, or any other specialist, as may be prescribed.
(3) The deduction under this section shall be reduced by any amount received un­
der an insurance , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 133, '128. (1) An assessee who is resident in India, shall be allowed a deduction of the
amount actually paid during the tax year or a sum of ` 40000, whichever is
less, from income chargeable to tax of that tax year, for the medical treatment of
such disease or ailment as may be prescribed—
(a)	for himself or a dependant, in case the assessee is an individual; or
(b)	for any member of a Hindu undivided family, in case the assessee is a
Hindu undivided family.
(2) A deduction shall be allowed under this section only if the assessee obtains the
prescription for the medical treatment from a neurologist, oncologist, urologist,
haematologist, immunologist, or any other specialist, as may be prescribed.
(3) The deduction under this section shall be reduced by any amount received un­
der an insurance from an insurer, or reimbursed by an employer, for the medical
treatment of the person as referred to in sub-section (1)(a) or (b).
(4) If the amount actually paid is in respect of the assessee or his dependant or
any member of a Hindu undivided family of the assessee and who is senior citizen,
the amount of deduction as referred to in sub-section (1) shall be substituted with
“` 100000” for “` 40000”.
(5) For the purposes of this section,—
(a)	“dependant” shall have the meaning as assigned to it in section 127(9);
(b)	“insurer” shall have the meaning assigned to it in section 2(9) of the
Insurance Act, 1938 (4 of 1938).
Deduction in respect of interest on loan taken for higher education.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (593, 12, 'Sec 129', 'Deduction in respect of interest on loan taken for higher education.', 'Income-tax Act, 2025', '2026-27', null, 129. (1) An assessee, being an individual, shall be allowed a deduction of amount
paid as interest during a tax year, subject to the provisions of this section,
on a loan taken by him from any financial institution or any approved charitable
institution, if the—
(a)	loan taken is for the purpose of pursuing higher education of himself or
his relative; and
(b)	payment is made out of his income chargeable to tax.
(2) The deduction referred to in sub-section (1) shall be allowed in computing the
total income in respect of the initial tax year and seven tax years immediately suc­
ceeding the initial tax year, or until the interest referred to in sub-section (1) is fully
paid by the assessee, whichever is earlier.
(3) For the purposes of this section,—
(a)	“approved charitable institution” mean, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 135, '129. (1) An assessee, being an individual, shall be allowed a deduction of amount
paid as interest during a tax year, subject to the provisions of this section,
on a loan taken by him from any financial institution or any approved charitable
institution, if the—
(a)	loan taken is for the purpose of pursuing higher education of himself or
his relative; and
(b)	payment is made out of his income chargeable to tax.
(2) The deduction referred to in sub-section (1) shall be allowed in computing the
total income in respect of the initial tax year and seven tax years immediately suc­
ceeding the initial tax year, or until the interest referred to in sub-section (1) is fully
paid by the assessee, whichever is earlier.
(3) For the purposes of this section,—
(a)	“approved charitable institution” means a registered non-profit organi-
sation where it was approved earlier under the provisions of section
10(23C) of the Income-tax Act, 1961 (43 of 1961), or an institution
referred to in section 80G(2)(a) of the said Act;
(b)	“financial institution” means a banking company to which the Banking
Regulation Act, 1949 (10 of 1949) applies (including any bank or banking
institution referred to in section 51 of that Act) or any other financial
institution which the Central Government may, by notification, specify;
(c)	“higher education” means any course of study pursued after passing the
Senior Secondary Examination or its equivalent from a school, board, or
University recognised by the Central Government or State Government,
local authority, or by any authority authorised by the Central Government
or State Government or local authority to do so;
(d)	“initial tax year” means the tax year in which the assessee starts paying
the interest on the loan;
(e)	“relative”, in relation to an individual, means the spouse and children
of that individual, or the student for whom the individual is the legal
guardian.
Deduction in respect of interest on loan taken for residential house property.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (594, 12, 'Sec 130', 'Deduction in respect of interest on loan taken for residential house property.', 'Income-tax Act, 2025', '2026-27', null, 130. (1) An assessee, being an individual, shall be allowed a deduction of
interest payable on loan taken by him from any financial institution for the
purpose of acquisition of a residential house property as per the provisions of this
section.
(2) The deduction under sub-section (1) shall not exceed ` 50000 and shall be allowed
in computing the total income of the individual for the tax year beginning on the
1st April, 2016 and subsequent tax years.
(3) The deduction under sub-section (1) shall be subject to the following conditions:—
(a)	the loan has been sanctioned by the financial institution during the period
beginning on the 1st April, 2016 and ending on the 31st March, 2017;
(b)	the amount of loan sanctioned for acquisition of the residential house
property does not exceed thirty-f, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 137, '130. (1) An assessee, being an individual, shall be allowed a deduction of
interest payable on loan taken by him from any financial institution for the
purpose of acquisition of a residential house property as per the provisions of this
section.
(2) The deduction under sub-section (1) shall not exceed ` 50000 and shall be allowed
in computing the total income of the individual for the tax year beginning on the
1st April, 2016 and subsequent tax years.
(3) The deduction under sub-section (1) shall be subject to the following conditions:—
(a)	the loan has been sanctioned by the financial institution during the period
beginning on the 1st April, 2016 and ending on the 31st March, 2017;
(b)	the amount of loan sanctioned for acquisition of the residential house
property does not exceed thirty-five lakh rupees;
(c)	the value of residential house property does not exceed fifty lakh rupees;
and
(d)	the assessee does not own any residential house property on the date of
sanction of loan.
(4) Where a deduction under this section is allowed for any interest referred to in
sub-section (1), deduction shall not be allowed in respect of such interest under any
other provision of this Act for the same or any other tax year.
(5) For the purposes of this section,—
(a)	“financial institution” means a banking company to which the Banking
Regulation Act, 1949 (10 of 1949) applies, or any bank or banking insti­
tution referred to in section 51 of that Act or a housing finance company;
(b)	“housing finance company” means a public company formed or registered
in India with the main object of carrying on the business of providing
long-term finance for construction or purchase of houses in India for
residential purposes.
Deduction in respect of interest on loan taken for certain house property.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (595, 12, 'Sec 131', 'Deduction in respect of interest on loan taken for certain house property.', 'Income-tax Act, 2025', '2026-27', null, 131. (1) An assessee, being an individual not eligible to claim deduction under
section 130, shall be allowed a deduction of interest payable on loan taken by
him from any financial institution for the purpose of acquisition of a residential
house property, subject to a maximum limit of ` 150000 in a tax year and on fulfil­
ment of conditions specified in sub-section (2), for the tax year beginning on the
1st April, 2019 and subsequent tax years.
(2) The conditions referred in sub-section (1) shall be the following:—
(a)	the loan has been sanctioned by the financial institution during the period
beginning on the 1st April, 2019 and ending on the 31st March, 2022;
(b)	the stamp duty value of residential house property does not exceed
forty-five lakh rupees; and
(c)	the assessee does not own, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 139, '131. (1) An assessee, being an individual not eligible to claim deduction under
section 130, shall be allowed a deduction of interest payable on loan taken by
him from any financial institution for the purpose of acquisition of a residential
house property, subject to a maximum limit of ` 150000 in a tax year and on fulfil­
ment of conditions specified in sub-section (2), for the tax year beginning on the
1st April, 2019 and subsequent tax years.
(2) The conditions referred in sub-section (1) shall be the following:—
(a)	the loan has been sanctioned by the financial institution during the period
beginning on the 1st April, 2019 and ending on the 31st March, 2022;
(b)	the stamp duty value of residential house property does not exceed
forty-five lakh rupees; and
(c)	the assessee does not own any residential house property on the date of
sanction of loan.
(3) Where a deduction under this section is allowed for any interest referred to in
sub-section (1), deduction shall not be allowed in respect of such interest under any
other provision of this Act for the same or any other tax year.
(4) For the purposes of this section, the expression “financial institution” shall have
the meaning assigned to it in section 130(5)(a).
Deduction in respect of purchase of electric vehicle.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (596, 12, 'Sec 132', 'Deduction in respect of purchase of electric vehicle.', 'Income-tax Act, 2025', '2026-27', null, 132. (1) An assessee, being an individual, shall be allowed a deduction of interest
payable on loan taken by him from any financial institution for the purpose
of purchase of an electric vehicle, as per the provisions of this section.
(2) The deduction under sub-section (1) shall be subject to the condition that the
loan has been sanctioned by the financial institution during the period beginning
on the 1st April, 2019 and ending on the 31st March, 2023.
(3) The deduction under sub-section (1) shall not exceed ` 150000 and shall be
allowed in computing the total income of the individual for the tax year beginning
on the 1st April, 2019 and subsequent tax years.
(4) Where a deduction under this section is allowed for any interest referred to in
sub-section (1), deduction shall not be allowe, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 141, '132. (1) An assessee, being an individual, shall be allowed a deduction of interest
payable on loan taken by him from any financial institution for the purpose
of purchase of an electric vehicle, as per the provisions of this section.
(2) The deduction under sub-section (1) shall be subject to the condition that the
loan has been sanctioned by the financial institution during the period beginning
on the 1st April, 2019 and ending on the 31st March, 2023.
(3) The deduction under sub-section (1) shall not exceed ` 150000 and shall be
allowed in computing the total income of the individual for the tax year beginning
on the 1st April, 2019 and subsequent tax years.
(4) Where a deduction under this section is allowed for any interest referred to in
sub-section (1), deduction shall not be allowed in respect of such interest under any
other provision of this Act for the same or any other tax year.
(5) For the purposes of this section,—
(a)	“electric vehicle” means a vehicle powered exclusively by an electric motor,
whose traction energy is supplied exclusively by traction battery installed
in the vehicle and has such electric regenerative braking system, which
during braking provides for the conversion of vehicle kinetic energy into
electrical energy;
(b)	“financial institution” means a banking company to which the Banking
Regulation Act, 1949 (10 of 1949) applies, or any bank or banking insti­
tution referred to in section 51 of that Act and includes a non-banking
financial company.
Deduction in respect of donations to certain funds, charitable institutions, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (597, 12, 'Sec 134', 'Deductions in respect of rents paid.', 'Income-tax Act, 2025', '2026-27', null, 134. (1) In computing the total income of an assessee, subject to other provisions
of this section, there shall be deducted any expenditure incurred by him
towards payment of rent (by whatever name called) in respect of any furnished or
unfurnished accommodation occupied by him for the purposes of his own residence.
(2) The deduction under sub-section (1) shall be allowable on payment of such rent
exceeding 10% of his total income, subject to a maximum of ` 5000 per month, or
25% of total income for tax year, whichever is less.
(3) For the purposes of deduction under sub-section (1), such other conditions
or limitations having regard to the area or place in which such accommodation
is situated and other relevant consideration, as may be prescribed, shall be taken
into account.
(4) No deduc, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 143, '134. (1) In computing the total income of an assessee, subject to other provisions
of this section, there shall be deducted any expenditure incurred by him
towards payment of rent (by whatever name called) in respect of any furnished or
unfurnished accommodation occupied by him for the purposes of his own residence.
(2) The deduction under sub-section (1) shall be allowable on payment of such rent
exceeding 10% of his total income, subject to a maximum of ` 5000 per month, or
25% of total income for tax year, whichever is less.
(3) For the purposes of deduction under sub-section (1), such other conditions
or limitations having regard to the area or place in which such accommodation
is situated and other relevant consideration, as may be prescribed, shall be taken
into account.
(4) No deduction under this section shall be allowed to an assessee in any case,
where—
(a)	any residential accommodation is—
(i)	owned by the assessee or by his spouse or minor child or, where
such assessee is a member of a Hindu undivided family, by such
family at the place where he ordinarily resides or performs duties
of his office or employment or carries on his business or profession;
or
(ii)	owned by the assessee at any other place, being accommodation
in the occupation of the assessee, the value of which is to be deter­
mined under section 21(6) or (7)(a); or
(b)	the assessee has any income falling in Schedule III (Table: Sl. No. 11).
(5) For the purposes of this section, the expressions “10% of his total income” and
“25% of his total income” shall mean 10% or 25%, as the case may be, of the total
income of the assessee before allowing deduction for any expenditure under this
section.
Deduction in respect of certain donations for scientific research or rural
development.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (598, 12, 'Sec 135', 'development.', 'Income-tax Act, 2025', '2026-27', null, 135. (1) In computing the total income of an assessee, there shall be deducted,
as per the provisions of this section, any sum paid by the assessee in the tax
year to,—
(a)	a research association which has as its object the undertaking of scientific
research, or a University, college or other institution approved for the
purposes of section 45(3)(a)(i) to be used for scientific research;
(b)	a research association which has as its object the undertaking of research
in social science or statistical research, or a University, college or other
institution approved for the purposes of section 45(3)(a)(ii) to be used
for research in social science or statistical research.
(2) Deduction for contributions made as per sub-section (1) shall not be allowed, if—
(a)	the gross total income of the asse, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 145, '135. (1) In computing the total income of an assessee, there shall be deducted,
as per the provisions of this section, any sum paid by the assessee in the tax
year to,—
(a)	a research association which has as its object the undertaking of scientific
research, or a University, college or other institution approved for the
purposes of section 45(3)(a)(i) to be used for scientific research;
(b)	a research association which has as its object the undertaking of research
in social science or statistical research, or a University, college or other
institution approved for the purposes of section 45(3)(a)(ii) to be used
for research in social science or statistical research.
(2) Deduction for contributions made as per sub-section (1) shall not be allowed, if—
(a)	the gross total income of the assessee includes income which is charge­
able under the head “Profits and gains of business or profession”; or
(b)	the contribution is made in cash exceeding ` 2000.
(3) Deduction under sub-section (1)(a) and (b) shall not be denied merely on the
ground that subsequent to the payment of such sum by the assessee, approval to
such association, University, college, other institution referred therein has been
withdrawn.
(4) The claim of the assessee for a deduction in respect of any sum referred to
in sub-section (1) in the return of income for any tax year filed by him, shall be
allowed on the basis of information relating to such sum furnished by the payee
to the prescribed income-tax authority or the person authorised by such author­
ity, subject to verification as per the risk management strategy formulated by the
Board from time to time.
(5) Where a deduction for any tax year has been claimed and allowed in respect of
any payment of the nature referred to in this section, no deduction in respect of
such payment shall be allowed under any other provision of this Act in any tax year.
Deduction in respect of contributions given by companies to political parties.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (599, 12, 'Sec 136', 'Deduction in respect of contributions given by companies to political parties.', 'Income-tax Act, 2025', '2026-27', null, 136. (1) An assessee, being an Indian company, shall be allowed a deduction for
the amount contributed by it, other than by way of cash, during a tax year to
a political party registered under section 29A of the Representation of the People
Act, 1951 (43 of 1951) or an electoral trust.
(2) For the purposes of this section, the term “contribute”, with its grammatical
variations and cognate expressions shall have the same meaning as assigned to it
in section 182 of the Companies Act, 2013 (18 of 2013).
Deduction in respect of contributions given by any person to political parties., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 147, '136. (1) An assessee, being an Indian company, shall be allowed a deduction for
the amount contributed by it, other than by way of cash, during a tax year to
a political party registered under section 29A of the Representation of the People
Act, 1951 (43 of 1951) or an electoral trust.
(2) For the purposes of this section, the term “contribute”, with its grammatical
variations and cognate expressions shall have the same meaning as assigned to it
in section 182 of the Companies Act, 2013 (18 of 2013).
Deduction in respect of contributions given by any person to political parties.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (600, 12, 'Sec 137', 'Deduction in respect of contributions given by any person to political parties.', 'Income-tax Act, 2025', '2026-27', null, 137. An assessee, (other than a local authority and an artificial juridical person
wholly or partly funded by the Government), shall be allowed a deduction for
the amount contributed by him, other than by way of cash, during a tax year to a
political party registered under section 29A of the Representation of the People Act,
1951 (43 of 1951), or an electoral trust.
C.—Deductions in respect of certain incomes
Deductions in respect of profits and gains from industrial undertakings or
enterprises engaged in infrastructure development, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 149, '137. An assessee, (other than a local authority and an artificial juridical person
wholly or partly funded by the Government), shall be allowed a deduction for
the amount contributed by him, other than by way of cash, during a tax year to a
political party registered under section 29A of the Representation of the People Act,
1951 (43 of 1951), or an electoral trust.
C.—Deductions in respect of certain incomes
Deductions in respect of profits and gains from industrial undertakings or
enterprises engaged in infrastructure development, etc.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (601, 12, 'Sec 138', 'enterprises engaged in infrastructure development, etc.', 'Income-tax Act, 2025', '2026-27', null, 138. In respect of any tax year, where—
(a)	the gross total income of an assessee includes any profits and gains
derived by an undertaking or an enterprise from any business referred
to in section 80-IA of the Income-tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction is calculated as per the provisions of section
80-IA of the Income-tax Act, 1961 (43 of 1961); and
(ii)	the deduction under this Act shall be allo, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 151, '138. In respect of any tax year, where—
(a)	the gross total income of an assessee includes any profits and gains
derived by an undertaking or an enterprise from any business referred
to in section 80-IA of the Income-tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction is calculated as per the provisions of section
80-IA of the Income-tax Act, 1961 (43 of 1961); and
(ii)	the deduction under this Act shall be allowed only for such tax years,
as would have been allowed under section 80-IA of the Income-tax Act,
1961 (43 of 1961), as if the said Act had not been repealed.
Deductions in respect of profits and gains by an undertaking or enterprise
engaged in development of Special Economic Zone.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (602, 12, 'Sec 139', 'engaged in development of Special Economic Zone.', 'Income-tax Act, 2025', '2026-27', null, 139. In respect of any tax year, where—
(a)	the gross total income of an assessee, being a Developer, includes any
profits and gains derived by an undertaking or an enterprise from any
business of developing a Special Economic Zone, notified on or after the
1st April, 2005 under the Special Economic Zones Act, 2005 (28 of 2005)
referred to in section 80-IAB of the Income-tax Act, 1961 (43 of 1961);
and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions
that—
(i)	the amount of, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 153, '139. In respect of any tax year, where—
(a)	the gross total income of an assessee, being a Developer, includes any
profits and gains derived by an undertaking or an enterprise from any
business of developing a Special Economic Zone, notified on or after the
1st April, 2005 under the Special Economic Zones Act, 2005 (28 of 2005)
referred to in section 80-IAB of the Income-tax Act, 1961 (43 of 1961);
and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions
that—
(i)	the amount of deduction is calculated as per the provisions of section
80-IAB of the Income-tax Act, 1961 (43 of 1961); and
(ii)	the deduction under this Act shall be allowed only for such tax years, as
would have been allowed under section 80-IAB of the Income-tax Act,
1961 (43 of 1961), as if the said Act had not been repealed.
Special provision in respect of specified business.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (603, 12, 'Sec 140', 'Special provision in respect of specified business.', 'Income-tax Act, 2025', '2026-27', null, 140. (1) Where the gross total income of an assessee, being an eligible start-up,
includes any profits and gains derived from eligible business, there shall, as
per and subject to the provisions of this section, be allowed, in computing the total
income of the assessee, a deduction of an amount equal to 100% of the profits and
gains derived from such business for three consecutive tax years.
(2) The deduction specified in sub-section (1) may, at the option of the assessee, be
claimed by him for any three consecutive tax years out of ten years beginning from
the year in which the eligible start-up is incorporated.
(3) This section applies to a start-up which fulfils the following conditions:—
(a)	it is not formed by splitting up, or the reconstruction, of a business
already in existence;
(b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 155, '140. (1) Where the gross total income of an assessee, being an eligible start-up,
includes any profits and gains derived from eligible business, there shall, as
per and subject to the provisions of this section, be allowed, in computing the total
income of the assessee, a deduction of an amount equal to 100% of the profits and
gains derived from such business for three consecutive tax years.
(2) The deduction specified in sub-section (1) may, at the option of the assessee, be
claimed by him for any three consecutive tax years out of ten years beginning from
the year in which the eligible start-up is incorporated.
(3) This section applies to a start-up which fulfils the following conditions:—
(a)	it is not formed by splitting up, or the reconstruction, of a business
already in existence;
(b)	it is not formed by the transfer to a new business of machinery or plant
previously used for any purpose.
(4) Where the business of any undertaking carried on in India is discontinued in
any tax year by reason of extensive damage to, or destruction of, any building,
machinery, plant or furniture owned by the assessee and used for the purposes of
such business as a direct result of—
(a)	flood, typhoon, hurricane, cyclone, earthquake or other convulsion of
nature; or
(b)	riot or civil disturbance; or
(c)	accidental fire or explosion; or
(d)	action by an enemy or action taken in combating an enemy (whether
with or without a declaration of war),
and thereafter, at any time before the expiry of three years from the end of such tax
year, the business of such undertaking is re-established, reconstructed or revived by
the assessee, the condition referred to in sub-section (3)(a) shall not apply to such
undertaking which is so re-established, reconstructed or revived.
(5) For the purposes of sub-section (3)(b), any machinery or plant which was
used outside India by any person other than the assessee shall not be regarded as
machinery or plant previously used for any purpose, if all the following conditions
are fulfilled:—
(a)	such machinery or plant was not, at any time previous to the date of the
installation by the assessee, used in India;
(b)	such machinery or plant is imported into India; and
(c)	no deduction on account of depreciation in respect of such machinery
or plant has been allowed or is allowable under the provisions of this
Act in computing the total income of any person for any period prior to
the date of the installation of the machinery or plant by the assessee.
(6) Where in the case of a start-up, any machinery or plant or any part thereof pre­
viously used for any purpose is transferred to a new business and the total value of
the machinery or plant or part so transferred does not exceed 20% of the total value
of the machinery or plant used in the business, then, for the purposes of sub-section
(3)(b), the condition specified therein shall be deemed to have been complied with.
(7) Irrespective of anything contained in any other provision of this Act, the profits
and gains of an eligible business to which the provisions of sub-section (1) apply
shall, for the purposes of determining the quantum of deduction under that sub-sec­
tion for the tax year immediately succeeding the initial tax year or any subsequent
tax year, be computed as if such eligible business was the only source of income of
the assessee during the initial tax year and to every subsequent tax year up to and
including the tax year for which the determination is to be made.
(8) The deduction under sub-section (1) from profits and gains derived from an
eligible business shall not be admissible unless the accounts of the eligible busi­
ness for the tax year for which the deduction is claimed have been audited by an
accountant, before the specified date referred to in section 63 and the assessee
furnishes by that date the report of such audit in the prescribed form duly signed
and verified by such accountant.
(9) In a case where, any goods or services held—
(i)	for the purposes of the eligible business are transferred to any other
business carried on by the assessee; or
(ii)	for the purposes of any other business carried on by the assessee are
transferred to the eligible business,
and, in either case, the consideration, if any, for such transfer as recorded in
the accounts of the eligible business does not correspond to the market value of
such goods or services as on the date of the transfer, then, for the purposes of the
deduction under this section, the profits and gains of such eligible business shall
be computed as if the transfer, in either case, had been made at the market value
of such goods or services as on that date.
(10) For the purposes of sub-section (9), where, in the opinion of the Assessing Offi­
cer, the computation of the profits and gains of the eligible business in the manner
hereinbefore specified presents exceptional difficulties, the Assessing Officer may
compute such profits and gains on such reasonable basis as he may deem fit.
(11) For the purposes of sub-section (9), “market value”, in relation to any goods
or services, means—
(i)	the price that such goods or services would ordinarily fetch in the open
market; or
(ii)	the arm’s length price as defined in section 173(a), where the transfer of
such goods or services is a specified domestic transaction referred to in
section 164.
(12) Where any amount of profits and gains of an undertaking or of an enterprise
in the case of an assessee is claimed and allowed under this section for any tax year,
deduction to the extent of such profits and gains shall not be allowed under any
other provisions of Part C of this Chapter and shall in no case exceed the profits
and gains of such eligible business of undertaking or enterprise, as the case may be.
(13) Where it appears to the Assessing Officer that owing to the close connection
between the assessee carrying on the eligible business to which this section applies
and any other person, or for any other reason, the course of business between them
is so arranged that the business transacted between them produces to the assessee
more than the ordinary profits which might be expected to arise in such eligible
business, the Assessing Officer shall, in computing the profits and gains of such
eligible business for the purposes of the deduction under this section, take the
amount of profits as may be reasonably deemed to have been derived therefrom.
(14) Where the arrangement as mentioned in sub-section (13) involv
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (604, 12, 'Sec 141', 'Deduction in respect of profits and gains from certain industrial under-takings.', 'Income-tax Act, 2025', '2026-27', null, 141. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from any business referred to in section 80-IB of the Income-
tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 157, '141. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from any business referred to in section 80-IB of the Income-
tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (605, 12, 'Sec 142', 'Deductions in respect of profits and gains from housing projects.', 'Income-tax Act, 2025', '2026-27', null, 142. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from the business of developing and building housing projects or
rental housing projects referred to in section 80-IBA of the Income-tax
Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction is calculated as per the provisions of section
80-IBA of the Income-tax Act, 1961 (43 of 1961); and
(ii)the , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 159, '142. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from the business of developing and building housing projects or
rental housing projects referred to in section 80-IBA of the Income-tax
Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction is calculated as per the provisions of section
80-IBA of the Income-tax Act, 1961 (43 of 1961); and
(ii)the deduction under this Act shall be allowed only for such tax years, as
would have been allowed under section 80-IBA of the Income-tax Act,
1961 (43 of 1961), as if the said Act had not been repealed.
Special provisions in respect of certain undertakings in North-Eastern States.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (606, 12, 'Sec 143', 'Special provisions in respect of certain undertakings in North-Eastern States.', 'Income-tax Act, 2025', '2026-27', null, 143. (1) Where the gross total income of an assessee includes any profits and gains
derived by an undertaking, to which this section applies, from any busi­
ness referred to in sub-section (2), there shall be allowed, in computing the total
income of the assessee, a deduction of an amount equal to 100% of the profits and
gains derived from such business for ten consecutive tax years commencing with
the initial tax year.
(2) This section applies to any undertaking which during the period beginning on
the 1st April, 2007 and ending before the 1st April, 2017, has begun or begins, in
any of the North-Eastern States,—
(a)	to manufacture or produce any eligible article or thing; or
(b)	to undertake substantial expansion to manufacture or produce any eli­
gible article or thing; or
(c)	to carry , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 161, '143. (1) Where the gross total income of an assessee includes any profits and gains
derived by an undertaking, to which this section applies, from any busi­
ness referred to in sub-section (2), there shall be allowed, in computing the total
income of the assessee, a deduction of an amount equal to 100% of the profits and
gains derived from such business for ten consecutive tax years commencing with
the initial tax year.
(2) This section applies to any undertaking which during the period beginning on
the 1st April, 2007 and ending before the 1st April, 2017, has begun or begins, in
any of the North-Eastern States,—
(a)	to manufacture or produce any eligible article or thing; or
(b)	to undertake substantial expansion to manufacture or produce any eli­
gible article or thing; or
(c)	to carry on any eligible business.
(3) This section applies to any undertaking which fulfils all the following conditions:—
(a)	it is not formed by splitting up, or the reconstruction, of a business
already in existence (other than an undertaking which is formed as a
result of the re-establishment, reconstruction or revival by the assessee of
the business of any such undertaking as is referred to in section 140(4),
in the circumstances and within the period specified therein);
(b)	it is not formed by the transfer to a new business of machinery or plant
previously used for any purpose.
(4) For the purposes of sub-section (3)(b), the provisions of section 140(5) and (6)
shall apply.
(5) Irrespective of anything contained in any other provision of this Act, in com­
puting the total income of the assessee, no deduction shall be allowed under any
other section contained in this Chapter in relation to the profits and gains of the
undertaking.
(6) Irrespective of anything contained in this Act, no deduction shall be allowed to
any undertaking under this section, where the total period of deduction inclusive
of the period of deduction under this section or under second proviso to section
80-IB(4) of the Income-tax Act, 1961 (43 of 1961) exceeds ten tax years.
(7) The provisions contained in section 140(7) to (15) shall, so far as may be, apply
to the eligible undertaking under this section.
(8) For the purposes of this section,—
(a)	“eligible article or thing” means the article or thing other than the
following:—
(i)	goods falling under Chapter 24 of the First Schedule to the Central
Excise Tariff Act, 1985 (5 of 1986), which pertains to tobacco and
manufactured tobacco substitutes;
(ii)	pan masala as covered under Chapter 21 of the First Schedule to
the Central Excise Tariff Act, 1985 (5 of 1986);
(iii)	plastic carry bags of less than twenty microns as specified by the
Ministry of Environment and Forests vide notification numbers
S.O. 705(E), dated the 2nd September, 1999 and S.O. 698(E), dated
the 17th June, 2003; and
(iv)	goods falling under Chapter 27 of the First Schedule to the Central
Excise Tariff Act, 1985 (5 of 1986), produced by petroleum oil or
gas refineries;
(b)	“eligible business” means the business of—
(i)	hotel (not below two star category);
(ii)	adventure and leisure sports including ropeways;
(iii)	providing medical and health services in the nature of nursing home
with a minimum capacity of twenty-five beds;
(iv)	running an old-age home;
(v)	operating vocational training institute for hotel management,
catering and food craft, entrepreneurship development, nursing
and para-medical, civil aviation related training, fashion designing
and industrial training;
(vi)	running information technology related training centre;
(vii)	manufacturing of information technology hardware; and
(viii)	bio-technology;
(c)	“initial tax year” means the tax year in which the undertaking begins
to manufacture or produce articles or things, or completes substantial
expansion;
(d)	“North-Eastern States” means the States of Arunachal Pradesh, Assam,
Manipur, Meghalaya, Mizoram, Nagaland, Sikkim and Tripura;
(e)	“substantial expansion” means increase in the investment in the plant
and machinery by at least 25% of the book value of plant and machinery
(before taking depreciation in any year), as on the first day of the tax
year in which the substantial expansion is undertaken.
Special provisions in respect of newly established Units in Special Economic
Zones.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (607, 12, 'Sec 144', 'Zones.', 'Income-tax Act, 2025', '2026-27', null, 144. In respect of any tax year, where—
(a)	in computing the total income of an assessee, being an entrepreneur
as referred to in section 2(j) of the Special Economic Zones Act, 2005
(28 of 2005), who begins to manufacture or produce articles or things
or provide any services, as referred to in section 10AA of the Income-tax
Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from the export, of such articles or things or from services for
such tax year under the provisions of the said section, if the said Act had
not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 163, '144. In respect of any tax year, where—
(a)	in computing the total income of an assessee, being an entrepreneur
as referred to in section 2(j) of the Special Economic Zones Act, 2005
(28 of 2005), who begins to manufacture or produce articles or things
or provide any services, as referred to in section 10AA of the Income-tax
Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from the export, of such articles or things or from services for
such tax year under the provisions of the said section, if the said Act had
not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—
(i)	the amount of deduction is calculated as per the provisions of section
10AA of the Income-tax Act, 1961 (43 of 1961); and
(ii)	the deduction under this Act shall be allowed only for such tax years,
as would have been allowed under section 10AA of the Income-tax Act,
1961 (43 of 1961), as if the said Act had not been repealed.
Deduction for businesses engaged in collecting and processing of bio-de­
gradable waste.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (608, 12, 'Sec 145', 'gradable waste.', 'Income-tax Act, 2025', '2026-27', null, 145. If the gross total income of an assessee includes any profits and gains
derived from the business of collecting and processing or treating of bio-
degradable waste for,—
(a)	generating power; or
(b)	producing bio-fertilizers, bio-pesticides or other biological agents; or
(c)	producing bio-gas; or
(d)	making pellets or briquettes for fuel or organic manure,
there shall be allowed a deduction equal to the whole amount of such profits and
gains for five consecutive tax years, beginning with the tax year in which such
business commences.
Deduction in respect of additional employee cost., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 165, '145. If the gross total income of an assessee includes any profits and gains
derived from the business of collecting and processing or treating of bio-
degradable waste for,—
(a)	generating power; or
(b)	producing bio-fertilizers, bio-pesticides or other biological agents; or
(c)	producing bio-gas; or
(d)	making pellets or briquettes for fuel or organic manure,
there shall be allowed a deduction equal to the whole amount of such profits and
gains for five consecutive tax years, beginning with the tax year in which such
business commences.
Deduction in respect of additional employee cost.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (609, 12, 'Sec 147', 'Financial Services Centre.', 'Income-tax Act, 2025', '2026-27', null, 147. (1) Where the following assessee has any income of the nature referred to
in sub-section (3), there shall be allowed a deduction equal to 100% of such
income:—
(a)	a scheduled bank, or a bank incorporated under the laws of a country
outside India, and having an Offshore Banking Unit in a Special Economic
Zone; or
(b)	a unit of an International Financial Services Centre.
13[(2)Irrespective of anything contained in section 80LA of the Income-tax Act, 1961
(43 of 1961), the deduction shall be allowed,—
(a)	for an entity mentioned in sub-section (1)(a),—
(i)	for twenty consecutive tax years beginning from the relevant tax year;
and
(ii)	in a case, where the tenth year, out of the period of ten consecutive
years of deduction allowed under section 80LA(1) of the said Act has
ended on the 31, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 167, '147. (1) Where the following assessee has any income of the nature referred to
in sub-section (3), there shall be allowed a deduction equal to 100% of such
income:—
(a)	a scheduled bank, or a bank incorporated under the laws of a country
outside India, and having an Offshore Banking Unit in a Special Economic
Zone; or
(b)	a unit of an International Financial Services Centre.
13[(2)Irrespective of anything contained in section 80LA of the Income-tax Act, 1961
(43 of 1961), the deduction shall be allowed,—
(a)	for an entity mentioned in sub-section (1)(a),—
(i)	for twenty consecutive tax years beginning from the relevant tax year;
and
(ii)	in a case, where the tenth year, out of the period of ten consecutive
years of deduction allowed under section 80LA(1) of the said Act has
ended on the 31st March, 2025, for further ten consecutive years from', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (610, 12, 'Sec 148', 'Deduction in respect of certain inter-corporate dividends.', 'Income-tax Act, 2025', '2026-27', null, 148. (1) If the gross total income of a domestic company in any tax year includes
any income by way of dividends from—
(a)	any other domestic company; or
(b)	a foreign company; or
(c)	a business trust,
such domestic company shall be allowed a deduction of an amount equal to so much
of the income by way of dividends received from the person mentioned in clause
(a) or (b) or (c) as does not exceed the amount of dividend distributed by it at least
one month before the due date for filing the return of income under section 263(1).
(2) Where any deduction, in respect of the amount of dividend distributed by the
domestic company, has been allowed under sub-section (1) in any tax year, no
deduction shall be allowed in respect of such amount in any other tax year.
Deduction in respect of income of, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 169, '148. (1) If the gross total income of a domestic company in any tax year includes
any income by way of dividends from—
(a)	any other domestic company; or
(b)	a foreign company; or
(c)	a business trust,
such domestic company shall be allowed a deduction of an amount equal to so much
of the income by way of dividends received from the person mentioned in clause
(a) or (b) or (c) as does not exceed the amount of dividend distributed by it at least
one month before the due date for filing the return of income under section 263(1).
(2) Where any deduction, in respect of the amount of dividend distributed by the
domestic company, has been allowed under sub-section (1) in any tax year, no
deduction shall be allowed in respect of such amount in any other tax year.
Deduction in respect of income of co-operative societies.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (611, 12, 'Sec 149', 'Deduction in respect of income of co-operative societies.', 'Income-tax Act, 2025', '2026-27', null, 149. (1) If the gross total income of an assessee, being a co-operative society,
includes any income referred to in sub-section (2), the sums specified in
the said sub-section shall, in accordance with and subject to the provisions of this
section, be allowed as deduction in computing the total income of such assessee.
(2) The sums referred to in sub-section (1) shall be the following:—
(a)	in the case of a co-operative society engaged in—
(i)	carrying on the business of banking or providing credit facilities
to its members; or
(ii)	a cottage industry; or
(iii)	the marketing of agricultural produce grown by its members; or
(iv)	the purchase of agricultural implements, seeds, livestock or other
articles intended for agriculture for the purpose of supplying them
to its members; or
(v)	the pr, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 171, '149. (1) If the gross total income of an assessee, being a co-operative society,
includes any income referred to in sub-section (2), the sums specified in
the said sub-section shall, in accordance with and subject to the provisions of this
section, be allowed as deduction in computing the total income of such assessee.
(2) The sums referred to in sub-section (1) shall be the following:—
(a)	in the case of a co-operative society engaged in—
(i)	carrying on the business of banking or providing credit facilities
to its members; or
(ii)	a cottage industry; or
(iii)	the marketing of agricultural produce grown by its members; or
(iv)	the purchase of agricultural implements, seeds, livestock or other
articles intended for agriculture for the purpose of supplying them
to its members; or
(v)	the processing, without the aid of power, of the agricultural produce
of its members; or
(vi)	the collective disposal of the labour of its members; or
(vii)	fishing or allied activities, that is to say, the catching, curing, pro­
cessing, preserving, storing or marketing of fish or the purchase of
materials and equipment in connection therewith for the purpose
of supplying them to its members,
the whole of the amount of profits and gains of business attributable to
any one or more of such activities;
(b)	in the case of a co-operative society, being a primary society engaged in
supplying milk, oilseeds, 15[cotton seed, cattle feed,] fruits, or vegetables
raised or grown by its members to—
(i)	a federal co-operative society, being a society, engaged in the busi­
ness of supplying milk, oilseeds, 15[cotton seed, cattle feed,] fruits
or vegetables; or
(ii)	the Government or a local authority; or
(iii)	a Government company, as defined in section 2(45) of the
Companies Act, 2013 (18 of 2013), or a corporation established by
or under a Central Act or State Act or Provincial Act, engaged in
supplying milk, oilseeds, 15[cotton seed, cattle feed,] fruits or vege­
tables, as the case may be, to the public,
the whole of the amount of profits and gains of such business;
(c)	in the case of a co-operative society engaged in activities other than those
specified in clause (a) or (b), (either independently of, or in addition to,
all or any of the activities so specified), that amount of profits and gains
attributable to such activities as does not exceed—
(i)	` 100000, if the society is a consumers’ co-operative society; and
(ii)	` 50000, in any other case;
16[(d)	in respect of any income derived by the co-operative society from its invest­
ments with any other co-operative society by way of—', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (612, 12, 'Sec 150', 'Income-tax Act, 2025 — Section 150', 'Income-tax Act, 2025', '2026-27', null, 150. (1) If the gross total income of an assessee being a federal co-operative, in any
tax year, includes any income by way of dividends received from its investment
with any company, a deduction shall be allowed from such income, to the extent of
the amount which,—
(a)	has arisen from such investment as recorded in its books of account on or
before the 31st January, 2026; and
(b)	has been distributed by it to its members at least one month before the due
date for filing the return of income under section 263(1).
(2) The provisions of this section shall not apply to any tax year beginning on or after
the 1st April, 2029.
(3) For the purposes of this section, “federal co-operative” means a “federal co-opera­
tive” as defined in section 3(k)of the Multi-State Co-operative Societies Act, 2002, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 173, '150. (1) If the gross total income of an assessee being a federal co-operative, in any
tax year, includes any income by way of dividends received from its investment
with any company, a deduction shall be allowed from such income, to the extent of
the amount which,—
(a)	has arisen from such investment as recorded in its books of account on or
before the 31st January, 2026; and
(b)	has been distributed by it to its members at least one month before the due
date for filing the return of income under section 263(1).
(2) The provisions of this section shall not apply to any tax year beginning on or after
the 1st April, 2029.
(3) For the purposes of this section, “federal co-operative” means a “federal co-opera­
tive” as defined in section 3(k)of the Multi-State Co-operative Societies Act, 2002 (39
of 2002) and notified as such by the Central Government.]
Deduction in respect of royalty income, etc., of authors of certain books other
than text-books.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (613, 12, 'Sec 151', 'than text-books.', 'Income-tax Act, 2025', '2026-27', null, 151. (1) Where, in the case of an individual, being an author resident in India,
the gross total income includes any income, derived by him in the exercise
of his profession, on account of any lump sum consideration for the assignment or
grant of any of his interests in the copyright of any book being a work of literary,
artistic or scientific nature, or of royalty or copyright fees (whether receivable in
lump sum or otherwise) in respect of such book, there shall, as per and subject to the
provisions of this section, be allowed, in computing the total income of the assessee,
a deduction from such income, computed in the manner specified in sub-section
(2).
(2) The deduction under this section shall be equal to the whole of such income
referred to in sub-section (1), or an amount of ` 3000, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 175, '151. (1) Where, in the case of an individual, being an author resident in India,
the gross total income includes any income, derived by him in the exercise
of his profession, on account of any lump sum consideration for the assignment or
grant of any of his interests in the copyright of any book being a work of literary,
artistic or scientific nature, or of royalty or copyright fees (whether receivable in
lump sum or otherwise) in respect of such book, there shall, as per and subject to the
provisions of this section, be allowed, in computing the total income of the assessee,
a deduction from such income, computed in the manner specified in sub-section
(2).
(2) The deduction under this section shall be equal to the whole of such income
referred to in sub-section (1), or an amount of ` 300000, whichever is less.
(3) Where the income by way of such royalty or the copyright fee is not a lump sum
consideration in lieu of all rights of the assessee in the book, so much of the income,
before allowing expenses attributable to such income, as is in excess of 15% of the
value of such books sold during the tax year shall be ignored for the purposes of
deduction under this section.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (614, 12, 'Sec 152', 'Deduction in respect of royalty on patents.', 'Income-tax Act, 2025', '2026-27', null, 152. (1) An assessee, being an individual, who is—
(a)	resident in India;
(b)	a patentee;
(c)	in receipt of income by way of royalty in respect of a patent registered
on or after the 1st April, 2003 under the Patents Act, 1970 (39 of 1970);
and
(d)	having gross total income for the tax year which includes royalty,
shall be allowed a deduction from such income computed in the manner specified
in sub-sections (2) to (7).
(2) The deduction under this section shall be equal to the whole of such income
referred to in sub-section (1) or ` 300000, whichever is less.
(3) Where a compulsory licence is granted in respect of any patent under the Patents
Act, 1970 (39 of 1970), the income by way of royalty for the purpose of allowing
deduction under this section shall not exceed the amount of royalty , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 177, '152. (1) An assessee, being an individual, who is—
(a)	resident in India;
(b)	a patentee;
(c)	in receipt of income by way of royalty in respect of a patent registered
on or after the 1st April, 2003 under the Patents Act, 1970 (39 of 1970);
and
(d)	having gross total income for the tax year which includes royalty,
shall be allowed a deduction from such income computed in the manner specified
in sub-sections (2) to (7).
(2) The deduction under this section shall be equal to the whole of such income
referred to in sub-section (1) or ` 300000, whichever is less.
(3) Where a compulsory licence is granted in respect of any patent under the Patents
Act, 1970 (39 of 1970), the income by way of royalty for the purpose of allowing
deduction under this section shall not exceed the amount of royalty under the terms
and conditions of a licence settled by the Controller under that Act.
(4) In respect of any income earned from any source outside India, so much of the
income, shall be taken into account for the purpose of this section as is brought
into India by, or on behalf of, the assessee in convertible foreign exchange within
six months from the end of the tax year in which such income is earned or within
such further period as the competent authority referred to in section 151(8)(c)may
allow in this behalf.
(5) No deduction under this section shall be allowed unless the assessee furnishes a
certificate in the prescribed form, duly signed by the authority as may be prescribed,
along with the return of income setting forth such particulars as may be prescribed.
(6) No deduction under this section shall be allowed in respect of any income
earned from any source outside India, unless the assessee furnishes a certificate in
such form, from the authority or authorities, as may be prescribed, along with the
return of income.
(7) Where a deduction for any tax year has been claimed and allowed in respect of
any income referred to in this section, no deduction in respect of such income shall
be allowed under any other provision of this Act in any tax year.
(8) For the purposes of this section,—
(a)	“Controller” means the authority as defined in section 2(1)(b) of the
Patents Act, 1970 (39 of 1970);
(b)	“lump sum” includes a non-returnable advance payment for royalties;
(c)	“patent” means any patent granted, including a patent of addition, under
the Patents Act, 1970 (39 of 1970);
(d)	“patentee” means the true and first inventor recorded as the patentee
under the Patents Act, 1970 (39 of 1970), including joint patentees
recorded as such true and first inventors;
(e)	“patent of addition” shall have the same meaning as assigned to it in
section 2(1)(q) of the Patents Act, 1970 (39 of 1970);
(f)	“patented article” and “patented process” shall have the same meanings
as assigned to them in section 2(1)(o) of the Patents Act, 1970 (39 of
1970);
(g)	“royalty” in respect of a patent, means consideration for—
(i)	the transfer of all or any rights (including the granting of a licence)
in respect of a patent; or
(ii)	the imparting of any information concerning the working of, or the
use of, a patent; or
(iii)	the use of any patent; or
(iv)	the rendering of any services in connection with the activities
referred to in sub-clauses (i) to (iii), but does not include any
consideration,—
(A)	which would be the income of the recipient chargeable under
the head “Capital gains”; or
(B)	for sale of product manufactured with the use of patented
process or of the patented article for commercial use;
(h)	“true and first inventor” shall have the same meaning as assigned to it
in section 2(1)(y) of the Patents Act, 1970 (39 of 1970).
D.—Deductions in respect of other incomes
Deduction for interest on deposits.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (615, 12, 'Sec 154', 'Deduction in case of a person with disability.', 'Income-tax Act, 2025', '2026-27', null, 154.	(1) An individual, being resident in India, who is certified by a medical
authority, at any time during the tax year, as a person with disability or
person with severe disability, shall be allowed a deduction of ` 75000 or ` 125000,
respectively, while computing his total income.
(2) The deduction under sub-section (1) shall be allowed only if all of the following
conditions are fulfilled:—
(a)	the individual furnishes a copy of the certificate issued by the medical
authority;
(b)	if the certificate specifies that the disability needs reassessment of its
extent after a period stipulated in it, the deduction shall not be allowed
for any tax year succeeding the tax year in which the certificate expires,
unless a new disability certificate is obtained and furnished; and
(c)	the certifica, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 179, '154.	(1) An individual, being resident in India, who is certified by a medical
authority, at any time during the tax year, as a person with disability or
person with severe disability, shall be allowed a deduction of ` 75000 or ` 125000,
respectively, while computing his total income.
(2) The deduction under sub-section (1) shall be allowed only if all of the following
conditions are fulfilled:—
(a)	the individual furnishes a copy of the certificate issued by the medical
authority;
(b)	if the certificate specifies that the disability needs reassessment of its
extent after a period stipulated in it, the deduction shall not be allowed
for any tax year succeeding the tax year in which the certificate expires,
unless a new disability certificate is obtained and furnished; and
(c)	the certificate referred to in clauses (a) and (b) of this sub-section is
furnished in the form and manner, as may be prescribed, along with the
return of income under section 263 for the tax year in which the deduc­
tion is claimed.
(3) For the purposes of this section, “disability”, “medical authority”, “person with
disability” or “person with severe disability” shall have the same meanings as pro­
vided in section 127.
CHAPTER IX
REBATES AND RELIEFS
A.—Rebates and reliefs
Rebate to be allowed in computing income-tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (616, 34, 'Sec 199', 'Tax on income of certain manufacturing domestic companies.', 'Income-tax Act, 2025', '2026-27', null, 199. (1) Irrespective of anything contained in this Act, but subject to the provisions
of Parts A, B, E and this Part (other than sections 20071 and 201) of this Chapter,
the income-tax payable in respect of the total income of a person, being a domestic
company, for any tax year, shall, at the option of such person, be computed at the
rate of 25% subject to the following conditions:—
(a)	the company has been set-up and registered on or after the 1st March,
2016;
(b)	the company is not engaged in any business other than the business of
manufacture or production of any article or thing and research in relation
to, or distribution of, such article or thing manufactured or produced by
it; and
(c)	the total income of the company has been computed,—
(i)	without any deduction under—
(A)	section , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 196, '199. (1) Irrespective of anything contained in this Act, but subject to the provisions
of Parts A, B, E and this Part (other than sections 20071 and 201) of this Chapter,
the income-tax payable in respect of the total income of a person, being a domestic
company, for any tax year, shall, at the option of such person, be computed at the
rate of 25% subject to the following conditions:—
(a)	the company has been set-up and registered on or after the 1st March,
2016;
(b)	the company is not engaged in any business other than the business of
manufacture or production of any article or thing and research in relation
to, or distribution of, such article or thing manufactured or produced by
it; and
(c)	the total income of the company has been computed,—
(i)	without any deduction under—
(A)	section 45(2) or 47(1)(b); or
(B)	Chapter VIII-C, other than the provisions of section 146; or
(C)	sections specified in section 205(1)(a) to (g);
(ii)	without set off of any loss carried forward from any earlier tax year,
if such loss is attributable to any of the deductions referred to in
sub-clause (i).
(2) The loss referred to in sub-section (1)(c)(ii) shall be deemed to have been given
full effect to and no further deduction for such loss shall be allowed for any sub­
sequent year.
(3) The provisions of this section shall not apply unless an option is exercised by
the person in the manner as may be prescribed on or before the due date specified
under section 263(1) for furnishing the first of the returns of income which such
person is required to furnish and such option once exercised, shall apply to subse­
quent tax years.
(4) Once the option under sub-section (3) has been exercised for any tax year, it
cannot be subsequently withdrawn for the same or any other tax year, except where
the person exercises option under section 200.
Tax on income of certain domestic companies.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (617, 34, 'Sec 200', 'Tax on income of certain domestic companies.', 'Income-tax Act, 2025', '2026-27', null, 200. (1) Irrespective of anything contained in this Act but subject to the provisions
of Parts A, B, E and this Part (other than sections 199 and 201) of this
Chapter, the income-tax payable for a tax year shall be at the rate of 22%, at the
option of a person being a domestic company, in respect of the total income of such
person computed in the following manner:—
(a)	without any deduction under—
(i)	section 45(2) or 47(1)(b); or
(ii)	Chapter VIII other than provisions of section 146 or 148; or
(iii)	sections specified in section 205(1)(a) to (g);
(b)	without set off of any loss carried forward or depreciation from any
earlier tax year, if such loss or depreciation is attributable to any of the
deductions referred to in clause (a);
(c)	without set off of any loss or allowance for unabsorb, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 198, '200. (1) Irrespective of anything contained in this Act but subject to the provisions
of Parts A, B, E and this Part (other than sections 199 and 201) of this
Chapter, the income-tax payable for a tax year shall be at the rate of 22%, at the
option of a person being a domestic company, in respect of the total income of such
person computed in the following manner:—
(a)	without any deduction under—
(i)	section 45(2) or 47(1)(b); or
(ii)	Chapter VIII other than provisions of section 146 or 148; or
(iii)	sections specified in section 205(1)(a) to (g);
(b)	without set off of any loss carried forward or depreciation from any
earlier tax year, if such loss or depreciation is attributable to any of the
deductions referred to in clause (a);
(c)	without set off of any loss or allowance for unabsorbed depreciation
deemed so under section 116, if such loss or depreciation is attributable
to any of the deductions referred to in clause (a).
(2) Where the person fails to satisfy the requirements contained in sub-section (1)
in any tax year, the option shall become invalid in respect of the said tax year and
subsequent years and other provisions of the Act shall apply, as if the option had
not been exercised for such tax year and for subsequent years.
(3) The loss and depreciation referred to in sub-section (1)(b) and (c) shall be
deemed to have been given full effect to and no further deduction for such loss or
depreciation shall be allowed for any subsequent year.
(4) In case of a person, having a Unit in the International Financial Services Centre,
which has exercised option under sub-section (5), the requirements contained in
sub-section (1) shall be modified to the extent that the deduction as referred to in
section 147 shall be available to such Unit subject to fulfilment of the conditions
contained in that section.
(5) The provisions of this section shall not apply unless the option is exercised by
the person in such manner as may be prescribed on or before the due date speci­
fied under section 263(1)for furnishing the return of income and such option once
exercised, shall apply to subsequent tax years.
(6) Once the option under this section has been exercised for any tax year, it shall
not be subsequently withdrawn for the same or any other tax year.
(7) In case of a person, being a domestic company, where the option exercised by
it under section 201, has been rendered invalid due to violation of the conditions
contained in section 205(2)(b) or (c) or (d), such person may exercise the option
under this section.
Tax on income of new manufacturing domestic companies.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (618, 34, 'Sec 395', 'Certificates.', 'Income-tax Act, 2025', '2026-27', null, 395. (1) Where tax is required to be deducted on any income or sum under this
Chapter, then subject to the rules made under this Act,—
(a)the payee may make an application before the Assessing Officer for
deduction of income-tax at a lower rate or no deduction of income-tax,
as the case may be; and
(b)the Assessing Officer on being satisfied that the total income of the
payee justifies deduction of income-tax at a lower rate or no deduction
of income-tax, as the case may be, shall issue to him a certificate as
appropriate; and
90[(c)	when a certificate is issued under clause (b) or sub-section (6), as the case
may be, the person responsible for paying the income or sum shall deduct
the tax at the rate specified in such certificate, or deduct no income-tax, as
the case may be, till its vali, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 200, '395. (1) Where tax is required to be deducted on any income or sum under this
Chapter, then subject to the rules made under this Act,—
(a)the payee may make an application before the Assessing Officer for
deduction of income-tax at a lower rate or no deduction of income-tax,
as the case may be; and
(b)the Assessing Officer on being satisfied that the total income of the
payee justifies deduction of income-tax at a lower rate or no deduction
of income-tax, as the case may be, shall issue to him a certificate as
appropriate; and
90[(c)	when a certificate is issued under clause (b) or sub-section (6), as the case
may be, the person responsible for paying the income or sum shall deduct
the tax at the rate specified in such certificate, or deduct no income-tax, as
the case may be, till its validity.]
(2)(a) The person responsible for paying to a non-resident any sum as mentioned in
section 393(2) (Table: Sl. No. 17), may make an application to the Assessing Officer
in such form and manner as may be prescribed, where he considers that the whole
of such sum would not be chargeable in the case of the recipient;
(b)the application under clause (a) shall be for determination of the appropriate
proportion of the sum chargeable to tax, by the Assessing Officer in the manner as
may be prescribed; and', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (619, 34, 'Sec 396', 'Tax deducted is income received.', 'Income-tax Act, 2025', '2026-27', null, 396. The following sums shall be deemed as income received for the purposes of
computing the income of an assessee—
(a)	sums deducted under this Chapter; and, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 202, '396. The following sums shall be deemed as income received for the purposes of
computing the income of an assessee—
(a)	sums deducted under this Chapter; and', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (620, 34, 'Sec 397', 'Compliance and reporting.', 'Income-tax Act, 2025', '2026-27', null, 397. (1)(a) Every person deducting or collecting tax shall apply for allotment
of a tax deduction and collection account number to the Assessing Officer
within such time as may be prescribed, if that person has not already been allotted
such number;
(b)where a tax deduction and collection account number has been allotted to a
person, such person shall quote such number in all challans, statements, certificates
referred to in this Chapter, and in all documents pertaining to such transactions as
may be prescribed in the interests of revenue;
92[(c) the provisions of clause (a) shall not apply to—
(i)	a person in respect of a transaction where he is required to deduct tax under
section 393(1) [Table: Sl. No. 2(i), 3(i) or 6(ii)]; or
(ii)	a person referred to in section 393(4) [Table: Sl. No. , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 204, '397. (1)(a) Every person deducting or collecting tax shall apply for allotment
of a tax deduction and collection account number to the Assessing Officer
within such time as may be prescribed, if that person has not already been allotted
such number;
(b)where a tax deduction and collection account number has been allotted to a
person, such person shall quote such number in all challans, statements, certificates
referred to in this Chapter, and in all documents pertaining to such transactions as
may be prescribed in the interests of revenue;
92[(c) the provisions of clause (a) shall not apply to—
(i)	a person in respect of a transaction where he is required to deduct tax under
section 393(1) [Table: Sl. No. 2(i), 3(i) or 6(ii)]; or
(ii)	a person referred to in section 393(4) [Table: Sl. No. 12.C(a)]in respect of a
transaction where he is required to deduct tax on consideration for transfer
of a virtual digital asset under section 393(1) [Table: Sl. No. 8(vi)]; or
(iii)	a resident individual or Hindu undivided family in respect of a transaction
where he is required to deduct tax on any consideration for the transfer of
any immovable property under section 393(2) [Table: Sl. No. 17]; or
(iv)	a person notified in this regard by the Central Government.]
(2)(a) Irrespective of anything contained in any other provision of this Act, every
person, entitled to receive any amount on which tax is deductible or, paying any
amount on which tax is collectible, shall furnish his valid Permanent Account Num­
ber to the person responsible for deducting or collecting tax;
(b) in case of failure to comply with provisions of clause (a)—
(i)	tax shall be deducted at the higher of the following rates:—
(A)	at the rate specified in the relevant provision of this Act; or
(B)	at the rate or rates in force; or
(C)	at the rate of 5% where tax is required to be deducted under section
393(1) [Table: Sl. No. 8(ii) or 8(v)]; or 20% in any other case;
(ii)	tax shall be collected at the higher of the following rates, not exceeding
20%—
(A)at twice the rate specified in the relevant provision of this Act; or
(B)at the rate of 5%;
(c) the provisions of clause (b)(i) shall not apply to a non-resident, not being a
company or a foreign company, in respect of—
(i)	payment of interest on long-term bonds as specified in section 393(2)
(Table: Sl. Nos. 2, 3 and 4); and
(ii)	any other payment subject to such conditions, as may be prescribed;
(d) the provisions of clause (b)(ii) shall not apply to a non-resident who does not
have permanent establishment in India (which includes a fixed place of business
through which the business of the enterprise is wholly or partly carried on);
(e) in respect of rent specified in section 393(1) [Table: Sl. No. 2(i)], if the tax is
required to be deducted as per clause (b)(i), then such deduction shall not exceed
the amount of rent payable for the last month of the tax year or the last month of
the tenancy, as the case may be;
(f) if a person does not furnish his valid Permanent Account Number in—
(i)	any declaration under section 393(6) or 394(2), then such declaration
becomes invalid;
(ii)	any application made under provisions of section 395(1) or (3), then no
certificate under such provisions shall be granted;
(g) if any declaration becomes invalid under clause (f)(i), then the deductor or
collector shall deduct or collect tax as per the provisions of clause (b)(i) or (ii) as
the case may be;
(h) the deductee or collectee shall furnish his valid Permanent Account Number to
the deductor or collector, as the case may be, and the same shall be indicated in all
bills, vouchers, correspondence and other documents which are sent to each other.
(3)(a)Every person responsible for deduction or collection of tax or employer
referred to in section 392(2)(a) shall pay the amount so deducted or collected or
determined as per section 392(2)(b) the credit of the Central Government, in such
time as may be prescribed;
(b) every person responsible for deduction or collection of tax or employer referred
to in section 392(2)(a), after paying the tax to the credit of the Central Government
as per clause (a), shall deliver or cause to be delivered to the prescribed income-tax
authority or the person authorised by such authority, a statement for such period,
in such form, verified in such manner, giving such particulars, and within such
time, as may be prescribed31;
(c)every prescribed authority as per clause (b), shall deliver a statement in such
form and manner as may be prescribed, to the buyer or licensor or lessee referred
to in section 394(1) (Table: Sl. Nos. 1 to 4 or 9);
(d) every person responsible for paying to a non-resident, not being a company or a
foreign company, any sum, whether or not chargeable under this Act, shall furnish
the information relating to payment of such sum, in such form and manner as may
be prescribed;
(e) in case of an office of the Government,—
(i)	where the sum deducted under this Chapter or tax referred to in section
392(2)(a); or
(ii)	where the sum collected under section 394(1) (Table: Sl. Nos. 1 to 5 or
9),
has been paid to the credit of the Central Government without the production of a
challan, the Pay and Accounts Officer or the Treasury Officer or the Cheque Drawing
and Disbursing Officer or any other person, who is responsible for crediting such
sum or tax to the credit of the Central Government, shall deliver or cause to be
delivered to the prescribed authority or the person authorised by such authority, a
statement in such form, verified in such manner, giving such particulars and within
such time, as may be prescribed;
(f) every person referred to in clause (b) or (e) may correct any discrepancy or
update the information furnished, in the statement delivered under the said clauses,
by delivering a correction statement in such form and verified in such manner as
may be prescribed, to the prescribed authority under the said clauses, within two
years from the end of the tax year in which such statement is required to be delivered
under the said clauses or under section 200 of the Income-tax Act, 1961 (43 of 1961);
(g)(i) any banking company or co-operative society or public company referred to
in Note 1 to section 393(1) (Table: Sl. No. 5) responsible for paying to a resident
any income by way of interest, not exceeding the threshold limit mentioned in
section 393(1) [Table: Sl. No. 5(ii) and (iii)], shall deliver or cause to be delivered to
the prescribed income-
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (621, 34, 'Sec 399', 'Processing.', 'Income-tax Act, 2025', '2026-27', null, 399. (1) All statements of tax deducted at source or tax collected at source
including a correction statement shall be processed in the following
manner:—
(a)	the amounts deductible or collectible under this Chapter shall be com­
puted after making the following adjustments:—
(i)	any arithmetical error in the statement; or
(ii)	an incorrect claim apparent from any information in the statement;
(b)	the interest, if any, shall be computed on the basis of the amounts
deductible or collectible as reflected in the statement;
(c)	the fee, if any, shall be computed as per the provisions of section 93[427(1)
and (2)];
(d)
(i)	the amount payable by; or
(ii)	the amount of refund due to,
the deductor or collector shall be determined after adjustment of the
amount computed under clauses (b) and (c) ag, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 206, '399. (1) All statements of tax deducted at source or tax collected at source
including a correction statement shall be processed in the following
manner:—
(a)	the amounts deductible or collectible under this Chapter shall be com­
puted after making the following adjustments:—
(i)	any arithmetical error in the statement; or
(ii)	an incorrect claim apparent from any information in the statement;
(b)	the interest, if any, shall be computed on the basis of the amounts
deductible or collectible as reflected in the statement;
(c)	the fee, if any, shall be computed as per the provisions of section 93[427(1)
and (2)];
(d)
(i)	the amount payable by; or
(ii)	the amount of refund due to,
the deductor or collector shall be determined after adjustment of the
amount computed under clauses (b) and (c) against any amount paid
under section 397(3) or 398 or 93[427(1) and (2)]and any amount paid
otherwise by way of tax or interest or fee;
(e)an intimation shall be prepared or generated and sent to the deductor
or collector specifying the amount determined to be payable by, or the
amount of refund due to, him under clause (d);
(f)the amount of refund due to a deductor or collector in pursuance of
the determination under clause (d) shall be granted to the deductor or
collector.
(2) The intimation under this section shall be sent within one year from the end of
the tax year in which the statement is filed.
(3) The Board may make a scheme for centralised processing of statements, as
required under sub-section (1).
Power of Central Government to relax provisions of this Chapter.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (622, 34, 'Sec 400', 'Power of Central Government to relax provisions of this Chapter.', 'Income-tax Act, 2025', '2026-27', null, 400. (1) The Central Government may, by notification provide that deduction or
collection of tax shall not be made or is to be made at such lower rate, from
such payment or receipt and in respect of such person or class of persons., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 208, '400. (1) The Central Government may, by notification provide that deduction or
collection of tax shall not be made or is to be made at such lower rate, from
such payment or receipt and in respect of such person or class of persons.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (623, 34, 'Sec 401', 'Bar against direct demand on assessee.', 'Income-tax Act, 2025', '2026-27', null, 401.	Where tax is deductible at the source under this Chapter, the assessee
shall not be called upon to pay the tax himself to the extent to which tax
has been deducted from that income.
Interpretation., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 210, '401.	Where tax is deductible at the source under this Chapter, the assessee
shall not be called upon to pay the tax himself to the extent to which tax
has been deducted from that income.
Interpretation.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (624, 34, 'Sec 402', 'Interpretation.', 'Income-tax Act, 2025', '2026-27', null, 402. For the purposes of this Chapter,—
(1) “Administrator” shall have the same meaning as assigned to it in section
2(a) of the Unit Trust of India (Transfer of Undertaking and Repeal)
Act, 2002 (58 of 2002);
(2) “agricultural land” means agricultural land in India,—
(a)not being a land situated in any area referred to in section 2(22)
(iii), for the purposes of section 393(1) [Table: Sl. No. 3(i)];
(b)including a land situated in any area referred to in section 2(22)
(iii), for the purposes of section 393(1) [Table: Sl. No. 3(iii)];
(3)“an incorrect claim apparent from any information in the statement”
shall mean a claim, on the basis of an entry, in the statement—
(a)of an item, which is inconsistent with another entry of the same or
some other item in such statement;
(b)in respect of r, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 212, '402. For the purposes of this Chapter,—
(1) “Administrator” shall have the same meaning as assigned to it in section
2(a) of the Unit Trust of India (Transfer of Undertaking and Repeal)
Act, 2002 (58 of 2002);
(2) “agricultural land” means agricultural land in India,—
(a)not being a land situated in any area referred to in section 2(22)
(iii), for the purposes of section 393(1) [Table: Sl. No. 3(i)];
(b)including a land situated in any area referred to in section 2(22)
(iii), for the purposes of section 393(1) [Table: Sl. No. 3(iii)];
(3)“an incorrect claim apparent from any information in the statement”
shall mean a claim, on the basis of an entry, in the statement—
(a)of an item, which is inconsistent with another entry of the same or
some other item in such statement;
(b)in respect of rate of deduction of tax at source or rate of collection
of tax at source, where such rate is not as per the provisions of the
Act;
(4)“authorised dealer” means a person authorised by the Reserve Bank of
India under section 10(1) of the Foreign Exchange Management Act,
1999 (42 of 1999) to deal in foreign exchange or foreign security;', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (625, 34, 'Sec 404', 'Conditions of liability to pay advance tax.', 'Income-tax Act, 2025', '2026-27', null, 404. Advance tax shall be payable by the assessee during a financial year, where
the amount of such tax payable during that year, as computed under this Part,
is ` 10000 or more.
Computation of advance tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 214, '404. Advance tax shall be payable by the assessee during a financial year, where
the amount of such tax payable during that year, as computed under this Part,
is ` 10000 or more.
Computation of advance tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (626, 34, 'Sec 405', 'Computation of advance tax.', 'Income-tax Act, 2025', '2026-27', null, 405.	(1) The amount of advance tax payable by an assessee under section 404,
on his own accord under section 406, or in pursuance of an order of an
Assessing Officer under section 407, in the financial year shall, subject to the
provisions of sub-section (2), be computed as under—
A = B – C
where,—
A =	the amount of advance tax payable in a financial year;
B =	income-tax on the specified sum calculated at the rates in force in the
financial year, where “specified sum” shall have the meaning assigned
to it in section 406 or 407;
C =	amount of income-tax which would be deductible or collectible at source
during the said financial year under any provision of this Act from any
income subject to the following:—
(a)	such income is computed before allowing any deduction admissible
under this Act , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 216, '405.	(1) The amount of advance tax payable by an assessee under section 404,
on his own accord under section 406, or in pursuance of an order of an
Assessing Officer under section 407, in the financial year shall, subject to the
provisions of sub-section (2), be computed as under—
A = B – C
where,—
A =	the amount of advance tax payable in a financial year;
B =	income-tax on the specified sum calculated at the rates in force in the
financial year, where “specified sum” shall have the meaning assigned
to it in section 406 or 407;
C =	amount of income-tax which would be deductible or collectible at source
during the said financial year under any provision of this Act from any
income subject to the following:—
(a)	such income is computed before allowing any deduction admissible
under this Act and has been taken into account in computing the
specified sum; and', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (627, 34, 'Sec 406', 'Payment of advance tax by assessee on his own accord.', 'Income-tax Act, 2025', '2026-27', null, 406. (1) Every person, who is liable to pay advance tax under section 404
(whether or not he has been previously assessed by way of regular assessment)
shall, on his own accord, pay advance tax on the specified sum, calculated in the
manner laid down in section 405, at the appropriate percentage, on or before the
due date of each instalment, as specified in section 408.
(2) A person who pays any instalment or instalments of advance tax under sub-sec­
tion (1), may increase or reduce the amount of advance tax payable in the remain­
ing instalment or instalments to accord with specified sum and the advance tax
payable thereon, and make payment of the said tax in the remaining instalment or
instalments accordingly.
(3) For the purposes of this section, the expression “specified sum” means cur, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 218, '406. (1) Every person, who is liable to pay advance tax under section 404
(whether or not he has been previously assessed by way of regular assessment)
shall, on his own accord, pay advance tax on the specified sum, calculated in the
manner laid down in section 405, at the appropriate percentage, on or before the
due date of each instalment, as specified in section 408.
(2) A person who pays any instalment or instalments of advance tax under sub-sec­
tion (1), may increase or reduce the amount of advance tax payable in the remain­
ing instalment or instalments to accord with specified sum and the advance tax
payable thereon, and make payment of the said tax in the remaining instalment or
instalments accordingly.
(3) For the purposes of this section, the expression “specified sum” means current
income as estimated by the assessee.
Payment of advance tax by assessee in pursuance of order of Assessing Officer.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (628, 34, 'Sec 407', 'Payment of advance tax by assessee in pursuance of order of Assessing Officer.', 'Income-tax Act, 2025', '2026-27', null, 407. (1) Where a person has already been assessed for the total income of any tax
year by way of regular assessment and the Assessing Officer is of the opinion
that such person is liable to pay advance tax, he may require such person to pay
advance tax on the specified sum, calculated in the manner laid down in section
405, by an order in writing, specifying the instalment or instalments in which such
tax is to be paid, on or before the due date of each instalment specified in section, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 220, '407. (1) Where a person has already been assessed for the total income of any tax
year by way of regular assessment and the Assessing Officer is of the opinion
that such person is liable to pay advance tax, he may require such person to pay
advance tax on the specified sum, calculated in the manner laid down in section
405, by an order in writing, specifying the instalment or instalments in which such
tax is to be paid, on or before the due date of each instalment specified in section', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (629, 34, 'Sec 409', 'When assessee is deemed to be in default.', 'Income-tax Act, 2025', '2026-27', null, 409. A person shall be deemed to be an assessee in default, if such person—
(a)	does not pay on the date specified in section 408, any instalment of the
advance tax that he is required to pay by an order of the Assessing Officer
under section 407(1) and (4); or
(b)	does not send to the Assessing Officer an intimation under section
407(8) on or before the date on which any such instalment as is not paid
becomes due; or
(c)	does not pay on the basis of his estimate of his current income, the ad­
vance tax payable by him under section 407(9),
in respect of such instalment or instalments.
Credit for advance tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 222, '409. A person shall be deemed to be an assessee in default, if such person—
(a)	does not pay on the date specified in section 408, any instalment of the
advance tax that he is required to pay by an order of the Assessing Officer
under section 407(1) and (4); or
(b)	does not send to the Assessing Officer an intimation under section
407(8) on or before the date on which any such instalment as is not paid
becomes due; or
(c)	does not pay on the basis of his estimate of his current income, the ad­
vance tax payable by him under section 407(9),
in respect of such instalment or instalments.
Credit for advance tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (630, 34, 'Sec 410', 'Credit for advance tax.', 'Income-tax Act, 2025', '2026-27', null, 410. Any sum, other than a penalty or interest, paid by or recovered from an
assessee as advance tax in pursuance of this Part shall be treated as a
payment of tax in respect of the income of the tax year in which it was payable, and
credit therefor shall be given to such assessee in the regular assessment.
D.—Collection and Recovery
When tax payable and when assessee deemed in default., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 224, '410. Any sum, other than a penalty or interest, paid by or recovered from an
assessee as advance tax in pursuance of this Part shall be treated as a
payment of tax in respect of the income of the tax year in which it was payable, and
credit therefor shall be given to such assessee in the regular assessment.
D.—Collection and Recovery
When tax payable and when assessee deemed in default.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (631, 35, 'Sec 261', 'Interpretation.', 'Income-tax Act, 2025', '2026-27', null, 261. For the purposes of this Part,—
(a)	“approving authority” means––
(i)the Principal Director General or the Director General; or
(ii) the Principal Chief Commissioner or the Chief Commissioner; or
(iii) the Principal Director or the Director; or
(iv) the Principal Commissioner or the Commissioner;
(b)	“asset” includes any money, bullion, jewellery, virtual digital asset or
other valuable article or thing, held in physical or virtual form;
(c)	“authorised officer” means––
(i)	the Joint Director or the Additional Director; or
(ii) the Joint Commissioner or the Additional Commissioner; or
(iii) the Assistant Director or the Deputy Director; or
(iv)	the Assistant Commissioner or the Deputy Commissioner; or
(v)	the Income-tax Officer or the Tax Recovery Officer;
(d)	“competent authority” me, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 3, '261. For the purposes of this Part,—
(a)	“approving authority” means––
(i)the Principal Director General or the Director General; or
(ii) the Principal Chief Commissioner or the Chief Commissioner; or
(iii) the Principal Director or the Director; or
(iv) the Principal Commissioner or the Commissioner;
(b)	“asset” includes any money, bullion, jewellery, virtual digital asset or
other valuable article or thing, held in physical or virtual form;
(c)	“authorised officer” means––
(i)	the Joint Director or the Additional Director; or
(ii) the Joint Commissioner or the Additional Commissioner; or
(iii) the Assistant Director or the Deputy Director; or
(iv)	the Assistant Commissioner or the Deputy Commissioner; or
(v)	the Income-tax Officer or the Tax Recovery Officer;
(d)	“competent authority” means––
(i)	the Principal Director General or the Director General; or
(ii) the Principal Chief Commissioner or the Chief Commissioner;
or
(iii) the Principal Director or the Director; or
(iv) the Principal Commissioner or the Commissioner; or
(v)	the Joint Director or the Additional Director; or
(vi) the Joint Commissioner or the Additional Commissioner;
(e)	“computer system” means computers, computer networks, computer
resources, communication devices, digital or electronic data storage
devices, used on stand-alone mode or part of a computer system, linked
through a network, or utilised through intermediaries for information
creation or processing or storage or exchange, and includes the remote
server or cloud server or virtual digital space;
(f)	“date on which the last of the authorisations for search was executed”
means—
(i)	in the case of search, the date of conclusion of search as recorded
in the last panchnama drawn in relation to any person in whose
case the warrant of authorisation has been issued; or
(ii)	in the case of requisition under section 248, the date of actual receipt
of the books of account or other documents or computer system
or assets by the requisitioning officer;
(g)	“electronic form” shall have the same meaning as provided in section
2(1)(r) of the Information Technology Act, 2000 (21 of 2000);
(h)	“electronic record” shall have the same meaning as provided in section
2(1)(t) of the Information Technology Act, 2000 (21 of 2000);
(i)	“material seized or requisitioned” means books of account or other doc­
uments or computer systems, and extracts seized from a person during
the course of search under section 247 or requisitioned under section
248, and includes seizure of backup taken from any specialised programs
like tally software, excel sheets, word files and all electronic records
including data and information in electronic form or on the computer
system, containing figures and any other relevant noting, and shall be
construed to mean as books of account maintained by the said person;
(j)	“virtual digital space” means an environment, area or realm, that is
constructed and experienced through computer technology and not the
physical, tangible world which encompasses any digital realm that allows
users to interact, communicate and perform activities using computer
systems, computer networks, computer resources, communication
devices, cyberspace, internet, worldwide web and emerging technologies,
using data and information in the electronic form for creation or storage
or exchange and includes––
(i)	email servers;
(ii)	social media account;
(iii)	online investment account, trading account, banking account, etc.;
(iv)	any website used for storing details of ownership of any asset;
(v)	remote server or cloud servers;
(vi)	digital application platforms; and
(vii)	any other space of similar nature.
CHAPTER XV
RETURN OF INCOME
A.—Allotment of Permanent Account Number
Permanent Account Number.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (632, 35, 'Sec 264', 'Scheme for submission of returns through tax return preparers.', 'Income-tax Act, 2025', '2026-27', null, 264. (1) The Board may make a Scheme for furnishing returns of income through
a tax return preparer and such Scheme shall be notified, which—
(a)	may enable any specified class or classes of persons in preparing and
furnishing returns of income through a tax return preparer authorised
to act as such under the Scheme;
(b)	may be made irrespective of provisions of section 263.
(2) For the purpose of this section,—
(a)	“tax return preparer” means any individual, not being a person referred
to in section 515(3)(a)(ii) or an employee of the “specified class or class­
es of persons”, who has been authorised to act as a tax return preparer
under the Scheme made under this section;
(b)	“specified class or classes of persons” means any person, other than a
company or a person, whose accounts are re, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 5, '264. (1) The Board may make a Scheme for furnishing returns of income through
a tax return preparer and such Scheme shall be notified, which—
(a)	may enable any specified class or classes of persons in preparing and
furnishing returns of income through a tax return preparer authorised
to act as such under the Scheme;
(b)	may be made irrespective of provisions of section 263.
(2) For the purpose of this section,—
(a)	“tax return preparer” means any individual, not being a person referred
to in section 515(3)(a)(ii) or an employee of the “specified class or class­
es of persons”, who has been authorised to act as a tax return preparer
under the Scheme made under this section;
(b)	“specified class or classes of persons” means any person, other than a
company or a person, whose accounts are required to be audited under
section 63 or under any other law, who is required to furnish a return of
income under this Act.
(3) Every notification for the Scheme referred to in sub-section (1) shall be issued
as per section 534 of this Act.
Return by whom to be verified.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (633, 35, 'Sec 265', 'Return by whom to be verified.', 'Income-tax Act, 2025', '2026-27', null, 265. The return of income under section 263 required to be furnished by
the person specified in column B of the Table below shall be verified by the
person specified in corresponding entry in column C of the said Table:
TABLE
Sl.
No.
Person furnishing
return of income
To be verified
A
B
C, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 7, '265. The return of income under section 263 required to be furnished by
the person specified in column B of the Table below shall be verified by the
person specified in corresponding entry in column C of the said Table:
TABLE
Sl.
No.
Person furnishing
return of income
To be verified
A
B
C', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (634, 35, 'Sec 266', 'Self-assessment.', 'Income-tax Act, 2025', '2026-27', null, 266. (1) Where, after taking into account the amounts referred to in sub-
section (2), any tax is payable on the basis of any return required to be furnished
under section 263 or 268 or 280 or 294, then––
(a)	the assessee shall be liable to pay such tax together with interest and
fee payable under any provision of this Act for any delay in furnishing
the return or any default or delay in payment of advance tax, before
furnishing the return; and
(b)	the return shall be accompanied by proof of payment of tax, interest and
fee.
(2) The amounts referred to in sub-section (1) shall be,—
(a)	the amount of tax, if any, already paid under any provision of this Act;
(b)any tax deducted or collected at source;
(c)	any relief of tax claimed under section 157;
(d)	any relief of tax or deduction of tax, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 9, '266. (1) Where, after taking into account the amounts referred to in sub-
section (2), any tax is payable on the basis of any return required to be furnished
under section 263 or 268 or 280 or 294, then––
(a)	the assessee shall be liable to pay such tax together with interest and
fee payable under any provision of this Act for any delay in furnishing
the return or any default or delay in payment of advance tax, before
furnishing the return; and
(b)	the return shall be accompanied by proof of payment of tax, interest and
fee.
(2) The amounts referred to in sub-section (1) shall be,—
(a)	the amount of tax, if any, already paid under any provision of this Act;
(b)any tax deducted or collected at source;
(c)	any relief of tax claimed under section 157;
(d)	any relief of tax or deduction of tax claimed under section 159(1) or 160
on account of tax paid in a country outside India;
(e)	any relief of tax claimed under section 159(2) on account of tax paid in
any specified territory outside India referred to in that section;
49[(f)	any tax credit claimed to be set off as per section 206(2)(e) to (h) and
206(3) and (4); and]
(g) any tax or interest payable according to the provisions of section 391(2).
(3) Where the amount paid by the assessee under sub-section (1) falls short of the
aggregate of the tax, interest and fee as payable under the said sub-section, the amount
so paid shall first be adjusted towards the fee payable and thereafter towards the
interest payable and the balance, if any, shall be adjusted towards the tax payable.
(4) For the purposes of sub-section (1), interest payable under section 423 shall be
computed on the tax on the total income as declared in the return as reduced by
the amount of,—
(a)	advance tax, if any, paid;
(b)	any tax deducted or collected at source;
(c)any relief of tax claimed under section 157;
(d)	any relief of tax or deduction of tax claimed under section 159(1) or 160
on account of tax paid in a country outside India;
(e)	any relief of tax claimed under section 159(2) on account of tax paid in
any specified territory outside India referred to in that section; and
49[(f)	any tax credit claimed to be set off as per the provisions of section 206(2)
(e) to (h) and 206(3) and (4).]
(5) For the purposes of sub-section (1), interest payable under section 424 shall be
computed on an amount equal to the assessed tax or, as the case may be, on the
amount by which the advance tax paid falls short of the assessed tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (635, 35, 'Sec 267', 'Tax on updated return.', 'Income-tax Act, 2025', '2026-27', null, 267. (1) Where no return of income under section 263(1) or (4) has been furnished
by an assessee and, after taking into account the amounts referred to in
sub-section (2), tax is payable on the basis of return to be furnished by such assessee
under section 263(6), then—
(a)	the assessee shall be liable to pay such tax together with interest and fee
payable under any of the provisions of this Act for any delay in furnishing
the return or any default or delay in payment of advance tax;
(b)	such tax, interest and fee shall be payable along with the payment of
additional income-tax computed as per sub-section (5), before furnishing
the return; and
(c)	the return shall be accompanied by proof of payment of such tax, addi­
tional income-tax, interest and fee.
(2) The amounts referred to in sub-s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 11, '267. (1) Where no return of income under section 263(1) or (4) has been furnished
by an assessee and, after taking into account the amounts referred to in
sub-section (2), tax is payable on the basis of return to be furnished by such assessee
under section 263(6), then—
(a)	the assessee shall be liable to pay such tax together with interest and fee
payable under any of the provisions of this Act for any delay in furnishing
the return or any default or delay in payment of advance tax;
(b)	such tax, interest and fee shall be payable along with the payment of
additional income-tax computed as per sub-section (5), before furnishing
the return; and
(c)	the return shall be accompanied by proof of payment of such tax, addi­
tional income-tax, interest and fee.
(2) The amounts referred to in sub-section (1) shall be,—
(a)	the amount of tax, if any, already paid as advance tax;
(b)	any tax deducted or collected at source;', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (636, 35, 'Sec 268', 'Inquiry before assessment.', 'Income-tax Act, 2025', '2026-27', null, 268. (1) For the purpose of making an assessment under this Act, the Assessing
Officer may serve on any person who has made a return under section 263
or in whose case the time allowed under section 263(1) for furnishing the return
has expired, a notice requiring him, on a date to be specified therein,—
(a)	where such person has not made a return within the time allowed under
section 263(1) or before the end of the financial year succeeding the
relevant tax year, to furnish a return of his income or the income of any
other person in respect of which he is assessable under this Act, in such
form and verified in such manner and setting forth such other particulars
as may be prescribed;
(b)	to produce, or cause to be produced, such accounts or documents as the
Assessing Officer may require;
(, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 13, '268. (1) For the purpose of making an assessment under this Act, the Assessing
Officer may serve on any person who has made a return under section 263
or in whose case the time allowed under section 263(1) for furnishing the return
has expired, a notice requiring him, on a date to be specified therein,—
(a)	where such person has not made a return within the time allowed under
section 263(1) or before the end of the financial year succeeding the
relevant tax year, to furnish a return of his income or the income of any
other person in respect of which he is assessable under this Act, in such
form and verified in such manner and setting forth such other particulars
as may be prescribed;
(b)	to produce, or cause to be produced, such accounts or documents as the
Assessing Officer may require;
(c)	to furnish in writing and verified in the manner as may be prescribe
information in such form and on such points or matters (including a
statement of all assets and liabilities of the assessee, whether included
in the accounts or not) as the Assessing Officer may require.
(2) For the purposes of sub-section (1),—
(a)	the previous approval of the Joint Commissioner shall be obtained by the
Assessing Officer before requiring the assessee to furnish a statement of
all assets and liabilities not included in the accounts;
(b)	the Assessing Officer shall not require the production of any accounts
relating to a period more than three years prior to the relevant tax year.
(3) A notice under sub-section (1)(a) may also be served by the prescribed income-
tax authority.
(4) For the purposes of obtaining full information in respect of the income or loss of
any person, the Assessing Officer may make such inquiry as he considers necessary.
(5) If, at any stage of the proceedings before him, the Assessing Officer, having
regard to—
(a)	the nature and complexity of the accounts; or
(b)	volume of the accounts; or
(c)	doubts about the correctness of the accounts; or
(d)	multiplicity of transactions in the accounts; or
(e)	specialised nature of business activity of the assessee,
and interests of the revenue, is of the opinion that it is necessary so to do, he may,
after giving the assessee a reasonable opportunity of being heard, and with the
previous approval of the Principal Chief Commissioner or Chief Commissioner or
Principal Commissioner or Commissioner, direct the assessee to get either or both
of the following:—
(i)	to get the accounts audited by an accountant, and to furnish a report
of such audit in the prescribed form duly signed and verified by such
accountant and setting forth such particulars, as may be prescribed, and
such other particulars as the Assessing Officer may require;
(ii)	to get the inventory valued by a cost accountant, and to furnish a report
of such inventory valuation in the prescribed form as duly signed and
verified by such cost accountant and setting forth such particulars, as
may be prescribed, and such other particulars as the Assessing Officer
may require.
(6) The accountant or the cost accountant as referred to in sub-section (5) shall be
nominated by the Principal Chief Commissioner or Chief Commissioner or Principal
Commissioner or Commissioner for the purposes of the said sub-section.
(7) The provisions of sub-section (5) shall have effect irrespective of whether or not
accounts of the assessee have been audited under any other law for the time being
in force or otherwise.
(8) Every report under sub-section (5) shall be furnished by the assessee to the
Assessing Officer within such period as specified by the Assessing Officer.
(9) The Assessing Officer may, on his own motion, or on an application made in
this behalf by the assessee and for any good and sufficient reason, subject to the
provisions of sub-section (10), extend the period referred to in sub-section (8) by
such further period or periods as he thinks fit.
(10) The aggregate of the period originally fixed under sub-section (8) and the period
or periods so extended, as referred to in sub-section (9), shall not, in any case, exceed
six months from the end of the month in which the direction under sub-section (5)
is received by the assessee.
(11) The expenses of any audit or inventory valuation under sub-section (5) (includ­
ing incidental expenses and remuneration of the accountant or the cost accountant)
shall be—
(a)	determined by the Principal Chief Commissioner or Chief Commission­
er or Principal Commissioner or Commissioner as per such guidelines
issued in this behalf; and
(b)	paid by the Central Government.
(12) The assessee shall, except where the assessment is made under section 271,
be given an opportunity of being heard in respect of any material gathered on the
basis of any inquiry under sub-section (4), or any audit or inventory valuation
under sub-section (5) and proposed to be utilised for the purposes of the assess-
ment.
(13) For the purposes of this section, “cost accountant” means a cost accountant as
defined in section 2(1)(b)of the Cost and Works Accountants Act, 1959 (23 of 1959)
and who holds a valid certificate of practice under section 6(1) of the said Act.
Estimation of value of assets by Valuation Officer.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (637, 35, 'Sec 269', 'Estimation of value of assets by Valuation Officer.', 'Income-tax Act, 2025', '2026-27', null, 269. (1) The Assessing Officer may, for the purposes of assessment or reassessment,
make a reference to a Valuation Officer to estimate the value, including the
fair market value, of any asset, property or investment and submit a copy of report
to him.
(2) The Assessing Officer may make a reference to the Valuation Officer under
sub-section (1) whether or not he is satisfied about the correctness or completeness
of the accounts of the assessee.
(3) (a) For estimating the value, including the fair market value, of the asset, property,
or investment, the Valuation Officer or any engineer, overseer, surveyor, or assessor
authorized by such Valuation Officer, may, subject to any rules made in this regard
and at such reasonable times, as may be prescribed,—
(i)	enter any land within the limits , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 15, '269. (1) The Assessing Officer may, for the purposes of assessment or reassessment,
make a reference to a Valuation Officer to estimate the value, including the
fair market value, of any asset, property or investment and submit a copy of report
to him.
(2) The Assessing Officer may make a reference to the Valuation Officer under
sub-section (1) whether or not he is satisfied about the correctness or completeness
of the accounts of the assessee.
(3) (a) For estimating the value, including the fair market value, of the asset, property,
or investment, the Valuation Officer or any engineer, overseer, surveyor, or assessor
authorized by such Valuation Officer, may, subject to any rules made in this regard
and at such reasonable times, as may be prescribed,—
(i)	enter any land within the limits of the area assigned to the Valuation
Officer; or
(ii)	enter any land, building, or other place belonging to or occupied by any
person in connection with whose assessment a reference has been made
to the Valuation Officer; or
(iii)	inspect any asset, property, or investment in respect of which a reference
has been made to the Valuation Officer.
(b) The Valuation Officer or any engineer, overseer, surveyor, or assessor, may require
any person in charge of, or in occupation or possession of, such land, building, or
other place or such asset, property, or investment to afford the necessary facility to:—
(i)	survey or inspect such land, building, or other place or such asset, prop­
erty, or investment;
(ii)	estimate its value; or
(iii)	inspect any books of account, document, or record relevant for the valu­
ation of such asset, property, or investment and gather other particulars
relating to it.
(c) The Valuation Officer, engineer, overseer, surveyor, or assessor shall enter any
land, building or place referred to in clause (a)(ii), or inspect any asset, property,
or investment referred to in clause (a)(iii), with the consent of the person in charge
of, or in occupation or possession of, such land, building, place, or asset, property,
or investment, after providing such person at least two days’ notice in writing of
his intention to do so.
(d) If a person who, under this sub-section, is required to afford any facility to the
Valuation Officer or the engineer, overseer, surveyor, or assessor, either refuses or
evades to afford such facility, the Valuation Officer shall have all the powers as are
vested in a court under the Code of Civil Procedure, 1908 (5 of 1908), when trying
a suit in respect of the following matters,—
(i)	discovery and inspection;
(ii)	enforcing the attendance of any person, including any officer of a banking
company, and examining him on oath;
(iii)	compelling the production of books of account and other documents;
and
(iv)	issuing commissions.
(4) The Valuation Officer shall, estimate the value of the asset, property or investment
after taking into account such evidence as the assessee may produce and any other
evidence in his possession gathered, after giving an opportunity of being heard to
the assessee.
(5) The Valuation Officer may estimate the value of the asset, property or investment
to the best of his judgment, if the assessee does not co-operate or comply with his
directions.
(6) The Valuation Officer shall send the report of the estimate made under sub-sec­
tion (4) or (5), to the Assessing Officer and the assessee.
(7) With a view to rectifying any mistake apparent from the record, the Valuation
Officer may amend any report made by him, as per section 287.
(8) The Assessing Officer may, on receipt of the report from the Valuation Officer,
and after giving the assessee an opportunity of being heard, take into account such
report in making the assessment or reassessment.
(9) The Valuation Officer shall send the report referred to in sub-section (6) with­
in six months from the end of the month in which the reference is made under
sub-section (1).
(10) For the purposes of this Act,—
(a)	the Central Government may appoint as many Valuation Officers, as
necessary; and
(b)	subject to the rules and orders of the Central Government regulating the
conditions of service of persons in public services and posts, a Principal
Chief Commissioner, or a Chief Commissioner, or a Principal Commis­
sioner or a Commissioner may appoint as many engineers, overseers,
surveyors and assessors as may be necessary to assist the Valuation
Officers in the performance of their functions.
Assessment.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (638, 35, 'Sec 270', 'Assessment.', 'Income-tax Act, 2025', '2026-27', null, 270. (1) Where a return has been made under section 263, or in response to a notice
under section 268(1) such return shall be processed in the following manner:—
(a)	the total income or loss shall be computed after making the adjustments
towards the following:—
(i)	any arithmetical error in the return; or
(ii)	an incorrect claim, if such incorrect claim is apparent from any
information in the return; or
(iii)	any such inconsistency in the return, with respect to the information
in the return of any preceding tax year, as may be prescribed; or
(iv)	disallowance of loss claimed, if return of the tax year for which set
off of loss is claimed was furnished beyond the due date specified
under section 263(1); or
(v)	disallowance of expenditure or increase in income indicated in
the audit report , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 17, '270. (1) Where a return has been made under section 263, or in response to a notice
under section 268(1) such return shall be processed in the following manner:—
(a)	the total income or loss shall be computed after making the adjustments
towards the following:—
(i)	any arithmetical error in the return; or
(ii)	an incorrect claim, if such incorrect claim is apparent from any
information in the return; or
(iii)	any such inconsistency in the return, with respect to the information
in the return of any preceding tax year, as may be prescribed; or
(iv)	disallowance of loss claimed, if return of the tax year for which set
off of loss is claimed was furnished beyond the due date specified
under section 263(1); or
(v)	disallowance of expenditure or increase in income indicated in
the audit report but not taken into account in computing the total
income in the return; or
(vi)	disallowance of deduction claimed 55[***] under any of the provi­
sions of Chapter VIII-C, if the return is furnished beyond the due
date specified under section 263(1);
(b)	the tax, interest and fee, if any, shall be computed on the basis of the
total income computed under clause (a);
(c)	the sum payable by, or the amount of refund due to, the assessee shall be
determined after adjustment of the tax, interest and fee, if any, computed
under clause (b) by—
(i)	any tax deducted at source;
(ii)	any tax collected at source;
(iii)	any advance tax paid;
(iv)	any rebate or relief allowable under Chapter IX;
(v)	any tax paid on self-assessment; and
(vi)	any amount paid otherwise by way of tax, interest or fee;
(d)	an intimation shall be sent to the assessee specifying the sum determined
to be payable by, or refund due to, the assessee under clause (c); and
(e)	the amount of refund due to the assessee in pursuance of the determi­
nation under clause (c) shall be granted to the assessee.
(2) Before making any adjustment under sub-section (1)(a),—
(a)	a communication is to be given to the assessee of such adjustments either
in writing or in electronic mode;
(b)	the response received from the assessee in this regard, if any, shall be
considered; and in a case where no response is received within thirty
days of the issue of such communication, such adjustments shall be made
and thereafter the intimation under sub-section (1)(d) shall be sent.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (639, 7, 'Sec 1', 'Short title, extent and commencement', 'CGST Act, 2017', '2026-27', null, '1. The Act may be called the Central Goods and Services Tax Act, 2017.
2. The Act extends to the whole of India.
3. The Act comes into force on such date as the Central Government may appoint, by notification in the Official Gazette.
4. Different dates may be appointed for different provisions of the Act.
5. A reference in any provision to the commencement of the Act is construed as a reference to the coming into force of that provision.
6. The words ''except the State of Jammu and Kashmir'' were omitted by the Central Goods and Services Tax (Extension to Jammu and Kashmir) Act, 2017 (No. 26 of 2017), brought into force w.e.f. 8th July, 2017.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 3, '*Section 1. Short title, extent and commencement.-
(1) This Act may be called the Central Goods and Services Tax Act, 2017.
(2) It extends to the whole of India 1[****]2
(3) It shall come into force on such date as the Central Government may, by notification in the
Official Gazette, appoint:
Provided that different dates may be appointed for different provisions of this Act and any
reference in any such provision to the commencement of this Act shall be construed as a
reference to the coming into force of that provision.
* Enforced w.e.f. 22nd July 2017.
1 Omitted "except the State of Jammu and Kashmir" by s. 2 of The Central Goods and Services
Tax (Extension to Jammu and Kashmir) Act, 2017 (No. 26 of 2017) - Brought into force
w.e.f. 8th July, 2017 .
2 The CGST (Extension to Jammu and Kashmir) Ordinance, 2017 has been repealed (w.e.f. 8th
July, 2017) by s. 3 of the CGST (Extension to Jammu and Kashmir) Act, 2017 (26 of 2017).
Notwithstanding such repeal, anything done or any action taken under the said Ordinance
shall be deemed to have been done or taken under the corresponding provisions of this Act.
CGST Act and Rules and IGST Act and Rules
2', false, null, 'Section 1 fixes the Act''s name, its reach across the country, and the moment from which it operates.
What it does: it names the statute the Central Goods and Services Tax Act, 2017, extends it to the whole of India, and makes commencement a matter for the Central Government by notification in the Official Gazette.
Who it binds: the Central Government, which chooses the dates, and every taxpayer, whose liability under the Act runs from the appointed date and not before.
When it bites: from the appointed date, and in the manner the proviso allows, section by section.
What happens: different provisions may be brought into force on different dates, and where a provision refers to the commencement of this Act, that reference is read as a reference to the coming into force of that very provision.
The exception: there is no carve-out from the Act''s reach once it is in force; the only flexibility is in the timing and in the staggering of different dates.', 'Example 1 - The Central Government notifies that the Act comes into force on a particular date and, in the same notification, provides that the provisions on levy are brought into force three months later. The levy provisions therefore bite only from their own appointed date, and a reference in any of those provisions to the commencement of the Act is construed as a reference to the coming into force of that provision and not to the earlier date.
Example 2 - The footnotes to the section record that the words ''except the State of Jammu and Kashmir'' were omitted by the Central Goods and Services Tax (Extension to Jammu and Kashmir) Act, 2017 (No. 26 of 2017), brought into force w.e.f. 8th July, 2017, and that the earlier CGST (Extension to Jammu and Kashmir) Ordinance, 2017 was repealed w.e.f. the same date, with anything done or any action taken under the Ordinance deemed to have been done or taken under the corresponding provisions of the Act.', 'ICAI asks you to note the short title, the extent and the date of commencement, then apply the proviso to facts. The trap is treating the reference to commencement as one single date when different provisions may be notified on different dates, and overlooking that the Jammu and Kashmir carve-out has since been removed.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (640, 7, 'Sec 2', 'Definitions', 'CGST Act, 2017', '2026-27', null, '1. The definitions apply throughout the Act, unless the context otherwise requires.
2. Some terms borrow their meaning from other statutes: actionable claim from section 3 of the Transfer of Property Act, 1882, associated enterprises from section 92A of the Income-tax Act, 1961, cess from the Goods and Services Tax (Compensation to States) Act, and chartered accountant from the Chartered Accountants Act, 1949.
3. Adjudicating authority means any authority appointed or authorised to pass an order or decision under the Act, but does not include the Central Board of Indirect Taxes and Customs, the Revisional Authority, the Authority for Advance Ruling, the Appellate Authority for Advance Ruling, the National Appellate Authority for Advance Ruling, the Appellate Authority, the Appellate Tribunal and the authority referred to in sub-section (2) of section 171.
4. Aggregate turnover covers taxable supplies other than inward supplies on which tax is payable on reverse charge, exempt supplies, exports of goods or services, and inter-State supplies of persons having the same Permanent Account Number, computed on an all-India basis and excluding central tax, State tax, Union territory tax, integrated tax and cess.
5. Address of delivery is the address of the recipient indicated on the tax invoice, while address on record is the address of the recipient as available in the records of the supplier.
6. Assessment covers self-assessment, re-assessment, provisional assessment, summary assessment and best judgment assessment.
7. Business is an inclusive list that includes trade, commerce, manufacture, profession, vocation, adventure, wager or any similar activity whether or not for a pecuniary benefit, and also ancillary activities, club facilities to members, admission for a consideration, and activities of a race club including a totalisator or a licence to a book maker.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 5, '*Section 2. Definitions.-
In this Act, unless the context otherwise requires,-
(1) "actionable claim" shall have the same meaning as assigned to it in section 3 of the
Transfer of Property Act, 1882 (4 of 1882);
(2) "address of delivery" means the address of the recipient of goods or services or both
indicated on the tax invoice issued by a registered person for delivery of such goods or services
or both;
(3) "address on record" means the address of the recipient as available in the records of the
supplier;
(4) "adjudicating authority" means any authority, appointed or authorised to pass any order or
decision under this Act, but does not include the 1[Central Board of Indirect Taxes and
Customs], the Revisional Authority, the Authority for Advance Ruling, the Appellate Authority
for Advance Ruling, 2[the National Appellate Authority for Advance Ruling,] 3[the Appellate
Authority, the Appellate Tribunal and the Authority referred to in sub-section (2) of section
171];
(5) "agent" means a person, including a factor, broker, commission agent, arhatia, del credere
agent, an auctioneer or any other mercantile agent, by whatever name called, who carries on
the business of supply or receipt of goods or services or both on behalf of another;
(6) "aggregate turnover" means the aggregate value of all taxable supplies (excluding the value
of inward supplies on which tax is payable by a person on reverse charge basis), exempt
supplies, exports of goods or services or both and inter-State supplies of persons having the
same Permanent Account Number, to be computed on all India basis but excludes cenral tax,
State tax, Union territory tax, integrated tax and cess;
(7) "agriculturist" means an individual or a Hindu Undivided Family who undertakes cultivation
of land-
(a) by own labour, or
(b) by the labour of family, or
(c) by servants on wages payable in cash or kind or by hired labour under personal supervision
or the personal supervision of any member of the family;
(8) "Appellate Authority" means an authority appointed or authorised to hear appeals as
referred to in section 107;
(9) "Appellate Tribunal" means the Goods and Services Tax Appellate Tribunal constituted
under section 109;
(10) "appointed day" means the date on which the provisions of this Act shall come into force;
CGST Act and Rules and IGST Act and Rules
3
(11) "assessment" means determination of tax liability under this Act and includes self-
assessment, re-assessment, provisional assessment, summary assessment and best judgment
assessment;
(12) "associated enterprises" shall have the same meaning as assigned to it in section 92A of
the Income-tax Act, 1961 (43 of 1961);
(13) "audit" means the examination of records, returns and other documents maintained or
furnished by the registered person under this Act or the rules made thereunder or under any
other law for the time being in force to verify the correctness of turnover declared, taxes paid,
refund claimed and input tax credit availed, and to assess his compliance with the provisions
of this Act or the rules made thereunder;
(14) "authorised bank" shall mean a bank or a branch of a bank authorised by the Government
to collect the tax or any other amount payable under this Act;
(15) "authorised representative" means the representative as referred to in section 116;
(16) "Board" means the 4[Central Board of Indirect Taxes and Customs] constituted under the
Central Boards of Revenue Act, 1963 (54 of 1963);
(17) "business" includes -
(a) any trade, commerce, manufacture, profession, vocation, adventure, wager or any other
similar activity, whether or not it is for a pecuniary benefit;
(b) any activity or transaction in connection with or incidental or ancillary to sub-clause (a);
(c) any activity or transaction in the nature of sub-clause (a), whether or not there is volume,
frequency, continuity or regularity of such transaction;
(d) supply or acquisition of goods including capital goods and services in connection with
commencement or closure of business;
(e) provision by a club, association, society, or any such body (for a subscription or any other
consideration) of the facilities or benefits to its members;
(f) admission, for a consideration, of persons to any premises;
(g) services supplied by a person as the holder of an office which has been accepted by him in
the course or furtherance of his trade, profession or vocation;
(h) 5[activities of a race club including by way of totalisator or a license to book maker
or activities of a licensed book maker in such club; and]
(i) any activity or transaction undertaken by the Central Government, a State Government or
any local authority in which they are engaged as public authorities;
CGST Act and Rules and IGST Act and Rules
4
(18) 6[****];
(19) "capital goods" means goods, the value of which is capitalised in the books of account of
the person claiming the input tax credit and which are used or intended to be used in the
course or furtherance of business;
(20) "casual taxable person" means a person who occasionally undertakes transactions
involving supply of goods or services or both in the course or furtherance of business, whether
as principal, agent or in any other capacity, in a State or a Union territory where he has no
fixed place of business;
(21) "central tax" means the central goods and services tax levied under section 9;
(22) "cess" shall have the same meaning as assigned to it in the Goods and Services Tax
(Compensation to States) Act;
(23) "chartered accountant" means a chartered accountant as defined in clause (b) of sub-
section (1) of section 2 of the Chartered Accountants Act, 1949 (38 of 1949);
(24) "Commissioner" means the Commissioner of central tax and includes the Principal
Commissioner of central tax appointed under section 3 and the Commissioner of integrated
tax appointed under the Integrated Goods and Services Tax Act;
(25) "Commissioner in the Board" means the Commissioner referred to in section 168;
(26) "common portal" means the common goods and services tax electronic portal referred to
in section 146;
(27) "common working days" in respect of a State or Union territory shall mean such days in
succession which are not declared as gazetted holidays by the Central Government or the
concerned State or Union territory Government;
(28) "company secretary" means a company secretary as defined in clause (c) of sub-section
(1) of section 2 of the Company Secretaries Act, 1980 (56 of 1980);
(29) "compet
[... provision continues in the bare Act ...]', false, null, 'Section 2 fixes the vocabulary of the Act, and a defined term carries that meaning throughout unless the context requires otherwise.
What it does: it supplies meanings for the terms used in the Act, and several borrow their content from other statutes, for example actionable claim from section 3 of the Transfer of Property Act, 1882 and cess from the Goods and Services Tax (Compensation to States) Act.
Who it binds: the tax officer, the assessee and the appellate authority, all of whom must read the rest of the Act through these definitions.
When it bites: whenever a defined term appears in a section, including while computing aggregate turnover for registration and while deciding who is a proper officer.
What happens: the definition governs. Adjudicating authority is any authority appointed or authorised to pass an order, but it excludes the Board, the Revisional Authority, the advance ruling authorities and their appellate bodies, the Appellate Authority and the Appellate Tribunal.
The exception: ''unless the context otherwise requires'' allows a departure, and the two address definitions point in opposite directions, address of delivery to the tax invoice and address on record to the supplier''s records.', 'Example 1 - A registered person has taxable supplies of Rs. 50,00,000, exempt supplies of Rs. 20,00,000, exports of Rs. 10,00,000 and inter-State supplies of Rs. 15,00,000 to persons having the same Permanent Account Number, and also inward supplies of Rs. 8,00,000 on which tax is payable on reverse charge. Aggregate turnover is Rs. 95,00,000, being Rs. 50,00,000 plus Rs. 20,00,000 plus Rs. 10,00,000 plus Rs. 15,00,000; the reverse-charge inward supplies are excluded, as are central tax, State tax, Union territory tax, integrated tax and cess, and inter-State supplies count only where the persons share the same Permanent Account Number.
Example 2 - The supplier''s records show the recipient''s address as 18 Ring Road, but the tax invoice issued to the recipient carries 22 Park Street as the address of delivery. Address of delivery is 22 Park Street, since it is the address indicated on the tax invoice, and address on record is 18 Ring Road, since it is the address available in the records of the supplier.', 'ICAI uses the definitions to test whether a fact pattern fits a defined term, most often aggregate turnover for registration. The trap is computing aggregate turnover tax-inclusive, adding reverse-charge inward supplies, counting inter-State supplies to persons with different Permanent Account Numbers, and reading the two address definitions as one.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (641, 7, 'Sec 3', 'Officers under this Act', 'CGST Act, 2017', '2026-27', null, '1. The Government appoints officers for the purposes of the Act by notification.
2. The classes appointed are, in order of rank: Principal Chief Commissioners or Principal Directors General of Central Tax; Chief Commissioners or Directors General of Central Tax; Principal Commissioners or Principal Additional Directors General of Central Tax; Commissioners or Additional Directors General of Central Tax; Additional Commissioners or Additional Directors of Central Tax; Joint Commissioners or Joint Directors of Central Tax; Deputy Commissioners or Deputy Directors of Central Tax; and Assistant Commissioners or Assistant Directors of Central Tax.
3. The Government may appoint any other class of officers as it deems fit.
4. Officers appointed under the Central Excise Act, 1944 are deemed to be officers appointed under the provisions of this Act.
5. The Board may appoint further officers under section 4, in addition to the officers notified under this section.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 7, '* Section 3. Officers under this Act.-
The Government shall, by notification, appoint the following classes of officers for the
purposes of this Act, namely:-
(a) Principal Chief Commissioners of Central Tax or Principal Directors General of Central
Tax,
(b) Chief Commissioners of Central Tax or Directors General of Central Tax,
(c) Principal Commissioners of Central Tax or Principal Additional Directors General of
Central Tax,
(d) Commissioners of Central Tax or Additional Directors General of Central Tax,
(e) Additional Commissioners of Central Tax or Additional Directors of Central Tax,
(f) Joint Commissioners of Central Tax or Joint Directors of Central Tax,
(g) Deputy Commissioners of Central Tax or Deputy Directors of Central Tax,
(h) Assistant Commissioners of Central Tax or Assistant Directors of Central Tax, and
(i) any other class of officers as it may deem fit:
Provided that the officers appointed under the Central Excise Act, 1944 (1 of 1944) shall be
deemed to be the officers appointed under the provisions of this Act.
*Enforced w.e.f. 22nd June 2017.
CGST Act and Rules and IGST Act and Rules
19', false, null, 'Section 3 sets out the ladder of officers who administer the Act.
What it does: it empowers the Government to appoint, by notification, nine classes of officers, from Principal Chief Commissioners of Central Tax or Principal Directors General of Central Tax down to Assistant Commissioners of Central Tax or Assistant Directors of Central Tax, and in clause (i) any other class of officers it may deem fit.
Who it binds: the Government, which makes the appointments, and the officers themselves, whose rank decides what they may do.
When it bites: the moment the notification appointing the class is issued.
What happens: the appointed officers become the machinery for assessment, demand and recovery under the Act, and the Board may separately appoint additional persons under section 4.
The exception: there is none on the face of the list, but the proviso carries in the officers appointed under the Central Excise Act, 1944, deeming them to be officers appointed under this Act, so an excise officer is not outside the Act.', 'Example 1 - A Deputy Commissioner of Central Tax issues an assessment order under the Act. Deputy Commissioners of Central Tax fall within clause (g) of the list in section 3, so the officer belongs to a class the Government may appoint for the purposes of the Act and the order is made by an officer appointed under it.
Example 2 - A Senior Tax Assistant of Central Excise is posted in a GST jurisdiction. Officers appointed under the Central Excise Act, 1944 are deemed to be officers appointed under this Act by the proviso to section 3, so the officer can function under the CGST Act without a separate appointment, and the Government may in addition appoint any other class of officers it deems fit under clause (i).', 'ICAI asks you to state the classes of officers appointed under the Act, or to place a given officer in the hierarchy and say whether the officer can act under it. The trap is forgetting the deemed-appointment proviso for Central Excise officers and the open-ended power in clause (i) to appoint any other class of officers.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (642, 7, 'Sec 4', 'Appointment of Officers', 'CGST Act, 2017', '2026-27', null, '1. The Board may, in addition to the officers notified by the Government under section 3, appoint such persons as it may think fit to be officers under the Act.
2. The Board may, by order, authorise any officer referred to in clauses (a) to (h) of section 3 to appoint officers of central tax below the rank of Assistant Commissioner of central tax for the administration of the Act.
3. The delegation under sub-section (2) is confined to officers below the rank of Assistant Commissioner of central tax.
4. The power under sub-section (1) is in addition to, and not in substitution for, the officers notified by the Government under section 3.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 9, '*Section 4. Appointment of Officers-
(1) The Board may, in addition to the officers as may be notified by the Government
under section 3, appoint such persons as it may think fit to be the officers under this Act.
(2) Without prejudice to the provisions of sub-section (1), the Board may, by order,
authorise any officer referred to in clauses (a) to (h) of section 3 to appoint officers of
central tax below the rank of Assistant Commissioner of central tax for the administration
of this Act.
*Enforced w.e.f. 22nd June 2017.', false, null, 'Section 4 lets the Board build its own cadre of officers on top of what the Government has already notified.
What it does: sub-section (1) allows the Board, in addition to the officers notified by the Government under section 3, to appoint such persons as it may think fit to be officers under this Act.
Who it binds: the Board, which exercises the power, and the persons it appoints, who become officers under the Act for all purposes.
When it bites: when the Board makes the appointment; the power operates in addition to the section 3 list and not in place of it.
What happens: the appointee becomes an officer under the Act, and the Board may, by order, authorise any officer in clauses (a) to (h) of section 3 to appoint officers of central tax below the rank of Assistant Commissioner of central tax for the administration of this Act.
The exception: the delegation under sub-section (2) reaches only officers below the rank of Assistant Commissioner of central tax, so an officer of that rank or above cannot be appointed through this route.', 'Example 1 - The Board appoints a person who is not an officer of the Central Tax cadre as an officer under the Act. That appointment is valid under sub-section (1), and the appointee becomes an officer under the Act for the administration of it, in addition to the officers notified by the Government under section 3.
Example 2 - By order, the Board authorises a Joint Commissioner of Central Tax to appoint officers of central tax below the rank of Assistant Commissioner of central tax. The Joint Commissioner may appoint an officer of that lower rank, but cannot appoint an officer of the rank of Assistant Commissioner or above, because the delegated authority stops below that rank.', 'ICAI frames this as a short note on how the officer strength is built: Board appointments in addition to the notified classes, and the power of delegation with its rank limit. The trap is saying the Board may appoint anyone, or that an authorised officer can appoint an Assistant Commissioner.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (643, 7, 'Sec 5', 'Powers of officers under GST', 'CGST Act, 2017', '2026-27', null, '1. An officer of central tax may exercise the powers and discharge the duties conferred or imposed on him, subject to such conditions and limitations as the Board may impose.
2. An officer of central tax may exercise the powers and discharge the duties conferred on any other officer of central tax who is subordinate to him.
3. The Commissioner may, subject to such conditions and limitations as may be specified by him, delegate his powers to any other officer who is subordinate to him.
4. Notwithstanding anything in the section, an Appellate Authority shall not exercise the powers and discharge the duties conferred or imposed on any other officer of central tax.
5. Delegation under sub-section (3) is confined to subordinate officers.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 11, '* Section 5. Powers of officers under GST-
(1) Subject to such conditions and limitations as the Board may impose, an officer of central
tax may exercise the powers and discharge the duties conferred or imposed on him under
this Act.
(2) An officer of central tax may exercise the powers and discharge the duties conferred or
imposed under this Act on any other officer of central tax who is subordinate to him.
(3) The Commissioner may, subject to such conditions and limitations as may be specified in
this behalf by him, delegate his powers to any other officer who is subordinate to him.
(4) Notwithstanding anything contained in this section, an Appellate Authority shall not
exercise the powers and discharge the duties conferred or imposed on any other officer of
central tax.
*Enforced w.e.f. 22nd June 2017.', false, null, 'Section 5 lays down how the powers of these officers travel, downward and sideways.
What it does: sub-section (1) lets an officer of central tax exercise the powers and discharge the duties conferred or imposed on him under the Act, subject to such conditions and limitations as the Board may impose.
Who it binds: the officers of central tax and, through them, the assessees who deal with them.
When it bites: whenever an officer has to act, and sub-section (2) allows a senior officer to act for a subordinate one, that is to exercise the powers and discharge the duties conferred on any other officer of central tax who is subordinate to him.
What happens: a Joint Commissioner may step in and perform the duties of a Deputy Commissioner, and the Commissioner may, subject to such conditions and limitations as he may specify, delegate his powers to any subordinate officer.
The exception: sub-section (4) takes the Appellate Authority out of the arrangement altogether, for it shall not exercise the powers and discharge the duties conferred on any other officer of central tax, and sub-section (3) permits delegation only to a subordinate officer, not sideways or upward.', 'Example 1 - A notice under the Act falls due but the officer normally authorised to issue it is on leave. The Joint Commissioner, being senior to the Deputy Commissioner who would issue the notice, may exercise that officer''s powers and discharge that officer''s duties, subject to any conditions and limitations the Board has imposed.
Example 2 - The Commissioner delegates his powers in writing to an Additional Commissioner, a subordinate officer, with conditions specified by him, and the Additional Commissioner acts within those limits. The Appellate Authority, however, cannot act for any officer of central tax, so a similar delegation to it has no effect.', 'ICAI asks how a power may be exercised by someone other than the officer who holds it, and the sections 3 to 6 chain is usually tested together. The trap is delegating the Commissioner''s powers to the Appellate Authority, which sub-section (4) expressly excludes, or delegating to an officer who is not subordinate.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (644, 7, 'Sec 6', 'Authorisation of officers of State tax or Union territory tax as proper officer in', 'CGST Act, 2017', '2026-27', null, '1. Officers appointed under the State Goods and Services Tax Act or the Union Territory Goods and Services Tax Act are authorised to be the proper officers for the purposes of this Act.
2. The authorisation is subject to such conditions as the Government specifies, on the recommendations of the Council, by notification.
3. Where such a proper officer issues an order under this Act, he shall also issue an order under the State or Union territory Act, under intimation to the jurisdictional officer of State tax or Union territory tax.
4. Where a proper officer under the State or Union territory Act has initiated proceedings on a subject matter, no proceedings shall be initiated by the proper officer under this Act on the same subject matter.
5. Proceedings for rectification, appeal and revision of any order passed by an officer appointed under this Act shall not lie before an officer appointed under the State or Union territory Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 13, '* Section 6. Authorisation of officers of State tax or Union territory tax as proper officer in
certain circumstances-
(1) Without prejudice to the provisions of this Act, the officers appointed under the State
Goods and Services Tax Act or the Union Territory Goods and Services Tax Act are
authorised to be the proper officers for the purposes of this Act, subject to such conditions
as the Government shall, on the recommendations of the Council, by notification, specify.
(2) Subject to the conditions specified in the notification issued under sub-section (1),-
CGST Act and Rules and IGST Act and Rules
20
(a) where any proper officer issues an order under this Act, he shall also issue an order
under the State Goods and Services Tax Act or the Union Territory Goods and Services Tax
Act, as authorised by the State Goods and Services Tax Act or the Union Territory Goods
and Services Tax Act, as the case may be, under intimation to the jurisdictional officer of
State tax or Union territory tax;
(b) where a proper officer under the State Goods and Services Tax Act or the Union
Territory Goods and Services Tax Act has initiated any proceedings on a subject matter, no
proceedings shall be initiated by the proper officer under this Act on the same subject
matter.
(3) Any proceedings for rectification, appeal and revision, wherever applicable, of any order
passed by an officer appointed under this Act shall not lie before an officer appointed under
the State Goods and Services Tax Act or the Union Territory Goods and Services Tax Act.
*Enforced w.e.f. 1st July 2017.
CGST Act and Rules and IGST Act and Rules
21
CHAPTER - III
ACT
Levy & Collection of Tax', false, null, 'Section 6 lets officers of State tax or Union territory tax act as proper officers for central tax, under conditions.
What it does: sub-section (1) authorises officers appointed under the State Goods and Services Tax Act or the Union Territory Goods and Services Tax Act to be the proper officers for the purposes of this Act, subject to such conditions as the Government may specify, on the recommendations of the Council, by notification.
Who it binds: the State and Union territory tax officers, the Central Government and the Council.
When it bites: when such an officer acts under this Act, and again in the parallel proceedings under the State Act.
What happens: where such a proper officer issues an order under this Act, he shall also issue an order under the State or Union territory Act, under intimation to the jurisdictional officer of State tax or Union territory tax; and where a proper officer under the State or Union territory Act has already initiated proceedings on a subject matter, no proceedings shall be initiated under this Act on the same subject matter.
The exception: proceedings for rectification, appeal and revision of an order passed by an officer appointed under this Act shall not lie before an officer appointed under the State or Union territory Act.', 'Example 1 - A proper officer appointed under the State Goods and Services Tax Act issues an order under the CGST Act on a matter that has also been raised under the State Act. He must also issue the corresponding order under the State Act and intimate the jurisdictional officer of State tax. If the State proper officer had already initiated proceedings on that same subject matter, the proper officer under this Act could not have started proceedings on it.
Example 2 - A taxpayer is dissatisfied with an order passed by an officer appointed under the CGST Act and moves for rectification, appeal or revision. The application lies before an officer appointed under this Act and not before an officer appointed under the State or Union territory Act, even though State tax officers are authorised as proper officers under sub-section (1).', 'ICAI frames this as a coordination question: who may act as a proper officer for central tax, what the officer must do in parallel under the State Act, and where a challenge to an order lies. The trap is letting rectification, appeal or revision of a CGST order go before a State tax officer, or starting proceedings under the Act on a subject matter already taken up by the State proper officer.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (645, 13, 'Sec 11', 'Power to grant Exemption', 'CGST Act, 2017', '2026-27', null, '1. Where the Government is satisfied that it is necessary in the public interest, on the recommendations of the Council, it may by notification exempt generally, either absolutely or subject to conditions, goods or services of any specified description from the whole or any part of the tax leviable, with effect from a specified date.
2. The Government may, on the recommendations of the Council, by special order in each case, under circumstances of an exceptional nature stated in the order, exempt from payment of tax any goods or services on which tax is leviable.
3. The Government may insert an explanation in a notification or order for clarifying its scope or applicability, by notification at any time within one year of issue of the notification or order.
4. Every such explanation has effect as if it had always been part of the first such notification or order.
5. Where an exemption from the whole or part of the tax is granted absolutely, the registered person supplying the goods or services shall not collect tax in excess of the effective rate on that supply.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, 'Section 11. Power to grant Exemption.-
(1) Where the Government is satisfied that it is necessary in the public interest so to do, it
may, on the recommendations of the Council, by notification, exempt generally, either
absolutely or subject to such conditions as may be specified therein, goods or services or
both of any specified description from the whole or any part of the tax leviable thereon
with effect from such date as may be specified in such notification.
(2) Where the Government is satisfied that it is necessary in the public interest so to do, it
may, on the recommendations of the Council, by special order in each case, under
circumstances of an exceptional nature to be stated in such order, exempt from payment of
tax any goods or services or both on which tax is leviable.
(3) The Government may, if it considers necessary or expedient so to do for the purpose of
clarifying the scope or applicability of any notification issued under sub-section (1) or order
issued under sub-section (2), insert an explanation in such notification or order, as the case
may be, by notification at any time within one year of issue of the notification under sub-
section (1) or order under sub-section (2), and every such explanation shall have effect as if
it had always been the part of the first such notification or order, as the case may be.
Explanation .- For the purposes of this section, where an exemption in respect of any goods
or services or both from the whole or part of the tax leviable thereon has been granted
absolutely, the registered person supplying such goods or services or both shall not collect
the tax, in excess of the effective rate, on such supply of goods or services or both.
*Enforced w.e.f. 1st July 2017.
CGST Act and Rules and IGST Act and Rules
42
CHAPTER - IV
ACT
Time & Value of Supply', false, null, 'Section 11 is the source of every exemption notification and exemption order under the Act.
What it does: sub-section (1) lets the Government, being satisfied that it is necessary in the public interest and on the recommendations of the Council, exempt by notification goods or services of any specified description, generally, either absolutely or subject to conditions, from the whole or any part of the tax leviable, with effect from the date specified in the notification.
Who it binds: the Government and the Council, and through the notification every supplier of the notified goods or services.
When it bites: from the date specified in the notification.
What happens: the specified goods or services carry no tax, or carry it only to the extent the notification leaves it, and sub-section (2) allows a special order in each case, under circumstances of an exceptional nature to be stated in the order, to exempt from payment of tax any goods or services on which tax is leviable.
The exception: sub-section (3) allows an explanation to be inserted in a notification or order by notification at any time within one year of its issue, and every such explanation has effect as if it had always been part of the original notification or order; the Explanation also says that where the exemption is granted absolutely, the registered person shall not collect tax in excess of the effective rate on that supply.', 'Example 1 - A notification exempts a specified category of goods from the whole of the tax with effect from 1 April 2026, subject to the condition that the supplier is registered. A registered supplier of those goods is not liable to tax on that supply, and under the Explanation the supplier shall not collect tax in excess of the effective rate on it; a supplier who does not satisfy the condition cannot take the exemption, because the notification is conditional.
Example 2 - In a case of circumstances of an exceptional nature, which the order itself states, the Government exempts from payment of tax a particular consignment of services. The exemption operates through a special order under sub-section (2) for that case alone, unlike the general notification under sub-section (1).
Example 3 - Nine months after issuing a notification, the Government issues a further notification inserting an explanation to clarify its scope or applicability. The explanation has effect as if it had always been part of the original notification, so it operates from the date of the original notification and not from the date of the clarification; an explanation cannot be inserted under sub-section (3) once one year has run from the issue of the original notification or order.', 'ICAI asks you to distinguish the general exemption notification from the special order in exceptional cases, and to fix the one-year window for explanations. The trap is treating every exemption as absolute when the notification imposes conditions, and reading an explanation inserted within one year as operating only from the date of the clarification.', '2026-12-04 16:38:50', '2026-12-04 16:43:39'),
  (646, 58, 'Sec 18', 'Availability of credit in special circumstances', 'CGST Act, 2017', '2026-27', null, * Section 18. Availability of credit in special circumstances.-
(1) Subject to such conditions and restrictions as may be prescribed-
(a) a person who has applied for registration under this Act within thirty days from the date
on which he becomes liable to registration and has been granted such registration shall be
entitled to take credit of input tax in respect of inputs held in stock and inputs contained in
semi-finished or finished goods held in stock on the day immediately preceding the date
from which he becomes liable to pay tax under the provisions of this Act;
(b) a person who takes registration under sub-section (3) of section 25 shall be entitled to
take credit of input tax in respect of inputs held in stock and inputs contained in semi-
finished or finished goods held in stock, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 19, '* Section 18. Availability of credit in special circumstances.-
(1) Subject to such conditions and restrictions as may be prescribed-
(a) a person who has applied for registration under this Act within thirty days from the date
on which he becomes liable to registration and has been granted such registration shall be
entitled to take credit of input tax in respect of inputs held in stock and inputs contained in
semi-finished or finished goods held in stock on the day immediately preceding the date
from which he becomes liable to pay tax under the provisions of this Act;
(b) a person who takes registration under sub-section (3) of section 25 shall be entitled to
take credit of input tax in respect of inputs held in stock and inputs contained in semi-
finished or finished goods held in stock on the day immediately preceding the date of grant
of registration;
(c) where any registered person ceases to pay tax under section 10, he shall be entitled to
take credit of input tax in respect of inputs held in stock, inputs contained in semi-finished
or finished goods held in stock and on capital goods on the day immediately preceding the
date from which he becomes liable to pay tax under section 9:
Provided that the credit on capital goods shall be reduced by such percentage points as
may be prescribed;
(d) where an exempt supply of goods or services or both by a registered person becomes a
taxable supply, such person shall be entitled to take credit of input tax in respect of inputs
held in stock and inputs contained in semi-finished or finished goods held in stock relatable
to such exempt supply and on capital goods exclusively used for such exempt supply on the
day immediately preceding the date from which such supply becomes taxable:
Provided that the credit on capital goods shall be reduced by such percentage points as
may be prescribed.
(2) A registered person shall not be entitled to take input tax credit under sub-section (1) in
respect of any supply of goods or services or both to him after the expiry of one year from
the date of issue of tax invoice relating to such supply.
(3) Where there is a change in the constitution of a registered person on account of sale,
merger, demerger, amalgamation, lease or transfer of the business with the specific
provisions for transfer of liabilities, the said registered person shall be allowed to transfer
the input tax credit which remains unutilised in his electronic credit ledger to such sold,
merged, demerged, amalgamated, leased or transferred business in such manner as may
be prescribed.
(4) Where any registered person who has availed of input tax credit opts to pay tax
under section 10 or, where the goods or services or both supplied by him become wholly
exempt, he shall pay an amount, by way of debit in the electronic credit ledger or electronic
cash ledger, equivalent to the credit of input tax in respect of inputs held in stock and
inputs contained in semi-finished or finished goods held in stock and on capital goods,
CGST Act and Rules and IGST Act and Rules
66
reduced by such percentage points as may be prescribed, on the day immediately
preceding the date of exercising of such option or, as the case may be, the date of such
exemption:
Provided that after payment of such amount, the balance of input tax credit, if any, lying in
his electronic credit ledger shall lapse.
(5) The amount of credit under sub-section (1) and the amount payable under sub-section
(4) shall be calculated in such manner as may be prescribed.
(6) In case of supply of capital goods or plant and machinery, on which input tax credit has
been taken, the registered person shall pay an amount equal to the input tax credit taken
on the said capital goods or plant and machinery reduced by such percentage points as may
be prescribed or the tax on the transaction value of such capital goods or plant and
machinery determined under section 15, whichever is higher:
Provided that where refractory bricks, moulds and dies, jigs and fixtures are supplied as
scrap, the taxable person may pay tax on the transaction value of such goods determined
undersection 15.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (647, 58, 'Sec 19', 'Taking input tax credit in respect of inputs and capital goods sent for job', 'CGST Act, 2017', '2026-27', null, * Section 19. Taking input tax credit in respect of inputs and capital goods sent for job
work.-
(1) The principal shall, subject to such conditions and restrictions as may be prescribed, be
allowed input tax credit on inputs sent to a job worker for job work.
(2) Notwithstanding anything contained in clause (b) of sub-section (2) of section 16, the
principal shall be entitled to take credit of input tax on inputs even if the inputs are directly
sent to a job worker for job work without being first brought to his place of business.
(3) Where the inputs sent for job work are not received back by the principal after
completion of job work or otherwise or are not supplied from the place of business of the
job worker in accordance with clause (a) or clause (b) of sub-section (1) of
section 143, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 21, '* Section 19. Taking input tax credit in respect of inputs and capital goods sent for job
work.-
(1) The principal shall, subject to such conditions and restrictions as may be prescribed, be
allowed input tax credit on inputs sent to a job worker for job work.
(2) Notwithstanding anything contained in clause (b) of sub-section (2) of section 16, the
principal shall be entitled to take credit of input tax on inputs even if the inputs are directly
sent to a job worker for job work without being first brought to his place of business.
(3) Where the inputs sent for job work are not received back by the principal after
completion of job work or otherwise or are not supplied from the place of business of the
job worker in accordance with clause (a) or clause (b) of sub-section (1) of
section 143 within one year of being sent out, it shall be deemed that such inputs had been
supplied by the principal to the job worker on the day when the said inputs were sent out:
Provided that where the inputs are sent directly to a job worker, the period of one year
shall be counted from the date of receipt of inputs by the job worker.
(4) The principal shall, subject to such conditions and restrictions as may be prescribed, be
allowed input tax credit on capital goods sent to a job worker for job work.
CGST Act and Rules and IGST Act and Rules
67
(5) Notwithstanding anything contained in clause (b) of sub-section (2) of section 16, the
principal shall be entitled to take credit of input tax on capital goods even if the capital
goods are directly sent to a job worker for job work without being first brought to his place
of business.
(6) Where the capital goods sent for job work are not received back by the principal within
a period of three years of being sent out, it shall be deemed that such capital goods had
been supplied by the principal to the job worker on the day when the said capital goods
were sent out:
Provided that where the capital goods are sent directly to a job worker, the period of three
years shall be counted from the date of receipt of capital goods by the job worker.
(7) Nothing contained in sub-section (3) or sub-section (6) shall apply to moulds and dies,
jigs and fixtures, or tools sent out to a job worker for job work.
Explanation .- For the purpose of this section, "principal" means the person referred to in
section 143.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (648, 58, 'Sec 21', 'Manner of recovery of credit distributed in excess', 'CGST Act, 2017', '2026-27', null, *Section 21. Manner of recovery of credit distributed in excess.-
Where the Input Service Distributor distributes the credit in contravention of the provisions
contained in section 20 resulting in excess distribution of credit to one or more recipients of
credit, the excess credit so distributed shall be recovered from such recipients along with
interest, and the provisions of section 73 or section 74,as the case may be, shall, mutatis
mutandis , apply for determination of amount to be recovered.
*Enforced w.e.f. 1st July, 2017.
CGST Act and Rules and IGST Act and Rules
69
Rules
Input Tax Credit
Rule 36. Documentary requirements and conditions for claiming input tax credit.-
(1) The input tax credit shall be availed by a registered person, including the Input Service
Distributor, on the ba, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 23, '*Section 21. Manner of recovery of credit distributed in excess.-
Where the Input Service Distributor distributes the credit in contravention of the provisions
contained in section 20 resulting in excess distribution of credit to one or more recipients of
credit, the excess credit so distributed shall be recovered from such recipients along with
interest, and the provisions of section 73 or section 74,as the case may be, shall, mutatis
mutandis , apply for determination of amount to be recovered.
*Enforced w.e.f. 1st July, 2017.
CGST Act and Rules and IGST Act and Rules
69
Rules
Input Tax Credit
Rule 36. Documentary requirements and conditions for claiming input tax credit.-
(1) The input tax credit shall be availed by a registered person, including the Input Service
Distributor, on the basis of any of the following documents, namely,-
(a) an invoice issued by the supplier of goods or services or both in accordance with the
provisions of section 31;
(b) an invoice issued in accordance with the provisions of clause (f) of sub-section (3)
of section 31, subject to the payment of tax;
(c) a debit note issued by a supplier in accordance with the provisions of section 34;
(d) a bill of entry or any similar document prescribed under the Customs Act, 1962 or rules
made thereunder for the assessment of integrated tax on imports;
(e) an Input Service Distributor invoice or Input Service Distributor credit note or any
document issued by an Input Service Distributor in accordance with the provisions of sub-
rule (1) of rule 54.
(2) Input tax credit shall be availed by a registered person only if all the applicable
particulars as specified in the provisions of Chapter VI are contained in the said
document 1[****]:
2[Provided that if the said document does not contain all the specified particulars but
contains the details of the amount of tax charged, description of goods or services, total
value of supply of goods or services or both, GSTIN of the supplier and recipient and place
of supply in case of inter-State supply, input tax credit may be availed by such registered
person.]
(3) No input tax credit shall be availed by a registered person in respect of any tax that has
been paid in pursuance of any order where any demand has been confirmed on account of
any fraud, willful misstatement or suppression of facts.
3[(4) No input tax credit shall be availed by a registered person in respect of invoices or
debit notes the details of which are required to be furnished under subsection (1) of section
37 unless,-
CGST Act and Rules and IGST Act and Rules
70
(a) the details of such invoices or debit notes have been furnished by the supplier in the
statement of outward supplies in FORM GSTR-1 or using the invoice furnishing facility; and
(b) the details of 4[input tax credit in respect of] such invoices or debit notes have been
communicated to the registered person in FORM GSTR-2B under sub-rule (7) of rule 60.]
5[Provided that the said condition shall apply cumulatively for the period February, March,
April, May, June, July and August 2020 and the return in FORM GSTR-3B for the tax period
September, 2020 shall be furnished with the cumulative adjustment of input tax credit for
the said months in accordance with the condition above.]
6[Provided further that such condition shall apply cumulatively for the period April, May and
June 2021 and the return in FORM GSTR-3B for the tax period June, 2021 or quarter ending
June, 2021, as the case may be, shall be furnished with the cumulative adjustment of input
tax credit for the said months in accordance with the condition above.]
1Omitted (w.e.f. 01.10.2022) vide Notification No. 19/2022 - CT dated 28.09.2022. Prior to
omission, it was read as:
“and the relevant information, as contained in the said document, is furnished in FORM
GSTR-2 by such person".
2 Inserted vide Notification No.39/2018-CT dated 04.09.2018
3 Substituted (w.e.f. 01.01.2022) vide Notification No. 40/2021- CT dated 29.12.2021 for
"*[(4) Input tax credit to be availed by a registered person in respect of invoices or debit
notes, the details of which have not been **[furnished] by the suppliers under sub-section
(1) of section 37, ***[in FORM GSTR-1 or using the invoice furnishing facility] shall not
exceed *[5 per cent] of the eligible credit available in respect of invoices or debit notes the
details of which have been **[furnished] by the suppliers under sub-section (1) of section 37
***[in FORM GSTR-1 or using the invoice furnishing facility]].
4 Inserted (w.e.f. 01.10.2022) vide Notification No. 19/2022 - CT dated 28.09.2022.
5 Inserted vide Notification No. 30/2020–CT dated 03.04.2020.
6Substituted vide Notification No. 27/2021 – CT dated 01.06.2021for:
“*[Provided further that such condition shall apply cumulatively for the period April and
May 2021 and the return in FORM GSTR-3B for the tax period May 2021 shall be furnished
with the cumulative adjustment of input tax credit for the said months in accordance with
the condition above]”.
* Inserted vide Notification No. 13/2021- CT dated 01.05.2021.
CGST Act and Rules and IGST Act and Rules
71
Rule 37. Reversal of input tax credit in the case of non-payment of consideration.-
1[(1) A registered person, who has availed of input tax credit on any inward supply of goods
or services or both, other than the supplies on which tax is payable on reverse charge basis,
but fails to pay to the supplier thereof, the amount towards the value of such
supply 2[whether wholly or partly,] along with the tax payable thereon, within the time limit
specified in the second proviso to sub-section(2) of section 16, shall pay 3[or reverse] an
amount equal to the input tax credit availed in respect of such supply 4[, proportionate to
the amount not paid to the supplier,] along with interest payable thereon under section 50,
while furnishing the return in FORM GSTR-3B for the tax period immediately following the
period of one hundred and eighty days from the date of the issue of the invoice:
Provided that the value of supplies made without consideration as specified in Schedule I of
the said Act shall be deemed to have been paid for the purposes of the second proviso to
sub-section (2) of section 16:
Provided further that the value of supplies on account of any amount added in accordance
with the provisions of clause (b) of sub-section (2) of section 15 shall be deemed to have
been paid for the purposes of the second proviso to sub-section (2) of section 16
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (649, 59, 'Sec 26', 'Deemed registration', 'CGST Act, 2017', '2026-27', null, *Section 26. Deemed registration.-
(1) The grant of registration or the Unique Identity Number under the State Goods and
Services Tax Act or the Union Territory Goods and Services Tax Act shall be deemed to be a
grant of registration or the Unique Identity Number under this Act subject to the condition
that the application for registration or the Unique Identity Number has not been rejected
under this Act within the time specified in sub-section (10) of section 25.
(2) Notwithstanding anything contained in sub-section (10) of section 25, any rejection of
application for registration or the Unique Identity Number under the State Goods and
Services Tax Act or the Union Territory Goods and Services Tax Act shall be deemed to be a
rejection of application for registration under this Act.
* Enf, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '*Section 26. Deemed registration.-
(1) The grant of registration or the Unique Identity Number under the State Goods and
Services Tax Act or the Union Territory Goods and Services Tax Act shall be deemed to be a
grant of registration or the Unique Identity Number under this Act subject to the condition
that the application for registration or the Unique Identity Number has not been rejected
under this Act within the time specified in sub-section (10) of section 25.
(2) Notwithstanding anything contained in sub-section (10) of section 25, any rejection of
application for registration or the Unique Identity Number under the State Goods and
Services Tax Act or the Union Territory Goods and Services Tax Act shall be deemed to be a
rejection of application for registration under this Act.
* Enforced w.e.f. 22nd June, 2017.
CGST Act and Rules and IGST Act and Rules
103', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (650, 59, 'Sec 27', 'Special provisions relating to casual taxable person and non-resident taxable', 'CGST Act, 2017', '2026-27', null, * Section 27. Special provisions relating to casual taxable person and non-resident taxable
person.-
(1) The certificate of registration issued to a casual taxable person or a non-resident taxable
person shall be valid for the period specified in the application for registration or ninety
days from the effective date of registration, whichever is earlier and such person shall make
taxable supplies only after the issuance of the certificate of registration:
Provided that the proper officer may, on sufficient cause being shown by the said taxable
person, extend the said period of ninety days by a further period not exceeding ninety days.
(2) A casual taxable person or a non-resident taxable person shall, at the time of submission
of application for registration under sub-section (1) of secti, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, '* Section 27. Special provisions relating to casual taxable person and non-resident taxable
person.-
(1) The certificate of registration issued to a casual taxable person or a non-resident taxable
person shall be valid for the period specified in the application for registration or ninety
days from the effective date of registration, whichever is earlier and such person shall make
taxable supplies only after the issuance of the certificate of registration:
Provided that the proper officer may, on sufficient cause being shown by the said taxable
person, extend the said period of ninety days by a further period not exceeding ninety days.
(2) A casual taxable person or a non-resident taxable person shall, at the time of submission
of application for registration under sub-section (1) of section 25, make an advance deposit
of tax in an amount equivalent to the estimated tax liability of such person for the period
for which the registration is sought:
Provided that where any extension of time is sought under sub-section (1), such taxable
person shall deposit an additional amount of tax equivalent to the estimated tax liability of
such person for the period for which the extension is sought.
(3) The amount deposited under sub-section (2) shall be credited to the electronic cash
ledger of such person and shall be utilised in the manner provided under section 49.
* Enforced w.e.f. 22nd June, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (651, 59, 'Sec 28', 'Amendment of registration', 'CGST Act, 2017', '2026-27', null, * Section 28. Amendment of registration.-
(1) Every registered person and a person to whom a Unique Identity Number has been
assigned shall inform the proper officer of any changes in the information furnished at the
time of registration or subsequent thereto, in such form and manner and within such
period as may be prescribed.
(2) The proper officer may, on the basis of information furnished under subsection (1) or as
ascertained by him, approve or reject amendments in the registration particulars in such
manner and within such period as may be prescribed:
Provided that approval of the proper officer shall not be required in respect of amendment
of such particulars as may be prescribed:
Provided further that the proper officer shall not reject the application for amendment in
the registra, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '* Section 28. Amendment of registration.-
(1) Every registered person and a person to whom a Unique Identity Number has been
assigned shall inform the proper officer of any changes in the information furnished at the
time of registration or subsequent thereto, in such form and manner and within such
period as may be prescribed.
(2) The proper officer may, on the basis of information furnished under subsection (1) or as
ascertained by him, approve or reject amendments in the registration particulars in such
manner and within such period as may be prescribed:
Provided that approval of the proper officer shall not be required in respect of amendment
of such particulars as may be prescribed:
Provided further that the proper officer shall not reject the application for amendment in
the registration particulars without giving the person an opportunity of being heard.
CGST Act and Rules and IGST Act and Rules
104
(3) Any rejection or approval of amendments under the State Goods and Services Tax Act or
the Union Territory Goods and Services Tax Act, as the case may be, shall be deemed to be
a rejection or approval under this Act.
* Enforced w.e.f. 22nd June, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (652, 59, 'Sec 29', 'Cancellation 1[or suspension] of registration', 'CGST Act, 2017', '2026-27', null, * Section 29. Cancellation 1[or suspension] of registration.-
(1) The proper officer may, either on his own motion or on an application filed by the
registered person or by his legal heirs, in case of death of such person, cancel the
registration, in such manner and within such period as may be prescribed, having regard to
the circumstances where,-
(a) the business has been discontinued, transferred fully for any reason including death of
the proprietor, amalgamated with other legal entity, demerged or otherwise disposed of; or
(b) there is any change in the constitution of the business; or
2[(c) the taxable person is no longer liable to be registered under section 22 or section 24 or
intends to optout of the registration voluntarily made under sub-section (3) of section 25:]
3[Provided th, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, '* Section 29. Cancellation 1[or suspension] of registration.-
(1) The proper officer may, either on his own motion or on an application filed by the
registered person or by his legal heirs, in case of death of such person, cancel the
registration, in such manner and within such period as may be prescribed, having regard to
the circumstances where,-
(a) the business has been discontinued, transferred fully for any reason including death of
the proprietor, amalgamated with other legal entity, demerged or otherwise disposed of; or
(b) there is any change in the constitution of the business; or
2[(c) the taxable person is no longer liable to be registered under section 22 or section 24 or
intends to optout of the registration voluntarily made under sub-section (3) of section 25:]
3[Provided that during pendency of the proceedings relating to cancellation of registration
filed by the registered person, the registration may be suspended for such period and in
such manner as may be prescribed.]
(2) The proper officer may cancel the registration of a person from such date, including any
retrospective date, as he may deem fit, where,-
(a) a registered person has contravened such provisions of the Act or the rules made
thereunder as may be prescribed; or
(b) a person paying tax under section 10 has not furnished 4[the return for a financial year
beyond three months from the due date of furnishing the said return]; or
(c) any registered person, other than a person specified in clause (b), has not furnished
returns for a 5[such continuous tax period as may be prescribed]; or
(d) any person who has taken voluntary registration under sub-section (3) of section 25 has
not commenced business within six months from the date of registration; or
(e) registration has been obtained by means of fraud, wilful misstatement or suppression of
facts:
Provided that the proper officer shall not cancel the registration without giving the person
an opportunity of being heard:
CGST Act and Rules and IGST Act and Rules
105
6[Provided further that during pendency of the proceedings relating to cancellation of
registration, the proper officer may suspend the registration for such period and in such
manner as may be prescribed.]
(3) the cancellation of registration under this section shall not affect the liability of the
person to pay tax and other dues under this Act or to discharge any obligation under this
Act or the rules made thereunder for any period prior to the date of cancellation whether
or not such tax and other dues are determined before or after the date of cancellation.
(4) The cancellation of registration under the State Goods and Services Tax Act or the Union
Territory Goods and Services Tax Act, as the case may be, shall be deemed to be a
cancellation of registration under this Act.
(5) Every registered person whose registration is cancelled shall pay an amount, by way of
debit in the electronic credit ledger or electronic cash ledger, equivalent to the credit of
input tax in respect of inputs held in stock and inputs contained in semi-finished or finished
goods held in stock or capital goods or plant and machinery on the day immediately
preceding the date of such cancellation or the output tax payable on such goods, whichever
is higher, calculated in such manner as may be prescribed:
Provided that in case of capital goods or plant and machinery, the taxable person shall pay
an amount equal to the input tax credit taken on the said capital goods or plant and
machinery, reduced by such percentage points as may be prescribed or the tax on the
transaction value of such capital goods or plant and machinery under section 15, whichever
is higher.
(6) The amount payable under sub-section (5) shall be calculated in such manner as may
be prescribed.
* Enforced w.e.f. 22nd June, 2017.
1Inserted by s. 14 of The Central Goods and Services Tax (Amendment) Act, 2018 (No. 31 of
2018) - Brought into force w.e.f. 01st February, 2019 notified through Notification No.
02/2019 - CT dated 29.01.2019.
2 Substituted for "(c) the taxable person, other than the person registered under sub-section
(3) of section 25, is no longer liable to be registered under section 22 or section 24." by s.
121 of the Finance Act, 2020 (No. 12 of 2020) - Brought into force w.e.f. 01st January, 2021
vide Notification No. 92/2020 - C.T., dated 22nd December, 2020.
3 Inserted by s. 14 of The Central Goods and Services Tax (Amendment) Act, 2018 (No. 31 of
2018) - Brought into force w.e.f. 01st February, 2019 notified through Notification No.
02/2019 - CT dated 29.01.2019.
4 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 101 by The Finance Act 2022 (No. 6 of 2022). for "returns for three
consecutive tax periods".
CGST Act and Rules and IGST Act and Rules
106
5 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 101 by The Finance Act 2022 (No. 6 of 2022). for "a continuous period of
six months".
6 Inserted by s. 14 of The Central Goods and Services Tax (Amendment) Act, 2018 (No. 31 of
2018) - Brought into force w.e.f. 01st February, 2019 notified through Notification No.
02/2019 - CT dated 29.01.2019.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (653, 59, 'Sec 30', 'Revocation of cancellation of registration', 'CGST Act, 2017', '2026-27', null, * Section 30. Revocation of cancellation of registration.-
**(1) Subject to such conditions as may be prescribed, any registered person, whose
registration is cancelled by the proper officer on his own motion, may apply to such officer
for revocation of cancellation of the registration in 1[such manner, within such time and
subject to such conditions and restrictions, as may be prescribed]
2[****],-
(a) by the Additional Commissioner or the Joint Commissioner, as the case may be,
for a period not exceeding thirty days;
(b) by the Commissioner, for a further period not exceeding thirty days, beyond the
period specified in clause (a).]
(2) The proper officer may, in such manner and within such period as may be prescribed, by
order, either revoke cancellation of the registration or reject the, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '* Section 30. Revocation of cancellation of registration.-
**(1) Subject to such conditions as may be prescribed, any registered person, whose
registration is cancelled by the proper officer on his own motion, may apply to such officer
for revocation of cancellation of the registration in 1[such manner, within such time and
subject to such conditions and restrictions, as may be prescribed]
2[****],-
(a) by the Additional Commissioner or the Joint Commissioner, as the case may be,
for a period not exceeding thirty days;
(b) by the Commissioner, for a further period not exceeding thirty days, beyond the
period specified in clause (a).]
(2) The proper officer may, in such manner and within such period as may be prescribed, by
order, either revoke cancellation of the registration or reject the application:
Provided that the application for revocation of cancellation of registration shall not be
rejected unless the applicant has been given an opportunity of being heard.
(3) The revocation of cancellation of registration under the State Goods and Services Tax
Act or the Union Territory Goods and Services Tax Act, as the case may be, shall be deemed
to be a revocation of cancellation of registration under this Act.
* Enforced w.e.f. 22nd June, 2017.
** Kindly also refer to Notification No. 34/2021 – CT dated 29th Aug, 2021.
Substituted for the proviso "Provided that the registered person who was served notice
under sub-section (2) of section 29 in the manner as provided in clause (c) or clause (d) of
sub-section (1) of section 169 and who could not reply to the said notice, thereby resulting in
cancellation of his registration certificate and is hence unable to file application for
revocation of cancellation of registration under sub-section (1) of section 30 of the Act,
against such order passed up to 31.03.2019, shall be allowed to file application for
revocation of cancellation of the registration not later than 22.07.2019"
CGST Act and Rules and IGST Act and Rules
107
(which was Inserted vide Order No. 05/2019-GST dated 23.04.2020) by s. 122 of The Finance
Act, 2020 (No. 12 of 2020) - Brought into force w.e.f. 01st January, 2021 vide Notification
No. 92/2020-C.T. dated 22nd December, 2020.
1 Substituted vide The Finance Act, 2023 dated 31.03.2023, notified through Notification No.
28/2023 – CT dated 31.07.2023 - Brought into force w.e.f. 01.10.2023, prior to its
substitution, it was read as: "the prescribed manner within thirty days from the date of
service of the cancellation order"
2Omitted vide The Finance Act, 2023 dated 31.03.2023, notified through Notification No.
28/2023 – CT dated 31.07.2023 - Brought into force w.e.f. 01.10.2023, prior to its omission,
it was read as:
"*[Provided that such period may, on sufficient cause being shown, and for reasons to be
recorded in writing, be extended,-
CGST Act and Rules and IGST Act and Rules
108
Rules
Registration
Rule 8. Application for registration. -
1[(1) Every person who is liable to be registered under sub-section (1) of section 25 and
every person seeking registration under sub-section (3) of section 25 (hereafter in this
Chapter referred to as "the applicant"), except–
(i)
a non-resident taxable person;
(ii)
a person required to deduct tax at source under section 51;
(iii)
a person required to collect tax at source under section 52;
(iv)
a person supplying online information and database access or retrieval services from
a place outside India to a non-taxable online recipient referred to in section 14 or a person
supplying online money gaming from a place outside India to a person in India referred to in
section 14A under the Integrated Goods and Services Tax Act, 2017 (13 of 2017),
shall, before applying for registration, declare his Permanent Account Number, State or
Union territory in Part A of FORM GST REG-01 on the common portal, either directly or
through a Facilitation Centre notified by the Commissioner:
Provided that every person being an Input Service Distributor shall make a separate
application for registration as such Input Service Distributor.]
(2) (a) The Permanent Account Number shall be validated online by the common portal
from the database maintained by the Central Board of Direct Taxes 2[and shall also be
verified through separate one-time passwords sent to the mobile number and e-mail
address linked to the Permanent Account Number].
(b) 3[****]
(c) 4[****]
(3) On successful verification of the Permanent Account Number, mobile number and email
address, a temporary reference number shall be generated and communicated to the
applicant on the said mobile number and e-mail address.
(4) Using the reference number generated under sub-rule (3), the applicant shall
electronically submit an application in Part B of FORM GST REG-01, duly signed or verified
through electronic verification code, along with the documents specified in the said Form at
CGST Act and Rules and IGST Act and Rules
109
the common portal, either directly or through a Facilitation Centre notified by the
Commissioner.
5[(4A) Every application made under sub-rule (4) by a person, other than a person notified
under sub-section (6D) of section 25, who has opted for authentication of Aadhaar number
and is identified on the common portal, based on data analysis and risk parameters, shall
be followed by biometric-based Aadhaar authentication and taking photograph of the
applicant where the applicant is an individual or of such individuals in relation to the
applicant as notified under sub-section (6C) of section 25 where the applicant is not an
individual, along with the verification of the original copy of the documents uploaded with
the application in FORM GST REG-01 at one of the Facilitation Centres notified by the
Commissioner for the purpose of this sub-rule and the application shall be deemed to be
complete only after completion of the process laid down under this sub-rule.]
6[(4B) The Central Government may, on the recommendations of the Council, by
notification specify the States or Union territories wherein 7[the proviso to] sub-rule (4A)
shall not apply.]
(5) On receipt of an application under sub-rule (4) 8[or sub-rule (4A)], an acknowledgement
shall be issued electronically to the applicant in FORM GST REG-02 .
(6) A person applying for registration as a casual taxable person shall be given a temporary
reference number by the common portal for making advance deposit of tax in accordance
with the provisions of section 27 and the acknowled
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (654, 60, 'Sec 32', 'Prohibition of unauthorised collection of tax', 'CGST Act, 2017', '2026-27', null, *Section 32. Prohibition of unauthorised collection of tax.-
(1) A person who is not a registered person shall not collect in respect of any supply of
goods or services or both any amount by way of tax under this Act.
(2) No registered person shall collect tax except in accordance with the provisions of this
Act or the rules made thereunder.
*Enforced w.e.f. 1st July, 2017., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '*Section 32. Prohibition of unauthorised collection of tax.-
(1) A person who is not a registered person shall not collect in respect of any supply of
goods or services or both any amount by way of tax under this Act.
(2) No registered person shall collect tax except in accordance with the provisions of this
Act or the rules made thereunder.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (655, 60, 'Sec 33', 'Amount of tax to be indicated in tax invoice and other documents', 'CGST Act, 2017', '2026-27', null, *Section 33. Amount of tax to be indicated in tax invoice and other documents.-
Notwithstanding anything contained in this Act or any other law for the time being in force,
where any supply is made for a consideration, every person who is liable to pay tax for such
supply shall prominently indicate in all documents relating to assessment, tax invoice and
other like documents, the amount of tax which shall form part of the price at which such
supply is made.
*Enforced w.e.f. 1st July, 2017., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, '*Section 33. Amount of tax to be indicated in tax invoice and other documents.-
Notwithstanding anything contained in this Act or any other law for the time being in force,
where any supply is made for a consideration, every person who is liable to pay tax for such
supply shall prominently indicate in all documents relating to assessment, tax invoice and
other like documents, the amount of tax which shall form part of the price at which such
supply is made.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (656, 60, 'Sec 34', 'Credit and debit notes', 'CGST Act, 2017', '2026-27', null, * Section 34. Credit and debit notes.-
(1) 1[Where one or more tax invoices have] been issued for supply of any goods or services
or both and the taxable value or tax charged in that tax invoice is found to exceed the
taxable value or tax payable in respect of such supply, or where the goods supplied are
returned by the recipient, or where goods or services or both supplied are found to be
deficient, the registered person, who has supplied such goods or services or both, may issue
to the recipient 2[one or more credit notes for supplies made in a financial year] containing
such particulars as may be prescribed.
(2) Any registered person who issues a credit note in relation to a supply of goods or
services or both shall declare the details of such credit note in the return for the month
dur, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '* Section 34. Credit and debit notes.-
(1) 1[Where one or more tax invoices have] been issued for supply of any goods or services
or both and the taxable value or tax charged in that tax invoice is found to exceed the
taxable value or tax payable in respect of such supply, or where the goods supplied are
returned by the recipient, or where goods or services or both supplied are found to be
deficient, the registered person, who has supplied such goods or services or both, may issue
to the recipient 2[one or more credit notes for supplies made in a financial year] containing
such particulars as may be prescribed.
(2) Any registered person who issues a credit note in relation to a supply of goods or
services or both shall declare the details of such credit note in the return for the month
during which such credit note has been issued but not later than 3[the thirtieth day of
November] following the end of the financial year in which such supply was made, or the
date of furnishing of the relevant annual return, whichever is earlier, and the tax liability
shall be adjusted in such manner as may be prescribed:
Provided that no reduction in output tax liability of the supplier shall be permitted, if the
incidence of tax and interest on such supply has been passed on to any other person.
CGST Act and Rules and IGST Act and Rules
139
(3) 4[Where one or more tax invoices have] been issued for supply of any goods or services
or both and the taxable value or tax charged in that tax invoice is found to be less than the
taxable value or tax payable in respect of such supply, the registered person, who has
supplied such goods or services or both, shall issue to the recipient 5[one or more debit
notes for supplies made in a financial year] containing such particulars as may
be prescribed.
(4) Any registered person who issues a debit note in relation to a supply of goods or
services or both shall declare the details of such debit note in the return for the month
during which such debit note has been issued and the tax liability shall be adjusted in such
manner as may be prescribed.
Explanation.-For the purposes of this Act, the expression "debit note" shall include a
supplementary invoice.
* Enforced w.e.f. 22nd June, 2017.
1Substituted for "Where a tax invoice has" by s. 15 of The Central Goods and Services Tax
(Amendment) Act, 2018 (No. 31 of 2018) - Brought into force w.e.f. 01st February, 2019
notified through Notification No. 02/2019 - CT dated 29.01.2019.
2Substituted for "a credit note" by s. 15 of The Central Goods and Services Tax (Amendment)
Act, 2018 (No. 31 of 2018) - Brought into force w.e.f. 01st February, 2019 notified through
Notification No. 02/2019 - CT dated 29.01.2019.
3Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 102 of The Finance Act 2022 (No. 6 of 2022). for "September" notified
through Notification No. 18/2022 – CT dated 28.09.2022.
4 Substituted for "Where a tax invoice has" by s. 15 of The Central Goods and Services Tax
(Amendment) Act, 2018 (No. 31 of 2018) - Brought into force w.e.f. 01st February, 2019
notified through Notification No. 02/2019 - CT dated 29.01.2019.
5 Substituted for "a debit note" by s. 15 of The Central Goods and Services Tax (Amendment)
Act, 2018 (No. 31 of 2018) - Brought into force w.e.f. 01st February, 2019 notified through
Notification No. 02/2019 - CT dated 29.01.2019.
CGST Act and Rules and IGST Act and Rules
140
RULES
Tax Invoice, Debit &
Credit Notes
Rule 46. Tax invoice.-
Subject to rule 54, a tax invoice referred to in section 31 shall be issued by the registered
person containing the following particulars, namely,-
(a) name, address and Goods and Services Tax Identification Number of the supplier;
(b) a consecutive serial number not exceeding sixteen characters, in one or multiple series,
containing alphabets or numerals or special characters- hyphen or dash and
slash symbolised as "-'''' and "/" respectively, and any combination thereof, unique for a
financial year;
(c) date of its issue;
(d) name, address and Goods and Services Tax Identification Number or Unique Identity
Number, if registered, of the recipient;
(e) name and address of the recipient and the address of delivery, along with the name of
the State and its code, if such recipient is un-registered and where the value of the taxable
supply is fifty thousand rupees or more;
(f) name and address of the recipient and the address of delivery, along with the name of
the State and its code, if such recipient is un-registered and where the value of the taxable
supply is less than fifty thousand rupees and the recipient requests that such details be
recorded in the tax invoice
1[Provided that 2[in cases involving supply of online money gaming or in cases] where any
taxable service is supplied by or through an electronic commerce operator or by a supplier
of online information and database access or retrieval services to a recipient who is un-
registered, irrespective of the value of such supply, a tax invoice issued by the registered
person shall contain the 3[name of the state of the recipient and the same shall be deemed
to be the address on record of the recipient].];
(g) Harmzonised System of Nomenclature code for goods or services;
CGST Act and Rules and IGST Act and Rules
141
(h) description of goods or services;
(i) quantity in case of goods and unit or Unique Quantity Code thereof;
(j) total value of supply of goods or services or both;
(k) taxable value of the supply of goods or services or both taking into account discount or
abatement, if any;
(l) rate of tax (central tax, State tax, integrated tax, Union territory tax or cess );
(m) amount of tax charged in respect of taxable goods or services (central tax, State tax,
integrated tax, Union territory tax or cess );
(n) place of supply along with the name of the State, in the case of a supply in the course of
inter-State trade or commerce;
(o) address of delivery where the same is different from the place of supply;
(p) whether the tax is payable on reverse charge basis; and
(q) signature or digital signature of the supplier or his authorised representative; and
4[(r) Quick Response code, having embedded Invoice Reference Number (IRN) in it, in case
invoice has been issued in the manner prescribed under sub-rule (4) of rule 48].
5[(s) a declaration as below, that invoice is not required to be issued in the manner specified
under sub-rule (4) of rule 48, in all cases wher
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (657, 89, 'Sec 35', 'Accounts and other records', 'CGST Act, 2017', '2026-27', null, *Section 35. Accounts and other records.-
(1) Every registered person shall keep and maintain, at his principal place of business, as
mentioned in the certificate of registration, a true and correct account of-
(a) production or manufacture of goods;
(b) inward and outward supply of goods or services or both;
(c) stock of goods;
(d) input tax credit availed;
(e) output tax payable and paid; and
(f) such other particulars as may be prescribed:
Provided that where more than one place of business is specified in the certificate of
registration, the accounts relating to each place of business shall be kept at such places of
business:
Provided further that the registered person may keep and maintain such accounts and
other particulars in electronic form in such manner as may be prescribed.
(2) , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '*Section 35. Accounts and other records.-
(1) Every registered person shall keep and maintain, at his principal place of business, as
mentioned in the certificate of registration, a true and correct account of-
(a) production or manufacture of goods;
(b) inward and outward supply of goods or services or both;
(c) stock of goods;
(d) input tax credit availed;
(e) output tax payable and paid; and
(f) such other particulars as may be prescribed:
Provided that where more than one place of business is specified in the certificate of
registration, the accounts relating to each place of business shall be kept at such places of
business:
Provided further that the registered person may keep and maintain such accounts and
other particulars in electronic form in such manner as may be prescribed.
(2) Every owner or operator of warehouse or godown or any other place used for storage of
goods and every transporter, irrespective of whether he is a registered person or not, shall
maintain records of the consigner, consignee and other relevant details of the goods in such
manner as may be prescribed.
CGST Act and Rules and IGST Act and Rules
156
(3) The Commissioner may notify a class of taxable persons to maintain additional accounts
or documents for such purpose as may be specified therein.
(4) Where the Commissioner considers that any class of taxable person is not in a position
to keep and maintain accounts in accordance with the provisions of this section, he may, for
reasons to be recorded in writing, permit such class of taxable persons to maintain accounts
in such manner as may be prescribed.
(5) 1[****]
(6) Subject to the provisions of clause (h) of sub-section (5) of section 17, where the
registered person fails to account for the goods or services or both in accordance with the
provisions of sub-section (1), the proper officer shall determine the amount of tax payable
on the goods or services or both that are not accounted for, as if such goods or services or
both had been supplied by such person and the provisions of section 73 or section 74, as
the case may be, shall, mutatis mutandis, apply for determination of such tax.
*Enforced w.e.f. 1st July, 2017.
1Omitted –
(5) Every registered person whose turnover during a financial year exceeds the prescribed
limit shall get his accounts audited by a chartered accountant or a cost accountant and shall
submit a copy of the audited annual accounts, the reconciliation statement under sub-
section (2) of section 44 and such other documents in such form and manner as may be
prescribed.
*[Provided that nothing contained in this sub-section shall apply to any department of the
Central Government or a State Government or a local authority, whose books of account are
subject to audit by the Comptroller and Auditor-General of India or an auditor appointed for
auditing the accounts of local authorities under any law for the time being in force].
By s. 110 of The Finance Act, 2021 (No. 13 of 2021). Brought into force w.e.f. 01.08.2021
vide Notification no.29/2021- C.T. dated 30th July, 2021.
* Inserted vide CGST (Amendment) Act, 2018 - Brought into force w.e.f. 01.02.2019', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (658, 89, 'Sec 36', 'Period of retention of accounts', 'CGST Act, 2017', '2026-27', null, *Section 36. Period of retention of accounts.-
Every registered person required to keep and maintain books of account or other records in
accordance with the provisions of sub-section (1) of section 35 shall retain them until the
expiry of seventy-two months from the due date of furnishing of annual return for the year
pertaining to such accounts and records:
CGST Act and Rules and IGST Act and Rules
157
Provided that a registered person, who is a party to an appeal or revision or any other
proceedings before any Appellate Authority or Revisional Authority or Appellate Tribunal or
court, whether filed by him or by the Commissioner, or is under investigation for an offence
under Chapter XIX, shall retain the books of account and other records pertaining to the
subject matter of such appeal , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, '*Section 36. Period of retention of accounts.-
Every registered person required to keep and maintain books of account or other records in
accordance with the provisions of sub-section (1) of section 35 shall retain them until the
expiry of seventy-two months from the due date of furnishing of annual return for the year
pertaining to such accounts and records:
CGST Act and Rules and IGST Act and Rules
157
Provided that a registered person, who is a party to an appeal or revision or any other
proceedings before any Appellate Authority or Revisional Authority or Appellate Tribunal or
court, whether filed by him or by the Commissioner, or is under investigation for an offence
under Chapter XIX, shall retain the books of account and other records pertaining to the
subject matter of such appeal or revision or proceedings or investigation for a period of one
year after final disposal of such appeal or revision or proceedings or investigation, or for the
period specified above, whichever is later.
*Enforced w.e.f. 1st July, 2017.
CGST Act and Rules and IGST Act and Rules
158
Rules
Accounts & Records
Rule 56. Maintenance of accounts by registered persons. -
(1) Every registered person shall keep and maintain, in addition to the particulars
mentioned in sub-section (1) of section 35, a true and correct account of the goods or
services imported or exported or of supplies attracting payment of tax on reverse charge
along with the relevant documents, including invoices, bills of supply, delivery challans,
credit notes, debit notes, receipt vouchers, payment vouchers and refund vouchers.
(2) Every registered person, other than a person paying tax under section 10, shall maintain
the accounts of stock in respect of goods received and supplied by him, and such accounts
shall contain particulars of the opening balance, receipt, supply, goods lost, stolen,
destroyed, written off or disposed of by way of gift or free sample and the balance of stock
including raw materials, finished goods, scrap and wastage thereof.
(3) Every registered person shall keep and maintain a separate account of advances
received, paid and adjustments made thereto.
(4) Every registered person, other than a person paying tax under section 10, shall keep and
maintain an account, containing the details of tax payable (including tax payable in
accordance with the provisions of sub-section (3) and sub-section (4) of section 9), tax
collected and paid, input tax, input tax credit claimed, together with a register of tax
invoice, credit notes, debit notes, delivery challan issued or received during any tax period.
(5) Every registered person shall keep the particulars of -
(a) names and complete addresses of suppliers from whom he has received the goods or
services chargeable to tax under the Act;
(b) names and complete addresses of the persons to whom he has supplied goods or
services, where required under the provisions of this Chapter;
(c) the complete address of the premises where goods are stored by him, including goods
stored during transit along with the particulars of the stock stored therein.
(6) If any taxable goods are found to be stored at anyplace(s) other than those declared
under sub-rule (5) without the cover of any valid documents, the proper officer shall
determine the amount of tax payable on such goods as if such goods have been supplied by
the registered person.
CGST Act and Rules and IGST Act and Rules
159
(7) Every registered person shall keep the books of account at the principal place of
business and books of account relating to additional place of business mentioned in his
certificate of registration and such books of account shall include any electronic form of
data stored on any electronic device.
(8) Any entry in registers, accounts and documents shall not be erased, effaced or
overwritten, and all incorrect entries, otherwise than those of clerical nature, shall be
scored out under attestation and there after the correct entry shall be recorded and where
the registers and other documents are maintained electronically, a log of every entry edited
or deleted shall be maintained.
(9) Each volume of books of account maintained manually by the registered person shall be
serially numbered.
(10) Unless proved otherwise, if any documents, registers, or any books of account
belonging to a registered person are found at any premises other than those mentioned in
the certificate of registration, they shall be presumed to be maintained by the said
registered person.
(11) Every agent referred to in clause (5) of section 2 shall maintain accounts depicting the,-
(a) particulars of authorisation received by him from each principal to receive or supply
goods or services on behalf of such principal separately;
(b) particulars including description, value and quantity (wherever applicable) of goods or
services received on behalf of every principal;
(c) particulars including description, value and quantity (wherever applicable) of goods or
services supplied on behalf of every principal;
(d) details of accounts furnished to every principal; and
(e) tax paid on receipts or on supply of goods or services effected on behalf of every
principal.
(12) Every registered person manufacturing goods shall maintain monthly production
accounts showing quantitative details of raw materials or services used in the manufacture
and quantitative details of the goods so manufactured including the waste and by products
thereof.
(13) Every registered person supplying services shall maintain the accounts showing
quantitative details of goods used in the provision of services, details of input
services utilised and the services supplied.
(14) Every registered person executing works contract shall keep separate accounts for
works contract showing -
CGST Act and Rules and IGST Act and Rules
160
(a) the names and addresses of the persons on whose behalf the works
contract is executed;
(b) description, value and quantity (wherever applicable) of goods or services received for
the execution of works contract;
(c) description, value and quantity (wherever applicable) of goods or services utilized in the
execution of works contract;
(d) the details of payment received in respect of each works contract; and
(e) the names and addresses of suppliers from whom he received goods or services.
(15) The records under the provisions of this Chapter may be maintained in electronic form
and the record so maintained shall be authenticated by means of a digita
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (659, 89, 'Sec 50', 'Interest on delayed payment of tax', 'CGST Act, 2017', '2026-27', null, *Section 50. Interest on delayed payment of tax.-
(1) Every person who is liable to pay tax in accordance with the provisions of this Act or the
rules made thereunder, but fails to pay the tax or any part thereof to the Government
within the period prescribed, shall for the period for which the tax or any part thereof
remains unpaid, pay, on his own, interest at such rate, not exceeding eighteen per cent., as
may be notified by the Government on the recommendations of the Council:
1[Provided that the interest on tax payable in respect of supplies made during a tax period
and declared in the return for the said period furnished after the due date in accordance
with the provisions of section 39, except where such return is furnished after
commencement of any proceedings under section 73 or s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '*Section 50. Interest on delayed payment of tax.-
(1) Every person who is liable to pay tax in accordance with the provisions of this Act or the
rules made thereunder, but fails to pay the tax or any part thereof to the Government
within the period prescribed, shall for the period for which the tax or any part thereof
remains unpaid, pay, on his own, interest at such rate, not exceeding eighteen per cent., as
may be notified by the Government on the recommendations of the Council:
1[Provided that the interest on tax payable in respect of supplies made during a tax period
and declared in the return for the said period furnished after the due date in accordance
with the provisions of section 39, except where such return is furnished after
commencement of any proceedings under section 73 or section 74 in respect of the said
period, shall be levied on that portion of the tax that is paid by debiting the electronic cash
ledger.]
(2) The interest under sub -section(1) shall be calculated, in such manner as may be
prescribed, from the day succeeding the day on which such tax was due to be paid.
2[(3) Where the input tax credit has been wrongly availed and utilised, the registered
person shall pay interest on such input tax credit wrongly availed and utilised, at such rate
not exceeding twenty-four per cent. as may be notified by the Government, on the
recommendations of the Council, and the interest shall be calculated, in such manner as
may be prescribed]
*Enforced w.e.f. 1st July, 2017.
1 Substituted (w.e.f. 1st July, 2017) by s. 112 of The Finance Act, 2021 (No. 13 of 2021) dated
28th March, 2021 for
"*[Provided that the interest on tax payable in respect of supplies made during a tax period
and declared in the return for the said period furnished after the due date in accordance
with the provisions of section 39, except where such return is furnished after
commencement of any proceedings under section 73 or section 74 in respect of the said
period, shall be levied on that portion of the tax that is paid by debiting the electronic cash
ledger.]"
Brought into force on 1st June, 2021 vide Notification No. 16/2021-Central Tax dated 1st
June, 2021.
* Inserted vide Finance (No. 2) Act, 2019 w.e.f. 01.09.2020.
2 Substituted (w.e.f. 1st July, 2017) by s. 111 of The Finance Act 2022 (No. 06 of 2022) -
brought into force w.e.f 05-07-2022 vide Notification No. 9/2022-C.T, dated 05-07-2022.
Prior to substitution, it was read as:
“(3) A taxable person who makes an undue or excess claim of input tax credit under sub-
section (10) of section 42 or undue or excess reduction in output tax liability under sub-
section (10) of section 43, shall pay interest on such undue or excess claim or on such
CGST Act and Rules and IGST Act and Rules
220
undue or excess reduction, as the case may be, at such rate not exceeding twenty-four per
cent., as may be notified by the Government on the recommendations of the Council."
CGST Act and Rules and IGST Act and Rules
221
RULES
Payment of Tax
Rule 85. Electronic Liability Register.-
(1) The electronic liability register specified under sub-section (7) of section 49 shall be
maintained in FORM GST PMT-01 for each person liable to pay tax, interest, penalty, late
fee or any other amount on the common portal and all amounts payable by him shall be
debited to the said register.
(2) The electronic liability register of the person shall be debited by-
(a) the amount payable towards tax, interest, late fee or any other amount payable as
per the return furnished by the said person;
(b) the amount of tax, interest, penalty or any other amount payable as determined by
a proper officer in pursuance of any proceedings under the Act or as ascertained by
the 1[said person; or]
(c) 2[****]
(d) any amount of interest that may accrue from time to time.
(3) Subject to the provisions of section 49, 3[section 49A and section 49B], payment of every
liability by a registered person as per his return shall be made by debiting the electronic
credit ledger maintained as per rule 86 or the electronic cash ledger maintained as per
rule 87 and the electronic liability register shall be credited accordingly.
(4) The amount deducted under section 51, or the amount collected under section 52, or
the amount payable on reverse charge basis, or the amount payable under section 10, any
amount payable towards interest, penalty, fee or any other amount under the Act shall be
paid by debiting the electronic cash ledger maintained as per rule 87 and the electronic
liability register shall be credited accordingly.
(5) Any amount of demand debited in the electronic liability register shall stand reduced to
the extent of relief given by the appellate authority or Appellate Tribunal or court and the
electronic tax liability register shall be credited accordingly.
(6) The amount of penalty imposed or liable to be imposed shall stand reduced partly or
fully, as the case may be, if the taxable person makes the payment of tax, interest and
CGST Act and Rules and IGST Act and Rules
222
penalty specified in the show cause notice or demand order and the electronic liability
register shall be credited accordingly.
(7) A registered person shall, upon noticing any discrepancy in his electronic liability ledger,
communicate the same to the officer exercising jurisdiction in the matter, through the
common portal in FORM GST PMT-04 .
1Substituted (w.e.f. 01.10.2022) vide Notification No. 19/2022- CT dated 28.09.2022 for
"said person".
2 Omitted (w.e.f. 01.10.2022) vide Notification No. 19/2022 - CT dated 28.09.2022 for
"the amount of tax and interest payable as a result of mismatch under section 42 or section
43 or section 50; or"
3 Inserted (w.e.f. 01.02.2019) vide Notification No. 03/2019-CT dated 29.01.2019.
Rule 86. Electronic Credit Ledger.-
(1) The electronic credit ledger shall be maintained in FORM GST PMT-02 for each
registered person eligible for input tax credit under the Act on the common portal and
every claim of input tax credit under the Act shall be credited to the said ledger.
(2) The electronic credit ledger shall be debited to the extent of discharge of any liability in
accordance with the provisions of section 49 1[or section 49A or section 49B].
(3) Where a registered person has claimed refund of any unutilized amount from the
electronic credit ledger in accordance with the provisions of section 54, the amount to the
extent of the claim shall be debited in the said ledger.
(4) If the refund so fil
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (660, 89, 'Sec 53', 'Transfer of input tax credit', 'CGST Act, 2017', '2026-27', null, *Section 53. Transfer of input tax credit.-
On utilisation of input tax credit availed under this Act for payment of tax dues under the
Integrated Goods and Services Tax Act in accordance with the provisions of sub-section (5)
of section 49, as reflected in the valid return furnished under sub-section (1) of section 39,
the amount collected as central tax shall stand reduced by an amount equal to such credit
so utilised and the Central Government shall transfer an amount equal to the amount so
reduced from the central tax account to the integrated tax account in such manner and
within such time as may be prescribed.
*Enforced w.e.f. 1st July, 2017.
1[Section 53A. Transfer of certain amounts.-
Where any amount has been transferred from the electronic cash ledger under this Act to
the electr, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, '*Section 53. Transfer of input tax credit.-
On utilisation of input tax credit availed under this Act for payment of tax dues under the
Integrated Goods and Services Tax Act in accordance with the provisions of sub-section (5)
of section 49, as reflected in the valid return furnished under sub-section (1) of section 39,
the amount collected as central tax shall stand reduced by an amount equal to such credit
so utilised and the Central Government shall transfer an amount equal to the amount so
reduced from the central tax account to the integrated tax account in such manner and
within such time as may be prescribed.
*Enforced w.e.f. 1st July, 2017.
1[Section 53A. Transfer of certain amounts.-
Where any amount has been transferred from the electronic cash ledger under this Act to
the electronic cash ledger under the State Goods and Services Tax Act or the Union territory
Goods and Services Tax Act, the Government shall, transfer to the State tax account or the
Union territory tax account, an amount equal to the amount transferred from the electronic
cash ledger, in such manner and within such time as may be prescribed.]
1 Inserted vide sec 102 of The Finance (No. 2) Act, 2019 (No. 23 of 2019), notified through
Notification No. 1/2020 - CT dated 01.01.2020 - Brought into force w.e.f. 01.01.2020.
CGST Act and Rules and IGST Act and Rules
239
CHAPTER - XI
Act
Refund', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (661, 90, 'Sec 37', 'Furnishing details of outward supplies', 'CGST Act, 2017', '2026-27', null, * Section 37. Furnishing details of outward supplies. -
(1) Every registered person, other than an Input Service Distributor, a non-resident taxable
person and a person paying tax under the provisions of section10 or section 51 or section
52, shall furnish, electronically 1[subject to such conditions and restrictions and] in such
form and manner as may be prescribed, the details of outward supplies of goods or services
or both effected during a tax period on or before the tenth day of the month succeeding
the said tax period and such details 2[shall, subject to such conditions and restrictions,
within such time and in such manner as may be prescribed, be communicated to the
recipient of the said supplies]:
3[***]
4[Provided that] the Commissioner may, for reasons to be recorded in writing,, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 4, '* Section 37. Furnishing details of outward supplies. -
(1) Every registered person, other than an Input Service Distributor, a non-resident taxable
person and a person paying tax under the provisions of section10 or section 51 or section
52, shall furnish, electronically 1[subject to such conditions and restrictions and] in such
form and manner as may be prescribed, the details of outward supplies of goods or services
or both effected during a tax period on or before the tenth day of the month succeeding
the said tax period and such details 2[shall, subject to such conditions and restrictions,
within such time and in such manner as may be prescribed, be communicated to the
recipient of the said supplies]:
3[***]
4[Provided that] the Commissioner may, for reasons to be recorded in writing, by
notification, extend the time limit for furnishing such details for such class of taxable
persons as may be specified therein:
5[Provided further that] any extension of time limit notified by the Commissioner of State
tax or Commissioner of Union territory tax shall be deemed to be notified by the
Commissioner.
(2) 6[***]
(3) Any registered person, who has furnished the details under sub-section (1) for any tax
period 7[***], shall, upon discovery of any error or omission therein, rectify such error or
omission in such manner as may be prescribed, and shall pay the tax and interest, if any, in
case there is a short payment of tax on account of such error or omission, in the return to
be furnished for such tax period:
Provided that no rectification of error or omission in respect of the details furnished under
sub-section (1) shall be allowed after 8[the thirtieth day of November] following the end of
CGST Act and Rules and IGST Act and Rules
164
the financial year to which such details pertain, or furnishing of the relevant annual return,
whichever is earlier.
9[Provided further that the rectification of error or omission in respect of the details
furnished under sub-section (1) shall be allowed after 8[the thirtieth day of November] till
the due date for furnishing the details under sub-section (1) for the month of March, 2019
or for the quarter January, 2019 to March, 2019]
10[(4) A registered person shall not be allowed to furnish the details of outward supplies
under sub-section (1) for a tax period, if the details of outward supplies for any of the
previous tax periods has not been furnished by him:
Provided that the Government may, on the recommendations of the Council, by
notification, subject to such conditions and restrictions as may be specified therein, allow a
registered person or a class of registered persons to furnish the details of outward supplies
under sub-section (1), even if he has not furnished the details of outward supplies for one
or more previous tax periods]
11[(5) A registered person shall not be allowed to furnish the details of outward supplies
under sub - section (1) for a tax period after the expiry of a period of three years from the
due date of furnishing the said details:
Provided that the Government may, on the recommendations of the Council, by
notification, subject to such conditions and restrictions as may be specified therein, allow a
registered person or a class of registered persons to furnish the details of outward supplies
for a tax period under sub-section (1), even after the expiry of the said period of three years
from the due date of furnishing the said details.]
Explanation. -For the purposes of this Chapter, the expression "details of outward supplies"
shall include details of invoices, debit notes, credit notes and revised invoices issued in
relation to outward supplies made during any tax period.
* Enforced w.e.f. 22nd June, 2017.
1Inserted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022.) by
s. 103 of The Finance Act 2022 (No. 6 of 2022).
2 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 103 of The Finance Act 2022 (No. 6 of 2022) for "shall be communicated
to the recipient of the said supplies within such time and in such manner as may be
prescribed".
3 Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022.) by
s. 103 of The Finance Act 2022 (No. 6 of 2022). Prior to its omission, it was read as
“Provided that the registered person shall not be allowed to furnish the details of outward
supplies during the period from the eleventh day to the fifteenth day of the month succeeding
the tax period”.
CGST Act and Rules and IGST Act and Rules
165
4 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 103 of The Finance Act 2022 (No. 6 of 2022) for "Provided further that".
5 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 103 of The Finance Act 2022 (No. 6 of 2022) for "Provided also that".
6Omitted vide sec 103 of The Finance Act 2022 (No. 6 of 2022), notified through Notification
No. 18/2022 - CT dated 28.09.2022. Brought into force w.e.f. 01.10.2022. Prior to its
omission, it was read as:
"(2) Every registered person who has been communicated the details under sub-section (3)
of section 38 or the details pertaining to inward supplies of Input Service Distributor under
sub-section (4) of section 38, shall either accept or reject the details so communicated, on
or before the seventeenth day, but not before the fifteenth day, of the month succeeding
the tax period and the details furnished by him under sub-section (1) shall stand amended
accordingly."
7Omitted vide sec 103 of The Finance Act 2022 (No. 6 of 2022), notified through Notification
No. 18/2022 - CT dated 28.09.2022 - Brought into force w.e.f. 01.10.2022, prior to its
omission, it was read as: "and which have remained unmatched under section 42 or section
43".
8 Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated
28.09.2022.) by s. 103 of The Finance Act 2022 (No. 6 of 2022) for "furnishing of the return
under section 39 for the month of September".
9 Inserted by CGST (Second Removal of Difficulties) Order, 2018 issued under C.B.I. & C. vide
Order No. 02/2018-Central Tax dated 31.12.2018.
10Inserted vide sec 103 of The Finance Act 2022 (No. 6 of 2022), notified through
Notification No. 18/2022 - CT dated 28.09.2022. It was brought into force w.e.f. 01.10.2022.
11 Inserted vide The Finance Act, 2023 dated 31.03.2023, notified through Notification No.
28/202
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (662, 90, 'Sec 38', 'Furnishing details of inward supplies', 'CGST Act, 2017', '2026-27', null, Section 38. Furnishing details of inward supplies. -
(1) Every registered person, other than an Input Service Distributor or a non-resident
taxable person or a person paying tax under the provisions of section 10 or section
51 or section 52, shall verify, validate, modify or delete, if required, the details relating to
outward supplies and credit or debit notes communicated under sub-section (1) of section
37 to prepare the details of his inward supplies and credit or debit notes and may include
therein, the details of inward supplies and credit or debit notes received by him in respect
of such supplies that have not been declared by the supplier under sub-section (1)
of section 37.
(2) Every registered person, other than an Input Service Distributor or a nonresident taxable
person or a pe, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 6, 'Section 38. Furnishing details of inward supplies. -
(1) Every registered person, other than an Input Service Distributor or a non-resident
taxable person or a person paying tax under the provisions of section 10 or section
51 or section 52, shall verify, validate, modify or delete, if required, the details relating to
outward supplies and credit or debit notes communicated under sub-section (1) of section
37 to prepare the details of his inward supplies and credit or debit notes and may include
therein, the details of inward supplies and credit or debit notes received by him in respect
of such supplies that have not been declared by the supplier under sub-section (1)
of section 37.
(2) Every registered person, other than an Input Service Distributor or a nonresident taxable
person or a person paying tax under the provisions of section 10 or section 51 or section 52,
CGST Act and Rules and IGST Act and Rules
167
shall furnish, electronically, the details of inward supplies of taxable goods or services or
both, including inward supplies of goods or services or both on which the tax is payable on
reverse charge basis under this Act and inward supplies of goods or services or both taxable
under the Integrated Goods and Services Tax Act or on which integrated goods and services
tax is payable under section 3 of the Customs Tariff Act, 1975 (51 of 1975), and credit or
debit notes received in respect of such supplies during a tax period after the tenth day but
on or before the fifteenth day of the month succeeding the tax period in such form and
manner as may be prescribed:
Provided that the Commissioner may, for reasons to be recorded in writing, by notification,
extend the time limit for furnishing such details for such class of taxable persons as may be
specified therein:
Provided further that any extension of time limit notified by the Commissioner of State tax
or Commissioner of Union territory tax shall be deemed to be notified by the
Commissioner.
(3) The details of supplies modified, deleted or included by the recipient and furnished
under sub-section (2) shall be communicated to the supplier concerned in such manner and
within such time as may be prescribed.
(4) The details of supplies modified, deleted or included by the recipient in the return
furnished under sub-section (2) or sub-section (4) of section 39 shall be communicated to
the supplier concerned in such manner and within such time as may be prescribed.
(5) Any registered person, who has furnished the details under sub-section (2) for any tax
period and which have remained unmatched under section 42 or section 43, shall, upon
discovery of any error or omission therein, rectify such error or omission in the tax period
during which such error or omission is noticed in such manner as may be prescribed, and
shall pay the tax and interest, if any, in case there is a short payment of tax on account of
such error or omission, in the return to be furnished for such tax period:
Provided that no rectification of error or omission in respect of the details furnished under
sub-section (2) shall be allowed after furnishing of the return under section 39 for the
month of September following the end of the financial year to which such details pertain, or
furnishing of the relevant annual return, whichever is earlier.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (663, 90, 'Sec 39', 'Furnishing of returns', 'CGST Act, 2017', '2026-27', null, *Section 39. Furnishing of returns.-
1[(1) Every registered person, other than an Input Service Distributor or a non-resident
taxable person or a person paying tax under the provisions of section 10 or section
51 or section 52 shall, for every calendar month or part thereof, furnish, a return,
electronically, of inward and outward supplies of goods or services or both, input tax credit
availed, tax payable, tax paid and such other particulars, in such form and manner, and
within such time, as may be prescribed:
CGST Act and Rules and IGST Act and Rules
168
Provided that the Government may, on the recommendations of the Council, notify certain
class of registered persons who shall furnish a return for every quarter or part thereof,
subject to such conditions and restrictions as may be speci, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 8, '*Section 39. Furnishing of returns.-
1[(1) Every registered person, other than an Input Service Distributor or a non-resident
taxable person or a person paying tax under the provisions of section 10 or section
51 or section 52 shall, for every calendar month or part thereof, furnish, a return,
electronically, of inward and outward supplies of goods or services or both, input tax credit
availed, tax payable, tax paid and such other particulars, in such form and manner, and
within such time, as may be prescribed:
CGST Act and Rules and IGST Act and Rules
168
Provided that the Government may, on the recommendations of the Council, notify certain
class of registered persons who shall furnish a return for every quarter or part thereof,
subject to such conditions and restrictions as may be specified therein.
(2) A registered person paying tax under the provisions of section 10, shall, for each
financial year or part thereof, furnish a return, electronically, of turnover in the State or
Union territory, inward supplies of goods or services or both, tax payable, tax paid and such
other particulars in such form and manner, and within such time, as may be prescribed.]
(3) Every registered person required to deduct tax at source under the provisions of section
51 shall furnish, in such form and manner as may be prescribed, a return, electronically, for
the month in which such deductions have been made within ten days after the end of such
month.
(4) Every taxable person registered as an Input Service Distributor shall, for every calendar
month or part thereof, furnish, in such form and manner as may be prescribed, a return,
electronically, within thirteen days after the end of such month.
(5) Every registered non-resident taxable person shall, for every calendar month or part
thereof, furnish, in such form and manner as may be prescribed, a return, electronically,
within 2[thirteen] days after the end of a calendar month or within seven days after the last
day of the period of registration specified under sub-section (1) of section 27, whichever is
earlier.
(6) The Commissioner may, for reasons to be recorded in writing, by notification, extend
the time limit for furnishing the returns under this section for such class of registered
persons as may be specified therein:
Provided that any extension of time limit notified by the Commissioner of State tax or
Union territory tax shall be deemed to be notified by the Commissioner.
3[(7) Every registered person who is required to furnish a return under sub-section (1),
other than the person referred to in the proviso thereto, or sub-section (3) or sub-section
(5), shall pay to the Government the tax due as per such return not later than the last date
on which he is required to furnish such return:
4[Provided that every registered person furnishing return under the proviso to sub-section
(1) shall pay to the Government, in such form and manner, and within such time, as may be
prescribed,––
(a) an amount equal to the tax due taking into account inward and outward supplies of
goods or services or both, input tax credit availed, tax payable and such other particulars
during a month; or
(b) in lieu of the amount referred to in clause (a), an amount determined in such manner
and subject to such conditions and restrictions as may be prescribed]
CGST Act and Rules and IGST Act and Rules
169
Provided further that every registered person furnishing return under sub-section (2) shall
pay to the Government, the tax due taking into account turnover in the State or Union
territory, inward supplies of goods or services or both, tax payable, and such other
particulars during a quarter, in such form and manner, and within such time, as may be
prescribed.]
(8) Every registered person who is required to furnish a return under sub-section (1) or sub-
section (2) shall furnish a return for every tax period whether or not any supplies of goods
or services or both have been made during such tax period.
(9) 5[Where] any registered person after furnishing a return under sub-section (1) or sub-
section (2) or sub-section (3) or subsection (4) or sub-section (5) discovers any omission or
incorrect particulars therein, other than as a result of scrutiny, audit, inspection or
enforcement activity by the tax authorities, he shall rectify such omission or incorrect
particulars in the return to be furnished for the month or quarter during which such
omission or incorrect particulars 6[in such form and manner as may be prescribed], subject
to payment of interest under this Act:
Provided that no such rectification of any omission or incorrect particulars shall be allowed
after the 7[thirtieth day of November] following 8[the end of the financial year to which
such details pertain], or the actual date of furnishing of relevant annual return, whichever is
earlier.
(10) A registered person shall not be allowed to furnish a return for a tax period if the
return for any of the previous tax periods 9[or the details of outward supplies under sub-
section (1) of section 37 for the said tax period has not been furnished by him:
Provided that the Government may, on the recommendations of the Council, by
notification, subject to such conditions and restrictions as may be specified therein, allow a
registered person or a class of registered persons to furnish the return, even if he has not
furnished the returns for one or more previous tax periods or has not furnished the details
of outward supplies under sub-section (1) of section 37 for the said tax period]
10[(11) A registered person shall not be allowed to furnish a return for a tax period after the
expiry of a period of three years from the due date of furnishing the said return:
Provided that the Government may, on the recommendations of the Council, by
notification, subject to such conditions and restrictions as may be specified therein, allow a
registered person or a class of registered persons to furnish the return for a tax period,
even after the expiry of the said period of three years from the due date of furnishing the
said return.]
* Enforced w.e.f. 22nd June, 2017.
1Substituted by s 97 of The Finance (No. 2) Act, 2019 (No. 23 of 2019) - Brought into force
w.e.f. 10th November, 2020 vide Notification No. 81 /2020-C.T., dated 10-11-2020. for
CGST Act and Rules and IGST Act and Rules
170
"(1) Every registered person, other than an Input Service Distributor or a non-resident
taxable person or a person paying tax under the provisi
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (664, 90, 'Sec 40', 'First return', 'CGST Act, 2017', '2026-27', null, *Section 40. First return. -
Every registered person who has made outward supplies in the period between the date on
which he became liable to registration till the date on which registration has been granted
shall declare the same in the first return furnished by him after grant of registration.
*Enforced w.e.f. 1st July, 2017.
CGST Act and Rules and IGST Act and Rules
172, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, '*Section 40. First return. -
Every registered person who has made outward supplies in the period between the date on
which he became liable to registration till the date on which registration has been granted
shall declare the same in the first return furnished by him after grant of registration.
*Enforced w.e.f. 1st July, 2017.
CGST Act and Rules and IGST Act and Rules
172', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (665, 90, 'Sec 41', 'Availment of input tax credit', 'CGST Act, 2017', '2026-27', null, * Section 41. 1[Availment of input tax credit
(1) Every registered person shall, subject to such conditions and restrictions as may be
prescribed, be entitled to avail the credit of eligible input tax, as self-assessed, in his return
and such amount shall be credited to his electronic credit ledger.
(2) The credit of input tax availed by a registered person under sub-section (1) in respect of
such supplies of goods or services or both, the tax payable whereon has not been paid by
the supplier, shall be reversed along with applicable interest, by the said person in such
manner as may be prescribed:
Provided that where the said supplier makes payment of the tax payable in respect of the
aforesaid supplies, the said registered person may re-avail the amount of credit reversed by
him in such m, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '* Section 41. 1[Availment of input tax credit
(1) Every registered person shall, subject to such conditions and restrictions as may be
prescribed, be entitled to avail the credit of eligible input tax, as self-assessed, in his return
and such amount shall be credited to his electronic credit ledger.
(2) The credit of input tax availed by a registered person under sub-section (1) in respect of
such supplies of goods or services or both, the tax payable whereon has not been paid by
the supplier, shall be reversed along with applicable interest, by the said person in such
manner as may be prescribed:
Provided that where the said supplier makes payment of the tax payable in respect of the
aforesaid supplies, the said registered person may re-avail the amount of credit reversed by
him in such manner as may be prescribed.]
* Enforced w.e.f. 22nd June, 2017.
1Substituted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT) by s. 106 of The
Finance Act 2022 (No. 6 of 2022) vide Notification No. 18/2022- CT dated 28.09.2022 for:
"Section 41. Claim of input tax credit and provisional acceptance thereof.
(1) Every registered person shall, subject to such conditions and restrictions as may be
prescribed, be entitled to take the credit of eligible input tax, as self-assessed, in his return
and such amount shall be credited on a provisional basis to his electronic credit ledger.
(2) The credit referred to in sub-section (1) shall be utilised only for payment of self-assessed
output tax as per the return referred to in the said sub-section."
OMITTED', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (666, 90, 'Sec 42', 'CGST Act, 2017 — Section 42', 'CGST Act, 2017', '2026-27', null, *Section 42. 1[***].
* Enforced w.e.f. 22nd June, 2017.
1 Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 107 of The Finance Act 2022 (No. 6 of 2022) for, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 14, '*Section 42. 1[***].
* Enforced w.e.f. 22nd June, 2017.
1 Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 107 of The Finance Act 2022 (No. 6 of 2022) for', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (667, 90, 'Sec 43', 'CGST Act, 2017 — Section 43', 'CGST Act, 2017', '2026-27', null, * Section 43. 1[***]
* Enforced w.e.f. 22nd June, 2017.
1. Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 107 of The Finance Act 2022 (No. 6 of 2022) for, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 16, '* Section 43. 1[***]
* Enforced w.e.f. 22nd June, 2017.
1. Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 107 of The Finance Act 2022 (No. 6 of 2022) for', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (668, 90, 'Sec 45', 'Final return', 'CGST Act, 2017', '2026-27', null, *Section 45. Final return. -
Every registered person who is required to furnish a return under sub-section (1) of section
39 and whose registration has been cancelled shall furnish a final return within three
months of the date of cancellation or date of order of cancellation, whichever is later, in
such form and manner as may be prescribed.
*Enforced w.e.f. 1st July, 2017., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 18, '*Section 45. Final return. -
Every registered person who is required to furnish a return under sub-section (1) of section
39 and whose registration has been cancelled shall furnish a final return within three
months of the date of cancellation or date of order of cancellation, whichever is later, in
such form and manner as may be prescribed.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (669, 90, 'Sec 46', 'Notice to return defaulters', 'CGST Act, 2017', '2026-27', null, *Section 46. Notice to return defaulters. -
Where a registered person fails to furnish a return under section 39 or section 44 or section
45, a notice shall be issued requiring him to furnish such return within fifteen days in such
form and manner as may be prescribed.
*Enforced w.e.f. 1st July, 2017., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 20, '*Section 46. Notice to return defaulters. -
Where a registered person fails to furnish a return under section 39 or section 44 or section
45, a notice shall be issued requiring him to furnish such return within fifteen days in such
form and manner as may be prescribed.
*Enforced w.e.f. 1st July, 2017.', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (670, 90, 'Sec 47', 'Levy of late fee', 'CGST Act, 2017', '2026-27', null, *Section 47. Levy of late fee. -
(1) Any registered person who fails to furnish the details of outward or 1[***] supplies
required under section 37 2[***] or returns required under section 39 or section 45 3[or
section 52] by the due date shall pay a late fee of one hundred rupees for every day during
which such failure continues subject to a maximum amount of five thousand rupees.
(2) Any registered person who fails to furnish the return required under section 44 by the
due date shall be liable to pay a late fee of one hundred rupees for every day during which
such failure continues subject to a maximum of an amount calculated at a quarter per cent.
of his turnover in the State or Union territory.
* Enforced w.e.f. 22nd June, 2017.
CGST Act and Rules and IGST Act and Rules
179
1Omitted (w, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 22, '*Section 47. Levy of late fee. -
(1) Any registered person who fails to furnish the details of outward or 1[***] supplies
required under section 37 2[***] or returns required under section 39 or section 45 3[or
section 52] by the due date shall pay a late fee of one hundred rupees for every day during
which such failure continues subject to a maximum amount of five thousand rupees.
(2) Any registered person who fails to furnish the return required under section 44 by the
due date shall be liable to pay a late fee of one hundred rupees for every day during which
such failure continues subject to a maximum of an amount calculated at a quarter per cent.
of his turnover in the State or Union territory.
* Enforced w.e.f. 22nd June, 2017.
CGST Act and Rules and IGST Act and Rules
179
1Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 108 of The Finance Act 2022 (No. 6 of 2022). Prior to its omission, it was read as: “or
inward”.
2 Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 108 of The Finance Act 2022 (No. 6 of 2022). Prior to its omission, it was read as: "or
section 38".
3 Inserted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 108 of The Finance Act 2022 (No. 6 of 2022).
Late fees for delay in filing – Please check - Notification No. 4/2018-CT dated 23.01.2018
(as amended) (for Form GSTR-1), Notification No. 76/2018-CT dated 31.12.2018 (as
amended) (for Form GSTR-3B), Notification No. 73/2017-CT dated 29.12.2017 (as
amended) (for Form GSTR-4) and Notification No. 07/2023-CT dated 31.03.2023 (for Form
GSTR-9).
CGST Act and Rules and IGST Act and Rules
180
RULES
Returns
1[Rule 59. Form and manner of furnishing details of outward supplies.-
(1) Every registered person, other than a person referred to in section 14 of the Integrated
Goods and Services Tax Act, 2017 (13 of 2017), required to furnish the details of outward
supplies of goods or services or both under section 37, shall furnish such details in FORM
GSTR-1 for the month or the quarter, as the case may be, electronically through the
common portal, either directly or through a Facilitation Centre as may be notified by the
Commissioner.
(2) The registered persons required to furnish return for every quarter under proviso to
subsection (1) of section 39 may furnish the details of such outward supplies of goods or
services or both to a registered person, as he may consider necessary, for the first and
second months of a quarter, up to a cumulative value of fifty lakh rupees in each of the
months,- using invoice furnishing facility (hereafter in this notification referred to as the
"IFF") electronically on the common portal, duly authenticated in the manner prescribed
under rule 26, from the 1st day of the month succeeding such month till the 13th day of the
said month.
2[ Provided that a registered person may furnish such details, for the month of April, 2021,
using IFF from the 1st day of May, 2021 till the 28th day of May, 2021.]
3[ Provided further that a registered person may furnish such details, for the month of May,
2021, using IFF from the 1st day of June, 2021 till the 28th day of June, 2021.]
(3) The details of outward supplies furnished using the IFF, for the first and second months
of a quarter, shall not be furnished in FORM GSTR-1 for the said quarter.
(4) The details of outward supplies of goods or services or both furnished in FORM GSTR-
1 shall include the-
(a) invoice wise details of all -
(i) inter-State and intra-State supplies made to the registered persons; and
(ii) inter-State supplies with invoice value more than two and a half lakh rupees made to the
unregistered persons;
(b) consolidated details of all -
CGST Act and Rules and IGST Act and Rules
181
(i) intra-State supplies made to unregistered persons for each rate of tax; and
(ii) State wise inter-State supplies with invoice value upto two and a half lakh rupees made
to unregistered persons for each rate of tax;
(c) debit and credit notes, if any, issued during the month for invoices issued previously.
(5) The details of outward supplies of goods or services or both furnished using the IFF shall
include the -
(a) invoice wise details of inter-State and intra-State supplies made to the registered
persons;
(b) debit and credit notes, if any, issued during the month for such invoices issued
previously.]
4[(6) Notwithstanding anything contained in this rule, -
(a) a registered person shall not be allowed to furnish the details of outward supplies of
goods or services or both under section 37 in FORM GSTR-1, if he has not furnished the
return in FORM GSTR-3B 5[for the preceding month]
(b) a registered person, required to furnish return for every quarter under the proviso to
subsection (1) of section 39, shall not be allowed to furnish the details of outward supplies
of goods or services or both under section 37 in FORM GSTR-1 or using the invoice
furnishing facility, if he has not furnished the return in FORM GSTR-3B for preceding tax
period;
(c) 6[****].]
7[(d) a registered person, to whom an intimation has been issued on the common portal
under the provisions of sub-rule (1) of rule 88C in respectof a tax period, shall not be
allowed to furnish the details of outward supplies of goods or services or both under
section 37 in FORM GSTR-1 or using the invoice furnishing facility for a subsequent tax
period, unless he has either deposited the amount specified in the said intimation or has
furnished a reply explaining the reasons for any amount remaining unpaid, as required
under the provisions of sub-rule (2) of rule 88C.]
8[(e) a registered person, to whom an intimation has been issued on the common portal
under the provisions of sub-rule (1) of rule 88D in respect of a tax period or periods, shall
not be allowed to furnish the details of outward supplies of goods or services or both under
section 37 in FORM GSTR-1 or using the invoice furnishing facility for a subsequent tax
period, unless he has either paid the amount equal to the excess input tax credit as
specified in the said intimation or has furnished a reply explaining the reasons in respect of
the amount of excess input tax credit that still remains to be paid, as required under the
provisions of sub-rule (2) of rule 88D;
CGST Act and Rules and IGST Act and Rules
182
(f) a registered person shall not be allowed to furnish the details of outward supplies of
goods or servi
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (671, 90, 'Sec 48', 'Goods and services tax practitioners', 'CGST Act, 2017', '2026-27', null, *Section 48. Goods and services tax practitioners. -
(1) The manner of approval of goods and services tax practitioners, their eligibility
conditions, duties and obligations, manner of removal and other conditions relevant for
their functioning shall be such as may be prescribed.
(2) A registered person may authorise an approved goods and services tax practitioner to
furnish the details of outward supplies under section 37, 1[***] section 38 and the return
under section 39 or section 44 or section 45 2[and to perform such other functions] in such
manner as may be prescribed.
(3) Notwithstanding anything contained in sub-section (2), the responsibility for correctness
of any particulars furnished in the return or other details filed by the goods and services tax
practitioners shall continue, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 24, '*Section 48. Goods and services tax practitioners. -
(1) The manner of approval of goods and services tax practitioners, their eligibility
conditions, duties and obligations, manner of removal and other conditions relevant for
their functioning shall be such as may be prescribed.
(2) A registered person may authorise an approved goods and services tax practitioner to
furnish the details of outward supplies under section 37, 1[***] section 38 and the return
under section 39 or section 44 or section 45 2[and to perform such other functions] in such
manner as may be prescribed.
(3) Notwithstanding anything contained in sub-section (2), the responsibility for correctness
of any particulars furnished in the return or other details filed by the goods and services tax
practitioners shall continue to rest with the registered person on whose behalf such return
and details are furnished.
* Enforced w.e.f. 22nd June, 2017.
1. Omitted (w.e.f. 1st October, 2022 vide Notification No. 18/2022 - CT dated 28.09.2022) by
s. 109 of The Finance Act 2022 (No. 6 of 2022). Prior to omission, it was read as “the details
inward supplies under section 38”.
2. Inserted by s. 19 of The Central Goods and Services Tax (Amendment) Act, 2018 (31 of
2018) - Brought into force w.e.f. 01-02-2019 vide Notification No. 02/2019 - CT dated
29.01.2019.
CGST Act and Rules and IGST Act and Rules
207
Rules
GST Practitioner
Rule 83. Provisions relating to a goods and services tax practitioner .-
(1) An application in FORM GST PCT-01 may be made electronically through the common
portal either directly or through a Facilitation Centre notified by the Commissioner for
enrolment as goods and services tax practitioner by any person who,
(i) is a citizen of India;
(ii) is a person of sound mind;
(iii) is not adjudicated as insolvent;
(iv) has. not been convicted by a competent court;
and satisfies any of the following conditions, namely:-
(a) that he is a retired officer of the Commercial Tax Department of any State Government
or of the 1[Central Board of Indirect Taxes] and Customs, Department of Revenue,
Government of India, who, during his service under the Government, had worked in a post
not lower than the rank of a Group-B gazetted officer for a period of not less than two
years; or
(b) that he has enrolled as a sales tax practitioner or tax return preparer under the existing
law for a period of not less than five years;
(c) he has passed,
(i) a graduate or postgraduate degree or its equivalent examination having a degree in
Commerce, Law, Banking including Higher Auditing, or Business Administration or Business
Management from any Indian University established by any law for the time being in force;
or
(ii) a degree examination of any Foreign University recognised by any Indian University as
equivalent to the degree examination mentioned in sub-clause (i); or
(iii) any other examination notified by the Government, on the recommendation of the
Council, for this purpose; or
CGST Act and Rules and IGST Act and Rules
208
(iv) has passed any of the following examinations, namely:-
(a) final examination of the Institute of Chartered Accountants of India; or
(b) final examination of the Institute of Cost Accountants of India; or
(c) final examination of the Institute of Company Secretaries of India.
(2) On receipt of the application referred to in sub-rule (1), the officer authorised in this
behalf shall, after making such enquiry as he considers necessary, either enrol the applicant
as a goods and services tax practitioner and issue a certificate to that effect in FORM GST
PCT-02 or reject his application where it is found that the applicant is not qualified to been
rolled as a goods and services tax practitioner.
(3) The enrolment made under sub-rule (2) shall be valid until it is cancelled:
Provided that no person enrolled as a goods and services tax practitioner shall be eligible to
remain enrolled unless he passes such examination conducted at such periods and by such
authority as may be notified by the Commissioner on the recommendations of the Council:
Provided further that no person to whom the provisions of clause (b) of 2[sub-rule] (1)
apply shall be eligible to remain enrolled unless he passes the said examination within a
period of 3[thirty months] from the appointed date.
(4) If any goods and services tax practitioner is found guilty of misconduct in connection
with any proceedings under the Act, the authorised officer may, after giving him a notice to
show cause in FORM GST PCT-03 for such misconduct and after giving him a reasonable
opportunity of being heard, by order in FORM GST PCT -04 direct that he shall henceforth
be disqualified under section 48 to function as a goods and services tax practitioner.
(5) Any person against whom an order under sub-rule (4) is made may, within thirty days
from the date of issue of such order, appeal to the Commissioner against such order.
(6) Any registered person may, at his option, authorise a goods and services tax practitioner
on the common portal in FORM GST PCT-05 or, at any time, withdraw such authorisation
in FORM GST PCT-05 and the goods and services tax practitioners authorised shall be
allowed to undertake such tasks as indicated in the said authorisation during the period of
authorisation.
(7) Where a statement required to be furnished by a registered person has been furnished
by the goods and services tax practitioner authorised by him, a confirmation shall be sought
from the registered person over email or SMS and the statement furnished by the goods
and services tax practitioner shall be made available to the registered person on the
common portal:
Provided that where the registered person fails to respond to the request for confirmation
till the last date of furnishing of such statement, it shall be deemed that he has confirmed
the statement furnished by the goods and services tax practitioner.
CGST Act and Rules and IGST Act and Rules
209
4[(8) A goods and services tax practitioner can undertake any or all of the following
activities on behalf of a registered person, if so authorised by him to-
(a) furnish the details of outward 5[****] supplies;
(b) furnish monthly, quarterly, annual or final return;
(c) make deposit for credit into the electronic cash ledger;
(d) file a claim for refund;
(e) file an application for amendment or cancellation of registration;
(f) furnish information for generation of e-way bill;
(g) furnish details of challan in FORM GST ITC-
[... provision continues in the bare Act ...]', false, null, null, null, null, '2026-12-04 16:38:50', '2026-12-04 16:38:50'),
  (672, 93, 'AS 14.1', 'Introduction to Amalgamation - Why Companies Combine', 'Accounting Standards (AS)', '2026-27', null, Introduction to Amalgamation - Why Companies Combine, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 5, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (673, 93, 'AS 14.2', 'Meaning of Amalgamation as Defined in AS 14', 'Accounting Standards (AS)', '2026-27', null, Meaning of Amalgamation as Defined in AS 14, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 10, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (674, 93, 'AS 14.3', 'Types of Amalgamation - Merger vs Purchase, Absorption vs Amalgamation', 'Accounting Standards (AS)', '2026-27', null, Types of Amalgamation - Merger vs Purchase, Absorption vs Amalgamation, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 15, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (675, 93, 'AS 14.4', 'Purchase Consideration - Meaning and Calculation under Each Method', 'Accounting Standards (AS)', '2026-27', null, Purchase Consideration - Meaning and Calculation under Each Method, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 20, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (676, 93, 'AS 14.5', 'Methods of Accounting for Amalgamations - Pooling of Interests and Purchase', 'Accounting Standards (AS)', '2026-27', null, Methods of Accounting for Amalgamations - Pooling of Interests and Purchase, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 25, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (677, 93, 'AS 14.6', 'Journal Entries to Close the Books of the Vendor Company', 'Accounting Standards (AS)', '2026-27', null, Journal Entries to Close the Books of the Vendor Company, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 30, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (678, 93, 'AS 14.7', 'Entries in the Books of the Purchasing Company (Transferee Company)', 'Accounting Standards (AS)', '2026-27', null, Entries in the Books of the Purchasing Company (Transferee Company), null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 35, null, false, null, null, null, null, '2026-12-04 16:41:29', '2026-12-04 16:41:29');
select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));

commit;
