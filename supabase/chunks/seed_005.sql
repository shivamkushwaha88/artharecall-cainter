-- =============================================================================
-- ArthaRecall seed — 005  |  Sections 556-735
-- Paste into the Supabase SQL Editor and Run.
-- =============================================================================

begin;

-- Sections 556..735
insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,
                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                       exam_priority, source_verified, item_type, mnemonic, sort_order,
                       bare_act_text, is_amended, amendment_note, decoder_text,
                       examples_text, exam_angle, created_at, updated_at) values
  (556, 9, 'Sec 83', 'Capital gains on transfer of land used for agricultural purposes not to be charged in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 83.	(1) Where an assessee, being an individual or a Hindu undivided family,—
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
from the transfer of the new as, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 83: Agri land (Ind/HUF): 2-yr prior use, buy in 2 yrs, CGAS by 263(1), 3-yr cost hit.', 108, '83.	(1) Where an assessee, being an individual or a Hindu undivided family,—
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
charged in certain cases.', false, null, 'What it does — Grants Capital gains rollover relief when an individual or HUF reinvests agricultural land gains into new agricultural land.
Who it binds — Individuals and Hindu undivided families.
When it bites — When land used for agriculture by the assessee, parent, or HUF in the two preceding years is transferred, and new agricultural land is bought within two years after transfer.
What happens — If gains exceed new asset cost, the excess is taxed under section 67 and resale within three years takes nil cost. If gains are equal to or less than new asset cost, no gain is taxed and resale within three years reduces cost by those gains. Unutilised gains before filing under section 263 must be deposited in a specified bank or institution by the section 263(1) due date, with proof attached.
The exception / carve-out — Relief applies only to individuals and HUFs; companies and firms are excluded.', 'Example 1 — An individual sells land used by his parent for agriculture during the prior two years in Tax Year 2026-27 and purchases replacement agricultural land within two years. Under section 83, if the new land costs at least the capital gain, no gain is charged now, but selling the new land within three years reduces its cost by that capital gain.', 'ICAI tests the eligible assessee (individual or HUF only), prior agricultural use by the assessee, parent, or HUF for two years, the two-year purchase window, the three-year lock-in cost adjustment, and the section 263(1) deposit deadline.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (557, 9, 'Sec 84', 'Capital gains on compulsory acquisition of lands and buildings not to be charged in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 84.	(1) Where an assessee has—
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
year in which the transfer took p, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 84: Compulsory acq of industrial land/bldg: 2-yr use, 3-yr buy/build, 3-yr lock-in, CGAS by 263(1).', 110, '84.	(1) Where an assessee has—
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
Capital gains not to be charged on investment in certain bonds.', false, null, 'What it does — Provides Capital gains rollover exemption on compulsory acquisition of industrial undertaking land or building.
Who it binds — Any assessee owning an industrial undertaking whose land, building, or right therein is compulsorily acquired under law.
When it bites — When the asset was used for the undertaking''s business in the two preceding years, and replacement land, building, or construction occurs within three years after transfer to shift, re-establish, or set up another industrial undertaking.
What happens — Only gains exceeding new asset cost are taxed under section 67. Transferring the new asset within three years sets cost to nil if gains exceeded cost, or reduces cost by exempted gains otherwise. Unutilised gains must be deposited in a specified bank or institution by the section 263(1) due date with proof attached.
The exception / carve-out — Voluntary sales do not qualify; acquisition must be compulsory under law.', 'Example 1 — A factory building used by an industrial undertaking for the past two years is compulsorily acquired in Tax Year 2026-27. If the assessee constructs a replacement building within three years, section 84 defers tax up to the new asset cost, with deposit of any unutilised gain required by the section 263(1) due date.', 'ICAI tests the mandatory compulsory-acquisition condition, two-year business use, three-year reinvestment period, and the three-year lock-in cost reduction on the new asset. Allowing section 84 for a private negotiated sale is a frequent trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (558, 9, 'Sec 87', 'Exemption of capital gains on transfer of assets in cases of shifting of industrial undertaking from urban area.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 87.	(1) If the assessee has—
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
(iv)	incurred expenses o, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 87: Urban to non-urban shift: 1 yr before / 3 yrs after; 4 spends incl. shifting; 3-yr lock-in.', 112, '87.	(1) If the assessee has—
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
undertaking from urban area to any Special Economic Zone.', false, null, 'What it does — Exempts Capital gains from transferring industrial undertaking assets when shifting from an urban area to a non-urban area.
Who it binds — Any assessee shifting an urban industrial undertaking to any non-urban area.
When it bites — When machinery, plant, building, land, or rights therein are transferred during shifting, with reinvestment within one year before or three years after transfer.
What happens — Qualifying spend covers new machinery or plant, acquiring building or land or constructing building, shifting the original asset and establishment, and notified scheme expenses. If spend equals or exceeds gains, no gain is taxed under section 67; if less, only the difference is taxed. Transferring the new asset within three years makes cost nil (if fully absorbed) or reduces cost by the gain.
The exception / carve-out — Unutilised gains before filing under section 263 must be deposited in a specified bank or institution.', 'Example 1 — A company shifts its industrial undertaking from an urban area to a non-urban area in Tax Year 2026-27, selling urban plant and land. Within three years it buys new machinery, acquires rural land, and incurs shifting expenses. Under section 87, capital gains are taxed only to the extent they exceed that combined qualifying spend.', 'ICAI tests all four qualifying expenditure items, especially shifting expenses and new machinery or plant (not secondhand), plus the one-year-before or three-year-after window and three-year lock-in. Missing that shifting costs count as new asset spend is a trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (559, 9, 'Sec 88', 'Exemption of capital gains on transfer of assets in cases of shifting of industrial undertaking from urban area to any Special Economic Zone.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 88.	(1) Irrespective of anything contained in section 87, if the assessee has—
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
(iii)	shifted the original asset an, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 88: Urban to SEZ (urban or non-urban): overrides Sec 87; 1 yr before / 3 yrs after; 3-yr lock-in.', 114, '88.	(1) Irrespective of anything contained in section 87, if the assessee has—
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
of capital gains.', false, null, 'What it does — Grants Capital gains exemption on shifting an urban industrial undertaking to any Special Economic Zone, overriding section 87.
Who it binds — Any assessee transferring urban industrial machinery, plant, building, land, or rights therein while shifting to a Special Economic Zone.
When it bites — When shifting to a Special Economic Zone (urban or non-urban) with qualifying spend within one year before or three years after transfer.
What happens — Qualifying spend covers machinery or plant, acquiring building or land or constructing building, shifting the original asset and establishment, and notified scheme expenses. Only gains exceeding qualifying spend are taxed under section 67. Transferring the new asset within three years sets cost to nil if spend equalled or exceeded gains, or reduces cost by the gain otherwise.
The exception / carve-out — Unlike section 87, the destination SEZ may lie in an urban area, and clause (b)(i) writes machinery or plant without the word new.', 'Example 1 — An assessee relocates its urban industrial unit to a Special Economic Zone situated inside an urban belt in Tax Year 2026-27. Because section 88 overrides section 87, the assessee still qualifies for exemption on gains reinvested within one year before or three years after the transfer.', 'ICAI contrasts section 88 with section 87: section 88 allows shifting to a Special Economic Zone even inside an urban area and does not restrict clause (b)(i) to the word new before machinery or plant. Applying the non-urban restriction of section 87 here is the trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (560, 9, 'Sec 89', 'Extension of time for acquiring new asset or depositing or investing amount of capital gains.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 89.	Irrespective of anything contained in sections 82, 83, 84, 85 and 86,—
(a)	if the transfer of the original asset mentioned in those sections is by way
of compulsory acquisition under any law; and
(b)	if the compensation awarded for such acquisition is not received by the
assessee on the date of transfer, then, the period available to him under
those sections for acquisition of the new asset or investment or deposit
of capital gain in specified bank or institution shall be reckoned from
the date of receipt of compensation.
Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 89: Compulsory acq delayed payout resets clock under Sec 82-86 to date of receipt.', 116, '89.	Irrespective of anything contained in sections 82, 83, 84, 85 and 86,—
(a)	if the transfer of the original asset mentioned in those sections is by way
of compulsory acquisition under any law; and
(b)	if the compensation awarded for such acquisition is not received by the
assessee on the date of transfer, then, the period available to him under
those sections for acquisition of the new asset or investment or deposit
of capital gain in specified bank or institution shall be reckoned from
the date of receipt of compensation.
Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”.', false, null, 'What it does — Shifts the starting point of reinvestment and deposit deadlines for Capital gains exemptions when compensation from compulsory acquisition is received late.
Who it binds — Assessees claiming exemption under sections 82, 83, 84, 85, or 86 where the original asset is compulsorily acquired under any law.
When it bites — Whenever the compensation awarded for compulsory acquisition is not received by the assessee on the date of transfer.
What happens — Irrespective of anything contained in sections 82 to 86, the statutory period available for acquiring the new asset, making the investment, or depositing capital gains in a specified bank or institution is reckoned from the date of receipt of compensation instead of the date of transfer.
The exception / carve-out — This relief covers only sections 82, 83, 84, 85, and 86, and only where transfer is by compulsory acquisition under law with delayed receipt of compensation; voluntary transfers and sections 87 or 88 are outside this text.', 'Example 1 — Land qualifying under section 83 or section 84 is compulsorily acquired in Tax Year 2026-27, but the compensation is actually received only in a later tax year. Under section 89, the time limit to acquire the new asset or deposit the gain runs from the date of receipt of compensation.', 'ICAI tests which exemption sections get the clock reset (sections 82 to 86 only) and whether the clock runs from transfer date or compensation receipt date. Counting from transfer date when compensation is delayed is the classic trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (561, 9, 'Sec 90', 'Meaning of “adjusted”, “cost of improvement” and “cost of acquisition”.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 90.	(1) For the purposes of sections 72 and 73, “cost of improvement”,—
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
in making any additions or alterations to the capital asset b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 90: Intangibles/rights COI = NIL; other assets COI on/after 1 Apr 2001; exclude HP/PGBP/IFOS exp.', 118, '90.	(1) For the purposes of sections 72 and 73, “cost of improvement”,—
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Defines cost of improvement and cost of acquisition for specified assets for computing Capital gains under sections 72 and 73.
Who it binds — Assessees transferring goodwill, intangible assets, trademarks, brand names, manufacturing rights, business/profession rights, tenancy rights, stage carriage permits, loom hours, or other capital assets.
When it bites — Whenever cost of improvement or cost of acquisition must be determined for sections 72 and 73.
What happens — Cost of improvement is nil for goodwill, any business intangible asset, right to manufacture/produce/process, right to carry on business or profession, or any other right. For other capital assets, capital additions or alterations made on or after 1st April, 2001 count (including by the previous owner under section 73 Table Sl. No. 1). Cost of acquisition for listed intangibles and rights is purchase price, or previous owner''s purchase price under section 73 Table Sl. No. 1.
The exception / carve-out — Cost of improvement excludes any expenditure deductible under Income from house property, Profits and gains of business or profession, or Income from other sources.', 'Example 1 — A business owner incurs capital expenditure before 1st April, 2001 on a property acquired earlier, and separately spends money to improve self-generated goodwill, before selling both in Tax Year 2026-27. Under section 90, improvement cost on goodwill is nil, and pre-1st April, 2001 improvements on the property are ignored.', 'ICAI tests the 1st April, 2001 cutoff for cost of improvement on regular capital assets, the nil improvement rule for goodwill and specified rights, and excluding expenditure deductible under HP, PGBP, or IFOS. Claiming pre-2001 improvements is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (562, 9, 'Sec 91', 'Reference to Valuation Officer.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 91.	(1) For ascertaining the fair market value of a capital asset for this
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
(2) The provisions of section 269(3) to (8) shall, with necess, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 91: Registered valuer = variance triggers DVO; else prescribed gap or circumstances; Sec 269(3)-(8).', 120, '91.	(1) For ascertaining the fair market value of a capital asset for this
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
Income from other sources.', false, null, 'What it does — Empowers the Assessing Officer to refer determination of a capital asset''s fair market value to a Valuation Officer for Capital gains Chapter purposes.
Who it binds — Any assessee whose claimed fair market value of a capital asset is questioned by the Assessing Officer during assessment.
When it bites — In two situations: where the claimed value rests on a registered valuer''s estimate and the Assessing Officer believes it is at variance with fair market value; or in any other case, where fair market value exceeds claimed value by more than the prescribed percentage or amount, or where the asset''s nature and relevant circumstances make a reference necessary.
What happens — The Assessing Officer refers valuation of the capital asset to a Valuation Officer, and the procedural provisions of section 269(3) to (8) apply with necessary modifications.
The exception / carve-out — Notice the wording difference: for a registered valuer''s report, any variance suffices; without one, the excess must cross the prescribed percentage or amount (unless nature and circumstances justify reference).', 'Example 1 — In Tax Year 2026-27 assessment, a taxpayer submits a registered valuer''s estimate for a capital asset, and the Assessing Officer forms the opinion that it is at variance with fair market value. Under section 91, the Assessing Officer may refer the asset to a Valuation Officer, following section 269(3) to (8).', 'ICAI tests the twin triggers under clause (a) (registered valuer estimate—at variance) versus clause (b) (no registered valuer—exceeds prescribed percentage/amount, or nature/circumstances). Students often wrongly assume a registered valuer''s report blocks referral to the Valuation Officer.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (563, 10, 'Sec 93', 'Deductions under Income from Other Sources.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 93.	(1) The income chargeable under the head “Income from other sources”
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
(i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 93: Fam pension 1/3 or 25k (202(1)) / 15k else; 92(2)(i) = 50% only; FA 2026 cuts dividend from (a).', 4, '93.	(1) The income chargeable under the head “Income from other sources”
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
Amounts not deductible.', false, null, 'What it does — Lists allowable deductions when computing income under the head Income from other sources.
Who it binds — Any assessee reporting income chargeable under Income from other sources.
When it bites — When claiming expenses or statutory deductions against interest on securities, family pension, enhanced compensation interest under section 92(2)(i), commuted pension, death gratuity, or other taxable receipts.
What happens — Reasonable commission or remuneration to a banker or other person for realising interest on securities is allowed (note Finance Act, 2026 w.e.f. 1-4-2026 omitted dividends from clause (a)). Family pension deduction is lower of one-third or Rs. 25,000 under section 202(1), or lower of one-third or Rs. 15,000 in any other case. Section 92(2)(i) income gets a flat 50% deduction with no other deduction. Wholly and exclusively incurred non-capital expenses are allowed under clause (e). Commutation of pension from Schedule VII (Table: Sl. No. 3) fund and death gratuity under section 19(2)(g) are deductible in full.
The exception / carve-out — Capital expenditure is barred under clause (e), and section 92(2)(i) allows no deduction beyond 50%.', 'Example 1 — A spouse receives family pension in Tax Year 2026-27 while computing tax under section 202(1). Under section 93(1)(d)(i), the deduction is the lower of one-third of family pension or Rs. 25,000 (instead of the Rs. 15,000 cap that applies in other cases).', 'ICAI tests the dual family pension cap (Rs. 25,000 under section 202(1) versus Rs. 15,000 otherwise), the exclusive 50% deduction for section 92(2)(i) income, and the Finance Act, 2026 change restricting clause (a) to interest on securities rather than dividends.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (564, 10, 'Sec 94', 'Amounts not deductible.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 94.	(1) Irrespective of anything contained in section 93, the following amounts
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
(3) For an assessee, be, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 94: No personal exp, no foreign int/sal without XIX-B TDS; PGBP 29/35(b)(i)/36 apply to IFOS.', 6, '94.	(1) Irrespective of anything contained in section 93, the following amounts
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
Profits chargeable to tax.', false, null, 'What it does — Bars specific deductions under Income from other sources even if section 93 would otherwise allow them, and imports key business disallowance rules.
Who it binds — All assessees computing income under Income from other sources, plus foreign companies under sub-section (3).
When it bites — Whenever an assessee incurs personal expenses, pays interest or salaries outside India without tax paid or deducted under Chapter XIX-B, or earns winnings from lotteries, crossword puzzles, races including horse races, card games, other games, or gambling or betting.
What happens — Personal expenses and untaxed/non-TDS foreign interest or salary payments are disallowed. Sections 29, 35(b)(i), and 36 apply to Income from other sources just as they apply to Profits and gains of business or profession. For foreign companies, section 59 applies similarly. Note that Finance Act, 2026 w.e.f. 1-4-2026 replaced the earlier dividend-interest 20% cap wording in sub-section (2).
The exception / carve-out — Interest or salary payable outside India is disallowed only if tax has not been paid or deducted under Chapter XIX-B.', 'Example 1 — A taxpayer pays interest outside India in Tax Year 2026-27 to earn taxable Income from other sources, but neither deducts nor pays tax under Chapter XIX-B. Under section 94(1)(b), that interest is disallowed even if it would otherwise qualify under section 93.', 'ICAI tests the disallowance of foreign interest and salary payments lacking Chapter XIX-B TDS, plus recognising that sections 29, 35(b)(i), and 36 carry over from PGBP into IFOS. Also watch the Finance Act, 2026 amendment to sub-section (2).', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (565, 10, 'Sec 95', 'Profits chargeable to tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 95.	The provision of section 38(1), (2), (3) and (4) shall apply in computing the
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
  (566, 11, 'Sec 96', 'Transfer of income without transfer of assets.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 96.	All income arising to any person by virtue of a transfer,—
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
  (567, 11, 'Sec 97', 'Chargeability of income in transfer of assets.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 97.	(1) All income arising to any person by virtue of a revocable transfer of assets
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
transferor as and when the power to revoke such transfer arises, and, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 97: Revocable transfer clubs to transferor; safe only if irrevocable for life + no benefit.', 6, '97.	(1) All income arising to any person by virtue of a revocable transfer of assets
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
“Transfer” and “revocable transfer” defined.', false, null, 'What it does — Taxes income arising from a revocable transfer of assets directly in the hands of the transferor rather than the transferee.
Who it binds — Any transferor who makes a revocable transfer of assets, or who later regains a power to revoke an earlier irrevocable transfer.
When it bites — Whenever income arises to any person by virtue of a revocable transfer of assets, or as and when the power to revoke arises under sub-section (3).
What happens — All such income is chargeable to income-tax as income of the transferor and included in the transferor''s total income.
The exception / carve-out — Sub-section (1) does not apply if the transfer is by a trust not revocable during the lifetime of the beneficiary (or for any other transfer, not revocable during the lifetime of the transferee) and the transferor derives no direct or indirect benefit from that income. However, once the power to revoke arises, sub-section (3) clubs the income back into the transferor''s hands.', 'Example 1 — In Tax Year 2026-27, an individual transfers income-yielding assets under a trust that is irrevocable during the beneficiary''s lifetime, deriving no direct or indirect benefit from it. Under section 97(2), the income is not clubbed with the transferor; if a power to revoke later arises, clubbing starts under sub-section (3).', 'ICAI tests both conditions of the carve-out: irrevocable during the beneficiary''s or transferee''s lifetime AND no direct or indirect benefit to the transferor. Forgetting sub-section (3)—clubbing begins the moment the power to revoke arises, even if unexercised—is a major trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (568, 11, 'Sec 98', '“Transfer” and “revocable transfer” defined.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 98.	For the purposes of sections 96 and 97, and this section,—
(a)	“transfer” includes any settlement, trust, covenant, agreement or
arrangement;
(b)	a transfer shall be deemed to be revocable, if—
(i)	it contains any provision for the direct or indirect re-transfer of the
whole or any part of the income or assets to the transferor; or
(ii)	it, in any way, gives the transferor a right to re-assume power directly
or indirectly over the whole or any part of the income or assets.
Income of individual to include income of spouse, minor child, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 98: Transfer = trust/covenant/arrangement; revocable = direct/indirect re-transfer or power over any part.', 8, '98.	For the purposes of sections 96 and 97, and this section,—
(a)	“transfer” includes any settlement, trust, covenant, agreement or
arrangement;
(b)	a transfer shall be deemed to be revocable, if—
(i)	it contains any provision for the direct or indirect re-transfer of the
whole or any part of the income or assets to the transferor; or
(ii)	it, in any way, gives the transferor a right to re-assume power directly
or indirectly over the whole or any part of the income or assets.
Income of individual to include income of spouse, minor child, etc.', false, null, 'What it does — Defines transfer and revocable transfer for applying sections 96, 97, and 98.
Who it binds — Transferors and tax authorities testing whether an arrangement triggers revocable-transfer clubbing under section 97.
When it bites — Whenever assessing whether a legal arrangement counts as a transfer or whether the transferor has retained a revocable hook over income or assets.
What happens — Transfer is defined broadly to include any settlement, trust, covenant, agreement, or arrangement. A transfer is deemed revocable if it contains any provision for direct or indirect re-transfer of the whole or any part of the income or assets to the transferor, or if it gives the transferor a right in any way to re-assume power directly or indirectly over the whole or any part of the income or assets.
The exception / carve-out — There is no narrow carve-out for partial rights: even indirect power over part of the income or assets makes the transfer revocable.', 'Example 1 — In Tax Year 2026-27, a taxpayer enters a covenant transferring investments while keeping an indirect right to re-assume control over part of the investment income. Under section 98, the covenant counts as a transfer and that retained right deems it a revocable transfer.', 'ICAI tests whether retaining a right over only part of the income or an indirect re-transfer clause makes the transfer revocable. Assuming only full, direct reversion of the principal asset counts as revocable is the main trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (569, 11, 'Sec 100', 'Liability of person in respect of income included in income of another person.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 100. Where, income of a person, other than the assessee, arising from any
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
Total , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 100: Asset holder/partner pays attributable clubbed tax on AO notice; joint = joint & several.', 10, '100. Where, income of a person, other than the assessee, arising from any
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
Total income.', false, null, 'What it does — Allows tax recovery from the person holding the asset or firm membership whose income was clubbed into another person''s total income.
Who it binds — Any person (other than the assessee) in whose name the asset stands, or who is a member of a firm, whose income is included in the assessee''s total income under this Chapter or section 25(a).
When it bites — Upon service of a notice of demand by the Assessing Officer relating to that attributable tax.
What happens — Irrespective of anything to the contrary in any other law, that person becomes liable to pay the portion of tax levied on the assessee attributable to the included income. Where an asset is held jointly by more than one person, they are jointly and severally liable. Recovery provisions of Chapter XIX-D apply accordingly.
The exception / carve-out — Liability arises only for the portion of tax attributable to the clubbed income and only upon service of notice of demand by the Assessing Officer.', 'Example 1 — Asset income belonging to a spouse is clubbed into an individual''s total income for Tax Year 2026-27. If tax remains unpaid, under section 100 the Assessing Officer may serve a notice of demand making the spouse liable for the portion of tax attributable to that clubbed income, recovered under Chapter XIX-D.', 'ICAI tests whether the Department can recover the entire tax bill of the assessee from the asset holder, or only the attributable portion. Also note joint and several liability for jointly held assets and the prerequisite notice of demand.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (570, 11, 'Sec 101', 'Total income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 101. In computing the total income of an assessee, there shall be included all income
on which no income-tax is payable under Chapter XVII-A4.
Unexplained credits., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 12, '101. In computing the total income of an assessee, there shall be included all income
on which no income-tax is payable under Chapter XVII-A4.
Unexplained credits.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (571, 11, 'Sec 102', 'Unexplained credits.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 102.(1) Where any sum is found credited in the books of an assessee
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
assessee also offers an explanation about the nature and sour, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 102: Credits = income if unexplained; loan/closely-held share money needs creditor proof (VCF exempt).', 14, '102.(1) Where any sum is found credited in the books of an assessee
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
Unexplained investment.', false, null, 'What it does — Taxes unexplained cash credits recorded in an assessee''s books of account when nature and source are not satisfactorily explained.
Who it binds — Any assessee maintaining books, with stricter source-of-source proof for loans or borrowings and for share capital, share premium, or share application money in closely held companies.
When it bites — When any sum is found credited in the books for a tax year and the assessee offers no explanation or an explanation the Assessing Officer finds unsatisfactory.
What happens — The credited sum is charged to tax as income of that tax year. For loans or borrowings, the lender must also satisfactorily explain nature and source. For companies where public are not substantially interested, a resident creditor providing share application money, share capital, or share premium must also satisfactorily explain nature and source.
The exception / carve-out — Sub-sections (2) and (3) source-of-source requirements do not apply where the creditor is a venture capital fund or venture capital company under Schedule V (Table: Sl. No. 6).', 'Example 1 — A closely held company credits share premium received from a resident investor in Tax Year 2026-27, and the investor fails to offer a satisfactory explanation of the nature and source. Under section 102(3), the company''s explanation is deemed unsatisfactory and the credited sum is taxed as its income.', 'ICAI tests the source-of-source mandate: loans apply to any assessee, share capital/premium applies to closely held companies (resident creditor), and both carve out registered venture capital funds or companies under Schedule V (Table: Sl. No. 6). Applying sub-section (3) to a widely held company is the trap.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (572, 11, 'Sec 103', 'Unexplained investment.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 103. Where in any tax year, any investment has been made by the assessee
which is not recorded in the books of account, if any, maintained by such
assessee for any source of income, or, the Assessing Officer finds that the amount
of such investment exceeds the amount recorded in such books of account and—
(a)	the assessee offers no explanation about the nature and source of such
investment, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of such investment
by the assessee, is not satisfactory in the opinion of the Assessing Officer,
then, the value of such investment, or such excess amount, as the case may be, shall
be deemed to be the income of the assessee of that tax year.
Unexplained asset., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 103: Unexplained investment (or excess over books) = deemed income of investment yr.', 16, '103. Where in any tax year, any investment has been made by the assessee
which is not recorded in the books of account, if any, maintained by such
assessee for any source of income, or, the Assessing Officer finds that the amount
of such investment exceeds the amount recorded in such books of account and—
(a)	the assessee offers no explanation about the nature and source of such
investment, or such excess amount, as the case may be; or
(b)	the explanation offered about the nature and source of such investment
by the assessee, is not satisfactory in the opinion of the Assessing Officer,
then, the value of such investment, or such excess amount, as the case may be, shall
be deemed to be the income of the assessee of that tax year.
Unexplained asset.', false, null, 'What it does — Taxes unexplained investments or the unrecorded excess portion of investments made by an assessee during a tax year.
Who it binds — Any assessee who makes an investment during a tax year, whether or not books of account are maintained.
When it bites — When an investment is not recorded in books maintained for any source of income, or the Assessing Officer finds the investment amount exceeds the recorded book amount, and the assessee offers no explanation or an explanation unsatisfactory to the Assessing Officer.
What happens — The value of the unrecorded investment, or the excess amount over the recorded value, is deemed to be income of the assessee for that tax year.
The exception / carve-out — Only the excess over the recorded amount is taxed where part of the investment is properly recorded in the books, and a satisfactory explanation of nature and source blocks the deeming fiction.', 'Example 1 — In Tax Year 2026-27, an assessee makes an investment whose actual cost exceeds the amount recorded in his books, and gives no satisfactory explanation of the source of that excess. Under section 103, the excess amount is deemed to be his income for Tax Year 2026-27.', 'ICAI tests the exact year of taxation (the tax year in which the investment is made) and ensures students tax only the unrecorded excess when part of the investment is recorded in the books, not the entire investment value.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (573, 11, 'Sec 104', 'Unexplained asset.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 104. (1) Where in any tax year, any asset has been found to be owned by or belong-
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
deemed to be the income of the assessee of the tax year i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 104: Unexplained asset (money/bullion/jewellery/VDA/valuable) = income in yr found owned.', 18, '104. (1) Where in any tax year, any asset has been found to be owned by or belong-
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
Unexplained expenditure.', false, null, 'What it does — Taxes unexplained assets owned by or belonging to an assessee, including excess acquisition amounts over recorded book figures.
Who it binds — Any assessee found to own or hold any asset (including money, bullion, jewellery, virtual digital asset, or other valuable article).
When it bites — When an asset found owned by or belonging to the assessee in a tax year is not recorded in books maintained for any source of income, or its acquisition cost exceeds the recorded book amount, and the assessee gives no explanation or an explanation unsatisfactory to the Assessing Officer.
What happens — The value of the asset, or the excess acquisition amount, is deemed to be income of the assessee for the tax year in which the asset is found to be owned by or belonging to the assessee.
The exception / carve-out — Where part of the acquisition amount is recorded in books, only the unrecorded excess is deemed income, and a satisfactory explanation of nature and source avoids taxation.', 'Example 1 — During Tax Year 2026-27, an assessee is found to own unrecorded jewellery and a virtual digital asset, and cannot satisfactorily explain their nature and source of acquisition. Under section 104, their value is deemed income of Tax Year 2026-27.', 'ICAI tests the expanded statutory definition of asset—specifically including virtual digital asset alongside money, bullion, jewellery, or other valuable article—and checks the tax year: the year the asset is found owned by or belonging to the assessee.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (574, 11, 'Sec 105', 'Unexplained expenditure.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 105.(1) Where any expenditure has been incurred by the assessee in any tax
year, and—
(a)	the assessee offers no explanation about the source of such expenditure
or part thereof; or
(b)	the explanation offered about the source of such expenditure by the
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the amount covered by such expenditure or part thereof, shall be deemed to
be the income of the assessee for that tax year.
(2) Irrespective of any other provision of this Act, the amount deemed as income in
sub-section (1) shall not be allowed as a deduction under this Act.
Amount borrowed or repaid through negotiable instrument, hundi, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 105: Unexplained spend = deemed income, no deduction allowed.', 20, '105.(1) Where any expenditure has been incurred by the assessee in any tax
year, and—
(a)	the assessee offers no explanation about the source of such expenditure
or part thereof; or
(b)	the explanation offered about the source of such expenditure by the
assessee is not satisfactory in the opinion of the Assessing Officer,
then, the amount covered by such expenditure or part thereof, shall be deemed to
be the income of the assessee for that tax year.
(2) Irrespective of any other provision of this Act, the amount deemed as income in
sub-section (1) shall not be allowed as a deduction under this Act.
Amount borrowed or repaid through negotiable instrument, hundi, etc.', false, null, 'What it does — Taxes unexplained expenditure incurred during a tax year as deemed income and bars claiming it as a deduction.
Who it binds — Every assessee who incurs any expenditure in a tax year.
When it bites — When the assessee offers no explanation about the source of the expenditure (or part of it), or when the Assessing Officer finds the explanation unsatisfactory.
What happens — The unexplained portion of the expenditure is deemed to be the income of the assessee for that tax year. Regardless of any other provision of the Act, this deemed income cannot be allowed as a deduction under the Act.
The exception / carve-out — The section applies only to the extent the source is unexplained or the explanation is unsatisfactory; a satisfactory explanation supported by the assessee prevents the addition for that portion.', 'Example 1 — During Tax Year 2026-27, A incurs expenditure on a family function but fails to satisfactorily explain the source for Rs. 4,00,000 of it. The Assessing Officer adds Rs. 4,00,000 as deemed income under Sec 105(1) for Tax Year 2026-27, and Sec 105(2) bars A from claiming any deduction for that amount.', 'ICAI tests both limbs: deemed income under sub-section (1) and the overriding bar on deduction under sub-section (2). The common trap is allowing a business expense deduction for the unexplained expenditure once it has been added back as income.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (575, 11, 'Sec 106', 'Amount borrowed or repaid through negotiable instrument, hundi, etc.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 106.(1) Where any amount (including interest thereof) is borrowed or repaid
through a negotiable instrument or on a hundi, otherwise than an account
payee cheque, or through any mode as specified by the Board in this behalf, the
amount so borrowed or repaid (including interest paid on the borrowed amount)
shall be deemed to be the income of the person borrowing or repaying, as the case
may be, for the tax year in which the amount was borrowed or repaid.
(2) Where the amount borrowed under sub-section (1) has been deemed to be the
income of any person, such person shall not be liable to be assessed again in respect
of such amount under that sub-section on repayment of such amount.
Charge of tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 106: Hundi outside account-payee mode = income; no double tax on repayment.', 22, '106.(1) Where any amount (including interest thereof) is borrowed or repaid
through a negotiable instrument or on a hundi, otherwise than an account
payee cheque, or through any mode as specified by the Board in this behalf, the
amount so borrowed or repaid (including interest paid on the borrowed amount)
shall be deemed to be the income of the person borrowing or repaying, as the case
may be, for the tax year in which the amount was borrowed or repaid.
(2) Where the amount borrowed under sub-section (1) has been deemed to be the
income of any person, such person shall not be liable to be assessed again in respect
of such amount under that sub-section on repayment of such amount.
Charge of tax.', false, null, 'What it does — Deems amounts borrowed or repaid (including interest) through a negotiable instrument or on a hundi in a non-qualifying mode to be income.
Who it binds — Any person borrowing or repaying an amount through a negotiable instrument or on a hundi.
When it bites — When the borrowing or repayment is made otherwise than by an account payee cheque or through a mode specified by the Board for that tax year.
What happens — The amount borrowed or repaid, including interest paid on the borrowed amount, is deemed to be the income of the borrower or repayer, as applicable, for the tax year of borrowing or repayment.
The exception / carve-out — Under sub-section (2), if a borrowed amount has already been deemed as income on borrowing, the same person is not assessed again on that amount at the time of repayment. Payments by account payee cheque or Board-specified mode are also outside the deeming rule.', 'Example 1 — In Tax Year 2026-27, B borrows money on a hundi using a bearer instrument rather than an account payee cheque or Board-specified mode. The borrowed amount is deemed to be B''s income under Sec 106(1). When B later repays that principal, Sec 106(2) prevents it from being taxed again.', 'ICAI often asks whether both borrowing and subsequent repayment of the same hundi sum are taxed. The trap is taxing the same principal twice; sub-section (2) protects the borrower from double assessment on repayment, while non-account-payee interest still triggers the rule.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (576, 11, 'Sec 107', 'Charge of tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 107. Income referred to in sections 102, 103, 104, 105 and 106 shall be charged
to tax as per the provisions of section 195.
CHAPTER VII
SET OFF, OR CARRY FORWARD AND SET OFF OF LOSSES
Set off of losses under same head of income., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 24, '107. Income referred to in sections 102, 103, 104, 105 and 106 shall be charged
to tax as per the provisions of section 195.
CHAPTER VII
SET OFF, OR CARRY FORWARD AND SET OFF OF LOSSES
Set off of losses under same head of income.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (577, 11, 'Sec 110', 'Carry forward and set off of loss from house property.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 110. (1) Where for any tax year, loss computed under the head “Income from
house property” cannot be wholly set off against the income under any other
head as per section 109, so much of the loss not so set off or the whole loss, as the
case may be, shall be carried forward to the following tax year and—
(a)	be set off only against the income from house property, if any, assessable
for that tax year; and
(b)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
Carry forward and set off of loss from Capital gains., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 110: HP loss CF = HP income only, max 8 succeeding tax years.', 26, '110. (1) Where for any tax year, loss computed under the head “Income from
house property” cannot be wholly set off against the income under any other
head as per section 109, so much of the loss not so set off or the whole loss, as the
case may be, shall be carried forward to the following tax year and—
(a)	be set off only against the income from house property, if any, assessable
for that tax year; and
(b)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first computed.
Carry forward and set off of loss from Capital gains.', false, null, 'What it does — Allows carry forward and set off of unabsorbed loss under the head Income from house property.
Who it binds — Any assessee whose house property loss cannot be wholly set off against income under any other head under section 109 in a tax year.
When it bites — When the house property loss remains unabsorbed after applying inter-head set off under section 109 for that tax year.
What happens — The remaining loss (or the whole loss) is carried forward to the following tax year and set off only against income from house property assessable in that year. Any balance not set off moves forward to subsequent tax years in the same manner.
The exception / carve-out — The loss cannot be carried forward for more than eight tax years immediately succeeding the tax year for which the loss was first computed. Also, once carried forward, it loses inter-head set off eligibility and matches only house property income.', 'Example 1 — If a house property loss first computed for Tax Year 2026-27 cannot be wholly set off under section 109, the balance carries forward to Tax Year 2027-28 and can be set off only against house property income. It can be carried forward for up to eight immediately succeeding tax years.', 'ICAI tests the shift from current-year inter-head set off under section 109 to brought-forward same-head restriction under section 110. The common trap is setting off a brought-forward house property loss against salary or business income, or extending the period beyond eight tax years.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (578, 11, 'Sec 111', 'Carry forward and set off of loss from Capital gains.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 111. (1)(a) Where for any tax year, loss computed under the head “Capital gains”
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
(b) if the loss cannot , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 111: STCL hits any CG; LTCL hits LTCG only; max 8 tax years.', 28, '111. (1)(a) Where for any tax year, loss computed under the head “Capital gains”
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
Carry forward and set off of business loss.', false, null, 'What it does — Governs carry forward and set off of unabsorbed losses under the head Capital gains.
Who it binds — Any assessee with a capital loss that cannot be wholly set off against income under Capital gains under section 108 during the tax year.
When it bites — When short-term or long-term capital loss remains unabsorbed at the end of the tax year.
What happens — The unabsorbed loss is carried forward to the following tax year. A short-term capital loss can be set off only against Capital gains from any other capital asset (short-term or long-term). A long-term capital loss can be set off only against Capital gains from any other long-term capital asset. Any remaining balance moves forward similarly.
The exception / carve-out — Carry forward is capped at eight tax years immediately succeeding the tax year in which the loss was first computed. Long-term capital loss cannot be set off against short-term capital gains.', 'Example 1 — In Tax Year 2026-27, C has an unabsorbed short-term capital loss and an unabsorbed long-term capital loss. In Tax Year 2027-28, C may set off the short-term capital loss against either short-term or long-term capital gains, whereas the long-term capital loss can be set off only against long-term capital gains.', 'ICAI frequently creates mixed capital gain scenarios to check ordering and compatibility. The classic trap is setting off a brought-forward long-term capital loss against short-term capital gains, or claiming carry forward past eight immediately succeeding tax years.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (579, 11, 'Sec 112', 'Carry forward and set off of business loss.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 112. (1) Where for any tax year, loss computed under the head “Profits and gains
of business or profession” (not being a loss sustained in a speculation business)
cannot be wholly set off against the income under any other head as per section
109, so much of the loss not so set off or the whole loss, as the case may be, shall
be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any business or profes­
sion carried on by him for that tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(2) No loss shall be carried forward under this section for more than eight tax years
immediately succeeding the tax year for which the loss was first co, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 112: Business loss (non-spec) CF 8 yrs; beats Sec 33(11)/45(7).', 30, '112. (1) Where for any tax year, loss computed under the head “Profits and gains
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
business.', false, null, 'What it does — Provides for carry forward and set off of normal business or profession loss (excluding speculation business loss).
Who it binds — Any assessee whose loss under Profits and gains of business or profession cannot be wholly set off against income under any other head under section 109.
When it bites — When a non-speculative business loss remains unabsorbed after applying section 109 for the tax year.
What happens — The unabsorbed loss is carried forward to the following tax year and set off against profits and gains of any business or profession carried on by the assessee for that tax year. Any remaining loss moves forward to subsequent tax years.
The exception / carve-out — Speculation business loss is excluded and handled separately. Carry forward cannot exceed eight tax years immediately succeeding the tax year of first computation. Under sub-section (3), brought-forward business loss gets priority over any allowance carried forward under section 33(11) or section 45(7).', 'Example 1 — D incurs a normal business loss in Tax Year 2026-27 that cannot be wholly set off under section 109. In Tax Year 2027-28, D must set off this brought-forward business loss against profits of any business or profession before giving effect to allowances under section 33(11) or section 45(7).', 'ICAI tests both the priority rule in sub-section (3) and the eight-year cap. A frequent trap is applying section 33(11) or section 45(7) carried-forward allowances before the brought-forward business loss, or including speculation losses under this section.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (580, 11, 'Sec 113', 'Set off and carry forward of losses computed in respect of speculation business.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 113.(1) Any loss, computed in respect of a speculation business carried on by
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
immediately succeed, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 113: Speculation loss = spec profit only, 4 yrs; share-deeming carve-outs.', 32, '113.(1) Any loss, computed in respect of a speculation business carried on by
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
Set off and carry forward of losses computed in respect of specified business.', false, null, 'What it does — Restricts set off and carry forward of speculation business losses and deems certain share-trading companies to carry on speculation business.
Who it binds — Assessees carrying on a speculation business, and companies buying and selling shares of other companies.
When it bites — When a loss arises in a speculation business or when a company trades in shares of other companies outside the statutory exclusions.
What happens — Speculation loss sets off only against speculation business profits, in the current year and on carry forward, taking priority over related allowances under section 33(11) or 45(7). Under sub-section (5), a company buying and selling shares of other companies is deemed to carry on speculation business to that extent.
The exception / carve-out — Carry forward is capped at four immediately succeeding tax years. Sub-section (5) excludes companies whose gross total income is mainly from house property, capital gains, or other sources, or whose principal business is trading in shares, banking, or granting loans and advances.', 'Example 1 — In Tax Year 2026-27, E Ltd. (whose principal business is neither share trading, banking, nor granting loans, and whose income is mainly business income) incurs a loss in purchase and sale of shares of other companies. Under Sec 113(5), it is deemed speculation loss, usable only against speculation profits for up to four succeeding tax years.', 'ICAI tests the four-year carry forward limit and the deeming fiction for corporate share-trading losses. Students often miss the two carve-outs in sub-section (6), wrongly treating banking, lending, or investment-income companies as carrying on speculation business.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (581, 11, 'Sec 114', 'Set off and carry forward of losses computed in respect of specified business.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 114. (1) Any loss, computed in respect of a specified business, referred to in section
46, shall be set off only against profits and gains of another specified business.
(2) Where for any tax year, loss computed in respect of a specified business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any specified business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
Set off and carry forward of losses from specified activity., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 114: Sec 46 specified business loss = specified profits only, no year cap.', 34, '114. (1) Any loss, computed in respect of a specified business, referred to in section
46, shall be set off only against profits and gains of another specified business.
(2) Where for any tax year, loss computed in respect of a specified business cannot
be wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the profits and gains, if any, of any specified business
carried on by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
Set off and carry forward of losses from specified activity.', false, null, 'What it does — Governs set off and carry forward of losses computed in respect of a specified business referred to in section 46.
Who it binds — Any assessee carrying on a specified business referred to in section 46.
When it bites — When a loss is computed in respect of a specified business in any tax year.
What happens — The loss can be set off only against profits and gains of another specified business. Any portion not wholly set off in that tax year is carried forward to the following tax year and set off against profits and gains of any specified business carried on by the assessee in that year, continuing to subsequent tax years in the same manner.
The exception / carve-out — Cross-head set off and set off against non-specified business profits are barred. Unlike the general loss sections, the text of section 114 sets no maximum number of tax years for carry forward, so any unabsorbed specified business loss keeps rolling forward against future specified business profits.', 'Example 1 — In Tax Year 2026-27, F incurs a loss from a specified business referred to in section 46 while also earning profits from a regular trading business. Under Sec 114(1), the specified business loss cannot be set off against trading profits; it carries forward under Sec 114(2) to match profits of any specified business in later years.', 'ICAI contrasts specified business loss with normal business loss and speculation loss. The two classic traps are setting off a section 46 loss against ordinary business profits and artificially capping its carry forward at eight or four years.', '2026-12-04 16:15:38', '2026-12-22 13:48:08'),
  (582, 11, 'Sec 115', 'Set off and carry forward of losses from specified activity.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 115. (1) Any loss incurred by the assessee in specified activity in any tax year shall
be set off only against income from specified activity.
(2) Where for any tax year, loss computed in respect of a specified activity cannot be
wholly set off under sub-section (1), so much of the loss not so set off or the whole
loss, as the case may be, shall be carried forward to the following tax year and—
(i)	be set off against the income, if any, of the specified activity carried on
by him for such tax year; and
(ii)	if the loss cannot be wholly so set off, the amount of loss not so set off
shall be carried forward to the following tax year and so on.
(3) No loss shall be carried forward under this section for more than four tax years
immediately succeeding the tax year for which the loss was first , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 115: Race horses loss = stake money minus rev exp; 4 yrs only.', 36, '115. (1) Any loss incurred by the assessee in specified activity in any tax year shall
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
or demerger, etc.', false, null, 'What it does — Restricts set off and carry forward of losses from the specified activity of owning and maintaining race horses.
Who it binds — Any assessee engaged in owning and maintaining race horses for running in horse races where wagering or betting may be lawfully made.
When it bites — When revenue expenditure (not capital expenditure) incurred wholly and exclusively for maintaining race horses exceeds the gross prize money (stake money) received.
What happens — The loss can be set off only against income from the same specified activity. Any unabsorbed loss is carried forward to the following tax year and set off only against income from owning and maintaining race horses carried on in that tax year, rolling forward similarly.
The exception / carve-out — Carry forward is capped at four tax years immediately succeeding the tax year in which the loss was first computed. Capital expenditure is excluded from computing the loss, and only lawful horse races qualify.', 'Example 1 — In Tax Year 2026-27, G owns and maintains race horses for lawful races. G''s revenue maintenance expenditure exceeds gross stake money received. Under Sec 115, that shortfall is a loss from specified activity, usable only against future race-horse income for up to four immediately succeeding tax years.', 'ICAI tests the exact definition of loss (stake money minus non-capital maintenance expense) and the four-year carry forward cap. Candidates often wrongly include capital expenditure or try to set off the loss against other casual winnings or business income.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (583, 11, 'Sec 116', 'Treatment of accumulated losses and unabsorbed depreciation in amalgamation or demerger, etc.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 116. (1) Where there has been an amalgamation of,—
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
then, irrespective of anything contained in any other provi, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 116: Qualifying amalgamation carries loss/dep; PSU cap at disinvestment date.', 38, '116. (1) Where there has been an amalgamation of,—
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Lets an amalgamated company treat the amalgamating company''s accumulated loss and unabsorbed depreciation as its own for set off and carry forward.
Who it binds — Companies amalgamating where the transferor owns an industrial undertaking, ship, or hotel; a banking company under section 5(c) of the Banking Regulation Act, 1949 merging with a specified bank; public sector companies merging together; or an erstwhile public sector company.
When it bites — Upon qualifying amalgamation in a tax year; for an erstwhile PSU, the disinvestment share purchase agreement must have restricted immediate amalgamation, occurring within five years after the tax year the restriction ends.
What happens — Accumulated loss and unabsorbed depreciation of the amalgamating company are deemed to be those of the amalgamated company for that tax year.
The exception / carve-out — Under sub-section (2), for an erstwhile PSU under clause (d), deemed loss and unabsorbed depreciation cannot exceed the balances on the date it ceased to be a PSU due to strategic disinvestment.', 'Example 1 — In Tax Year 2026-27, a company owning a hotel amalgamates with another company. Under Sec 116(1)(a), the amalgamating company''s accumulated loss and unabsorbed depreciation are deemed to be those of the amalgamated company for Tax Year 2026-27, enabling set off and carry forward under the Act''s provisions.', 'ICAI tests which categories qualify under sub-section (1) and the cap in sub-section (2) for erstwhile public sector companies. A frequent trap is allowing losses accumulated after the strategic disinvestment date to pass through in a clause (d) amalgamation.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (584, 11, 'Sec 117', 'Treatment of accumulated losses and unabsorbed depreciation in scheme of amalgamation in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 117. (1) Irrespective of anything contained in section 2(6)(a) to (c) or section 116,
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
and Transfer of Undertakings) Act, , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 117: Govt bank/insurer mergers override Sec 116; 5-yr disinvestment window.', 40, '117. (1) Irrespective of anything contained in section 2(6)(a) to (c) or section 116,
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
reorganization of co-operative banks.', false, null, 'What it does — Overrides section 2(6)(a)-(c) and section 116 to pass accumulated loss and unabsorbed depreciation in specified bank, corresponding new bank, and Government insurance mergers.
Who it binds — Banking companies, banking institutions, corresponding new banks, and Government companies amalgamating under specified Central Government schemes or disinvestment rules.
When it bites — When a banking company merges under section 45(7) of the Banking Regulation Act, 1949, or within five years from the end of the tax year of strategic disinvestment; corresponding new banks merge under section 9 of the 1970 or 1980 Acts; or Government companies merge under section 16 of the General Insurance Business (Nationalisation) Act, 1972.
What happens — The predecessor''s accumulated loss and unabsorbed depreciation become those of the successor for the tax year the scheme takes force.
The exception / carve-out — Sub-section (2) applies where a scheme under sub-section (1) takes force on or after 1st April, 2025, addressing the predecessor''s accumulated loss.', 'Example 1 — A banking company amalgamates with another banking institution under a Central Government scheme under section 45(7) of the Banking Regulation Act, 1949 brought into force during Tax Year 2026-27. Under Sec 117(1)(a)(i), its accumulated loss and unabsorbed depreciation become those of the successor banking institution for Tax Year 2026-27.', 'ICAI distinguishes section 117 from section 116 because section 117 overrides both section 2(6)(a)-(c) and section 116. Students often forget the five-year post-disinvestment window for banking companies or mix up the statutory scheme references across banking and general insurance.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (585, 11, 'Sec 118', 'Carry forward and set off of losses and unabsorbed depreciation in business reorganization of co-operative banks.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 118. (1) The assessee, being a successor co-operative bank, shall, in a case where the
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
ried forward and set off agains, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 118: Co-op bank 3-yr banking; 3/4 FA held 2 yrs pre, 5 yrs post.', 42, '118. (1) The assessee, being a successor co-operative bank, shall, in a case where the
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
Carry forward and set off of losses not permissible in certain cases.', false, null, 'What it does — Enables successor or resulting co-operative banks to carry forward and set off accumulated loss and unabsorbed depreciation after amalgamation or demerger.
Who it binds — Predecessor, demerged, successor, and resulting co-operative banks undergoing business reorganisation.
When it bites — When amalgamation or demerger occurs during the tax year and continuity conditions are met.
What happens — In an amalgamation, the successor sets off the predecessor''s accumulated loss and unabsorbed depreciation as if no amalgamation occurred. In a demerger, amounts directly relatable to the transferred undertaking go wholly to the resulting bank; non-relatable amounts are apportioned between both banks in the ratio in which undertaking assets are distributed.
The exception / carve-out — The predecessor must have carried on banking for three or more years and held at least three-fourths of fixed asset book value continuously for two years prior. The successor must hold at least three-fourths of acquired fixed assets continuously for five years after reorganisation.', 'Example 1 — During Tax Year 2026-27, a co-operative bank demerges an undertaking whose assets represent a portion of total assets. Under Sec 118(2), losses directly relatable to the transferred undertaking pass wholly to the resulting co-operative bank, while non-relatable losses are apportioned in the asset-distribution ratio.', 'ICAI heavily tests the asset-ratio apportionment in demergers and the numerical continuity thresholds (three years banking, three-fourths fixed assets for two years pre-reorganisation and five years post-reorganisation). Mixing up two years versus five years is a frequent trap.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (586, 11, 'Sec 119', 'Carry forward and set off of losses not permissible in certain cases.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 119. (1) In case of change in constitution of a firm during a tax year, nothing in
this Chapter shall entitle the firm to have carried forward and set off so much
of the loss proportionate to the share of a retired or deceased partner as exceeds
his share of profits, if any, in the firm in respect of the tax year.
(2) If any person carrying on any business or profession has been succeeded in such
capacity by another person, otherwise than by inheritance, nothing in this Chapter
shall entitle any person other than the person incurring the loss to have it carried
forward and set off against his income.
(3) Irrespective of anything contained in this Chapter, in case of a change in share­
holding during the tax year of a company (not being a company in which the public
are substantially intere, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 119: Firm retirement bar; no succession save inheritance; 51% vote rule.', 44, '119. (1) In case of change in constitution of a firm during a tax year, nothing in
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
sition and survey.', false, null, 'What it does — Bars carry forward and set off of losses after certain changes in firm constitution, succession, or closely held company shareholding.
Who it binds — Firms with retiring or deceased partners, business successors, and companies where the public is not substantially interested.
When it bites — Upon partner retirement/death, succession other than by inheritance, or voting-power shareholding changes during the tax year.
What happens — A firm loses the retired or deceased partner''s loss share exceeding his profit share for that year. A successor cannot carry forward another''s loss. A closely held company loses prior-year losses unless persons beneficially holding at least 51% of voting power at the loss year-end still hold at least 51% at the current tax year-end.
The exception / carve-out — Inheritance preserves succession losses. Eligible start-ups under section 140 retain losses incurred within ten years of incorporation if all voting shareholders from the loss year-end still hold those shares at the current tax year-end.', 'Example 1 — In Tax Year 2026-27, a closely held company (not an eligible start-up) experiences a voting power shift leaving only 40% beneficially held by the loss-year shareholders on the last day of Tax Year 2026-27. Under Sec 119(3)(a), prior-year losses cannot be carried forward and set off.', 'ICAI loves testing the 51% beneficial voting power test on the two year-end dates alongside the eligible start-up carve-out (all original shareholders must continue holding, within ten years of incorporation). Another trap is applying the bar to inheritance succession.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (587, 11, 'Sec 120', 'No set off of losses against undisclosed income consequent to search, requisition and survey.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 120. (1) Irrespective of anything contained in any other provision of this Act,
any loss, whether brought forward or otherwise or unabsorbed depreciation,
shall not be allowed to be set off against any undisclosed income which is included
in the total income of any tax year, consequent to a search conducted under section
247 or a requisition under section 248 or a survey conducted under section 253, not
being a survey under section 253(4).
(2) For the purposes of this section, the expression “undisclosed income” for any
tax year shall have the meaning as referred to in section 301.
Submission of return for losses., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 120: No loss/dep set off vs undisclosed income (except Sec 253(4) survey).', 46, '120. (1) Irrespective of anything contained in any other provision of this Act,
any loss, whether brought forward or otherwise or unabsorbed depreciation,
shall not be allowed to be set off against any undisclosed income which is included
in the total income of any tax year, consequent to a search conducted under section
247 or a requisition under section 248 or a survey conducted under section 253, not
being a survey under section 253(4).
(2) For the purposes of this section, the expression “undisclosed income” for any
tax year shall have the meaning as referred to in section 301.
Submission of return for losses.', false, null, 'What it does — Prohibits setting off any loss or unabsorbed depreciation against undisclosed income uncovered through search, requisition, or survey.
Who it binds — Any assessee whose total income for a tax year includes undisclosed income as referred to in section 301.
When it bites — When undisclosed income is included in total income consequent to a search under section 247, a requisition under section 248, or a survey under section 253.
What happens — Irrespective of any other provision in the Act, neither brought-forward losses, current-year losses, nor unabsorbed depreciation may be set off against that undisclosed income.
The exception / carve-out — A survey under section 253(4) is expressly carved out from the restriction, so only non-253(4) surveys trigger the bar along with searches and requisitions.', 'Example 1 — Consequent to a search under section 247 during Tax Year 2026-27, undisclosed income (as referred to in section 301) is included in H''s total income. Under Sec 120(1), H cannot set off brought-forward business loss, current-year loss, or unabsorbed depreciation against that undisclosed income.', 'ICAI checks whether candidates notice the override (''irrespective of anything contained in any other provision'') and the inclusion of both current and brought-forward losses plus unabsorbed depreciation. The narrow trap is applying this bar to a survey under section 253(4).', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (588, 11, 'Sec 121', 'Submission of return for losses.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 121. Irrespective of anything contained in this Chapter, no loss which has not been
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
  (589, 12, 'Sec 122', 'Deductions to be made in computing total income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 122. (1) In computing the total income of an assessee, the deductions specified in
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
Part C of t, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 122: Cap = GTI; no double claim; Part C needs timely Sec 263(1) return.', 127, '122. (1) In computing the total income of an assessee, the deductions specified in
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
vident fund, etc.', false, null, 'What it does — Sets general governing rules, ceilings, anti-double-deduction limits, and return-filing conditions for Chapter deductions.
Who it binds — Every assessee claiming any deduction specified in the Chapter, including AOPs/BOIs and their members, and undertakings claiming Part C deductions.
When it bites — Whenever total income is computed after applying Chapter deductions, especially where Part C profit-based deductions are claimed.
What happens — Aggregate Chapter deductions cannot exceed gross total income. If an AOP or BOI gets a deduction under section 133, 135, 137, 138, 141, 142, or 143, members cannot claim the same deduction on their share of income. Any Part C deduction allowed cannot be claimed again under another provision and cannot exceed the profits of that undertaking, unit, enterprise, or eligible business.
The exception / carve-out — Under sub-section (5), no Part C deduction is allowed if the assessee fails to furnish the return of income on or before the due date under section 263(1) or fails to claim the deduction in that return.', 'Example 1 — In Tax Year 2026-27, an eligible undertaking earns business profits qualifying for a Part C deduction but files its return after the due date under section 263(1). Under Sec 122(5), the Part C deduction is completely disallowed even though the substantive conditions are met.', 'ICAI frequently tests sub-section (5) as a compliance trap: missing the section 263(1) due date or omitting the claim in that return forfeits Part C deductions entirely. Candidates also forget the cap restricting aggregate deductions to gross total income and the AOP/BOI member restriction.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (590, 12, 'Sec 125', 'Deduction in respect of contribution to Agnipath Scheme.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 125. (1) An assessee, being an individual who has enrolled in the Agnipath Scheme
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
  (591, 12, 'Sec 127', 'Deduction in respect of maintenance including medical treatment of a dependant who is a person with disability.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 127. (1) An assessee being an individual or a Hindu undivided family, who is a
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
(2) The deduction under sub-section (1)(b) shall be allowed only if the, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 127: Resident only; disabled dependant 75K (severe 1.25L); death clawback.', 131, '127. (1) An assessee being an individual or a Hindu undivided family, who is a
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
Deduction in respect of medical treatment, etc.', false, null, 'What it does — Allows a flat deduction for maintenance, medical treatment, training, and rehabilitation of a dependant who is a person with disability.
Who it binds — Resident individuals and resident HUFs.
When it bites — When the assessee incurs expenditure on medical treatment (including nursing), training, and rehabilitation of a disabled dependant, or pays/deposits into an approved scheme of LIC, another insurer, the Administrator, or a specified company.
What happens — A deduction of up to Rs. 75,000 is allowed from gross total income; if the dependant has severe disability, the deduction is Rs. 1,25,000.
The exception / carve-out — For approved schemes, the scheme must pay an annuity or lump sum for the dependant''s benefit upon the subscriber''s death or upon attaining age sixty or more (with payments discontinued), and the dependant, another person, or a trust must be nominated. If the dependant predeceases the subscriber, the amount paid/deposited becomes deemed income in the year of receipt under sub-section (4).', 'Example 1 — In Tax Year 2026-27, a resident individual incurs Rs. 40,000 for medical treatment and training of a dependant who is a person with severe disability. Under Sec 127(3), the eligible deduction amount is Rs. 1,25,000 (not Rs. 75,000).', 'ICAI tests resident-only eligibility, the jump from Rs. 75,000 to Rs. 1,25,000 for severe disability, and the clawback rule under sub-section (4) if the disabled dependant dies before the subscriber. Another trap is allowing the deduction to a non-resident.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (592, 12, 'Sec 128', 'Deduction in respect of medical treatment, etc.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 128. (1) An assessee who is resident in India, shall be allowed a deduction of the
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
der an insurance , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 128: Actual or 40K (Sr 1L), specialist Rx, less insurance/employer refund.', 133, '128. (1) An assessee who is resident in India, shall be allowed a deduction of the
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
Deduction in respect of interest on loan taken for higher education.', false, null, 'What it does — Grants a deduction for medical treatment expenditure of prescribed diseases or ailments.
Who it binds — Resident individuals (for self or dependant as defined in section 127(9)) and resident HUFs (for any member).
When it bites — When money is actually paid during the tax year for medical treatment of prescribed diseases or ailments.
What happens — The deduction is the amount actually paid or Rs. 40,000, whichever is less. If the patient is a senior citizen, the cap rises from Rs. 40,000 to Rs. 1,00,000.
The exception / carve-out — The assessee must obtain a prescription from a neurologist, oncologist, urologist, haematologist, immunologist, or other prescribed specialist. Under sub-section (3), the deduction must be reduced by any amount received under insurance from an insurer or reimbursed by an employer for that person''s medical treatment.', 'Example 1 — In Tax Year 2026-27, a resident individual actually pays Rs. 90,000 for prescribed disease treatment of a senior citizen dependant (with a valid specialist prescription) and receives Rs. 25,000 from an insurer. Under Sec 128, the Rs. 90,000 (within the Rs. 1,00,000 cap) is reduced by Rs. 25,000, giving Rs. 65,000.', 'ICAI tests the insurance/employer reimbursement offset in sub-section (3) and the distinction between Rs. 40,000 (non-senior) and Rs. 1,00,000 (senior citizen). Note also that actual payment (not accrued expense) and a specialist prescription are mandatory.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (593, 12, 'Sec 129', 'Deduction in respect of interest on loan taken for higher education.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 129. (1) An assessee, being an individual, shall be allowed a deduction of amount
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
(a)	“approved charitable institution” mean, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 129: Higher ed loan interest (no cap), 1+7 tax yrs from first payment.', 135, '129. (1) An assessee, being an individual, shall be allowed a deduction of amount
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
Deduction in respect of interest on loan taken for residential house property.', false, null, 'What it does — Allows deduction of interest paid on a loan taken for pursuing higher education.
Who it binds — Individual assessees paying interest out of income chargeable to tax.
When it bites — When the individual takes a loan from a financial institution (banking company, bank under section 51 of the Banking Regulation Act, or notified institution) or an approved charitable institution (registered NPO earlier approved under section 10(23C) or section 80G(2)(a) of the 1961 Act) for higher education of self or relative.
What happens — The entire amount paid as interest during the tax year is deductible, with no rupee ceiling stated in the section. Deduction runs for the initial tax year (when interest payment starts) and the seven immediately succeeding tax years, or until interest is fully paid, whichever is earlier.
The exception / carve-out — Principal repayment does not qualify. ''Relative'' means only spouse, children, or a student for whom the individual is legal guardian; higher education means any course after passing Senior Secondary or equivalent from a recognised institution.', 'Example 1 — In Tax Year 2026-27, J starts paying interest out of taxable income on an education loan from a bank for J''s child''s course after Senior Secondary. Tax Year 2026-27 is the initial tax year; J may claim the interest paid for Tax Year 2026-27 and seven succeeding tax years, or until full repayment, whichever is earlier.', 'ICAI traps students by counting eight tax years from loan sanction instead of from the initial tax year of interest payment. Other traps include allowing deduction on principal repayment, private loans from friends, or loans for siblings/parents (outside the definition of relative).', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (594, 12, 'Sec 130', 'Deduction in respect of interest on loan taken for residential house property.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 130. (1) An assessee, being an individual, shall be allowed a deduction of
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
property does not exceed thirty-f, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 130: 2016-17 loan <=35L, value <=50L, first home = Rs. 50K interest.', 137, '130. (1) An assessee, being an individual, shall be allowed a deduction of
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
Deduction in respect of interest on loan taken for certain house property.', false, null, 'What it does — Grants an additional deduction up to Rs. 50,000 for interest payable on a loan for acquiring a residential house property.
Who it binds — Individual assessees acquiring a residential house property with a loan from a banking company or housing finance company.
When it bites — When the loan was sanctioned between 1st April, 2016 and 31st March, 2017, the loan sanctioned does not exceed Rs. 35 lakh, the property value does not exceed Rs. 50 lakh, and the individual owns no residential house property on the sanction date.
What happens — Interest payable up to Rs. 50,000 is allowed for the tax year beginning 1st April, 2016 and subsequent tax years.
The exception / carve-out — Under sub-section (4), interest allowed under this section cannot be claimed again under any other provision of the Act for the same or any other tax year.', 'Example 1 — K owns no residential house on 10th October, 2016, when a bank sanctions a Rs. 30 lakh loan to buy a house valued at Rs. 45 lakh. In Tax Year 2026-27, K may claim up to Rs. 50,000 of interest payable under Sec 130, and cannot claim that same Rs. 50,000 again elsewhere.', 'ICAI tests all four cumulative conditions in sub-section (3), especially the exact sanction window (FY 2016-17), the Rs. 35 lakh loan cap, and the Rs. 50 lakh property value cap. Watch for double-claiming the same interest under house property deductions.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (595, 12, 'Sec 131', 'Deduction in respect of interest on loan taken for certain house property.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 131. (1) An assessee, being an individual not eligible to claim deduction under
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
(c)	the assessee does not own, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 131: Not 130; 2019-22 loan, SDV <=45L, first home = Rs. 1.5L interest.', 139, '131. (1) An assessee, being an individual not eligible to claim deduction under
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
Deduction in respect of purchase of electric vehicle.', false, null, 'What it does — Allows a deduction up to Rs. 1,50,000 for interest payable on a loan taken for acquiring a residential house property.
Who it binds — Individual assessees who are not eligible to claim deduction under section 130.
When it bites — When the loan from a financial institution (same meaning as section 130(5)(a)) was sanctioned between 1st April, 2019 and 31st March, 2022, the stamp duty value of the property does not exceed Rs. 45 lakh, and the assessee owns no residential house property on the sanction date.
What happens — Interest payable up to Rs. 1,50,000 per tax year is deductible for the tax year beginning 1st April, 2019 and subsequent tax years.
The exception / carve-out — Anyone eligible under section 130 is excluded from section 131. Under sub-section (3), interest allowed under this section cannot be claimed under any other provision for the same or any other tax year.', 'Example 1 — L (ineligible under Sec 130) owns no house on 15th May, 2021 when a housing finance company sanctions a loan to buy a flat with a stamp duty value of Rs. 42 lakh. In Tax Year 2026-27, L can claim up to Rs. 1,50,000 interest under Sec 131, without double-claiming it elsewhere.', 'ICAI contrasts Sec 131 with Sec 130: Sec 131 uses stamp duty value (up to Rs. 45 lakh) rather than property value, has no loan-amount cap, covers sanctions from 1st April, 2019 to 31st March, 2022, and caps interest at Rs. 1,50,000.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (596, 12, 'Sec 132', 'Deduction in respect of purchase of electric vehicle.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 132. (1) An assessee, being an individual, shall be allowed a deduction of interest
payable on loan taken by him from any financial institution for the purpose
of purchase of an electric vehicle, as per the provisions of this section.
(2) The deduction under sub-section (1) shall be subject to the condition that the
loan has been sanctioned by the financial institution during the period beginning
on the 1st April, 2019 and ending on the 31st March, 2023.
(3) The deduction under sub-section (1) shall not exceed ` 150000 and shall be
allowed in computing the total income of the individual for the tax year beginning
on the 1st April, 2019 and subsequent tax years.
(4) Where a deduction under this section is allowed for any interest referred to in
sub-section (1), deduction shall not be allowe, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 132: EV loan (incl NBFC) 2019-23 = Rs. 1.5L interest; no double claim.', 141, '132. (1) An assessee, being an individual, shall be allowed a deduction of interest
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
Deduction in respect of donations to certain funds, charitable institutions, etc.', false, null, 'What it does — Allows a deduction up to Rs. 1,50,000 for interest payable on a loan taken to purchase an electric vehicle.
Who it binds — Individual assessees borrowing from a financial institution (banking company, section 51 bank, or NBFC).
When it bites — When the loan is sanctioned between 1st April, 2019 and 31st March, 2023 to purchase a qualifying electric vehicle.
What happens — Interest payable up to Rs. 1,50,000 is allowed in computing total income for the tax year beginning 1st April, 2019 and subsequent tax years.
The exception / carve-out — The vehicle must be powered exclusively by an electric motor, supplied exclusively by an installed traction battery, and equipped with an electric regenerative braking system. Under sub-section (4), interest allowed under this section cannot be claimed under any other provision for the same or any other tax year.', 'Example 1 — M takes a loan from an NBFC sanctioned on 1st February, 2023 to buy a qualifying electric car with regenerative braking. In Tax Year 2026-27, M claims interest payable up to Rs. 1,50,000 under Sec 132, and cannot claim that same interest again as a business expense.', 'ICAI tests whether NBFC loans qualify (yes, under sub-section (5)(b)), the exact sanction window (1st April, 2019 to 31st March, 2023), and the technical definition requiring exclusive electric propulsion plus regenerative braking (excluding hybrids).', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (597, 12, 'Sec 134', 'Deductions in respect of rents paid.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 134. (1) In computing the total income of an assessee, subject to other provisions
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
(4) No deduc, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 134: Rent least of (Rent-10% TI, 5K/m, 25% TI); no own/spouse house.', 143, '134. (1) In computing the total income of an assessee, subject to other provisions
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
development.', false, null, 'What it does — Grants a deduction for rent paid on furnished or unfurnished residential accommodation occupied for the assessee''s own residence.
Who it binds — Assessees paying residential rent who do not receive income falling in Schedule III (Table: Sl. No. 11) and satisfy ownership restrictions.
When it bites — When rent paid exceeds 10% of the assessee''s total income (computed before this deduction).
What happens — The deduction is the least of: (a) rent paid minus 10% of total income; (b) Rs. 5,000 per month; or (c) 25% of total income for the tax year.
The exception / carve-out — No deduction is allowed if any residential accommodation is owned by the assessee, spouse, minor child, or HUF (where the assessee is a member) at the place where the assessee ordinarily resides, works, or carries on business/profession, or if the assessee owns accommodation elsewhere valued under section 21(6) or (7)(a), or has income in Schedule III (Table: Sl. No. 11).', 'Example 1 — In Tax Year 2026-27, N pays Rs. 12,000 per month rent (Rs. 1,44,000/year), has total income before Sec 134 of Rs. 4,00,000, and owns no house. Comparing excess over 10% (Rs. 1,04,000), Rs. 5,000/month (Rs. 60,000), and 25% of total income (Rs. 1,00,000), Sec 134 allows Rs. 60,000.', 'ICAI tests all three formula limbs and the definition of total income (computed before allowing Sec 134 itself). The classic trap is allowing Sec 134 when the spouse or minor child owns a house at the work location, or when the assessee has Schedule III (Table: Sl. No. 11) income.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (598, 12, 'Sec 135', 'Deduction in respect of certain donations for scientific research or rural development.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 135. (1) In computing the total income of an assessee, there shall be deducted,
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
(a)	the gross total income of the asse, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 135: Non-PGBP research gift; cash <=2K; post-payment withdrawal safe.', 145, '135. (1) In computing the total income of an assessee, there shall be deducted,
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
Deduction in respect of contributions given by companies to political parties.', false, null, 'What it does — Grants deduction for donations made to approved research associations, universities, colleges, or institutions for scientific, social science, or statistical research.
Who it binds — Assessees whose gross total income does not include income under Profits and gains of business or profession.
When it bites — When a sum is paid during the tax year to entities approved under section 45(3)(a)(i) (scientific research) or section 45(3)(a)(ii) (social science or statistical research).
What happens — The eligible contribution is deducted in computing total income, based on information furnished by the payee to the prescribed income-tax authority (subject to the Board''s risk management strategy). Subsequent withdrawal of approval does not deny the deduction.
The exception / carve-out — Disallowed if the assessee has any business or profession income in gross total income, or if the contribution is made in cash exceeding Rs. 2,000. Once allowed under this section, no deduction is permitted for the same payment under any other provision.', 'Example 1 — In Tax Year 2026-27, O (having only salary income and no business income) pays Rs. 10,000 by bank transfer to a university approved under section 45(3)(a)(i) for scientific research. Under Sec 135, O claims the deduction, even if the university''s approval is withdrawn after payment.', 'ICAI tests the disqualifier for having business/profession income in GTI, the Rs. 2,000 cash limit, and the protection in sub-section (3) against subsequent withdrawal of approval. Candidates often miss payee reporting under sub-section (4) and the no-double-deduction rule.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (599, 12, 'Sec 136', 'Deduction in respect of contributions given by companies to political parties.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 136. (1) An assessee, being an Indian company, shall be allowed a deduction for
the amount contributed by it, other than by way of cash, during a tax year to
a political party registered under section 29A of the Representation of the People
Act, 1951 (43 of 1951) or an electoral trust.
(2) For the purposes of this section, the term “contribute”, with its grammatical
variations and cognate expressions shall have the same meaning as assigned to it
in section 182 of the Companies Act, 2013 (18 of 2013).
Deduction in respect of contributions given by any person to political parties., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 136: Indian co political gift (Sec 29A/electoral trust); no cash.', 147, '136. (1) An assessee, being an Indian company, shall be allowed a deduction for
the amount contributed by it, other than by way of cash, during a tax year to
a political party registered under section 29A of the Representation of the People
Act, 1951 (43 of 1951) or an electoral trust.
(2) For the purposes of this section, the term “contribute”, with its grammatical
variations and cognate expressions shall have the same meaning as assigned to it
in section 182 of the Companies Act, 2013 (18 of 2013).
Deduction in respect of contributions given by any person to political parties.', false, null, 'What it does — Grants a deduction to Indian companies for contributions made to registered political parties or electoral trusts.
Who it binds — Assessees that are Indian companies.
When it bites — When an Indian company contributes during a tax year to a political party registered under section 29A of the Representation of the People Act, 1951 or to an electoral trust.
What happens — The amount contributed (with ''contribute'' taking its meaning from section 182 of the Companies Act, 2013) is allowed as a deduction in computing total income.
The exception / carve-out — Any contribution made by way of cash is barred; the payment must be by a mode other than cash. Non-Indian companies are outside this section.', 'Example 1 — In Tax Year 2026-27, P Ltd., an Indian company, contributes Rs. 2,00,000 by bank transfer to a political party registered under section 29A of the Representation of the People Act, 1951. Under Sec 136(1), the non-cash contribution is allowed as a deduction.', 'ICAI tests the non-cash requirement (cash gives nil deduction, unlike a small cash allowance elsewhere), the restriction to Indian companies, and the requirement that the political party be registered under section 29A of the Representation of the People Act, 1951.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (600, 12, 'Sec 137', 'Deduction in respect of contributions given by any person to political parties.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 137. An assessee, (other than a local authority and an artificial juridical person
wholly or partly funded by the Government), shall be allowed a deduction for
the amount contributed by him, other than by way of cash, during a tax year to a
political party registered under section 29A of the Representation of the People Act,
1951 (43 of 1951), or an electoral trust.
C.—Deductions in respect of certain incomes
Deductions in respect of profits and gains from industrial undertakings or
enterprises engaged in infrastructure development, etc., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 137: Any person (not local auth/Govt AJP) political gift; no cash.', 149, '137. An assessee, (other than a local authority and an artificial juridical person
wholly or partly funded by the Government), shall be allowed a deduction for
the amount contributed by him, other than by way of cash, during a tax year to a
political party registered under section 29A of the Representation of the People Act,
1951 (43 of 1951), or an electoral trust.
C.—Deductions in respect of certain incomes
Deductions in respect of profits and gains from industrial undertakings or
enterprises engaged in infrastructure development, etc.', false, null, 'What it does — Grants a deduction to non-company or general assessees for contributions to registered political parties or electoral trusts.
Who it binds — Every assessee except a local authority and an artificial juridical person wholly or partly funded by the Government.
When it bites — When a qualifying assessee contributes during a tax year to a political party registered under section 29A of the Representation of the People Act, 1951 or to an electoral trust.
What happens — The non-cash amount contributed during the tax year is allowed as a deduction in computing total income.
The exception / carve-out — Local authorities and wholly or partly Government-funded artificial juridical persons are expressly barred. Any contribution made in cash is disallowed regardless of amount.', 'Example 1 — In Tax Year 2026-27, an individual pays Rs. 15,000 by cheque to a registered political party under section 29A and Rs. 1,000 in cash to an electoral trust. Under Sec 137, the Rs. 15,000 cheque contribution qualifies, while the Rs. 1,000 cash contribution is disallowed.', 'ICAI checks two traps: allowing a tiny cash donation (even Rs. 1,000 in cash is completely disallowed under Sec 137) and allowing the deduction to a local authority or a Government-funded artificial juridical person.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (601, 12, 'Sec 138', 'Deductions in respect of profits and gains from industrial undertakings or enterprises engaged in infrastructure development, etc.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 138. In respect of any tax year, where—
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
(ii)	the deduction under this Act shall be allo, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 138: Grandfathers 1961 Sec 80-IA infra deduction for remaining years.', 151, '138. In respect of any tax year, where—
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
engaged in development of Special Economic Zone.', false, null, 'What it does — Preserves continuity of tax-holiday deductions for undertakings or enterprises engaged in infrastructure development businesses.
Who it binds — Assessees whose gross total income includes profits and gains derived from a business referred to in section 80-IA of the Income-tax Act, 1961.
When it bites — For any tax year in which the assessee remains eligible to claim the deduction under section 80-IA of the 1961 Act, as if that Act had not been repealed.
What happens — In computing total income under the 2025 Act, a deduction from those eligible profits and gains is allowed, calculated strictly according to the provisions of section 80-IA of the 1961 Act.
The exception / carve-out — The deduction continues only for the remaining tax years that would have been allowed under section 80-IA of the 1961 Act as if it had not been repealed; it does not create a fresh deduction window.', 'Example 1 — An undertaking eligible under section 80-IA of the 1961 Act still has unexpired deduction years remaining in Tax Year 2026-27. Under Sec 138, it continues to compute and claim that deduction from eligible infrastructure profits as if the 1961 Act had not been repealed.', 'ICAI tests whether students recognize section 138 as a grandfathering bridge to section 80-IA of the 1961 Act. The trap is assuming repeal of the 1961 Act terminates unexpired holiday years or resets the eligible tax-year count.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (602, 12, 'Sec 139', 'Deductions in respect of profits and gains by an undertaking or enterprise engaged in development of Special Economic Zone.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 139. In respect of any tax year, where—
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
(i)	the amount of, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 139: Grandfathers 1961 Sec 80-IAB SEZ Developer (post 1-4-2005).', 153, '139. In respect of any tax year, where—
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
Special provision in respect of specified business.', false, null, 'What it does — Preserves continuity of deductions for Developers of Special Economic Zones (SEZs) notified on or after 1st April, 2005.
Who it binds — Assessees being Developers whose gross total income includes profits and gains from developing an SEZ under the Special Economic Zones Act, 2005, referred to in section 80-IAB of the Income-tax Act, 1961.
When it bites — For any tax year in which the Developer remains eligible under section 80-IAB of the 1961 Act, as if that Act had not been repealed.
What happens — A deduction is allowed from those SEZ development profits, calculated as per section 80-IAB of the 1961 Act.
The exception / carve-out — Allowed only for such tax years as would have been allowed under section 80-IAB of the 1961 Act as if unrepealed. SEZs notified before 1st April, 2005 are outside the scope.', 'Example 1 — An SEZ Developer notified after 1st April, 2005 with unexpired eligibility under section 80-IAB of the 1961 Act earns SEZ development profits in Tax Year 2026-27. Under Sec 139, the Developer claims the deduction computed under section 80-IAB for its remaining eligible years.', 'ICAI tests the grandfathering link to section 80-IAB of the 1961 Act and the cutoff date (SEZ notified on or after 1st April, 2005). A common trap is confusing SEZ Developers (Sec 139) with other infrastructure undertakings (Sec 138).', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (603, 12, 'Sec 140', 'Special provision in respect of specified business.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 140. (1) Where the gross total income of an assessee, being an eligible start-up,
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
(b, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 140: Eligible start-up = full profit deduction, 3 consecutive of 10 yrs.', 155, '140. (1) Where the gross total income of an assessee, being an eligible start-up,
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Provides a tax holiday for eligible start-ups on profits and gains derived from eligible business.
Who it binds — Assessees that are eligible start-ups meeting the formation and machinery conditions.
When it bites — For any three consecutive tax years selected by the assessee out of ten years beginning from the year of incorporation.
What happens — The eligible start-up receives a deduction equal to the full profits and gains derived from the eligible business for those three consecutive tax years.
The exception / carve-out — The start-up must not be formed by splitting up or reconstructing an existing business, and must not be formed by transferring previously used machinery or plant. Under sub-section (4), the anti-reconstruction bar does not apply if a discontinued business affected by specified natural calamities, riot, fire, or enemy action is revived within three years from the end of that tax year. Under sub-section (5), machinery previously used outside India by another person is treated favorably subject to conditions.', 'Example 1 — An eligible start-up incorporated five years ago earns profits from an eligible business in Tax Year 2026-27 and satisfies the non-splitting and new-machinery rules. Under Sec 140, it may opt to claim a full deduction of those profits for three consecutive tax years within its ten-year incorporation window.', 'ICAI tests the ''3 consecutive out of 10 years'' selection window and the two formation disqualifiers (splitting/reconstruction and old machinery). Students often forget the disaster-revival carve-out in sub-section (4) allowing reconstruction within three years of discontinuation.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (604, 12, 'Sec 141', 'Deduction in respect of profits and gains from certain industrial under-takings.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 141. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from any business referred to in section 80-IB of the Income-
tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 141: Grandfathers 1961 Sec 80-IB industrial undertaking deduction.', 157, '141. In respect of any tax year, where—
(a)	the gross total income of an assessee, includes any profits and gains
derived from any business referred to in section 80-IB of the Income-
tax Act, 1961 (43 of 1961); and
(b)	such assessee is eligible to claim a deduction from the profits and gains
derived from such business for such tax year under the provisions of the
said section, as if the said Act had not been repealed,
there shall be allowed, in computing the total income of the assessee, a deduction
from the profits and gains derived from such business, subject to the conditions that—', false, null, 'What it does — Preserves continuity of deductions for profits and gains from certain industrial undertakings referred to in section 80-IB of the Income-tax Act, 1961.
Who it binds — Assessees whose gross total income includes profits and gains from any business referred to in section 80-IB of the 1961 Act.
When it bites — For any tax year in which the assessee remains eligible to claim the deduction under section 80-IB of the 1961 Act, as if that Act had not been repealed.
What happens — In computing total income under the 2025 Act, a deduction from those profits and gains is allowed, subject to the conditions linked to section 80-IB of the 1961 Act.
The exception / carve-out — No new eligibility is created; only assessees already eligible under section 80-IB as if unrepealed qualify for the deduction.', 'Example 1 — An industrial undertaking eligible under section 80-IB of the 1961 Act continues operations in Tax Year 2026-27 and remains within its eligible period. Under Sec 141, it claims the deduction from those undertaking profits as if the 1961 Act had not been repealed.', 'ICAI uses section 141 to test awareness of transitional grandfathering from the 1961 Act. The main trap is assuming section 80-IB deductions lapse immediately upon enactment of the 2025 Act, or overlooking that eligibility is determined under section 80-IB rules.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (605, 12, 'Sec 142', 'Deductions in respect of profits and gains from housing projects.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 142. In respect of any tax year, where—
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
(ii)the , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 142: Grandfathers 1961 Sec 80-IBA housing/rental housing projects.', 159, '142. In respect of any tax year, where—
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
Special provisions in respect of certain undertakings in North-Eastern States.', false, null, 'What it does — Preserves continuity of deductions for profits and gains from developing and building housing projects or rental housing projects.
Who it binds — Assessees whose gross total income includes profits and gains from housing or rental housing projects referred to in section 80-IBA of the Income-tax Act, 1961.
When it bites — For any tax year in which the assessee remains eligible under section 80-IBA of the 1961 Act, as if that Act had not been repealed.
What happens — A deduction is allowed from those project profits, calculated strictly as per section 80-IBA of the 1961 Act.
The exception / carve-out — The deduction applies only for such tax years as would have been allowed under section 80-IBA of the 1961 Act as if it had not been repealed; fresh eligibility outside section 80-IBA is not granted.', 'Example 1 — A developer earning profits from a housing project qualifying under section 80-IBA of the 1961 Act remains eligible in Tax Year 2026-27. Under Sec 142, the deduction is allowed for the eligible tax years and computed strictly under section 80-IBA rules.', 'ICAI tests whether candidates recognize both housing projects and rental housing projects under section 142 and apply the transitional rule that both computation and duration come from section 80-IBA of the 1961 Act.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (606, 12, 'Sec 143', 'Special provisions in respect of certain undertakings in North-Eastern States.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 143. (1) Where the gross total income of an assessee includes any profits and gains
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
(c)	to carry , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 143: NE States (2007-17) = full profit deduction, 10 consecutive yrs.', 161, '143. (1) Where the gross total income of an assessee includes any profits and gains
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
Zones.', false, null, 'What it does — Provides a ten-year deduction on profits of eligible undertakings located in the North-Eastern States.
Who it binds — Undertakings that began, between 1st April, 2007 and before 1st April, 2017, to manufacture/produce an eligible article or thing, undertake substantial expansion for that purpose, or carry on an eligible business in the North-Eastern States.
When it bites — For ten consecutive tax years commencing with the initial tax year.
What happens — The assessee gets a deduction equal to the full profits and gains derived from that eligible business.
The exception / carve-out — The undertaking must not be formed by splitting up or reconstruction (save the section 140(4) calamity-revival exception) or by transferring previously used machinery or plant (applying section 140(5) and (6)). Under sub-section (5), no deduction is allowed under any other section of this Chapter on those profits. Sub-section (6) also caps the total cumulative deduction period including earlier claims such as section 80-IB(4).', 'Example 1 — An undertaking in a North-Eastern State began manufacturing an eligible article in 2016 and meets the new-business and new-machinery conditions. Under Sec 143, it claims a full deduction of those profits for ten consecutive tax years from its initial tax year, without claiming any other Chapter deduction on those profits.', 'ICAI tests the commencement window (1st April, 2007 to before 1st April, 2017), the ten-consecutive-year cap including prior periods under section 80-IB(4), and the exclusivity bar in sub-section (5) preventing any overlapping deduction under the same Chapter.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (607, 12, 'Sec 144', 'Special provisions in respect of newly established Units in Special Economic Zones.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 144. In respect of any tax year, where—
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
(i)	the amount of deduction i, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '144 continues 10AA: same SEZ math, only balance years left.', 163, '144. In respect of any tax year, where—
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
gradable waste.', false, null, 'What it does — Preserves transitional export-profit deductions for Special Economic Zone units under the Income-tax Act, 2025 by importing the calculation rules and remaining tax-year eligibility of section 10AA of the Income-tax Act, 1961.
Who it binds — An assessee who is an entrepreneur under section 2(j) of the Special Economic Zones Act, 2005 and begins manufacturing or producing articles or things, or providing services, as covered by section 10AA of the 1961 Act.
When it bites — In any tax year in which the entrepreneur remains eligible to claim the export-profit deduction as if the 1961 Act had not been repealed.
What happens — A deduction from business profits and gains is allowed in computing total income, calculated strictly as per section 10AA of the 1961 Act.
The exception / carve-out — The deduction continues only for the remaining tax years that would have been allowed under section 10AA had the 1961 Act not been repealed; it does not grant a fresh deduction period.', 'Example 1 — During Tax Year 2026-27, an SEZ entrepreneur eligible under section 10AA of the Income-tax Act, 1961 claims export-profit deduction under section 144 of the Income-tax Act, 2025. The amount is computed under section 10AA rules and allowed only for the balance years remaining from the original eligibility period.', 'ICAI tests whether students remember that section 144 is a transitional continuation of section 10AA of the 1961 Act rather than a fresh tax holiday. The common trap is restarting the deduction period instead of counting only the remaining eligible tax years.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (608, 12, 'Sec 145', 'Deduction for businesses engaged in collecting and processing of bio-degradable waste.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 145. If the gross total income of an assessee includes any profits and gains
derived from the business of collecting and processing or treating of bio-
degradable waste for,—
(a)	generating power; or
(b)	producing bio-fertilizers, bio-pesticides or other biological agents; or
(c)	producing bio-gas; or
(d)	making pellets or briquettes for fuel or organic manure,
there shall be allowed a deduction equal to the whole amount of such profits and
gains for five consecutive tax years, beginning with the tax year in which such
business commences.
Deduction in respect of additional employee cost., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '145 = 5 full years for Waste-to-Power, Bio-agents, Bio-gas, or Pellets.', 165, '145. If the gross total income of an assessee includes any profits and gains
derived from the business of collecting and processing or treating of bio-
degradable waste for,—
(a)	generating power; or
(b)	producing bio-fertilizers, bio-pesticides or other biological agents; or
(c)	producing bio-gas; or
(d)	making pellets or briquettes for fuel or organic manure,
there shall be allowed a deduction equal to the whole amount of such profits and
gains for five consecutive tax years, beginning with the tax year in which such
business commences.
Deduction in respect of additional employee cost.', false, null, 'What it does — Grants a full profit-based deduction to businesses that collect and process or treat bio-degradable waste into specified eco-friendly outputs.
Who it binds — Any assessee whose gross total income includes profits and gains from collecting and processing or treating bio-degradable waste.
When it bites — Only when the waste processing is carried out for generating power, producing bio-fertilizers, bio-pesticides or other biological agents, producing bio-gas, or making pellets or briquettes for fuel or organic manure.
What happens — The whole amount of such profits and gains is allowed as a deduction from gross total income for five consecutive tax years.
The exception / carve-out — The five-year clock begins with the tax year in which such business commences and is strictly tied to those four listed output categories; waste activities outside those outputs or beyond five consecutive tax years do not qualify.', 'Example 1 — A firm starts a bio-gas plant by collecting and processing bio-degradable waste in Tax Year 2026-27 and earns Rs. 12,00,000 in profit from that business. Under section 145, the whole Rs. 12,00,000 is deductible for Tax Year 2026-27 and the next four consecutive tax years.', 'ICAI frames section 145 as a targeted deduction for qualifying green businesses and checks the exact five-year window. Students often slip by applying the deduction to ordinary waste trading or miscounting the start year instead of beginning from the tax year of commencement.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (609, 12, 'Sec 147', 'Financial Services Centre.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 147. (1) Where the following assessee has any income of the nature referred to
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
ended on the 31, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '147 OBU/IFSC: whole income deductible; 20 years, or +10 if 10th ended 31-Mar-25.', 167, '147. (1) Where the following assessee has any income of the nature referred to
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
ended on the 31st March, 2025, for further ten consecutive years from', false, null, 'What it does — Provides a full deduction on specified income earned by Offshore Banking Units in Special Economic Zones and units operating in an International Financial Services Centre.
Who it binds — A scheduled bank or foreign-law bank having an Offshore Banking Unit in an SEZ, or a unit of an International Financial Services Centre.
When it bites — When the assessee derives income of the nature referred to in sub-section (3) and claims the deduction across its eligible consecutive tax years.
What happens — The whole amount of such qualifying income is allowed as a deduction from total income; for an SEZ Offshore Banking Unit, the period is twenty consecutive tax years from the relevant tax year, overriding section 80LA of the 1961 Act.
The exception / carve-out — Where a bank''s tenth consecutive year under section 80LA(1) of the 1961 Act ended on 31st March, 2025, it receives a further ten consecutive years rather than a new twenty-year block.', 'Example 1 — A scheduled bank running an Offshore Banking Unit in an SEZ completed its tenth year under section 80LA(1) of the 1961 Act on 31st March, 2025. Under section 147(2)(a)(ii), it can claim the full deduction on qualifying income for a further ten consecutive years starting from Tax Year 2025-26, including Tax Year 2026-27.', 'ICAI tests the interplay between section 147 and legacy section 80LA of the 1961 Act, especially the transitional ten-year extension. A frequent trap is granting a fresh twenty-year period to a unit whose initial ten years already ended on 31st March, 2025.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (610, 12, 'Sec 148', 'Deduction in respect of certain inter-corporate dividends.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 148. (1) If the gross total income of a domestic company in any tax year includes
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
Deduction in respect of income of, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '148 Dividend Pass-through: lower of received or distributed 1 month pre-263(1); no double claim.', 169, '148. (1) If the gross total income of a domestic company in any tax year includes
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
Deduction in respect of income of co-operative societies.', false, null, 'What it does — Prevents cascading taxation on inter-corporate dividends by allowing a domestic company to deduct dividends it receives when it passes them onward as its own dividend distribution.
Who it binds — A domestic company whose gross total income includes dividend income from another domestic company, a foreign company, or a business trust.
When it bites — When the recipient domestic company distributes a dividend at least one month before the due date for filing its return of income under section 263(1).
What happens — A deduction is allowed equal to the dividends received from those three sources, capped at the amount of dividend distributed by the company within that timeline.
The exception / carve-out — Dividends distributed after the one-month cutoff do not support a deduction, and under sub-section (2), once a deduction has been allowed for a distributed dividend amount in any tax year, no deduction for that same amount can be claimed in any other tax year.', 'Example 1 — In Tax Year 2026-27, A Ltd (a domestic company) receives Rs. 8,00,000 dividend from B Ltd (another domestic company) and distributes Rs. 6,00,000 to its shareholders at least one month before its section 263(1) due date. Under section 148, A Ltd gets a deduction of Rs. 6,00,000.', 'ICAI tests the lower-of cap between dividend received and dividend distributed, along with the strict deadline of one month before the return filing due date. Another trap is claiming a second deduction in a later year for the same distributed dividend amount.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (611, 12, 'Sec 149', 'Deduction in respect of income of co-operative societies.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 149. (1) If the gross total income of an assessee, being a co-operative society,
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
(v)	the pr, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '149 Co-op Shield: member activities full deduction; primary produce to Fed/Govt only.', 171, '149. (1) If the gross total income of an assessee, being a co-operative society,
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
ments with any other co-operative society by way of—', false, null, 'What it does — Allows co-operative societies to deduct profits and gains attributable to specified member-focused economic activities from their gross total income.
Who it binds — An assessee that is a co-operative society carrying on activities listed in sub-section (2), including primary societies supplying specified produce raised or grown by members.
When it bites — When the society earns profits from banking or credit facilities to members, cottage industry, marketing members'' agricultural produce, supplying agricultural implements, seeds or livestock to members, processing agricultural produce without power, collective disposal of members'' labour, or fishing and allied activities.
What happens — Under clause (a), the whole amount of business profits attributable to those activities is allowed as a deduction in computing total income.
The exception / carve-out — Under clause (b), primary societies supplying milk, oilseeds, cotton seed, cattle feed, fruits, or vegetables raised by members qualify only when supplying to a federal co-operative society, Government, local authority, Government company under section 2(45) of the Companies Act, 2013, or a statutory corporation.', 'Example 1 — In Tax Year 2026-27, a primary co-operative society supplies milk raised by its members to a Government company engaged in supplying milk to the public. Under section 149(2)(b), the qualifying income is deductible from gross total income in computing total income.', 'ICAI distinguishes between eligible member-based activities and ineligible outside dealings, and tests the buyer restriction for primary societies. A classic trap is allowing the deduction where agricultural produce is processed with the aid of power instead of without power.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (612, 12, 'Sec 150', 'Income-tax Act, 2025 — Section 150', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 150. (1) If the gross total income of an assessee being a federal co-operative, in any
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
tive” as defined in section 3(k)of the Multi-State Co-operative Societies Act, 2002, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '150 Federal Co-op Div: books <= 31-Jan-26, distribute 1 mo pre-263(1), sunset 1-Apr-29.', 173, '150. (1) If the gross total income of an assessee being a federal co-operative, in any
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
than text-books.', false, null, 'What it does — Provides a time-limited deduction to a notified federal co-operative society for dividends earned from company investments and passed on to its members.
Who it binds — A federal co-operative as defined in section 3(k) of the Multi-State Co-operative Societies Act, 2002 and notified by the Central Government.
When it bites — When its gross total income includes dividend income from investments with any company recorded in its books of account on or before 31st January, 2026, and distributed to members at least one month before the return due date under section 263(1).
What happens — A deduction is allowed from such dividend income to the extent it satisfies both the investment cutoff date and the onward distribution deadline.
The exception / carve-out — Investments made or recorded after 31st January, 2026 do not qualify, and under sub-section (2), the entire section ceases to apply to any tax year beginning on or after 1st April, 2029.', 'Example 1 — A notified federal co-operative holds shares recorded in its books on 15th January, 2026. In Tax Year 2026-27, it receives Rs. 5,00,000 dividend and distributes Rs. 4,00,000 to its members at least one month before the section 263(1) due date. Section 150 allows a deduction of Rs. 4,00,000.', 'ICAI tests the dual conditions—the 31st January, 2026 book-entry cutoff and the one-month pre-return distribution rule—along with the sunset date. The common trap is assuming the deduction continues beyond Tax Year 2028-29 or covers post-cutoff investments.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (613, 12, 'Sec 151', 'Deduction in respect of royalty income, etc., of authors of certain books other than text-books.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 151. (1) Where, in the case of an individual, being an author resident in India,
the gross total income includes any income, derived by him in the exercise
of his profession, on account of any lump sum consideration for the assignment or
grant of any of his interests in the copyright of any book being a work of literary,
artistic or scientific nature, or of royalty or copyright fees (whether receivable in
lump sum or otherwise) in respect of such book, there shall, as per and subject to the
provisions of this section, be allowed, in computing the total income of the assessee,
a deduction from such income, computed in the manner specified in sub-section
(2).
(2) The deduction under this section shall be equal to the whole of such income
referred to in sub-section (1), or an amount of ` 3000, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '151 Author: min(qualifying income, 3L); non-lump-sum capped at 15% of book sales.', 175, '151. (1) Where, in the case of an individual, being an author resident in India,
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
deduction under this section.', false, null, 'What it does — Grants a capped deduction to resident authors for royalty, copyright fees, or lump sum consideration earned from qualifying literary, artistic, or scientific books.
Who it binds — An individual who is an author resident in India and earns the income in the exercise of his profession from a qualifying book (other than text-books, as indicated in the heading).
When it bites — When gross total income includes lump sum consideration for assigning or granting copyright interests, or royalty/copyright fees received in lump sum or otherwise.
What happens — The deduction equals the whole of the qualifying income or Rs. 3,00,000, whichever is less, in computing total income.
The exception / carve-out — Where the royalty or copyright fee is not a lump sum consideration in lieu of all rights in the book, any amount before attributable expenses that exceeds 15% of the value of such books sold during the tax year must be ignored for computing the deduction.', 'Example 1 — In Tax Year 2026-27, a resident author receives non-lump-sum royalty of Rs. 2,50,000 on a scientific book whose sales value is Rs. 10,00,000. Under section 151(3), royalty is capped at 15% of sales (Rs. 1,50,000), so the deduction is Rs. 1,50,000 rather than Rs. 2,50,000.', 'ICAI frequently combines the Rs. 3,00,000 overall ceiling with the 15% sales-value cap for non-lump-sum royalties. Students often overlook the 15% cap and deduct the full royalty up to Rs. 3,00,000, or forget that the author must be resident in India.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (614, 12, 'Sec 152', 'Deduction in respect of royalty on patents.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 152. (1) An assessee, being an individual, who is—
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
deduction under this section shall not exceed the amount of royalty , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '152 Patent: Resident patentee, post 1-Apr-03, max 3L; foreign FX in 6 months + cert.', 177, '152. (1) An assessee, being an individual, who is—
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
Deduction for interest on deposits.', false, null, 'What it does — Provides a capped deduction to resident patentees for royalty income earned from patents registered under the Patents Act, 1970.
Who it binds — An individual who is resident in India, is a patentee, and earns royalty income included in gross total income.
When it bites — Only for a patent registered on or after 1st April, 2003 under the Patents Act, 1970, and subject to furnishing the prescribed certificate along with the return of income.
What happens — The deduction allowed is the whole of the qualifying royalty income or Rs. 3,00,000, whichever is less, and no double deduction is allowed for the same income.
The exception / carve-out — For a compulsory licence under the Patents Act, 1970, eligible royalty cannot exceed the amount settled by the Controller. For foreign-source royalty, only the sum brought into India in convertible foreign exchange within six months from the end of the tax year (or extended period allowed by the competent authority under section 151(8)(c)) qualifies, backed by a prescribed certificate.', 'Example 1 — A resident individual patentee earns Rs. 4,20,000 royalty in Tax Year 2026-27 from an Indian patent registered in 2018 and files the prescribed certificate with his return. Under section 152, his deduction is restricted to Rs. 3,00,000.', 'ICAI tests the registration date cutoff (on or after 1st April, 2003), the Rs. 3,00,000 cap, the Controller limit for compulsory licences, and the six-month foreign exchange repatriation rule. Missing the prescribed certificate condition disqualifies the deduction entirely.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (615, 12, 'Sec 154', 'Deduction in case of a person with disability.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 154.	(1) An individual, being resident in India, who is certified by a medical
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
(c)	the certifica, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '154 Disability: Flat 75K / 1.25L (severe) for resident; renew expired cert.', 179, '154.	(1) An individual, being resident in India, who is certified by a medical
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
Rebate to be allowed in computing income-tax.', false, null, 'What it does — Grants a flat deduction in computing total income to a resident individual certified as having a disability or severe disability.
Who it binds — An individual who is resident in India and certified by a medical authority at any time during the tax year as a person with disability or severe disability (definitions as in section 127).
When it bites — When the assessee claims the deduction while filing the return of income under section 263 and furnishes a copy of the medical authority''s certificate in the prescribed form and manner.
What happens — A flat deduction of Rs. 75,000 is allowed for a person with disability, and Rs. 1,25,000 for a person with severe disability, regardless of actual medical expenditure.
The exception / carve-out — If the certificate requires reassessment after a stipulated period, no deduction is allowed for any tax year after the year in which the certificate expires unless a fresh disability certificate is obtained and furnished along with the return.', 'Example 1 — A resident individual obtains a valid medical authority certificate in Tax Year 2026-27 certifying severe disability and submits it with her return under section 263. Under section 154, she claims a flat deduction of Rs. 1,25,000.', 'ICAI tests the exact flat amounts—Rs. 75,000 versus Rs. 1,25,000—and checks residency and certificate expiry rules. A common trap is prorating the deduction when certified mid-year or continuing the claim after a temporary certificate expires without renewal.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (616, 34, 'Sec 199', 'Tax on income of certain manufacturing domestic companies.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 199. (1) Irrespective of anything contained in this Act, but subject to the provisions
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
(A)	section , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '199 Mfg Co: 25%, reg >=1-Mar-16, no withdrawal except to Sec 200.', 196, '199. (1) Irrespective of anything contained in this Act, but subject to the provisions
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
Tax on income of certain domestic companies.', false, null, 'What it does — Offers an optional concessional income-tax rate of 25% to newly set-up manufacturing domestic companies that forego specified deductions and carried-forward losses.
Who it binds — A domestic company set up and registered on or after 1st March, 2016 and engaged solely in manufacturing or producing any article or thing (plus related research or distribution).
When it bites — When the company exercises the option in the prescribed manner on or before the due date under section 263(1) for furnishing its first return of income.
What happens — Tax is computed at 25% on total income computed without deductions under section 45(2), 47(1)(b), Chapter VIII-C (other than section 146), or sections in section 205(1)(a) to (g), and without set-off of carried-forward losses attributable to those deductions. Such barred losses are deemed given full effect.
The exception / carve-out — Once exercised, the option applies to subsequent years and cannot be withdrawn, except where the company exercises the option under section 200.', 'Example 1 — A domestic manufacturing company incorporated in 2018 timely exercised the section 199 option. For Tax Year 2026-27, it computes total income without disallowed deductions under Chapter VIII-C (keeping section 146 if eligible) and pays tax at 25%.', 'ICAI tests the eligibility conditions—incorporation on or after 1st March, 2016 and exclusive manufacturing business—plus the list of barred deductions (noting section 146 survives). Students often miss that withdrawal is barred unless moving to section 200.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (617, 34, 'Sec 200', 'Tax on income of certain domestic companies.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 200. (1) Irrespective of anything contained in this Act but subject to the provisions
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
(c)	without set off of any loss or allowance for unabsorb, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '200 Domestic Co: 22%; keep 146, 148 (& 147 IFSC); fail once = out forever.', 198, '200. (1) Irrespective of anything contained in this Act but subject to the provisions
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
Tax on income of new manufacturing domestic companies.', false, null, 'What it does — Provides an optional concessional income-tax rate of 22% to any domestic company that computes total income without specified deductions, attributable losses, or unabsorbed depreciation.
Who it binds — Any domestic company opting into this regime in the prescribed manner on or before the section 263(1) return due date.
When it bites — For any tax year in which the option is valid and all sub-section (1) computation conditions are satisfied.
What happens — Total income is taxed at 22% without deductions under section 45(2), 47(1)(b), Chapter VIII (other than sections 146 or 148), or section 205(1)(a) to (g), and without setting off earlier-year losses or depreciation (including section 116 deemed amounts) attributable to those deductions. Barred losses and depreciation are deemed given full effect.
The exception / carve-out — If the company fails to satisfy sub-section (1) requirements in any tax year, the option becomes invalid for that year and all subsequent years. A Unit in an IFSC exercising the option may still claim the section 147 deduction on meeting its conditions.', 'Example 1 — In Tax Year 2026-27, a domestic company opting under section 200 earns inter-corporate dividends eligible under section 148. Because sections 146 and 148 are carved out from the disallowance list, it may still claim section 148 and pay tax at 22% on the remaining total income.', 'ICAI tests which deductions survive under section 200—specifically sections 146 and 148, plus section 147 for IFSC units—versus those barred. Another trap is forgetting that violating the conditions permanently invalidates the option for that year and subsequent years.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (618, 34, 'Sec 395', 'Certificates.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 395. (1) Where tax is required to be deducted on any income or sum under this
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
the case may be, till its vali, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '395 Certs: (1) Payee gets lower/nil rate; (2) Payer asks AO for NR taxable slice.', 200, '395. (1) Where tax is required to be deducted on any income or sum under this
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
may be prescribed; and', false, null, 'What it does — Enables payees to obtain lower-deduction or nil-deduction TDS certificates, and payers to seek determination of the taxable proportion of certain non-resident sums.
Who it binds — Any payee facing TDS under this Chapter, and any person responsible for paying a non-resident a sum covered by section 393(2) (Table: Sl. No. 17), along with the Assessing Officer.
When it bites — When a payee applies claiming total income justifies a lower or nil rate, or when a payer believes the entire non-resident payment is not chargeable to tax in the recipient''s hands.
What happens — On satisfaction, the Assessing Officer issues an appropriate certificate under clause (b) or sub-section (6); the payer must then deduct tax at the certificate rate (or nil) for the period of its validity. For non-resident sums, the payer applies to the Assessing Officer to determine the appropriate chargeable proportion.
The exception / carve-out — Without a valid certificate, the payer must deduct at the regular Chapter rate; the concessional or nil rate applies strictly while the certificate remains valid.', 'Example 1 — Before receiving a Tax Year 2026-27 payment subject to TDS, a payee applies under section 395(1) and receives a certificate allowing 2% deduction for that tax year. The payer must deduct tax at 2%—not the standard rate—while the certificate stays valid.', 'ICAI distinguishes sub-section (1) (payee applies for lower/nil TDS certificate) from sub-section (2) (payer applies to determine the chargeable proportion for non-resident payments). The trap is letting a payer unilaterally deduct less without an Assessing Officer certificate in force.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (619, 34, 'Sec 396', 'Tax deducted is income received.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 396. The following sums shall be deemed as income received for the purposes of
computing the income of an assessee—
(a)	sums deducted under this Chapter; and, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 202, '396. The following sums shall be deemed as income received for the purposes of
computing the income of an assessee—
(a)	sums deducted under this Chapter; and', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (620, 34, 'Sec 397', 'Compliance and reporting.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 397. (1)(a) Every person deducting or collecting tax shall apply for allotment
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
(ii)	a person referred to in section 393(4) [Table: Sl. No. , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '397 TAN & PAN: Missing PAN = 5% (8(ii)/(v)) or 20% others; check 1(c) TAN exemptions.', 204, '397. (1)(a) Every person deducting or collecting tax shall apply for allotment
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Sets core TDS/TCS compliance rules on TAN allotment, quoting TAN, mandatory PAN furnishing, and higher deduction rates for missing PAN.
Who it binds — Every deductor or collector, and every person receiving sums subject to TDS or paying sums subject to TCS.
When it bites — When an entity deducts/collects tax without a TAN, or a payee/payer fails to furnish a valid PAN.
What happens — The deductor/collector must apply for TAN and quote it on challans, statements, and certificates. Missing valid PAN triggers TDS at the higher of the Act''s rate, rates in force, or 5% for section 393(1) Sl. No. 8(ii) or 8(v) and 20% in other cases.
The exception / carve-out — Sub-section (1)(c) exempts TAN for section 393(1) Sl. No. 2(i), 3(i), or 6(ii), VDA transfers under Sl. No. 8(vi) by specified persons, resident Individual/HUF immovable property payments under section 393(2) Sl. No. 17, and notified persons.', 'Example 1 — In Tax Year 2026-27, a resident seller receives payment for purchase of goods under section 393(1) Sl. No. 8(ii) without furnishing a valid PAN. Under section 397(2)(b), the buyer deducts TDS at 5% (the higher rate for that entry) instead of 20%.', 'ICAI tests two high-frequency traps: quoting 20% flat for missing PAN on goods purchases under Sl. No. 8(ii) or 8(v) instead of 5%, and requiring a TAN in transactions specifically carved out under section 397(1)(c).', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (621, 34, 'Sec 399', 'Processing of TDS/TCS statements.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 399. (1) All statements of tax deducted at source or tax collected at source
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
amount computed under clauses (b) and (c) ag, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '399 Processing: Arith/apparent errors + interest + 427 fee; intimation <= 1 yr from TY end.', 206, '399. (1) All statements of tax deducted at source or tax collected at source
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
Power of Central Government to relax provisions of this Chapter.', false, null, 'What it does — Authorizes automated processing of TDS and TCS statements, including correction statements, to compute tax, interest, fees, demands, and refunds.
Who it binds — Every deductor or collector filing a TDS or TCS statement (original or correction) and the tax administration.
When it bites — Whenever a TDS or TCS statement is filed and processed centrally under any Board scheme.
What happens — Statements are adjusted for any arithmetical error or incorrect claim apparent from information in the statement. Interest is computed on amounts reflected in the statement, and any fee under section 427(1) and (2) is added. After adjusting amounts paid under section 397(3), 398, 427(1)/(2), or otherwise, an intimation specifies the net payable or refund due, and refunds are granted.
The exception / carve-out — Adjustments are restricted to arithmetical errors and apparent incorrect claims; no roving inquiry occurs at processing stage. Under sub-section (2), the intimation must be sent within one year from the end of the tax year in which the statement is filed.', 'Example 1 — A deductor files a TDS statement during Tax Year 2026-27 containing an arithmetical error. Under section 399, the statement is processed with interest and any section 427 fee adjusted against amounts already paid, and the intimation must be sent by 31st March, 2028.', 'ICAI focuses on the permissible scope of adjustments (arithmetical errors and apparent incorrect claims only) and the exact intimation deadline—one year from the end of the tax year in which the statement is filed, not from the due date of filing.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (622, 34, 'Sec 400', 'Power of Central Government to relax provisions of this Chapter.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 400. (1) The Central Government may, by notification provide that deduction or
collection of tax shall not be made or is to be made at such lower rate, from
such payment or receipt and in respect of such person or class of persons., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 208, '400. (1) The Central Government may, by notification provide that deduction or
collection of tax shall not be made or is to be made at such lower rate, from
such payment or receipt and in respect of such person or class of persons.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (623, 34, 'Sec 401', 'Bar against direct demand on assessee.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 401.	Where tax is deductible at the source under this Chapter, the assessee
shall not be called upon to pay the tax himself to the extent to which tax
has been deducted from that income.
Interpretation., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 210, '401.	Where tax is deductible at the source under this Chapter, the assessee
shall not be called upon to pay the tax himself to the extent to which tax
has been deducted from that income.
Interpretation.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (624, 34, 'Sec 402', 'Interpretation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 402. For the purposes of this Chapter,—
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
(b)in respect of r, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '402 Defs: Agri land flips (3(i) excludes urban, 3(iii) includes); wrong rate = apparent claim.', 212, '402. For the purposes of this Chapter,—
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
1999 (42 of 1999) to deal in foreign exchange or foreign security;', false, null, 'What it does — Supplies key definitions governing the TDS and TCS Chapter so terms apply consistently across specific table entries and processing rules.
Who it binds — Deductors, collectors, payees, and authorities interpreting provisions within this Chapter.
When it bites — Whenever Chapter terms—specifically Administrator, agricultural land, an incorrect claim apparent from any information in the statement, or authorised dealer—must be applied.
What happens — Administrator follows section 2(a) of the Unit Trust of India (Transfer of Undertaking and Repeal) Act, 2002; authorised dealer refers to an RBI-authorised FEMA 1999 section 10(1) person; and an incorrect claim apparent means an entry inconsistent with another entry in the statement or a TDS/TCS rate not matching the Act.
The exception / carve-out — Agricultural land carries a split definition: for section 393(1) Table Sl. No. 3(i) it excludes urban land referred to in section 2(22)(iii), whereas for Table Sl. No. 3(iii) it includes land situated in any area referred to in section 2(22)(iii).', 'Example 1 — While processing a Tax Year 2026-27 TDS statement, the CPC sees a deduction rate lower than the statutory rate under the Act. Under section 402(3)(b), that entry is treated as an incorrect claim apparent from information in the statement and can be adjusted under section 399.', 'ICAI tests the dual definition of agricultural land—excluded urban areas for Sl. No. 3(i) versus included urban areas for Sl. No. 3(iii)—and the two limbs defining an apparent incorrect claim during statement processing.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (625, 34, 'Sec 404', 'Conditions of liability to pay advance tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 404. Advance tax shall be payable by the assessee during a financial year, where
the amount of such tax payable during that year, as computed under this Part,
is Rs. 10,000 or more.
Computation of advance tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', null, 214, '404. Advance tax shall be payable by the assessee during a financial year, where
the amount of such tax payable during that year, as computed under this Part,
is Rs. 10,000 or more.
Computation of advance tax.', false, null, null, null, null, '2026-12-04 16:15:38', '2026-12-04 16:15:38'),
  (626, 34, 'Sec 405', 'Computation of advance tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 405.	(1) The amount of advance tax payable by an assessee under section 404,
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
under this Act , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '405 Formula: A = B (tax on specified sum) - C (TDS/TCS on included income).', 216, '405.	(1) The amount of advance tax payable by an assessee under section 404,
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
specified sum; and', false, null, 'What it does — Prescribes the statutory formula for computing advance tax payable by an assessee during a financial year.
Who it binds — Any assessee liable to pay advance tax under section 404, whether paying voluntarily under section 406 or pursuant to an Assessing Officer''s order under section 407.
When it bites — Whenever advance tax liability is calculated for self-payment or official order instalments.
What happens — Advance tax equals A = B minus C, where B is income-tax calculated at rates in force on the specified sum (as defined in section 406 or 407), and C is income-tax deductible or collectible at source during that financial year under any provision of the Act from any income.
The exception / carve-out — The TDS/TCS credit under C is allowable only where the underlying income is computed before any admissible deduction under the Act and has actually been taken into account in computing the specified sum; TDS on excluded income cannot reduce B.', 'Example 1 — In Tax Year 2026-27, an assessee estimates tax on current income (B) at Rs. 1,40,000, and TDS deductible on income included in that estimate (C) is Rs. 35,000. Under section 405, advance tax payable (A) is Rs. 1,05,000.', 'ICAI tests whether students properly link C (TDS/TCS) to income actually included in the specified sum before admissible deductions. The trap is subtracting TDS/TCS relating to income omitted from the advance tax estimate.', '2026-12-04 16:15:38', '2026-12-22 13:48:09'),
  (627, 34, 'Sec 406', 'Payment of advance tax by assessee on his own accord.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 406. (1) Every person, who is liable to pay advance tax under section 404
(whether or not he has been previously assessed by way of regular assessment)
shall, on his own accord, pay advance tax on the specified sum, calculated in the
manner laid down in section 405, at the appropriate percentage, on or before the
due date of each instalment, as specified in section 408.
(2) A person who pays any instalment or instalments of advance tax under sub-sec­
tion (1), may increase or reduce the amount of advance tax payable in the remain­
ing instalment or instalments to accord with specified sum and the advance tax
payable thereon, and make payment of the said tax in the remaining instalment or
instalments accordingly.
(3) For the purposes of this section, the expression “specified sum” means cur, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '406 Self-pay: New or old taxpayer, pay per 408; revise up/down in later instalments.', 218, '406. (1) Every person, who is liable to pay advance tax under section 404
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
Payment of advance tax by assessee in pursuance of order of Assessing Officer.', false, null, 'What it does — Mandates voluntary self-estimation and payment of advance tax instalments without waiting for any notice or order from the Assessing Officer.
Who it binds — Every person liable to pay advance tax under section 404, whether or not previously assessed by way of regular assessment.
When it bites — On or before each instalment due date prescribed under section 408 during the financial year.
What happens — The assessee computes advance tax on his own estimated current income (the specified sum) using the section 405 formula and pays the applicable percentage on or before each due date.
The exception / carve-out — Under sub-section (2), after paying any instalment, the assessee is permitted to revise—either increase or reduce—the advance tax payable in the remaining instalments so that total payments align with the updated estimate of current income; there is no need to re-file an intimation with the officer for voluntary adjustments.', 'Example 1 — A first-time earner liable for advance tax in Tax Year 2026-27 pays the June instalment on an initial estimate. In September, profits rise, so under section 406(2) she increases her remaining instalments to match her revised current-income estimate without needing an AO order.', 'ICAI checks two misconceptions: thinking a first-time taxpayer not previously assessed is exempt from voluntary advance tax, and thinking early-year estimates cannot be revised upward or downward in later instalments.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (628, 34, 'Sec 407', 'Payment of advance tax by assessee in pursuance of order of Assessing Officer.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 407. (1) Where a person has already been assessed for the total income of any tax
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
  (629, 34, 'Sec 409', 'When assessee is deemed to be in default.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 409. A person shall be deemed to be an assessee in default, if such person—
(a)	does not pay on the date specified in section 408, any instalment of the
advance tax that he is required to pay by an order of the Assessing Officer
under section 407(1) and (4); or
(b)	does not send to the Assessing Officer an intimation under section
407(8) on or before the date on which any such instalment as is not paid
becomes due; or
(c)	does not pay on the basis of his estimate of his current income, the ad­
vance tax payable by him under section 407(9),
in respect of such instalment or instalments.
Credit for advance tax., null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '409 Default: Miss 407(1)/(4) pay, miss 407(8) intimation, or miss 407(9) estimate pay.', 222, '409. A person shall be deemed to be an assessee in default, if such person—
(a)	does not pay on the date specified in section 408, any instalment of the
advance tax that he is required to pay by an order of the Assessing Officer
under section 407(1) and (4); or
(b)	does not send to the Assessing Officer an intimation under section
407(8) on or before the date on which any such instalment as is not paid
becomes due; or
(c)	does not pay on the basis of his estimate of his current income, the ad­
vance tax payable by him under section 407(9),
in respect of such instalment or instalments.
Credit for advance tax.', false, null, 'What it does — Specifies the exact circumstances in which an assessee is deemed to be an assessee in default for advance tax purposes.
Who it binds — Persons subject to an advance tax order issued by the Assessing Officer under section 407(1) and (4), or required to act under section 407(8) or (9).
When it bites — When an instalment due under section 408 passes without the required payment or intimation.
What happens — The person is deemed an assessee in default with respect to the unpaid instalment(s) if they: (a) fail to pay any instalment ordered by the Assessing Officer under section 407(1) and (4); (b) fail to send an intimation to the Assessing Officer under section 407(8) on or before the due date of the unpaid instalment; or (c) fail to pay advance tax on their own current-income estimate under section 407(9).
The exception / carve-out — Default status attaches only to the specific instalment or instalments where the failure occurs, rather than automatically invalidating compliant instalments paid on time.', 'Example 1 — An Assessing Officer passes an advance tax order under section 407(1) for Tax Year 2026-27, and the assessee neither pays the 15th September instalment nor sends an intimation under section 407(8) by that date. Under section 409, the assessee is deemed in default for that instalment.', 'ICAI frames MCQs distinguishing ordinary interest-bearing shortfalls from formal assessee-in-default status under section 409. The key trap is assuming default arises only on non-payment, forgetting that omitting the section 407(8) intimation by the due date also triggers default.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (630, 34, 'Sec 410', 'Credit for advance tax.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 410. Any sum, other than a penalty or interest, paid by or recovered from an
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
  (631, 35, 'Sec 261', 'Interpretation.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 261. For the purposes of this Part,—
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
(d)	“competent authority” me, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '261 Defs: VDA=asset; Cloud=computer; Approving >=CIT; Competent adds JD/JC.', 3, '261. For the purposes of this Part,—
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
Permanent Account Number.', false, null, 'What it does — Defines core authority and search-execution terms used across this Part of the Income-tax Act, 2025.
Who it binds — Income-tax authorities, authorised officers, and taxpayers involved in proceedings governed by this Part.
When it bites — Whenever statutory notices, search warrants, requisitions, or digital-data inspections require identifying the exact authority, asset scope, or conclusion date.
What happens — Defines approving authority (PDG/DG, PCC/CC, PD/Director, PCIT/CIT), competent authority (same ranks plus JD/Addl. Director and JC/Addl. Commissioner), and authorised officer (JD/Addl. D, JC/Addl. C, AD/DD, AC/DC, ITO, TRO). Expands asset to include money, bullion, jewellery, virtual digital asset, or valuable articles in physical or virtual form. Computer system covers networks, communication devices, storage devices, remote servers, cloud servers, and virtual digital space.
The exception / carve-out — Execution date means conclusion date in the last panchnama for a search, or actual receipt date of books, documents, computer system, or assets by the requisitioning officer for a requisition under section 248.', 'Example 1 — During a Tax Year 2026-27 search, officers examine cloud-stored records and virtual digital assets across two premises, drawing the final panchnama on 14th November, 2026. Under section 261, cloud storage counts as a computer system, VDAs count as assets, and 14th November, 2026 is the execution date.', 'ICAI tests which authorities appear in approving authority versus competent authority (JD/JC ranks are in competent authority but not approving authority), and checks digital updates covering VDAs and cloud servers alongside the last-panchnama execution rule.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (632, 35, 'Sec 264', 'Scheme for submission of returns through tax return preparers.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 264. (1) The Board may make a Scheme for furnishing returns of income through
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
company or a person, whose accounts are re, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '264 TRP: No companies, no audit cases; no employees or 515(3)(a)(ii) as TRPs.', 5, '264. (1) The Board may make a Scheme for furnishing returns of income through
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
Return by whom to be verified.', false, null, 'What it does — Empowers the Board to notify a Scheme allowing eligible taxpayers to prepare and furnish returns of income through authorised Tax Return Preparers (TRPs).
Who it binds — The Board (issuing the notification as per section 534), authorised Tax Return Preparers, and the specified class or classes of persons opting to use them.
When it bites — Whenever the Board notifies such a Scheme, which may operate irrespective of provisions of section 263.
What happens — Eligible taxpayers within the specified class can prepare and submit their income-tax returns through an individual authorised under the Scheme as a Tax Return Preparer.
The exception / carve-out — A company, and any person whose accounts require audit under section 63 or any other law, are excluded from the specified class. Additionally, a person referred to in section 515(3)(a)(ii) and an employee of the specified class of persons cannot act as a Tax Return Preparer under the Scheme.', 'Example 1 — For Tax Year 2026-27, a small resident individual not subject to audit under section 63 or any other law files his return through an authorised TRP. A company or a business requiring section 63 audit cannot use a TRP under section 264.', 'ICAI tests the dual exclusions under section 264: who cannot file through a TRP (companies and persons required to have accounts subject to audit under section 63 or another law) and who cannot become a TRP (employees of the taxpayer or section 515(3)(a)(ii) persons).', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (633, 35, 'Sec 265', 'Return by whom to be verified.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 265. The return of income under section 263 required to be furnished by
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
  (634, 35, 'Sec 266', 'Self-assessment.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 266. (1) Where, after taking into account the amounts referred to in sub-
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
(d)	any relief of tax or deduction of tax, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '266 Self-Assessment: Pay pre-filing; shortfall order = Fee -> Interest -> Tax.', 9, '266. (1) Where, after taking into account the amounts referred to in sub-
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
amount by which the advance tax paid falls short of the assessed tax.', false, null, 'What it does — Requires an assessee to settle any remaining tax, interest, and fee before filing a return of income and sets the adjustment order when payment falls short (self-assessment tax).
Who it binds — Every assessee required to furnish a return under section 263, 268, 280, or 294 where tax remains payable after allowable credits.
When it bites — Before furnishing the return of income for the tax year.
What happens — After deducting tax already paid, TDS/TCS, reliefs under sections 157, 159(1)/(2), and 160, tax credits under section 206, and section 391(2) items, the assessee must pay the balance tax plus any interest and fee for filing delay or advance-tax default, attaching proof of payment to the return. Interest under section 423 is computed on declared-income tax less advance tax, TDS/TCS, and specified reliefs.
The exception / carve-out — Under sub-section (3), if the payment falls short of the aggregate tax, interest, and fee, it is adjusted first toward fee, then toward interest, and only the remaining balance toward tax.', 'Example 1 — Before filing his Tax Year 2026-27 return, an assessee owes Rs. 5,000 fee, Rs. 3,000 interest, and Rs. 20,000 tax, but pays only Rs. 12,000. Under section 266(3), Rs. 5,000 clears fee, Rs. 3,000 clears interest, and Rs. 4,000 adjusts against tax, leaving Rs. 16,000 tax unpaid.', 'ICAI repeatedly tests the mandatory shortfall appropriation order in sub-section (3): fee first, interest second, tax last. Students often mistakenly adjust partial payments against principal tax first, miscalculating remaining interest exposure.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (635, 35, 'Sec 267', 'Tax on updated return.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 267. (1) Where no return of income under section 263(1) or (4) has been furnished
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
(2) The amounts referred to in sub-s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '267 Updated Return: Credit AT & TDS, then pay Tax + Addl Tax + Interest + Fee pre-filing.', 11, '267. (1) Where no return of income under section 263(1) or (4) has been furnished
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
(b)	any tax deducted or collected at source;', false, null, 'What it does — Governs payment of tax, interest, fee, and additional income-tax before furnishing an updated return under section 263(6) where no original or belated return was filed.
Who it binds — Any assessee who has not furnished a return under section 263(1) or (4) and chooses to file an updated return under section 263(6).
When it bites — Before submitting the updated return of income when tax is payable after considering credits in sub-section (2).
What happens — After factoring in advance tax already paid and TDS/TCS under sub-section (2), the assessee must pay the balance tax together with applicable interest and fee for return-filing delay or advance-tax default, plus additional income-tax computed under sub-section (5). Proof of payment of all four components must accompany the updated return.
The exception / carve-out — An updated return under this rule cannot be validly furnished without upfront payment and proof of tax, additional income-tax, interest, and fee; advance tax and TDS/TCS are credited first against the payable base.', 'Example 1 — A taxpayer who skipped filing under section 263(1) and (4) for a prior year files an updated return under section 263(6) during Tax Year 2026-27. After crediting advance tax and TDS, he pays the net tax, interest, fee, and section 267(5) additional income-tax and attaches proof before filing.', 'ICAI tests that updated returns require full upfront payment of all four items—tax, additional income-tax, interest, and fee—with proof attached to the return. A common trap is omitting the additional income-tax or forgetting to credit advance tax and TDS/TCS first.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (636, 35, 'Sec 268', 'Inquiry before assessment.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 268. (1) For the purpose of making an assessment under this Act, the Assessing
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
(, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '268 Inquiry: Max 3 yrs old accounts; JC prior ok for unrecorded assets/liabilities.', 13, '268. (1) For the purpose of making an assessment under this Act, the Assessing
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
Estimation of value of assets by Valuation Officer.', false, null, 'What it does — Authorizes the Assessing Officer to issue pre-assessment inquiry notices seeking a return, accounts, documents, or duly attested written information.
Who it binds — Any person who filed a section 263 return or whose section 263(1) deadline has expired.
When it bites — Before assessment, or under sub-section (1)(a) when no return was filed within section 263(1) or before the end of the succeeding financial year.
What happens — The notice may require a return (also servable by a prescribed authority), accounts or documents, or written information including a statement of all assets and liabilities (recorded or unrecorded). The officer may also make necessary inquiries under sub-section (4).
The exception / carve-out — Under sub-section (2), the officer needs prior Joint Commissioner approval before requiring a statement of assets and liabilities not in the accounts, and cannot demand accounts from more than three years prior to the relevant tax year.', 'Example 1 — During a Tax Year 2026-27 inquiry, an Assessing Officer issues a section 268 notice asking for accounts from four years before the tax year and a list of unrecorded assets without Joint Commissioner approval. Both demands exceed the limits in section 268(2).', 'ICAI frequently tests the two hard guardrails in section 268(2): the three-year look-back ceiling on demanding past accounts, and the mandatory prior approval of the Joint Commissioner before asking for a statement of off-books assets and liabilities.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (637, 35, 'Sec 269', 'Estimation of value of assets by Valuation Officer.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 269. (1) The Assessing Officer may, for the purposes of assessment or reassessment,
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
(i)	enter any land within the limits , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '269 Valuation Ref: No need to reject books; enter premises only with consent.', 15, '269. (1) The Assessing Officer may, for the purposes of assessment or reassessment,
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
Assessment.', false, null, 'What it does — Empowers the Assessing Officer to refer any asset, property, or investment to a Valuation Officer to estimate its value, including fair market value, during assessment or reassessment.
Who it binds — The Assessing Officer, the Valuation Officer (and any authorized engineer, overseer, surveyor, or assessor), and the person owning, occupying, or possessing the asset or premises.
When it bites — Whenever an assessment or reassessment is underway and the Assessing Officer seeks an independent valuation report.
What happens — The Valuation Officer may enter relevant land, building, or place at reasonable prescribed times, inspect the asset or relevant books and records, and require the person in charge to provide necessary facilities to survey, inspect, and estimate value, submitting a report copy to the Assessing Officer.
The exception / carve-out — Under sub-section (2), the officer can make a reference whether or not satisfied about the correctness or completeness of accounts. However, under sub-section (3)(c), entry into occupied premises or inspection of the asset requires the consent of the person in charge, occupation, or possession.', 'Example 1 — While assessing Tax Year 2026-27, an Assessing Officer doubts the reported cost of a building even without rejecting the books and refers it under section 269 to a Valuation Officer. The Valuation Officer must obtain the occupant''s consent before entering the building to inspect it.', 'ICAI tests sub-section (2): the Assessing Officer does not need to reject books of account as incorrect or incomplete before referring a matter to a Valuation Officer. Students also overlook the requirement of occupant consent for physical entry and inspection.', '2026-12-04 16:15:38', '2026-12-22 13:48:10'),
  (638, 35, 'Sec 270', 'Assessment of Return of Income.', 'Income-tax Act, 2025', 'Tax Year 2026-27 (May 2027)', null, 270. (1) Where a return has been made under section 263, or in response to a notice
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
the audit report , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '270 Processing: 6 adjustments (arith, apparent, prior-yr, late loss, audit-rpt, late VIII-C) + prior notice.', 17, '270. (1) Where a return has been made under section 263, or in response to a notice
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
and thereafter the intimation under sub-section (1)(d) shall be sent.', false, null, 'What it does — Sets summary processing rules for returns filed under section 263 or a section 268(1) notice, determining final tax payable or refund due.
Who it binds — Every assessee whose return is processed and the tax administration.
When it bites — Whenever a return under section 263 or section 268(1) is processed.
What happens — Income or loss is adjusted for: arithmetical errors; apparent incorrect claims; prescribed inconsistencies with preceding-year returns; loss set-off disallowance if filed past section 263(1) due date; audit-report expenditure disallowances or income additions omitted from the return; and Chapter VIII-C deduction disallowance if filed late. Tax, interest, and fee are computed; TDS, TCS, advance tax, Chapter IX relief, self-assessment tax, and other payments are credited; an intimation issues; and refunds are granted.
The exception / carve-out — Under sub-section (2), a prior communication must be given to the assessee before making any adjustment under sub-section (1)(a).', 'Example 1 — A taxpayer files her Tax Year 2026-27 return after the section 263(1) due date claiming a Chapter VIII-C deduction and a brought-forward loss set-off. Under section 270(1)(a), CPC sends a prior communication proposing to disallow those claims before issuing the intimation.', 'ICAI tests the exact six permissible adjustments under section 270(1)(a), especially audit-report mismatches and late-return disallowances of losses and Chapter VIII-C deductions. Another classic trap is forgetting the mandatory prior communication to the assessee before applying adjustments.', '2026-12-04 16:15:38', '2026-12-25 18:54:33'),
  (639, 7, 'Sec 1', 'Short title, extent and commencement', 'CGST Act, 2017', '2026-27', null, '1. The Act may be called the Central Goods and Services Tax Act, 2017.
2. The Act extends to the whole of India.
3. The Act comes into force on such date as the Central Government may appoint, by notification in the Official Gazette.
4. Different dates may be appointed for different provisions of the Act.
5. A reference in any provision to the commencement of the Act is construed as a reference to the coming into force of that provision.
6. The words ''except the State of Jammu and Kashmir'' were omitted by the Central Goods and Services Tax (Extension to Jammu and Kashmir) Act, 2017 (No. 26 of 2017), brought into force w.e.f. 8th July, 2017.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 1 CGST = Whole of India (J&K added w.e.f. 8 July 2017); staggered commencement dates allowed!', 3, '*Section 1. Short title, extent and commencement.-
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
Example 2 - The footnotes to the section record that the words ''except the State of Jammu and Kashmir'' were omitted by the Central Goods and Services Tax (Extension to Jammu and Kashmir) Act, 2017 (No. 26 of 2017), brought into force w.e.f. 8th July, 2017, and that the earlier CGST (Extension to Jammu and Kashmir) Ordinance, 2017 was repealed w.e.f. the same date, with anything done or any action taken under the Ordinance deemed to have been done or taken under the corresponding provisions of the Act.', 'ICAI asks you to note the short title, the extent and the date of commencement, then apply the proviso to facts. The trap is treating the reference to commencement as one single date when different provisions may be notified on different dates, and overlooking that the Jammu and Kashmir carve-out has since been removed.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (640, 7, 'Sec 2', 'Definitions', 'CGST Act, 2017', '2026-27', null, '1. The definitions apply throughout the Act, unless the context otherwise requires.
2. Some terms borrow their meaning from other statutes: actionable claim from section 3 of the Transfer of Property Act, 1882, associated enterprises from section 92A of the Income-tax Act, 1961 [succeeded by Income-tax Act, 2025 w.e.f. 1-4-2026], cess from the Goods and Services Tax (Compensation to States) Act, and chartered accountant from the Chartered Accountants Act, 1949.
3. Adjudicating authority means any authority appointed or authorised to pass an order or decision under the Act, but does not include the Central Board of Indirect Taxes and Customs, the Revisional Authority, the Authority for Advance Ruling, the Appellate Authority for Advance Ruling, the National Appellate Authority for Advance Ruling, the Appellate Authority, the Appellate Tribunal and the authority referred to in sub-section (2) of section 171.
4. Aggregate turnover covers taxable supplies other than inward supplies on which tax is payable on reverse charge, exempt supplies, exports of goods or services, and inter-State supplies of persons having the same Permanent Account Number, computed on an all-India basis and excluding central tax, State tax, Union territory tax, integrated tax and cess.
5. Address of delivery is the address of the recipient indicated on the tax invoice, while address on record is the address of the recipient as available in the records of the supplier.
6. Assessment covers self-assessment, re-assessment, provisional assessment, summary assessment and best judgment assessment.
7. Business is an inclusive list that includes trade, commerce, manufacture, profession, vocation, adventure, wager or any similar activity whether or not for a pecuniary benefit, and also ancillary activities, club facilities to members, admission for a consideration, and activities of a race club including a totalisator or a licence to a book maker.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 2: PAN-India Aggregate Turnover excludes RCM inward & GST/Cess; Adjudicating Authority excludes Board/AAAR/Tribunal/GSTAT!', 5, '*Section 2. Definitions.-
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
Example 2 - The supplier''s records show the recipient''s address as 18 Ring Road, but the tax invoice issued to the recipient carries 22 Park Street as the address of delivery. Address of delivery is 22 Park Street, since it is the address indicated on the tax invoice, and address on record is 18 Ring Road, since it is the address available in the records of the supplier.', 'ICAI uses the definitions to test whether a fact pattern fits a defined term, most often aggregate turnover for registration. The trap is computing aggregate turnover tax-inclusive, adding reverse-charge inward supplies, counting inter-State supplies to persons with different Permanent Account Numbers, and reading the two address definitions as one.', '2026-12-04 16:38:50', '2026-12-25 18:54:33'),
  (641, 7, 'Sec 3', 'Officers under this Act', 'CGST Act, 2017', '2026-27', null, '1. The Government appoints officers for the purposes of the Act by notification.
2. The classes appointed are, in order of rank: Principal Chief Commissioners or Principal Directors General of Central Tax; Chief Commissioners or Directors General of Central Tax; Principal Commissioners or Principal Additional Directors General of Central Tax; Commissioners or Additional Directors General of Central Tax; Additional Commissioners or Additional Directors of Central Tax; Joint Commissioners or Joint Directors of Central Tax; Deputy Commissioners or Deputy Directors of Central Tax; and Assistant Commissioners or Assistant Directors of Central Tax.
3. The Government may appoint any other class of officers as it deems fit.
4. Officers appointed under the Central Excise Act, 1944 are deemed to be officers appointed under the provisions of this Act.
5. The Board may appoint further officers under section 4, in addition to the officers notified under this section.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 3 Ranks: PCC -> CC -> PC -> C -> AC -> JC -> DC -> Asst.C (Excise officers deemed GST officers!)', 7, '* Section 3. Officers under this Act.-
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
Example 2 - A Senior Tax Assistant of Central Excise is posted in a GST jurisdiction. Officers appointed under the Central Excise Act, 1944 are deemed to be officers appointed under this Act by the proviso to section 3, so the officer can function under the CGST Act without a separate appointment, and the Government may in addition appoint any other class of officers it deems fit under clause (i).', 'ICAI asks you to state the classes of officers appointed under the Act, or to place a given officer in the hierarchy and say whether the officer can act under it. The trap is forgetting the deemed-appointment proviso for Central Excise officers and the open-ended power in clause (i) to appoint any other class of officers.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (642, 7, 'Sec 4', 'Appointment of Officers', 'CGST Act, 2017', '2026-27', null, '1. The Board may, in addition to the officers notified by the Government under section 3, appoint such persons as it may think fit to be officers under the Act.
2. The Board may, by order, authorise any officer referred to in clauses (a) to (h) of section 3 to appoint officers of central tax below the rank of Assistant Commissioner of central tax for the administration of the Act.
3. The delegation under sub-section (2) is confined to officers below the rank of Assistant Commissioner of central tax.
4. The power under sub-section (1) is in addition to, and not in substitution for, the officers notified by the Government under section 3.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 4: Board appoints EXTRA officers beyond Sec 3 & delegates hiring BELOW Asst. Commissioner!', 9, '*Section 4. Appointment of Officers-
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
Example 2 - By order, the Board authorises a Joint Commissioner of Central Tax to appoint officers of central tax below the rank of Assistant Commissioner of central tax. The Joint Commissioner may appoint an officer of that lower rank, but cannot appoint an officer of the rank of Assistant Commissioner or above, because the delegated authority stops below that rank.', 'ICAI frames this as a short note on how the officer strength is built: Board appointments in addition to the notified classes, and the power of delegation with its rank limit. The trap is saying the Board may appoint anyone, or that an authorised officer can appoint an Assistant Commissioner.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (643, 7, 'Sec 5', 'Powers of officers under GST', 'CGST Act, 2017', '2026-27', null, '1. An officer of central tax may exercise the powers and discharge the duties conferred or imposed on him, subject to such conditions and limitations as the Board may impose.
2. An officer of central tax may exercise the powers and discharge the duties conferred on any other officer of central tax who is subordinate to him.
3. The Commissioner may, subject to such conditions and limitations as may be specified by him, delegate his powers to any other officer who is subordinate to him.
4. Notwithstanding anything in the section, an Appellate Authority shall not exercise the powers and discharge the duties conferred or imposed on any other officer of central tax.
5. Delegation under sub-section (3) is confined to subordinate officers.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 5 Powers: Subordinate step-in OK, Commissioner delegates down, Appellate Authority CANNOT act as other officer!', 11, '* Section 5. Powers of officers under GST-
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
Example 2 - The Commissioner delegates his powers in writing to an Additional Commissioner, a subordinate officer, with conditions specified by him, and the Additional Commissioner acts within those limits. The Appellate Authority, however, cannot act for any officer of central tax, so a similar delegation to it has no effect.', 'ICAI asks how a power may be exercised by someone other than the officer who holds it, and the sections 3 to 6 chain is usually tested together. The trap is delegating the Commissioner''s powers to the Appellate Authority, which sub-section (4) expressly excludes, or delegating to an officer who is not subordinate.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (644, 7, 'Sec 6', 'Authorisation of officers of State tax or Union territory tax as proper officer in', 'CGST Act, 2017', '2026-27', null, '1. Officers appointed under the State Goods and Services Tax Act or the Union Territory Goods and Services Tax Act are authorised to be the proper officers for the purposes of this Act.
2. The authorisation is subject to such conditions as the Government specifies, on the recommendations of the Council, by notification.
3. Where such a proper officer issues an order under this Act, he shall also issue an order under the State or Union territory Act, under intimation to the jurisdictional officer of State tax or Union territory tax.
4. Where a proper officer under the State or Union territory Act has initiated proceedings on a subject matter, no proceedings shall be initiated by the proper officer under this Act on the same subject matter.
5. Proceedings for rectification, appeal and revision of any order passed by an officer appointed under this Act shall not lie before an officer appointed under the State or Union territory Act.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 6 Cross-Empowerment: One proceeding per subject matter (SGST/UTGST blocks CGST); appeals stay in same Act!', 13, '* Section 6. Authorisation of officers of State tax or Union territory tax as proper officer in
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
Example 2 - A taxpayer is dissatisfied with an order passed by an officer appointed under the CGST Act and moves for rectification, appeal or revision. The application lies before an officer appointed under this Act and not before an officer appointed under the State or Union territory Act, even though State tax officers are authorised as proper officers under sub-section (1).', 'ICAI frames this as a coordination question: who may act as a proper officer for central tax, what the officer must do in parallel under the State Act, and where a challenge to an order lies. The trap is letting rectification, appeal or revision of a CGST order go before a State tax officer, or starting proceedings under the Act on a subject matter already taken up by the State proper officer.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (645, 13, 'Sec 11', 'Power to grant Exemption', 'CGST Act, 2017', '2026-27', null, '1. Where the Government is satisfied that it is necessary in the public interest, on the recommendations of the Council, it may by notification exempt generally, either absolutely or subject to conditions, goods or services of any specified description from the whole or any part of the tax leviable, with effect from a specified date.
2. The Government may, on the recommendations of the Council, by special order in each case, under circumstances of an exceptional nature stated in the order, exempt from payment of tax any goods or services on which tax is leviable.
3. The Government may insert an explanation in a notification or order for clarifying its scope or applicability, by notification at any time within one year of issue of the notification or order.
4. Every such explanation has effect as if it had always been part of the first such notification or order.
5. Where an exemption from the whole or part of the tax is granted absolutely, the registered person supplying the goods or services shall not collect tax in excess of the effective rate on that supply.', null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 11 Exemption: General (Notification) or Exceptional (Special Order); 1-year window for clarifying Explanation!', 12, 'Section 11. Power to grant Exemption.-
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
Example 3 - Nine months after issuing a notification, the Government issues a further notification inserting an explanation to clarify its scope or applicability. The explanation has effect as if it had always been part of the original notification, so it operates from the date of the original notification and not from the date of the clarification; an explanation cannot be inserted under sub-section (3) once one year has run from the issue of the original notification or order.', 'ICAI asks you to distinguish the general exemption notification from the special order in exceptional cases, and to fix the one-year window for explanations. The trap is treating every exemption as absolute when the notification imposes conditions, and reading an explanation inserted within one year as operating only from the date of the clarification.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (646, 58, 'Sec 18', 'Availability of credit in special circumstances', 'CGST Act, 2017', '2026-27', null, * Section 18. Availability of credit in special circumstances.-
(1) Subject to such conditions and restrictions as may be prescribed-
(a) a person who has applied for registration under this Act within thirty days from the date
on which he becomes liable to registration and has been granted such registration shall be
entitled to take credit of input tax in respect of inputs held in stock and inputs contained in
semi-finished or finished goods held in stock on the day immediately preceding the date
from which he becomes liable to pay tax under the provisions of this Act;
(b) a person who takes registration under sub-section (3) of section 25 shall be entitled to
take credit of input tax in respect of inputs held in stock and inputs contained in semi-
finished or finished goods held in stock, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 18 Stock ITC: 30-day apply = day before liable; Voluntary = day before grant; Exit Sec 10 = inputs + capital goods!', 19, '* Section 18. Availability of credit in special circumstances.-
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
*Enforced w.e.f. 1st July, 2017.', false, null, 'What it does — Grants input tax credit on opening stock of inputs (and capital goods on exiting composition) in special transitional situations.
Who it binds — Newly registered taxpayers, voluntary registrants, and registered persons exiting the Section 10 composition scheme.
When it bites — When a person applies for registration within 30 days of becoming liable, obtains voluntary registration under Sec 25(3), or ceases to pay tax under Sec 10.
What happens — Under Sec 18(1)(a), applicants applying within 30 days of liability claim ITC on inputs in stock (including semi-finished and finished goods) on the day before liability arose. Under Sec 18(1)(b), voluntary registrants claim ITC on inputs in stock on the day before grant of registration. Under Sec 18(1)(c), persons leaving Sec 10 claim ITC on inputs in stock and capital goods on the day before normal tax liability starts.
The exception / carve-out — Applying beyond 30 days of becoming liable forfeits the retrospective opening-stock credit under Sec 18(1)(a).', 'Example 1 — A trader crosses the registration threshold on 10 August and applies on 25 August (within 30 days). After grant of registration, the trader can claim ITC on inputs in stock held on 9 August.
Example 2 — A voluntary registrant under Sec 25(3) receives the certificate on 15 September; stock ITC is anchored to inputs held on 14 September.', 'ICAI tests the exact cut-off date (''day immediately preceding'') and checks whether the mandatory applicant applied within the 30-day window.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
section 143, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 19 Job Work: Direct delivery OK; 1-year return (receipt date if direct) else Deemed Supply!', 21, '* Section 19. Taking input tax credit in respect of inputs and capital goods sent for job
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
*Enforced w.e.f. 1st July, 2017.', false, null, 'What it does — Allows a principal to claim ITC on inputs sent to a job worker, including direct dispatch, subject to timely return.
Who it binds — Registered principals outsourcing processing or job work under GST.
When it bites — Whenever inputs are sent to a job worker (directly from a supplier or from the principal''s premises) without payment of tax.
What happens — The principal may take ITC on inputs even if delivered directly to the job worker without first entering the principal''s premises (overriding Sec 16(2)(b)). However, inputs must be returned after job work or supplied from the job worker''s premises per Sec 143(1) within one year of being sent out. If not, the dispatch is deemed a supply by the principal to the job worker on the original dispatch date.
The exception / carve-out — When inputs are sent directly to the job worker, the one-year clock runs from the date the job worker receives the inputs.', 'Example 1 — Principal dispatches steel sheets to a job worker on 1 May. They must return or be supplied by 1 May of the following year; otherwise, the dispatch is deemed a taxable supply retroactive to 1 May.
Example 2 — A supplier sends raw material directly to the job worker on 10 June; the job worker receives it on 15 June. The one-year limit runs from 15 June.', 'ICAI tests the starting date of the one-year clock on direct shipments (date of receipt by job worker, not dispatch date) and the deemed-supply consequence on default.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
Distributor, on the ba, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 21 Excess ISD Credit: Recover from RECIPIENT + interest u/s 73/74!', 23, '*Section 21. Manner of recovery of credit distributed in excess.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Provides the recovery mechanism when an Input Service Distributor (ISD) distributes excess ITC in breach of Section 20.
Who it binds — Recipient branches/units that received excess credit and the GST authorities initiating recovery.
When it bites — Whenever an ISD violates Section 20 distribution rules, resulting in excess credit passing to one or more recipients.
What happens — The excess credit distributed must be recovered from those recipient units (not from the ISD) along with applicable interest. Determination of the recoverable amount follows the adjudication provisions of Section 73 or Section 74 mutatis mutandis.
The exception / carve-out — There is no carve-out excusing a recipient from interest when excess ISD credit is recovered.', 'Example 1 — An ISD wrongly distributes Rs. 2 lakh extra credit to its Pune branch contrary to Section 20. Recovery proceedings under Section 73/74 with interest are initiated against the Pune branch (the recipient).', 'ICAI tests who faces recovery under Sec 21 — students mistakenly answer ''the ISD'', whereas the Act recovers excess credit with interest from the recipient units.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
* Enf, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 26 Deemed Reg: SGST Grant = CGST Grant (unless rejected in time); SGST Reject = CGST Reject!', 4, '*Section 26. Deemed registration.-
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
103', false, null, 'What it does — Links CGST registration and UIN decisions directly with SGST/UTGST decisions to avoid duplicate registration approvals.
Who it binds — Applicants seeking GST registration or Unique Identity Numbers (UIN) and proper officers under CGST/SGST/UTGST.
When it bites — Whenever registration or UIN is granted or rejected under the corresponding State or Union Territory GST Act.
What happens — Grant of registration or UIN under SGST/UTGST is deemed a grant under CGST unless rejected under CGST within the time prescribed in Section 25(10). Conversely, any rejection of registration or UIN under SGST/UTGST is deemed a rejection under CGST notwithstanding Section 25(10).
The exception / carve-out — Deemed grant under CGST fails if the CGST proper officer rejects the application within the Section 25(10) timeframe.', 'Example 1 — A State tax officer grants GST registration to a trader and the CGST officer raises no rejection within the Section 25(10) timeline. Registration is deemed granted under CGST automatically.
Example 2 — If the SGST officer rejects the application, it is automatically treated as rejected under CGST as well.', 'ICAI asks short conceptual questions checking whether cross-Act approval and rejection both flow automatically between SGST/UTGST and CGST.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (650, 59, 'Sec 27', 'Special provisions relating to casual taxable person and non-resident taxable', 'CGST Act, 2017', '2026-27', null, * Section 27. Special provisions relating to casual taxable person and non-resident taxable
person.-
(1) The certificate of registration issued to a casual taxable person or a non-resident taxable
person shall be valid for the period specified in the application for registration or ninety
days from the effective date of registration, whichever is earlier and such person shall make
taxable supplies only after the issuance of the certificate of registration:
Provided that the proper officer may, on sufficient cause being shown by the said taxable
person, extend the said period of ninety days by a further period not exceeding ninety days.
(2) A casual taxable person or a non-resident taxable person shall, at the time of submission
of application for registration under sub-section (1) of secti, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 27 CTP/NRTP: Earlier of applied period or 90d (+90d max ext) + Advance Estimated Tax Deposit!', 6, '* Section 27. Special provisions relating to casual taxable person and non-resident taxable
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
* Enforced w.e.f. 22nd June, 2017.', false, null, 'What it does — Regulates validity period, extension limits, and mandatory advance tax deposit for Casual Taxable Persons (CTPs) and Non-Resident Taxable Persons (NRTPs).
Who it binds — CTPs and NRTPs making occasional taxable supplies in a State/UT where they have no fixed place of business.
When it bites — At the time of applying for GST registration under Section 25(1) and when requesting any validity extension.
What happens — The certificate of registration is valid for the period specified in the application or 90 days from the effective date, whichever is earlier. Supplies may begin only after the certificate is issued. On sufficient cause, the proper officer may extend validity by up to a further 90 days. Both initial registration and any extension require an advance deposit equal to the estimated tax liability for that period.
The exception / carve-out — Maximum total extension is capped at 90 days beyond the initial period, and no supplies are permitted before certificate issuance.', 'Example 1 — A trader applies for CTP registration for a 120-day exhibition. Initial validity is capped at 90 days (earlier of 120 or 90 days). To cover the remaining 30 days, the trader applies for an extension with an additional advance deposit equal to estimated tax for those 30 days.', 'ICAI checks the ''earlier of application period or 90 days'' rule, the single 90-day extension cap, and the upfront estimated tax deposit requirement.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
the registra, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 28 Amendment: Non-core needs NO approval; Reject ONLY after hearing; SGST order = CGST order!', 8, '* Section 28. Amendment of registration.-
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
* Enforced w.e.f. 22nd June, 2017.', false, null, 'What it does — Requires registered persons and UIN holders to notify changes in registration particulars and governs officer approval or rejection.
Who it binds — Every registered person, UIN holder, and the jurisdictional proper officer.
When it bites — Whenever core or non-core information submitted at registration (or subsequently) changes.
What happens — Taxpayers must intimate changes in prescribed form, manner, and time. Based on those details, the proper officer approves or rejects the amendment within the prescribed period. Core amendments require officer approval, while prescribed non-core particulars do not require approval. Any approval or rejection under SGST/UTGST is deemed approval or rejection under CGST.
The exception / carve-out — The proper officer cannot reject an amendment application without first granting an opportunity of being heard.', 'Example 1 — A registered firm updates its mobile number (non-core field). Officer approval is not required under the proviso to Sec 28(2).
Example 2 — Before rejecting a core change to business constitution, the officer must issue a hearing opportunity.', 'ICAI focuses on the mandatory opportunity of being heard before rejection and the deemed CGST effect of SGST/UTGST orders.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
3[Provided th, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 29 Cancel/Suspend: Discontinue / Constitution change / No longer liable; pending = Suspend; Sec 29(2) can be retrospective!', 10, '* Section 29. Cancellation 1[or suspension] of registration.-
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
02/2019 - CT dated 29.01.2019.', false, null, 'What it does — Empowers the proper officer to cancel or suspend GST registration either on application or on the officer''s own motion.
Who it binds — Registered persons, their legal heirs (on death), and proper officers under CGST.
When it bites — On discontinuance/full transfer/death/amalgamation/demerger, change in business constitution, voluntary opt-out/no longer liable under Sec 22 or 24, or prescribed contraventions.
What happens — The officer may cancel registration on own motion, on the taxpayer''s application, or on a legal heir''s application. During pendency of cancellation proceedings, registration may be suspended for the prescribed period. Under Sec 29(2), the officer may cancel registration from any date, including a retrospective date, where contraventions occur.
The exception / carve-out — Cancellation pending verification triggers suspension rather than immediate termination.', 'Example 1 — A sole proprietor passes away and the legal heir continues no further business; the heir may apply under Sec 29(1)(a) for cancellation of registration.
Example 2 — While a voluntary cancellation application awaits processing, the proper officer suspends the registration under the proviso to Sec 29(1).', 'ICAI tests whether students include legal heirs among applicants, recognise retrospective cancellation under Sec 29(2), and distinguish suspension from final cancellation.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
order, either revoke cancellation of the registration or reject the, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 30 Revocation: Suo motu ONLY; +30d Addl/Jt Comm, +30d more Comm; Hearing before reject!', 12, '* Section 30. Revocation of cancellation of registration.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Lets a taxpayer whose registration was cancelled suo motu apply for revocation (restoration) of that registration.
Who it binds — Taxpayers facing suo motu cancellation by the proper officer, plus Additional/Joint Commissioners and Commissioners handling extensions.
When it bites — Only when the proper officer cancels registration on own motion (not when the taxpayer voluntarily cancelled).
What happens — The taxpayer may apply for revocation within the prescribed manner and time. Condonation/extension powers allow up to 30 days by the Additional or Joint Commissioner, and a further period not exceeding 30 days by the Commissioner beyond that. The officer may either revoke cancellation or reject the application, and revocation under SGST/UTGST is deemed revocation under CGST.
The exception / carve-out — Rejection requires an opportunity of being heard first, and no revocation application applies to voluntary cancellations.', 'Example 1 — A taxpayer''s GSTIN is cancelled suo motu by the proper officer. After curing the default, the taxpayer applies for revocation within the prescribed window; if delayed, Additional/Joint Commissioner may extend up to 30 days and the Commissioner for a further 30 days.
Example 2 — Revocation under SGST automatically revokes cancellation under CGST.', 'ICAI tests the two-tier 30-day + 30-day extension authorities and the mandatory hearing before rejecting revocation.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
dur, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 34 Credit Note: Earlier of 30 Nov next FY OR Annual Return date; No reduction if tax passed on!', 8, '* Section 34. Credit and debit notes.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Allows suppliers to issue Credit Notes to adjust excess tax/value charged, goods returned, or deficient supplies, and sets the declaration deadline.
Who it binds — Registered suppliers who issued one or more original tax invoices.
When it bites — When invoiced taxable value/tax exceeds actual value/tax payable, goods are returned by the recipient, or goods/services are deficient.
What happens — The supplier may issue one or more credit notes for supplies made in a financial year. The credit note must be declared in the return for the month of issue, no later than 30th November following the end of the financial year of the supply, or the date of filing the relevant annual return, whichever is earlier. Output tax liability is adjusted accordingly.
The exception / carve-out — No reduction in output tax liability is permitted if the incidence of tax and interest has been passed on to another person.', 'Example 1 — Goods supplied in January of FY 2025-26 are returned in May 2026. If the annual return is filed on 20 December 2026, the credit note must be declared latest by 30 November 2026 (earlier of 30 November or annual return filing date).', 'ICAI checks the ''earlier of 30th November following FY end or annual return filing date'' deadline and the rule denying output tax reduction if tax incidence was passed on.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
(2) , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 35 Accounts: Principal place + each branch; Electronic OK; Warehouse/Transporter even if UNREGISTERED!', 4, '*Section 35. Accounts and other records.-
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
* Inserted vide CGST (Amendment) Act, 2018 - Brought into force w.e.f. 01.02.2019', false, null, 'What it does — Mandates true and correct maintenance of production, supply, stock, ITC, and output tax accounts at the principal place of business.
Who it binds — Every registered person, plus owners/operators of warehouses/godowns and transporters (even if unregistered).
When it bites — Continuously throughout registration whenever goods are manufactured, supplied, stored, or transported.
What happens — Registered persons must keep records of production/manufacture, inward and outward supplies, stock of goods, ITC availed, output tax payable and paid, and other prescribed particulars at the principal place of business. Where multiple places of business appear on the certificate, records relating to each place must be kept there. Electronic maintenance is allowed in the prescribed manner. Warehouse/godown operators and transporters must record consigner, consignee, and relevant goods details regardless of registration status.
The exception / carve-out — Unregistered transporters and warehouse operators are NOT exempt from keeping consigner/consignee records under Sec 35(2).', 'Example 1 — An unregistered warehouse operator stores taxable goods for three dealers. Under Sec 35(2), the operator must still maintain consigner, consignee, and relevant goods records.
Example 2 — A firm with a branch office listed on its GST certificate keeps branch stock and supply records at that branch.', 'ICAI tests whether students remember that warehouse operators and transporters must maintain records even when unregistered.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
subject matter of such appeal , null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 36 Retention: 72 months (6 yrs) from Annual Return DUE DATE; if appeal/investigation -> LATER of 72m or +1 yr post-disposal!', 6, '*Section 36. Period of retention of accounts.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Sets the minimum retention period for GST books of account and records maintained under Section 35(1).
Who it binds — Every registered person required to maintain accounts under Section 35(1).
When it bites — Starting from the due date of furnishing the annual return for the relevant financial year.
What happens — Records must be retained until the expiry of 72 months (6 years) from the due date of furnishing the annual return for that year. If the registered person is a party to an appeal, revision, other proceeding before an Appellate Authority, Revisional Authority, Tribunal, or court, or under offence investigation, relevant records must be retained for 1 year after final disposal or 72 months from annual return due date, whichever is later.
The exception / carve-out — Pending litigation or investigation extends retention beyond 72 months to 1 year post-final disposal if later.', 'Example 1 — For FY 2025-26, assume the annual return due date is 31 December 2026. Normal 72-month retention expires on 31 December 2032.
Example 2 — If an appeal for FY 2025-26 is finally disposed of on 31 March 2033, records must be kept until 31 March 2034 (1 year after disposal, being later than 31 December 2032).', 'ICAI measures the 72-month clock from the annual return due date (not financial year end) and tests the ''later of 72 months or 1 year post-disposal'' litigation rule.', '2026-12-04 16:38:50', '2026-12-25 18:54:33'),
  (659, 89, 'Sec 50', 'Interest on delayed payment of tax', 'CGST Act, 2017', '2026-27', null, *Section 50. Interest on delayed payment of tax.-
(1) Every person who is liable to pay tax in accordance with the provisions of this Act or the
rules made thereunder, but fails to pay the tax or any part thereof to the Government
within the period prescribed, shall for the period for which the tax or any part thereof
remains unpaid, pay, on his own, interest at such rate, not exceeding eighteen per cent., as
may be notified by the Government on the recommendations of the Council:
1[Provided that the interest on tax payable in respect of supplies made during a tax period
and declared in the return for the said period furnished after the due date in accordance
with the provisions of section 39, except where such return is furnished after
commencement of any proceedings under section 73 or s, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 50 Interest: Max 18% p.a.; Late return = Cash Ledger ONLY (unless Sec 73/74 started); Sec 50(3) = Availed AND Utilised!', 8, '*Section 50. Interest on delayed payment of tax.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Levies mandatory self-assessed interest on delayed payment of GST and on wrongly availed and utilised ITC.
Who it binds — Every person liable to pay tax who pays past the prescribed due date or wrongly avails and utilises ITC.
When it bites — From the day succeeding the tax payment due date for every day the tax remains unpaid.
What happens — General delayed payment attracts notified interest not exceeding 18% per annum, computed on the amount unpaid. Under the proviso to Sec 50(1), for supplies declared in a return filed after the due date (where proceedings under Sec 73/74 have not commenced), interest applies solely on the net portion paid by debiting the Electronic Cash Ledger. Under Sec 50(3), wrongly availed AND utilised ITC attracts interest.
The exception / carve-out — Filing a late return after Sec 73/74 proceedings begin forfeits the Cash-Ledger-only benefit, and wrongly availed ITC that is not yet utilised does not trigger Sec 50(3) interest.', 'Example 1 — A taxpayer owes Rs. 1,00,000 output tax for a month, pays Rs. 70,000 via Electronic Credit Ledger and Rs. 30,000 via Electronic Cash Ledger 30 days late (no Sec 73/74 proceedings). Interest under Sec 50(1) applies on Rs. 30,000 only.', 'ICAI tests the Cash-Ledger-only interest rule (including the Sec 73/74 exception) and the twin condition ''wrongly availed AND utilised'' for Sec 50(3).', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
the electr, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 53 = CGST Credit -> IGST Transfer; Sec 53A = Cash Ledger -> SGST/UTGST Account!', 10, '*Section 53. Transfer of input tax credit.-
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
Refund', false, null, 'What it does — Governs internal government fund transfers when CGST credit pays IGST dues (Sec 53) or when cash is shifted between ledgers (Sec 53A).
Who it binds — The Central Government and State/UT Governments settling inter-account GST transfers.
When it bites — Whenever a valid Sec 39 return reflects CGST ITC utilised toward IGST dues under Sec 49(5), or when a taxpayer moves balances between CGST and SGST/UTGST Electronic Cash Ledgers.
What happens — Under Sec 53, when CGST ITC discharges IGST liability, the central tax account reduces by that sum and the Central Government transfers an equal amount from the central tax account to the integrated tax account. Under Sec 53A, when cash is transferred from the CGST Electronic Cash Ledger to the SGST or UTGST Electronic Cash Ledger, the Government transfers an equal amount to the State or UT tax account.
The exception / carve-out — Cross-utilisation requires a valid return under Sec 39(1); taxpayers do not manually perform this government-level accounting transfer.', 'Example 1 — A trader utilises Rs. 50,000 of CGST credit to pay IGST liability in a valid GSTR-3B return. The Central Government transfers Rs. 50,000 internally from the Central Tax account to the Integrated Tax account.', 'ICAI tests which account funds move between under Sec 53 (CGST ITC paying IGST) versus Sec 53A (Electronic Cash Ledger cross-State/UT transfer).', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
4[Provided that] the Commissioner may, for reasons to be recorded in writing,, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 37 Outward Supplies: Statutory 10th of next month; Exclude ISD, NRTP, 10, 51, 52!', 4, '* Section 37. Furnishing details of outward supplies. -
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Requires registered persons to electronically furnish outward supply details for each tax period so recipients receive matching credit data.
Who it binds — Every registered person except ISDs, NRTPs, Sec 10 composition taxpayers, Sec 51 TDS deductors, and Sec 52 TCS collectors.
When it bites — On or before the 10th day of the month succeeding the tax period (unless extended by Commissioner notification).
What happens — Taxpayers submit outward supply details electronically in the prescribed form and manner; those details are then communicated to the recipient. The Commissioner may extend the due date in writing by notification, and any extension notified by a State/UT Commissioner is deemed notified under CGST.
The exception / carve-out — ISDs, NRTPs, composition suppliers (Sec 10), TDS deductors (Sec 51), and TCS operators (Sec 52) are excluded from Sec 37 filing.', 'Example 1 — A regular registered wholesaler must upload April outward supply details electronically under Sec 37 by 10 May (subject to any notified extension).', 'ICAI tests the exact five categories excluded from Sec 37 outward supply statements and the deemed CGST effect of State/UT due-date extensions.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
person or a pe, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 38 Inward Supplies: Verify Sec 37 feed + RCM inward; Exclude ISD, NRTP, 10, 51, 52!', 6, 'Section 38. Furnishing details of inward supplies. -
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
furnishing of the relevant annual return, whichever is earlier.', false, null, 'What it does — Sets the framework for recipients to review, verify, validate, and furnish details of inward supplies (including reverse charge).
Who it binds — Every registered person except ISDs, NRTPs, Sec 10 composition taxpayers, Sec 51 TDS deductors, and Sec 52 TCS collectors.
When it bites — After outward supply and credit/debit note details are communicated under Sec 37(1).
What happens — Recipients verify, validate, modify, or delete communicated details to prepare inward supply records, adding any inward supplies not declared by suppliers. They furnish inward supplies of taxable goods/services electronically, including supplies liable under reverse charge.
The exception / carve-out — Same five excluded categories (ISD, NRTP, Sec 10, Sec 51, Sec 52) do not file under Sec 38.', 'Example 1 — A regular manufacturer reviews supplier invoices communicated via Sec 37(1) and separately captures inward legal services liable under reverse charge.', 'ICAI checks which taxpayers are excluded from Sec 38 and verifies that reverse-charge inward supplies are expressly covered.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
subject to such conditions and restrictions as may be speci, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 39 Returns: Regular = Monthly (or notified Quarterly); Sec 10 Comp = Annual FY return!', 8, '*Section 39. Furnishing of returns.-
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Mandates periodic electronic returns summarizing inward/outward supplies, ITC availed, tax payable, and tax paid.
Who it binds — Regular taxpayers (monthly, or quarterly if notified) and Sec 10 composition taxpayers (financial year return).
When it bites — For every calendar month (or quarter for notified classes) or financial year for composition dealers.
What happens — Regular registered persons (excluding ISD, NRTP, Sec 10, Sec 51, Sec 52) file electronic returns declaring inward and outward supplies, ITC availed, tax payable, and tax paid within prescribed timelines. Composition taxpayers under Sec 10 file an annual return for each financial year covering State/UT turnover, inward supplies, and tax payable/paid.
The exception / carve-out — The Government may, on GST Council recommendations, notify classes permitted to file quarterly instead of monthly.', 'Example 1 — A small regular taxpayer notified for quarterly filing submits returns quarterly rather than monthly, while a Sec 10 composition dealer files a single financial-year return under Sec 39(2).', 'ICAI distinguishes monthly/quarterly regular returns under Sec 39(1) from the Sec 10 composition taxpayer''s annual return under Sec 39(2).', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
him in such m, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 41 ITC: Self-assess -> Supplier unpaid? Reverse + Interest -> Supplier pays? Re-avail!', 12, '* Section 41. 1[Availment of input tax credit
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
OMITTED', false, null, 'What it does — Allows self-assessed ITC credit into the Electronic Credit Ledger and enforces reversal with interest when the supplier fails to pay tax.
Who it binds — Every registered person claiming eligible input tax credit in a return.
When it bites — Upon filing the return claiming self-assessed ITC, and subsequently if the supplier has not paid the tax payable on those supplies.
What happens — Eligible self-assessed ITC is credited directly to the Electronic Credit Ledger. If tax payable on those supplies has not been paid by the supplier, the recipient must reverse the availed credit along with applicable interest in the prescribed manner. Once the supplier pays the tax, the recipient may re-avail the previously reversed credit.
The exception / carve-out — Reversal is not permanent — the recipient regains the right to re-avail the credit once the supplier actually pays the tax.', 'Example 1 — A buyer avails Rs. 18,000 ITC on an invoice, but the supplier fails to pay the tax to the Government. The buyer must reverse Rs. 18,000 with applicable interest; if the supplier pays later, the buyer may re-avail Rs. 18,000.', 'ICAI tests the substituted Sec 41 rule (effective 1 October 2022): reversal WITH interest on supplier non-payment, followed by re-availment once the supplier pays.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
1Omitted (w, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 47 Late Fee: Rs. 100/day; Max Rs. 5,000 (37/39/45/52) vs 0.25% Turnover (44 Annual)!', 22, '*Section 47. Levy of late fee. -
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Imposes statutory daily late fees for delayed filing of GST outward statements, returns, and annual returns.
Who it binds — Any registered person filing Sec 37, Sec 39, Sec 44, Sec 45, or Sec 52 returns/statements after the due date.
When it bites — For every day of continuing delay beyond the statutory due date.
What happens — For delayed Sec 37, Sec 39, Sec 45, or Sec 52 filings, statutory late fee is Rs. 100 per day subject to a maximum of Rs. 5,000. For delayed Sec 44 Annual Return, statutory late fee is Rs. 100 per day subject to a maximum of 0.25% (a quarter per cent) of turnover in the State or Union Territory.
The exception / carve-out — Note that references to inward supplies under Sec 38 were omitted w.e.f. 1 October 2022; these figures reflect the statutory CGST cap.', 'Example 1 — A regular taxpayer files a Sec 39 return 60 days late. At Rs. 100/day, raw fee is Rs. 6,000, capped at the Rs. 5,000 CGST statutory maximum.
Example 2 — A business with Rs. 40 lakh turnover files its Sec 44 Annual Return 150 days late. Raw fee is Rs. 15,000, capped at 0.25% × Rs. 40 lakh = Rs. 10,000.', 'ICAI checks the statutory Rs. 100/day cap (Rs. 5,000 for periodic returns vs 0.25% of State/UT turnover for Annual Returns) and notes the omission of Sec 38.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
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
practitioners shall continue, null, null, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Sec 48 GSTP: May file 37/38/39/44/45; Correctness responsibility STAYS with taxpayer!', 24, '*Section 48. Goods and services tax practitioners. -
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
[... provision continues in the bare Act ...]', false, null, 'What it does — Permits registered persons to authorize approved GST Practitioners (GSTPs) to file returns and perform prescribed functions while keeping legal responsibility on the taxpayer.
Who it binds — Registered taxpayers and approved GST Practitioners.
When it bites — Whenever a taxpayer authorizes a GSTP to furnish statements under Sec 37/38 or returns under Sec 39, Sec 44, or Sec 45.
What happens — Eligibility, approval, duties, obligations, and removal of GSTPs follow prescribed rules. Authorized GSTPs may submit specified outward/inward statements, periodic returns, annual returns, final returns, and other prescribed functions.
The exception / carve-out — Responsibility for the correctness of all particulars filed by the GSTP stays solely with the registered person, not the practitioner.', 'Example 1 — A retailer authorizes a GSTP to file monthly GSTR-3B. If turnover is understated due to an error in the submitted return, the registered retailer remains legally responsible for correctness under Sec 48(3).', 'ICAI tests who bears statutory liability for filing errors made by an authorized GSTP — always the registered person on whose behalf the return is furnished.', '2026-12-04 16:38:50', '2026-12-22 13:43:51'),
  (672, 93, 'AS 14.1', 'Introduction to Amalgamation - Why Companies Combine', 'Accounting Standards (AS)', '2026-27', null, '1. Core Purpose of Corporate Combination: Companies combine for economies of scale, vertical or horizontal integration, operational synergy, tax planning, or financial revival.
2. Amalgamation vs Absorption vs External Reconstruction: In amalgamation, two or more companies wind up to form a new company (A + B -> New AB). In absorption, an existing company takes over another without forming a new entity (A takes over B -> A continues). In external reconstruction, an existing company transfers its business to a newly incorporated company formed specifically for revival.
3. Key Parties under AS 14: The company which is amalgamated into another company is the Transferor (Vendor) Company, and the company into which a transferor company is amalgamated is the Transferee (Purchasing) Company.
4. AS 14 Uniformity: Accounting treatment under AS 14 depends on whether the substance is a Merger or a Purchase, regardless of whether the legal form is amalgamation or absorption.', null, 'Applying AS 14 when a holding company merely buys 80% equity shares of another company in the market without liquidating or transferring the undertaking.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'A+B=AB is Amalgamation; A eats B is Absorption; Sick A -> New A is External Reconstruction; AS 14 needs Business Transfer, not just share purchase.', 5, 'Accounting Standard (AS) 14, Accounting for Amalgamations, prescribes the accounting treatment for amalgamations and the treatment of any resultant goodwill or reserves in the books of the transferee company. Under corporate restructuring, entities combine through amalgamation (two or more existing companies merge into a new company), absorption (one existing company takes over one or more existing companies), or external reconstruction (a new company is formed to take over an existing company).', false, null, 'What it does: sets the terminology and scope for corporate combinations before you classify a deal or pass entries.
Who it binds: both the transferor (selling) company that winds up and the transferee (acquiring) company that takes over the business.
When it bites: whenever a scheme of amalgamation, absorption, or external reconstruction transfers the undertaking of one company to another.
What happens: AS 14 ignores the label (amalgamation vs absorption) and tests substance to choose Pooling of Interests or Purchase accounting.
The exception: AS 14 does not apply when one company merely acquires shares of another company without transferring its business (subsidiary investment under AS 13/AS 21).', 'Example 1 — Alpha Ltd and Beta Ltd liquidate and transfer all assets and liabilities to a newly formed entity AlphaBeta Ltd. Both transferor companies cease to exist; this is an amalgamation in legal form.
Example 2 — Alpha Ltd acquires the entire undertaking of Beta Ltd, and Beta Ltd goes into liquidation while Alpha Ltd survives. This is absorption, yet AS 14 still applies in full to Alpha Ltd.', 'ICAI tests the distinction between amalgamation, absorption, and external reconstruction in short theory questions or Case Study MCQs, and checks whether AS 14 applies when only shares are acquired without business transfer.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (673, 93, 'AS 14.2', 'Meaning of Amalgamation as Defined in AS 14', 'Accounting Standards (AS)', '2026-27', null, '1. Statutory Definition (AS 14 Para 3): Amalgamation covers combinations executed under the Companies Act, 2013 (Sections 230–232) or other applicable statutes, and expressly includes mergers.
2. Reserve Categories Defined by AS 14: ''Reserve'' means the portion of earnings, receipts, or other surplus of an enterprise (whether capital or revenue) appropriated by management for a general or specific purpose, other than a provision for depreciation, renewal, diminution in asset value, or known liability.
3. Appointed Date vs Effective Date: Accounting entries are anchored to the Appointed Date specified in the scheme once NCLT sanction makes the scheme effective.
4. Scope Exclusion: Acquisition of controlling shares where the acquired company retains its separate legal existence as a subsidiary is outside AS 14.', null, 'Treating Employees Provident Fund, Pension Fund, or Provision for Doubtful Debts as ''reserves'' transferred to Equity Shareholders A/c instead of external liabilities/provisions.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Reserve = Free or Capital Surplus; Provision = Known Liability or Asset Wear (never a Reserve in AS 14).', 10, 'As per AS 14 (Paragraph 3), ''Amalgamation'' means an amalgamation pursuant to the provisions of the Companies Act, 2013 or any other statute which may be applicable to companies, and includes ''merger''. Transferor company means the company which is amalgamated into another company, and transferee company means the company into which a transferor company is amalgamated.', false, null, 'What it does: defines ''amalgamation'', ''transferor'', ''transferee'', and ''reserve'' for AS 14 accounting.
Who it binds: companies amalgamating under the Companies Act, 2013 or sector statutes (such as banking or insurance acts).
When it bites: when classifying surpluses as ''reserves'' (which may carry forward in a merger) versus ''provisions'' (which adjust asset or liability values).
What happens: depreciation funds or doubtful debt provisions are NOT treated as reserves under AS 14.
The exception: a reserve under AS 14 excludes any amount set aside for depreciation, renewals, diminution in asset value, or a known liability.', 'Example 1 — Transferor has General Reserve Rs. 15,00,000, Workmen Compensation Provision (estimated claim) Rs. 2,00,000, and Capital Reserve Rs. 4,00,000. Under AS 14, only General Reserve and Capital Reserve qualify as ''Reserves''; the Rs. 2,00,000 known liability is a provision.', 'ICAI tests whether items like Provision for Taxation, Provision for Doubtful Debts, or Employees Provident Fund are ''reserves'' or ''external liabilities/provisions'' when computing Net Assets or closing Transferor books.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (674, 93, 'AS 14.3', 'Types of Amalgamation - Merger vs Purchase, Absorption vs Amalgamation', 'Accounting Standards (AS)', '2026-27', null, '1. Five Cumulative Conditions for Merger (AS 14 Para 3(e)):
   (i) All assets and liabilities of the transferor company become assets and liabilities of the transferee company.
   (ii) Shareholders holding not less than 90% of the face value of the equity shares of the transferor company (other than equity shares already held therein immediately before amalgamation by the transferee or its subsidiaries/nominees) become equity shareholders of the transferee.
   (iii) Consideration for amalgamation receivable by those equity shareholders of the transferor who agree to become equity shareholders of the transferee is discharged wholly by the issue of equity shares in the transferee company, EXCEPT that cash may be paid in respect of any fractional shares.
   (iv) The business of the transferor company is intended to be carried on, after the amalgamation, by the transferee company.
   (v) No adjustment is intended to be made to the book values of the assets and liabilities of the transferor company when they are incorporated in the transferee''s financial statements, except to ensure uniformity of accounting policies.
2. Amalgamation in the Nature of Purchase: Whenever ANY ONE or more of the five conditions above is NOT satisfied.', null, 'Including shares already held by the transferee company in the denominator of the 90% shareholder test, or treating discharge via Preference Shares to equity holders as a Merger.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'ALL-90-EQ-BIZ-BOOK: All assets/liabilities, 90% face value (ex-held), Equity-only (except fractions), Business continued, Book values kept (only policy alignment).', 15, 'AS 14 classifies amalgamations into two categories: (a) Amalgamation in the nature of merger, and (b) Amalgamation in the nature of purchase. An amalgamation is in the nature of merger only if ALL five specified conditions are satisfied; failure of even a single condition classifies the amalgamation as being in the nature of purchase.', false, null, 'What it does: provides the strict 5-point gatekeeper test that separates a Merger from a Purchase.
Who it binds: the transferee company deciding which accounting method (Pooling vs Purchase) is legally permitted.
When it bites: at the scheme structuring stage—every single one of the 5 tests must pass.
What happens: if all 5 pass, it is a Merger (Pooling of Interests). If even one fails—for example, preference shares or cash (beyond fractions) are issued to equity holders, or an asset is revalued—it becomes a Purchase.
The carve-out: cash is permitted ONLY for fractional shares, and book value adjustments are permitted ONLY to align accounting policies (e.g., harmonising depreciation or inventory valuation policies).', 'Example 1 — Transferee already holds 20% of transferor''s Rs. 10,00,000 equity share capital (Rs. 2,00,000). Remaining external equity capital is Rs. 8,00,000. At least 90% of Rs. 8,00,000 = Rs. 7,20,000 face value holders must become equity shareholders of transferee for Condition (ii) to pass.
Example 2 — All 5 conditions are met except that transferee discharges 10% of the consideration to equity shareholders in cash (not for fractions) and 90% in equity shares. Condition (iii) fails, so it is an Amalgamation in the Nature of Purchase.', 'ICAI frequently embeds two traps: (1) counting shares already held by the transferee when checking the 90% threshold, and (2) issuing preference shares or cash to equity shareholders or revaluing one asset while asking if it is still a Merger.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (675, 93, 'AS 14.4', 'Purchase Consideration - Meaning and Calculation under Each Method', 'Accounting Standards (AS)', '2026-27', null, '1. Strict AS 14 Rule — Shareholders Only: Purchase Consideration (PC) includes ONLY amounts payable by the transferee to Equity and Preference Shareholders of the transferor. Amounts paid to debentureholders, creditors, or for liquidation expenses are excluded from PC.
2. Four Calculation Methods:
   (a) Lump Sum Method: Fixed total amount agreed in the scheme.
   (b) Net Payment Method: Sum total of all shares, debentures, other securities, and cash specifically agreed to be paid to equity and preference shareholders.
   (c) Net Assets Method (used when Net Payment is incomplete/absent): Agreed Value of Assets Taken Over MINUS Agreed Value of External Liabilities Taken Over. (Exclude fictitious assets like P&L Dr., Preliminary Expenses, Share Issue Expenses, and exclude internal reserves).
   (d) Intrinsic Value / Share Exchange Ratio Method: PC calculated using intrinsic value per share = (Net Assets available for equity) / (Number of equity shares), determining the swap ratio.', null, 'Adding new debentures issued to transferor debentureholders into Purchase Consideration, or deducting fictitious assets after already excluding them.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'PC = Pay ONLY Proprietors (Equity + Pref Shareholders). Debentureholders & Creditors NEVER enter PC.', 20, 'As per AS 14 Paragraph 3(g), ''Consideration'' for the amalgamation means the aggregate of the shares and other securities issued and the payment made in the form of cash or other assets by the transferee company to the shareholders of the transferor company. Payments made directly to debentureholders or creditors of the transferor company are NOT part of purchase consideration.', false, null, 'What it does: defines exactly what counts inside Purchase Consideration and how to compute it under all four ICAI methods.
Who it binds: the transferee and transferor when recording the Business Purchase price.
When it bites: in almost every practical AS 14 exam problem—an error in PC cascades into wrong Goodwill/Capital Reserve and wrong Realisation profit.
What happens: if the question gives exact payments to equity and preference shareholders, always use the Net Payment Method first; only fall back to Net Assets if payments to shareholders are not fully specified.
The carve-out: debentures discharged by issuing new debentures in the transferee, or cash paid to settle creditors/liquidation expenses, are NEVER added to PC—record them as liability settlements.', 'Example 1 (Net Payment) — Transferee issues 1,00,000 equity shares of Rs. 10 each at Rs. 15 per share to equity holders, pays Rs. 5,00,000 in 8% preference shares to preference holders, and issues Rs. 3,00,000 new debentures to old debentureholders. PC = (1,00,000 x 15) + 5,00,000 = Rs. 20,00,000 (Rs. 3,00,000 debentures excluded from PC).
Example 2 (Net Assets) — Assets taken over at agreed value Rs. 48,00,000 (excluding Rs. 2,00,000 Preliminary Expenses); Trade Payables Rs. 8,00,000 and 10% Debentures Rs. 6,00,000 taken over. PC = 48,00,000 - (8,00,000 + 6,00,000) = Rs. 34,00,000.', 'ICAI routinely puts debenture discharge or liquidation expenses inside the payment paragraph to trap students into inflating Purchase Consideration, and asks students to switch to Net Assets when swap details are partial.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (676, 93, 'AS 14.5', 'Methods of Accounting for Amalgamations - Pooling of Interests and Purchase', 'Accounting Standards (AS)', '2026-27', null, '1. Pooling of Interests Method (Mergers Only):
   - Assets and liabilities recorded at existing book values (adjusted only for uniform accounting policies).
   - Identity of ALL reserves (General Reserve, Capital Reserve, Securities Premium, P&L balance) of the transferor is preserved.
   - Difference between Purchase Consideration and Transferor''s Share Capital is adjusted in General Reserve / Reserves (excess PC debited; shortfall credited to Capital/General Reserve).
2. Purchase Method (Purchases Only):
   - Assets and liabilities recorded either at book values or by allocating consideration to individual assets/liabilities at fair values.
   - Reserves of transferor (General Reserve, P&L) are NOT carried forward.
   - Excess of PC over Net Assets Acquired -> debited to Goodwill (amortised over useful life, ordinarily <= 5 years unless longer period justified under AS 14). Deficit -> credited to Capital Reserve.
   - Statutory Reserves (e.g. Export Profit Reserve, Investment Allowance Reserve) required by law to remain open are brought in via: Amalgamation Adjustment Deficit A/c Dr. To Statutory Reserve A/c.', null, 'Comparing PC against Net Assets in a Pooling merger, or amortising Capital Reserve in a Purchase, or omitting Amalgamation Adjustment Deficit from Reserves & Surplus.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Pooling = PC vs Share Capital (Reserves survive, no Goodwill); Purchase = PC vs Net Assets (Goodwill/Cap Res, 5-yr amortisation, Stat Res via Deficit).', 25, 'AS 14 prescribes two mutually exclusive accounting methods: the Pooling of Interests Method for an amalgamation in the nature of merger, and the Purchase Method for an amalgamation in the nature of purchase. Under the Pooling of Interests Method, assets, liabilities, and reserves of the transferor are recorded at existing carrying amounts; under the Purchase Method, assets and liabilities are incorporated at carrying amounts or fair values.', false, null, 'What it does: contrasts every line-item rule between Pooling of Interests (Merger) and Purchase accounting.
Who it binds: the transferee company preparing post-amalgamation Balance Sheet and Reserves notes.
When it bites: when computing Goodwill/Capital Reserve vs Reserve adjustment, and when handling Statutory Reserves.
What happens: Merger preserves reserves and adjusts PC-vs-Share-Capital difference in Reserves; Purchase wipes non-statutory reserves, compares PC-vs-Net-Assets for Goodwill/Capital Reserve, and uses Amalgamation Adjustment Deficit for Statutory Reserves.
The carve-out: under AS 14, goodwill recognised in a Purchase is amortised systematically over its useful life, ordinarily not exceeding 5 years unless a somewhat longer period can be justified.', 'Example 1 (Pooling) — Transferor Equity Share Capital Rs. 20,00,000, General Reserve Rs. 8,00,000; PC paid in equity shares Rs. 23,00,000. Excess PC over Share Capital = Rs. 3,00,000 is deducted from Reserves, leaving Rs. 5,00,000 General Reserve in the merged Balance Sheet (zero Goodwill).
Example 2 (Purchase) — Net Assets Acquired = Rs. 32,00,000, PC = Rs. 36,00,000, Statutory Export Reserve = Rs. 2,50,000. Goodwill = 36,00,000 - 32,00,000 = Rs. 4,00,000; additionally debit Amalgamation Adjustment Deficit Rs. 2,50,000 and credit Export Reserve Rs. 2,50,000.', 'ICAI tests the exact contrast: in Pooling, compare PC against Share Capital ONLY (adjusting in Reserves); in Purchase, compare PC against Net Assets (Goodwill/Capital Reserve) and show Amalgamation Adjustment Deficit under Reserves & Surplus (negative) as per Schedule III.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (677, 93, 'AS 14.6', 'Journal Entries to Close the Books of the Vendor Company', 'Accounting Standards (AS)', '2026-27', null, '1. Step 1 — Transfer Assets at Book Value: Realisation A/c Dr. To Individual Assets A/c (ONLY real assets at book value; exclude fictitious assets like P&L Dr., Preliminary Expenses; transfer cash/bank ONLY if taken over by transferee).
2. Step 2 — Transfer External Liabilities & Provisions: Individual Liabilities / Provisions (e.g. Provision for Doubtful Debts, Depreciation Fund) Dr. To Realisation A/c.
3. Step 3 — Record Purchase Consideration Due: Transferee Company A/c Dr. To Realisation A/c.
4. Step 4 — Assets/Liabilities Not Taken Over: Sale of unacquired asset -> Bank A/c Dr. To Realisation A/c; payment of unacquired liability -> Realisation A/c Dr. To Bank A/c. Liquidation expenses borne by vendor -> Realisation A/c Dr. To Bank A/c.
5. Step 5 — Preference Shareholders Settlement: Transfer Pref Share Capital to Pref Shareholders A/c; any premium/discount on settlement goes to Realisation A/c.
6. Step 6 — Close Equity & Realisation: Equity Share Capital + Reserves/P&L(Cr.) Dr. To Equity Shareholders A/c (and transfer fictitious assets/P&L Dr. to Equity Shareholders A/c). Transfer Realisation Profit/Loss to Equity Shareholders A/c.
7. Step 7 — Receipt & Distribution of PC: Shares in Transferee A/c + Bank A/c Dr. To Transferee Company A/c; then Equity Shareholders A/c Dr. To Shares in Transferee / Bank A/c.', null, 'Crediting Realisation A/c with agreed values when closing vendor assets, or transferring Cash/Bank into Realisation A/c when cash was retained by the vendor to pay liquidation expenses.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'Book Value -> Realisation; Share Cap/Reserves/Fictitious -> Shareholders; PC Due -> Transferee Dr to Realisation; Zero Balance at End.', 30, 'In the books of the transferor (vendor) company, all assets and external liabilities are closed through a Realisation Account, share capital and accumulated reserves/losses are transferred to the Equity Shareholders Account (and Preference Shareholders Account where applicable), and the discharge of Purchase Consideration closes the transferee and shareholder accounts completely.', false, null, 'What it does: gives the 7-step closing sequence in the vendor company''s ledger so every account totals zero at liquidation.
Who it binds: the transferor (vendor) company winding up its books.
When it bites: whenever a practical problem asks for Realisation Account, Equity Shareholders Account, or Vendor Journal Entries.
What happens: every external asset/liability passes through Realisation A/c at book value (never agreed value!), while internal capital, reserves, and fictitious assets go straight to Equity Shareholders A/c.
The carve-out: if the transferee reimburses or directly pays liquidation expenses on behalf of the vendor, either pass no entry (if paid directly) or debit Transferee & credit Bank, then debit Bank & credit Transferee—leaving Realisation A/c untouched.', 'Example 1 — Vendor has Machinery Book Value Rs. 10,00,000 (agreed takeover value Rs. 12,00,000) and Preliminary Expenses Rs. 50,000. Transfer Machinery at Rs. 10,00,000 to Realisation A/c (never Rs. 12,00,000!), and transfer Preliminary Expenses Rs. 50,000 directly to Debit of Equity Shareholders A/c.
Example 2 — Vendor bears liquidation expenses Rs. 30,000: Realisation A/c Dr. 30,000 To Bank A/c 30,000. If Transferee bears it directly: no entry in Vendor books.', 'ICAI checks three classic vendor traps: transferring assets at agreed value instead of book value into Realisation A/c, putting fictitious assets into Realisation A/c, and failing to route preference redemption premium/discount through Realisation A/c.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (678, 93, 'AS 14.7', 'Entries in the Books of the Purchasing Company (Transferee Company)', 'Accounting Standards (AS)', '2026-27', null, '1. Entry 1 — Business Purchase Due: Business Purchase A/c Dr. To Liquidator of Transferor Co. A/c (with PC).
2. Entry 2 — Assets & Liabilities Incorporation:
   - Purchase Method: Assets (at agreed/fair value) Dr., Goodwill A/c Dr. (if balancing debit) To Liabilities (at agreed value), To Business Purchase A/c, To Capital Reserve A/c (if balancing credit).
   - Pooling Method: Assets (at book value) Dr. To Liabilities (at book value), To Reserves of Transferor (adjusted for PC minus Share Capital), To Business Purchase A/c.
3. Entry 3 — Discharge of PC: Liquidator of Transferor Co. A/c Dr. To Equity Share Capital / Securities Premium / Preference Share Capital / Bank A/c.
4. Entry 4 — Statutory Reserve (Purchase Method Only): Amalgamation Adjustment Deficit A/c Dr. To Statutory Reserve A/c.
5. Entry 5 — Debenture Discharge & Liquidation Expenses: Old Debentures Dr. (if taken over) To New Debentures / Bank; Liquidation expenses paid by transferee in Purchase Method -> Goodwill A/c Dr. (or Capital Reserve Dr.) To Bank A/c; in Pooling -> General Reserve / P&L Dr. To Bank A/c.
6. Entry 6 — Inter-Company Eliminations: Cancel mutual debtors/creditors (Creditors Dr. To Debtors); eliminate unrealised profit on unsold inter-company stock (Goodwill/Capital Reserve or P&L/General Reserve Dr. To Stock Reserve A/c).', null, 'Debiting liquidation expenses paid by the transferee to P&L in a Purchase instead of Goodwill/Capital Reserve, or forgetting to adjust unrealised profit on unsold inter-company stock.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', 'BP -> Incorporate -> Pay Liquidator -> Stat Reserve (if Purchase) -> Liq Exp to Goodwill -> Cancel Mutuals & Stock Profit.', 35, 'In the books of the transferee (purchasing) company, the amalgamation is initiated by debiting Business Purchase Account and crediting Liquidator of Transferor Company Account with the Purchase Consideration, followed by incorporating assets, liabilities, and (in a merger) reserves or (in a purchase) Goodwill/Capital Reserve, and discharging consideration plus eliminating inter-company balances.', false, null, 'What it does: gives the complete journal blueprint for the transferee company under both Purchase and Pooling methods.
Who it binds: the purchasing (transferee) company recording the takeover and preparing the post-amalgamation Balance Sheet.
When it bites: whenever a problem requires Transferee Journal Entries and Post-Amalgamation Balance Sheet (Schedule III).
What happens: Business Purchase A/c always cancels out to zero in Entry 2; Liquidator A/c cancels out to zero in Entry 3; and inter-company owings plus stock reserve are eliminated.
The carve-out: when the transferee pays the transferor''s liquidation expenses in a Purchase, debit Goodwill (or Capital Reserve) — NOT P&L — whereas in a Merger/Pooling, debit General Reserve/P&L.', 'Example 1 — Transferee owes Rs. 1,50,000 to Transferor for goods sold at 20% profit on cost; Rs. 60,000 of those goods remain unsold on the amalgamation date. Cancel mutual owing: Trade Payables Dr. 1,50,000 To Trade Receivables 1,50,000. Unrealised profit = 60,000 x (20/120) = Rs. 10,000: Goodwill (Purchase) or General Reserve (Merger) Dr. 10,000 To Stock 10,000.
Example 2 — Transferee discharges Transferor''s Rs. 5,00,000 10% Debentures at a 10% premium by issuing 12% Debentures at par: incorporate liability at Rs. 5,50,000 in Entry 2, then debit 10% Debentures 5,50,000 To 12% Debentures 5,50,000.', 'ICAI tests three high-mark adjustments in Transferee books: (1) incorporating debentures at agreed discharge value (including premium), (2) debiting liquidation expenses to Goodwill/Capital Reserve (not P&L) in Purchase, and (3) eliminating unrealised stock profit on inter-company inventory.', '2026-12-04 16:41:29', '2026-12-04 16:41:29'),
  (680, 1, 'Sec 2(1)', 'Definition of "Abridged Prospectus"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: A memorandum containing the salient (key) features of a full prospectus.
2. Governing Authority: Salient features are specified by SEBI (Securities and Exchange Board of India) through its regulations.
3. Operational Link (Sec 33): No form of application for the purchase of any securities of a company shall be issued unless accompanied by an abridged prospectus (subject to statutory exceptions like underwriting or private offer).', null, 'ICAI Trap: Writing that the Central Government or ROC prescribes the contents of an abridged prospectus. Under Section 2(1), SEBI specifies the salient features by regulations.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ABRIDGED = Mini-Prospectus carrying SEBI-specified Salient Features attached to application forms!', 2, 'Section 2(1) of the Companies Act, 2013:
''abridged prospectus'' means a memorandum containing such salient features of a prospectus as may be specified by the Securities and Exchange Board by making regulations in this behalf;', false, null, 'What it does — It defines an abridged prospectus as a concise memorandum setting out the key highlights of a full prospectus.
Who it binds — Every company issuing application forms for public subscription to its securities, and SEBI which specifies the required contents.
When it bites — Whenever a public company issues application forms for the purchase of its securities under Section 33.
What happens — Instead of printing and distributing the bulky full prospectus with every application form, the company attaches this shorter SEBI-compliant summary containing all salient features.
The exception / carve-out — Section 2(1) itself carries no carve-out, though Section 33 lists specific situations where an application form need not carry an abridged prospectus.', 'Example 1 — A public company launches an IPO and distributes 50,000 physical and electronic application forms. Each form carries a summary memorandum formatted per SEBI regulations rather than the 400-page prospectus; that summary is an abridged prospectus under Section 2(1).
Example 2 — A company drafts its own two-page marketing leaflet omitting SEBI-specified salient features and calls it an abridged prospectus. It does not qualify under Section 2(1) because the salient features must match SEBI regulations.', 'ICAI tests who specifies the salient features of an abridged prospectus (SEBI, not MCA/ROC) and links Section 2(1) with Section 33 application-form rules.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (681, 1, 'Sec 2(2)', 'Definition of "Accounting Standards"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Reference: Refers to accounting standards or any addendum thereto prescribed under Section 133.
2. Prescription Process (Sec 133): Central Government prescribes them as recommended by ICAI, in consultation with and after examination of recommendations made by the National Financial Reporting Authority (NFRA).
3. Two Frameworks in Force: Companies (Accounting Standards) Rules, 2021 (AS) or Companies (Indian Accounting Standards) Rules, 2015 (Ind AS), based on prescribed criteria.', null, 'ICAI Trap: Saying ICAI directly notifies Accounting Standards for companies. ICAI recommends them, NFRA is consulted to examine them, and the Central Government prescribes them under Section 133.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'Sec 2(2) -> Sec 133: ICAI recommends -> NFRA examines -> Central Govt prescribes!', 3, 'Section 2(2) of the Companies Act, 2013:
''accounting standards'' means the standards of accounting or any addendum thereto for companies or class of companies referred to in section 133;', false, null, 'What it does — It anchors the phrase accounting standards wherever used in the Act to the standards and addenda prescribed under Section 133.
Who it binds — Every company or class of companies preparing financial statements under the Act.
When it bites — Whenever financial statements are drawn up or audited for compliance with Section 129 and Section 133.
What happens — Under Section 133, the Central Government prescribes the standards of accounting or any addendum as recommended by ICAI in consultation with and after examination by NFRA, resulting in either the Companies (Accounting Standards) Rules, 2021 or the Ind AS Rules, 2015.
The exception / carve-out — There is no carve-out in the definition itself; applicability between AS and Ind AS depends on the criteria in the Rules.', 'Example 1 — A listed company prepares its financial statements under Ind AS notified under the Companies (Indian Accounting Standards) Rules, 2015. Those Ind AS and any notified addenda are accounting standards under Section 2(2) read with Section 133.
Example 2 — An unlisted small manufacturing company outside Ind AS thresholds follows the Companies (Accounting Standards) Rules, 2021. Those standards satisfy Section 2(2) for that class of companies.', 'ICAI connects Section 2(2) with Section 133 to ask the three-step chain for prescribing accounting standards: ICAI recommendation, NFRA consultation/examination, and Central Government prescription.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (682, 1, 'Sec 2(3)', 'Definition of "Alter" or "Alteration"', 'Companies Act, 2013', '2026-27', null, '1. Inclusive Scope: Covers three distinct modes of change — (a) additions, (b) omissions (deletions), and (c) substitutions (replacements).
2. Application: Applies whenever the Act governs alteration of Memorandum (Sec 13), Articles (Sec 14), Share Capital (Sec 61), or Register entries.', null, 'ICAI Trap: Thinking deleting a clause from MOA/AOA without adding anything new is not an ''alteration''. Omission alone is an alteration under Section 2(3) and triggers Sec 13/14 procedure.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ALTER = A-O-S (Additions, Omissions, Substitutions)!', 4, 'Section 2(3) of the Companies Act, 2013:
''alter'' or ''alteration'' includes the making of additions, omissions and substitutions;', false, null, 'What it does — It widens the words alter and alteration so they cover adding new text, deleting existing text, or replacing text.
Who it binds — Every company changing its memorandum, articles, or capital clauses under the Act.
When it bites — Whenever a company adds a clause, omits an existing clause, or substitutes wording in a corporate document.
What happens — All three actions trigger the statutory alteration procedure (such as a special resolution and filing under Section 13 or Section 14), not just adding new clauses.
The exception / carve-out — There is no carve-out; even removing a single line from the objects clause or articles counts as an alteration.', 'Example 1 — A private company merely deletes one restriction clause from its articles without adding any new word. Under Section 2(3), that omission is an alteration, so Section 14 applies.
Example 2 — A company replaces an existing sub-clause in its objects clause with new wording. That substitution is an alteration requiring compliance with Section 13.', 'ICAI tests whether mere deletion (omission) or replacement (substitution) in MOA/AOA triggers Sections 13 and 14; Section 2(3) makes all three alterations.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (683, 1, 'Sec 2(5)', 'Definition of "Articles"', 'Companies Act, 2013', '2026-27', null, '1. Covers Four Forms: Articles of association (a) as originally framed, (b) as altered from time to time, (c) applied under any previous company law (e.g., Table A of 1956 Act), or (d) applied under the 2013 Act (e.g., Table F of Schedule I where not excluded/modified u/s 5(8)).
2. Internal Charter: Works alongside Section 5 (Articles) and Section 10 (Contractual binding effect).', null, 'ICAI Trap: Forgetting that model regulations (like Table F) deemed to apply under Section 5(8) when not excluded also count as the company''s ''articles'' under Section 2(5).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ARTICLES = Original + Altered + Previous Act + 2013 Act model tables!', 5, 'Section 2(5) of the Companies Act, 2013:
''articles'' means the articles of association of a company as originally framed or as altered from time to time or applied in pursuance of any previous company law or of this Act;', false, null, 'What it does — It defines articles as the company''s articles of association, whether original, amended, carried over from earlier company law, or applied automatically under this Act.
Who it binds — Every company, whether incorporated under the 2013 Act or an earlier Act, and its members.
When it bites — Whenever the Act tests what rules govern the internal management of the company.
What happens — A company''s governing articles include not only the document signed at incorporation, but every valid alteration made later and any model table provisions applicable by default under Section 5(8) or previous company laws.
The exception / carve-out — There is no carve-out; any valid alteration or statutorily applied model clause becomes part of the articles.', 'Example 1 — A company incorporated in 2005 under the Companies Act, 1956 adopted Table A and amended two clauses in 2022. Both the carried-over Table A rules and the 2022 amendments are its ''articles'' under Section 2(5).
Example 2 — A company incorporated in 2025 registers articles that are silent on forfeiture of shares and do not exclude Table F. Under Section 5(8) read with Section 2(5), Table F''s forfeiture regulations operate as its articles.', 'ICAI tests whether Table F regulations applied by default or articles framed under the 1956 Act fall within ''articles''; Section 2(5) covers both.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (684, 1, 'Sec 2(7)', 'Definition of "Auditing Standards"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Reference: Refers to Standards on Auditing (SAs) or any addendum thereto referred to in Section 143(10).
2. Prescription Mechanism [Sec 143(10)]: Central Government may prescribe auditing standards as recommended by ICAI, in consultation with and after examination of recommendations made by NFRA.
3. Deemed Validity Proviso: Until any auditing standards are notified by Central Government, any standards of auditing specified by ICAI are DEEMED to be the auditing standards.', null, 'ICAI Trap: Thinking ICAI''s Standards on Auditing have no legal force under the Companies Act until notified by MCA. Under the proviso to Sec 143(10), ICAI-specified standards are deemed to be auditing standards until notification.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'Sec 2(7) -> Sec 143(10): CG notifies (ICAI + NFRA); until then ICAI''s SAs are DEEMED valid!', 7, 'Section 2(7) of the Companies Act, 2013:
''auditing standards'' means the standards of auditing or any addendum thereto for companies or class of companies referred to in sub-section (10) of section 143.', false, null, 'What it does — It defines auditing standards as the standards of auditing or any addendum thereto for companies referred to in Section 143(10).
Who it binds — Statutory auditors conducting audits of companies under the Companies Act, 2013.
When it bites — Whenever an auditor performs an audit and signs an audit report under Section 143.
What happens — Under Section 143(10), the Central Government may prescribe auditing standards recommended by ICAI after consultation with and examination by NFRA.
The exception / carve-out — Under the proviso to Section 143(10), until the Central Government notifies auditing standards, the standards of auditing specified by ICAI are deemed to be the auditing standards.', 'Example 1 — An auditor conducts a statutory audit of a company before the Central Government separately notifies a specific Standard on Auditing. Because of the proviso to Section 143(10), the Standards on Auditing specified by ICAI apply as deemed auditing standards under Section 2(7).
Example 2 — An addendum to an auditing standard is issued under Section 143(10). Section 2(7) explicitly covers both the standards and any addendum thereto.', 'ICAI tests the cross-link between Section 2(7) and Section 143(10), specifically the deeming proviso giving legal status to ICAI''s Standards on Auditing pending Central Government notification.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (685, 1, 'Sec 2(8)', 'Definition of "Authorised Capital" or "Nominal Capital"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Ceiling: Maximum amount of share capital a company is authorised by its Memorandum of Association (Capital Clause u/s 4(1)(e)) to issue.
2. Synonyms: Authorised capital and Nominal capital mean the exact same thing.
3. Alteration: Cannot issue shares beyond this ceiling without first altering the Capital Clause of MOA under Section 61.', null, 'ICAI Trap: Confusing Authorised Capital (MOA ceiling) with Issued Capital (Sec 2(50)) or Paid-up Capital (Sec 2(64)). Stamp duty and ROC registration fees at incorporation depend on Authorised Capital, whereas thresholds like Small Company use Paid-up Capital.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'AUTHORISED = NOMINAL = MOA Ceiling (max share capital allowed)!', 8, 'Section 2(8) of the Companies Act, 2013:
''authorised capital'' or ''nominal capital'' means such capital as is authorised by the memorandum of a company to be the maximum amount of share capital of the company;', false, null, 'What it does — It defines authorised capital (also called nominal capital) as the upper limit of share capital stated in the company''s memorandum.
Who it binds — The company and its Board when deciding how many shares can be issued.
When it bites — At incorporation and whenever the company proposes to allot new shares.
What happens — The company cannot issue share capital exceeding its authorised capital unless it first alters the capital clause of its memorandum under Section 61.
The exception / carve-out — There is no carve-out; every share issue must stay within the ceiling stated in the memorandum.', 'Example 1 — A company''s memorandum states its capital clause as Rs. 50 lakh divided into 5,00,000 equity shares of Rs. 10 each, and it has issued shares worth Rs. 30 lakh. Its authorised (nominal) capital is Rs. 50 lakh, leaving headroom of Rs. 20 lakh for future issues.
Example 2 — The Board of that company wants to issue Rs. 25 lakh more equity shares, taking total issued capital to Rs. 55 lakh. Because Rs. 55 lakh exceeds the Rs. 50 lakh authorised capital, the company must first increase its authorised capital under Section 61.', 'ICAI tests whether a company can allot shares beyond its authorised capital without altering its MOA under Section 61, and distinguishes authorised capital from issued, subscribed and paid-up capital.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (686, 1, 'Sec 2(12)', 'Definition of "Book and Paper" and "Book or Paper"', 'Companies Act, 2013', '2026-27', null, '1. Seven Covered Items: Books of account, deeds, vouchers, writings, documents, minutes, and registers.
2. Medium-Neutral: Covers records maintained either on physical paper OR in electronic form.
3. Operational Significance: Used in inspection, inquiry, and production of records (e.g., Sec 206/207) so companies cannot withhold digital files.', null, 'ICAI Trap: Thinking ''book and paper'' only refers to physical bound books. Section 2(12) explicitly includes electronic form.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'BOOK & PAPER = Books, Deeds, Vouchers, Writings, Docs, Minutes, Registers (Paper or Digital)!', 11, 'Section 2(12) of the Companies Act, 2013:
''book and paper'' and ''book or paper'' include books of account, deeds, vouchers, writings, documents, minutes and registers maintained on paper or in electronic form;', false, null, 'What it does — It gives the expressions book and paper and book or paper a wide, format-neutral meaning covering both physical and digital corporate records.
Who it binds — Every company maintaining corporate, financial or secretarial records, and officers producing them for inspection.
When it bites — Whenever the Act requires a company to maintain, inspect, or produce its books and papers.
What happens — Books of account, deeds, vouchers, writings, documents, minutes and registers all qualify whether stored on paper or in electronic form.
The exception / carve-out — There is no carve-out; electronic records carry the exact same legal coverage as physical books.', 'Example 1 — A company maintains its minutes books, share registers and vouchers exclusively on cloud servers in electronic form. All of them qualify as ''book and paper'' under Section 2(12).
Example 2 — During an inspection, a company cannot refuse to hand over digital PDF vouchers on the ground that ''paper'' means printed sheets; electronic form is expressly covered.', 'ICAI asks whether electronic records, minutes, or vouchers fall within ''book and paper'' — Section 2(12) includes all seven categories in either paper or electronic form.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (687, 1, 'Sec 2(14)', 'Definition of "Branch Office"', 'Companies Act, 2013', '2026-27', null, '1. Self-Designation Test: Any establishment described as a ''branch office'' by the company itself.
2. Relevance: Relevant for keeping branch books of account (Sec 128 proviso — summarized returns sent to registered office at intervals not exceeding 3 months) and branch audit (Sec 143(8)).', null, 'ICAI Trap: Inventing a turnover or employee headcount test for a branch office. Section 2(14) depends purely on whether the company describes the establishment as a branch office.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'BRANCH OFFICE = Whatever establishment the company itself describes as a Branch Office!', 13, 'Section 2(14) of the Companies Act, 2013:
''branch office'', in relation to a company, means any establishment described as such by the company;', false, null, 'What it does — It defines a branch office simply as any establishment described as such by the company.
Who it binds — The company and its statutory/branch auditors.
When it bites — Whenever the company sets up an outstation establishment and designates it as a branch office.
What happens — Once described as a branch office, provisions such as keeping branch books and sending quarterly summarised returns under Section 128, and branch audit rules under Section 143(8), apply to it.
The exception / carve-out — There is no statutory size or revenue threshold; the company''s own designation controls.', 'Example 1 — A Mumbai-headquartered company opens a sales depot in Pune and designates it in its internal records and signage as its ''Pune Branch Office''. Under Section 2(14), it is a branch office regardless of its revenue size.
Example 2 — Once designated as a branch office, proper books for Pune transactions must be kept and periodic summarised returns sent to the Mumbai registered office under Section 128.', 'ICAI tests this short definition in MCQs by contrasting self-designation (''described as such by the company'') against invented headcount or turnover tests.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (688, 1, 'Sec 2(15)', 'Definition of "Called-up Capital"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: That portion of subscribed share capital which the company has demanded (''called'') from shareholders for payment.
2. Distinction: Subscribed Capital = total face value agreed to be taken; Called-up Capital = part actually demanded; Paid-up Capital = part actually received/credited as paid-up.', null, 'ICAI Trap: Confusing called-up capital (demanded) with paid-up capital (actually paid/credited). Calls in arrear remain part of called-up capital even though unpaid.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'Authorised -> Issued -> Subscribed -> CALLED-UP (demanded by company) -> Paid-up!', 14, 'Section 2(15) of the Companies Act, 2013:
''called-up capital'' means such part of the capital, which has been called for payment;', false, null, 'What it does — It defines called-up capital as that part of the company''s capital which has been called for payment from shareholders.
Who it binds — The company making calls on shares and shareholders liable to pay those calls.
When it bites — When the Board makes an allotment call or subsequent call on partly paid shares.
What happens — The demanded amount becomes called-up capital; if a shareholder pays less than what was called, the shortfall is calls in arrear, while the full called amount remains called-up capital.
The exception / carve-out — Calls paid in advance (not yet called by the company) are not part of called-up capital.', 'Example 1 — A company issues 10,000 shares of Rs. 10 face value (subscribed capital Rs. 1,00,000) and calls Rs. 7 per share. Called-up capital is 10,000 x Rs. 7 = Rs. 70,000.
Example 2 — On those shares, holders of 9,000 shares pay Rs. 7 and one holder of 1,000 shares pays only Rs. 5 (Rs. 2 in arrear). Called-up capital is still Rs. 70,000, while paid-up capital is (9,000 x 7) + (1,000 x 5) = Rs. 68,000.', 'ICAI gives share-call figures with arrears or calls-in-advance and asks you to compute called-up capital versus paid-up capital.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (689, 1, 'Sec 2(16)', 'Definition of "Charge"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: An interest or lien created on the property or assets of a company (or any of its undertakings, or both) as security, and INCLUDES a mortgage.
2. Link to Chapter VI (Sec 77-87): Every company creating a charge within or outside India on its property/assets/undertakings must register particulars with ROC within 30 days (Form CHG-1 / CHG-9).', null, 'ICAI Trap: Treating a ''mortgage'' as outside the definition of ''charge'' so it wouldn''t need registration u/s 77. Section 2(16) expressly includes a mortgage within ''charge''.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CHARGE = Interest/Lien on Assets/Undertaking as Security (INCLUDES Mortgage)!', 15, 'Section 2(16) of the Companies Act, 2013:
''charge'' means an interest or lien created on the property or assets of a company or any of its undertakings or both as security and includes a mortgage;', false, null, 'What it does — It defines a charge as a security interest or lien over a company''s property, assets, or undertakings, and expressly includes a mortgage.
Who it binds — Every company borrowing on security and every lender/charge-holder taking security.
When it bites — Whenever a company creates a fixed charge, floating charge, hypothecation, pledge or mortgage over its assets or undertaking as security.
What happens — Because the arrangement is a charge, the registration duties and priority rules in Sections 77 to 87 apply.
The exception / carve-out — There is no carve-out in Section 2(16); any asset-backed security interest, including a mortgage, is a charge.', 'Example 1 — A company mortgages its factory land and building to a bank to secure a term loan of Rs. 5 crore. Because Section 2(16) includes a mortgage within ''charge'', the company must register the charge with the Registrar under Section 77.
Example 2 — A company creates a floating hypothecation over its inventory and book debts as security for a working-capital limit. That is an interest on assets as security and is a charge under Section 2(16).', 'ICAI links Section 2(16) with Section 77 to test whether mortgages, overseas assets, or undertakings fall inside ''charge'' and require registration.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (690, 1, 'Sec 2(17)', 'Definition of "Chartered Accountant"', 'Companies Act, 2013', '2026-27', null, '1. Dual Requirement: Must be (a) a Chartered Accountant under Section 2(1)(b) of the Chartered Accountants Act, 1949 (member of ICAI), AND (b) holding a valid Certificate of Practice (COP) under Section 6(1) of that Act.
2. Exam Relevance: Merely passing CA Finals or being an ICAI member in employment without a COP does NOT satisfy ''chartered accountant'' for statutory certifications/audits under the Companies Act.', null, 'ICAI Trap: Thinking a CA working as a full-time employee (without a Certificate of Practice) qualifies as a ''chartered accountant'' under Section 2(17) to sign Sec 7(1)(b) or Sec 10A declarations.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'SEC 2(17) CA = ICAI Member u/s 2(1)(b) + Valid COP u/s 6(1)!', 16, 'Section 2(17) of the Companies Act, 2013:
''chartered accountant'' means a chartered accountant as defined in clause (b) of sub-section (1) of section 2 of the Chartered Accountants Act, 1949 who holds a valid certificate of practice under sub-section (1) of section 6 of that Act;', false, null, 'What it does — It defines who counts as a chartered accountant for the Companies Act by requiring both ICAI membership and a valid certificate of practice.
Who it binds — Professionals certifying incorporation forms, verifying INC-20A declarations, or acting as company auditors.
When it bites — Whenever the Companies Act requires a chartered accountant (for example under Section 7, Section 10A, or Section 141).
What happens — A member of ICAI who does not hold a valid Certificate of Practice under Section 6(1) of the Chartered Accountants Act, 1949 does not satisfy this definition.
The exception / carve-out — There is no exception; a valid Certificate of Practice is strictly required.', 'Example 1 — Mr. X is a qualified CA working full-time as Finance Controller of a company and has surrendered his Certificate of Practice. He cannot sign the professional declaration in Form INC-8 under Section 7(1)(b) because he lacks a valid COP under Section 6(1).
Example 2 — Ms. Y is a practising CA holding a valid COP under Section 6(1) of the CA Act, 1949. She satisfies Section 2(17) and can verify Form INC-20A under Section 10A.', 'ICAI tests whether an ICAI member without a Certificate of Practice can act as a ''chartered accountant'' under Section 2(17) — the answer is no.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (691, 1, 'Sec 2(18)', 'Definition of "Chief Executive Officer (CEO)"', 'Companies Act, 2013', '2026-27', null, '1. Designation Rule: Means an officer of the company who has been designated as Chief Executive Officer by the company.
2. KMP & Officer in Default: Read with Section 2(51) (KMP), Section 203 (mandatory KMP appointment), and Section 2(60) (Officer who is in default).', null, 'ICAI Trap: Confusing Sec 2(18) (CEO — officer designated as such) with Sec 2(19) (CFO — person appointed as CFO), or assuming a CEO must be a director (a CEO need not be a director).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CEO 2(18) = Officer DESIGNATED as CEO (unlike CFO 2(19) = person APPOINTED as CFO)!', 17, 'Section 2(18) of the Companies Act, 2013:
''Chief Executive Officer'' means an officer of a company, who has been designated as such by it;', false, null, 'What it does — It defines Chief Executive Officer as an officer of a company whom the company has designated as its CEO.
Who it binds — The officer so designated and the company.
When it bites — Once the company designates an officer as CEO, bringing that person into Key Managerial Personnel under Section 2(51).
What happens — As a KMP, the CEO is covered by Section 203 appointment rules, financial-statement signing duties under Section 134(1) where applicable, and officer-in-default liability under Section 2(60).
The exception / carve-out — There is no requirement in Section 2(18) that the CEO must also be a director on the Board.', 'Example 1 — A listed company''s Board designates its Senior Vice President (not a director) as Chief Executive Officer. Under Section 2(18), he is the CEO and counts as KMP under Section 2(51)(i).
Example 2 — An employee informally uses the title ''Head of Operations'' without being designated as CEO by the company. He is not a CEO under Section 2(18).', 'ICAI links Section 2(18) with Section 2(51) and Section 203, testing that a CEO is an officer designated as such and need not hold a Board seat.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (692, 1, 'Sec 2(21)', 'Definition of "Company Limited by Guarantee"', 'Companies Act, 2013', '2026-27', null, '1. Guarantee Liability: Liability of each member is capped by the Memorandum (Liability Clause u/s 4(1)(d)(ii)) to the fixed amount undertaken to be contributed to company assets upon winding up.
2. Trigger Point: Guarantee amount can ONLY be called upon in the event of winding up (not during the company''s going-concern life).
3. Share Capital Optional: May be formed with or without share capital (Tables B & C in Schedule I).', null, 'ICAI Trap: Thinking a company limited by guarantee can demand the guaranteed sum from members while the company is a going concern (before winding up). The undertaking applies only in the event of winding up.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'GUARANTEE CO 2(21) = Pay promised Guarantee ONLY at Winding Up!', 20, 'Section 2(21) of the Companies Act, 2013:
''company limited by guarantee'' means a company having the liability of its members limited by the memorandum to such amount as the members may respectively undertake to contribute to the assets of the company in the event of its being wound up;', false, null, 'What it does — It defines a company limited by guarantee as a company whose members'' liability is capped by its memorandum to the sum they undertake to contribute if the company is wound up.
Who it binds — The members of the guarantee company (and past members within one year of cessation under Section 4(1)(d)(ii)).
When it bites — Only in the event of the company being wound up, not while it operates normally.
What happens — Each member''s maximum liability towards the company''s debts and winding-up costs is the guarantee amount stated in the memorandum (plus any unpaid share amount if it also has share capital).
The exception / carve-out — Under Section 4(7), if the guarantee company has no share capital, no provision in its MOA or AOA can give a non-member a right to participate in divisible profits.', 'Example 1 — Each of 100 members of a sports club registered as a company limited by guarantee undertakes in the MOA to contribute up to Rs. 25,000 in winding up. While the club is solvent and operating, the Board cannot demand that Rs. 25,000 from members.
Example 2 — When that club goes into winding up with unpaid liabilities, each member can be called upon to contribute up to Rs. 25,000, and no more.', 'ICAI tests when the guarantee can be enforced (only on winding up) and pairs Section 2(21) with Section 4(1)(d)(ii) and Section 4(7).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (693, 1, 'Sec 2(22)', 'Definition of "Company Limited by Shares"', 'Companies Act, 2013', '2026-27', null, '1. Unpaid-Amount Cap: Member''s liability is strictly limited by the Memorandum to the amount remaining unpaid on the shares held by that member.
2. Fully Paid Shares: Once shares are fully paid up, the member''s liability is zero even if the company enters winding up with huge debts.
3. Call Timing: Unlike a guarantee company, unpaid share capital can be called up either during the company''s lifetime or upon winding up.', null, 'ICAI Trap: Charging a shareholder for securities premium or company debts beyond the unpaid face value of shares held. Once face value is fully paid, liability is nil.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'LIMITED BY SHARES 2(22) = Face Value minus Paid = Max Liability!', 21, 'Section 2(22) of the Companies Act, 2013:
''company limited by shares'' means a company having the liability of its members limited by the memorandum to the amount, if any, unpaid on the shares respectively held by them;', false, null, 'What it does — It defines a company limited by shares as one where each member''s liability is limited by the memorandum to any unpaid balance on the shares held.
Who it binds — Shareholders holding partly paid or fully paid shares in the company.
When it bites — Whenever the company makes a valid call on partly paid shares, or when a liquidator calls unpaid capital on winding up.
What happens — A holder of Rs. 100 face-value shares who has paid Rs. 75 can only be required to pay the remaining Rs. 25 per share; once Rs. 100 is paid, no further personal contribution can be demanded.
The exception / carve-out — Personal several liability can still arise outside this cap if Section 3A bites (trading for over 6 months below minimum member count).', 'Example 1 — A shareholder holds 100 shares of face value Rs. 100 each and has paid Rs. 75 per share. Under Section 2(22), the company or liquidator can call upon him to pay only the unpaid balance of Rs. 25 per share (Rs. 2,500 total).
Example 2 — Another shareholder holds 500 fully paid shares of Rs. 100 each in a company that winds up owing Rs. 5 crore. Her further liability is nil.', 'ICAI frames numerical share-liability questions where one shareholder has paid in full and another has partly paid shares, testing the unpaid-balance cap.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (694, 1, 'Sec 2(26)', 'Definition of "Contributory"', 'Companies Act, 2013', '2026-27', null, '1. Core Meaning: Any person liable to contribute to the assets of the company in the event of winding up.
2. Explanation (Crucial): A holder of FULLY PAID-UP shares IS still considered a ''contributory'' — he bears NO liability to contribute money, while retaining all rights of a contributory (e.g., right to share in surplus assets on winding up).', null, 'ICAI Trap: Stating that a holder of fully paid-up shares is NOT a contributory because they owe nothing. The Explanation explicitly clarifies they ARE a contributory with no liability while retaining rights.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CONTRIBUTORY 2(26) = Winding-up contributor; Fully Paid Shareholder = Zero Liability + Full Rights!', 22, 'Section 2(26) of the Companies Act, 2013:
''contributory'' means a person liable to contribute towards the assets of the company in the event of its being wound up.

Explanation.—For the purposes of this clause, it is hereby clarified that a person holding fully paid-up shares in a company shall be considered as a contributory but shall have no liabilities of a contributory under the Act whilst retaining rights of such a contributory;', false, null, 'What it does — It defines a contributory as someone liable to contribute to company assets on winding up, and clarifies the status of fully paid shareholders.
Who it binds — Past and present members (and guarantee members) when a company enters winding up.
When it bites — In the event of the company being wound up.
What happens — Partly paid shareholders contribute up to their unpaid balance; fully paid shareholders are still legally classified as contributories so they retain statutory rights such as participating in surplus distribution or winding-up proceedings.
The exception / carve-out — Under the Explanation, a person holding fully paid-up shares has zero liabilities of a contributory under the Act whilst retaining all rights of a contributory.', 'Example 1 — A company goes into solvent winding up with surplus cash after paying all creditors. A shareholder holding 1,000 fully paid shares claims a share in the surplus as a contributory. Under the Explanation to Section 2(26), he is a contributory retaining full rights even though he has no monetary liability.
Example 2 — A liquidator demands Rs. 50,000 from a fully paid-up shareholder to pay trade creditors because he is a ''contributory''. The demand fails because the Explanation confirms a fully paid holder has no liabilities of a contributory.', 'ICAI tests the Explanation to Section 2(26) via True/False or MCQ questions asking whether a fully paid-up shareholder is a contributory.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (695, 1, 'Sec 2(34)', 'Definition of "Director"', 'Companies Act, 2013', '2026-27', null, '1. Appointment Prerequisite: Only an individual validly appointed to the Board of a company (under Sec 152 / 161 etc.) is a ''director''.
2. Relevance: Only a ''director'' can be appointed as Managing Director u/s 2(54), and directors form the collective Board u/s 2(10).', null, 'ICAI Trap: Treating a shadow adviser (''accustomed to act'' u/s 2(59)/(60)) or an executive titled ''Director of Marketing'' who was never appointed to the Board as a statutory ''director'' under Section 2(34).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'DIRECTOR 2(34) = Appointed to the Board (Gateway to being Managing Director u/s 2(54)!)', 25, 'Section 2(34) of the Companies Act, 2013:
''director'' means a director appointed to the Board of a company;', false, null, 'What it does — It defines a director strictly as a person appointed to the Board of a company.
Who it binds — Individuals serving on company Boards and senior executives using functional titles.
When it bites — Whenever a provision turns on whether a person is a director (for example, appointing a Managing Director under Section 2(54) or counting Board quorum).
What happens — A person must actually be appointed to the Board to hold statutory director status; merely holding an internal HR designation like ''Sales Director'' does not make someone a director.
The exception / carve-out — There is no carve-out in Section 2(34); however, shadow advisers can still face liability as ''officers'' or ''officers in default'' under Sections 2(59) and 2(60).', 'Example 1 — A company gives its top sales manager the corporate title ''Director - North Sales'' without appointing him to the Board of Directors. He is not a ''director'' under Section 2(34) and cannot be designated Managing Director under Section 2(54).
Example 2 — An individual is appointed to the Board at the AGM under Section 152. She is a director under Section 2(34).', 'ICAI links Section 2(34) with Section 2(54) (Managing Director) to ask whether a non-director executive can be appointed Managing Director (no — must first be appointed a director).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (696, 1, 'Sec 2(36)', 'Definition of "Document"', 'Companies Act, 2013', '2026-27', null, '1. Seven Named Items: Summons, notice, requisition, order, declaration, form, and register.
2. Broad Source & Format: Covers records issued/sent/kept under the Companies Act, any other law, or otherwise, whether on paper OR in electronic form.
3. Read With Sec 20: Service of documents rules apply to everything covered by Section 2(36).', null, 'ICAI Trap: Treating electronic notices or forms under other laws as outside ''document''. Section 2(36) expressly includes electronic form and documents kept under any other law.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'DOCUMENT 2(36) = S-N-R-O-D-F-R (Summons, Notice, Requisition, Order, Declaration, Form, Register) on Paper or Electronic!', 27, 'Section 2(36) of the Companies Act, 2013:
''document'' includes summons, notice, requisition, order, declaration, form and register, whether issued, sent or kept in pursuance of this Act or under any other law for the time being in force or otherwise, maintained on paper or in electronic form;', false, null, 'What it does — It defines document broadly across seven specified instruments, regardless of which statute created them and whether they are on paper or electronic.
Who it binds — Companies, officers, members, and authorities serving or maintaining corporate records.
When it bites — Whenever documents are served under Section 20, filed with the Registrar, or kept at the registered office.
What happens — Summons, notices, requisitions, orders, declarations, forms and registers all carry the status of a ''document'' even when maintained electronically or under another statute.
The exception / carve-out — There is no carve-out; both paper and electronic formats are treated identically.', 'Example 1 — A shareholder serves a requisition for an Extraordinary General Meeting electronically, and the company sends an e-notice of AGM. Both the requisition and the notice are ''documents'' under Section 2(36).
Example 2 — A statutory order issued by a tribunal under another law and served on the company''s registered office is a ''document'' under Section 2(36) read with Section 20.', 'ICAI tests the inclusive list of seven items and the ''paper or electronic form'' / ''any other law'' coverage in MCQs.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (697, 1, 'Sec 2(37)', 'Definition of "Employees'' Stock Option"', 'Companies Act, 2013', '2026-27', null, '1. Nature: An OPTION (a right, not an obligation) to purchase or subscribe for shares at a future date at a pre-determined price.
2. Eligible Recipients: Directors, officers, or employees of (a) the company itself, (b) its holding company, or (c) its subsidiary company/companies.
3. Contrast with Sweat Equity [Sec 2(88)]: ESOP is an option for future purchase at a pre-determined price; Sweat Equity is an actual issue of shares at a discount or for non-cash IP/know-how.', null, 'ICAI Trap: 1. Thinking ESOP cannot be granted to employees of a holding or subsidiary company — Section 2(37) explicitly covers holding and subsidiary companies. 2. Confusing ESOP with Sweat Equity u/s 2(88).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ESOP 2(37) = Option (not compulsion) to Self/Holding/Sub staff -> Future Date + Pre-determined Price!', 28, 'Section 2(37) of the Companies Act, 2013:
''employees'' stock option'' means the option given to the directors, officers or employees of a company or of its holding company or subsidiary company or companies, if any, which gives such directors, officers or employees, the benefit or right to purchase, or to subscribe for, the shares of the company at a future date at a pre-determined price;', false, null, 'What it does — It defines an employees'' stock option (ESOP) as a right given to eligible personnel to buy or subscribe for the company''s shares later at a fixed price.
Who it binds — The issuing company and eligible directors, officers or employees of the company, its holding company, or its subsidiaries.
When it bites — When the company frames an ESOP scheme under Section 62(1)(b) and grants options.
What happens — The grantee gets a benefit or right (not an obligation) to acquire shares at a future date at a pre-determined exercise price.
The exception / carve-out — There is no carve-out in Section 2(37), though Section 62(1)(b) and Rule 12 restrict promoters and independent directors from certain ESOP grants.', 'Example 1 — A parent company grants 500 options to an engineer employed by its wholly owned subsidiary, allowing her to subscribe for parent shares after 3 years at Rs. 150 per share. This is valid under Section 2(37) because subsidiary employees are covered.
Example 2 — If the market price after 3 years drops to Rs. 110, the employee may decline to exercise the option because an ESOP is a right/option, not a mandatory purchase.', 'ICAI tests whether ESOPs can be granted to employees of a holding or subsidiary company (yes) and contrasts ESOP [Sec 2(37)] with Sweat Equity [Sec 2(88)].', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (698, 1, 'Sec 2(38)', 'Definition of "Expert"', 'Companies Act, 2013', '2026-27', null, '1. Inclusive List: Explicitly includes an engineer, valuer, Chartered Accountant, Company Secretary, Cost Accountant, and ANY other person authorised to issue a certificate under any law in force.
2. Crucial Prospectus Link (Sec 26 & 35): Statements by an expert in a prospectus require written consent (Sec 26(5)) and independence from formation/management; misstatement attracts civil/criminal liability.', null, 'ICAI Trap: Thinking only CAs and engineers are experts, or missing Company Secretaries, Cost Accountants, and valuers. All five plus any legally authorised certifier are included.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'EXPERT 2(38) = E-V-3C (Engineer, Valuer, CA, CS, CMA) + Any Statutory Certifier!', 29, 'Section 2(38) of the Companies Act, 2013:
''expert'' includes an engineer, a valuer, a Chartered Accountant, a Company Secretary, a Cost Accountant and any other person who has the power or authority to issue a certificate in pursuance of any law for the time being in force;', false, null, 'What it does — It defines expert inclusively by naming five professions and extending to anyone legally empowered to issue a certificate.
Who it binds — Engineers, valuers, Chartered Accountants, Company Secretaries, Cost Accountants, and other statutory certifiers when their opinions or certificates are relied upon under the Act.
When it bites — Principally when an expert''s statement is included in a prospectus under Section 26 or a valuation report is issued.
What happens — A statement purporting to be made by an expert triggers Section 26(5) consent/independence requirements and expert liability for misstatements under Sections 34 and 35.
The exception / carve-out — There is no carve-out; the definition is inclusive, so any other person legally empowered to issue certificates also qualifies.', 'Example 1 — A company includes a Cost Accountant''s cost-efficiency certificate and a Registered Valuer''s asset-valuation report in its prospectus. Both are ''experts'' under Section 2(38), so their prior written consent and statement of non-involvement in company formation/management are required under Section 26(5).
Example 2 — An environmental scientist who has statutory authority under pollution-control laws to issue a compliance certificate also qualifies as an expert under the closing limb of Section 2(38).', 'ICAI links Section 2(38) to Section 26(5) prospectus consent, testing who counts as an expert (including CS, CMA, valuer, engineer, CA, and statutory certifiers).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (699, 1, 'Sec 2(40)', 'Definition of "Financial Statement" & Cash Flow Exemption', 'Companies Act, 2013', '2026-27', null, '1. Five Components of Financial Statement:
   (i) Balance Sheet at end of FY;
   (ii) Profit & Loss Account (or Income & Expenditure Account for non-profit/Sec 8 companies);
   (iii) Cash Flow Statement for the FY;
   (iv) Statement of Changes in Equity (if applicable, e.g. Ind AS);
   (v) Explanatory notes annexed to/forming part of (i)–(iv).
2. Cash Flow Statement Exemption (O-S-D-S):
   Exempted for: (1) One Person Company (OPC), (2) Small Company, (3) Dormant Company, and (4) Private Start-up Company (DIPP/DPIIT recognised).
3. Default Disqualification: A private start-up company LOSES the cash flow exemption if it has defaulted in filing financial statements u/s 137 or annual return u/s 92.', null, 'ICAI Exam Trap: 1. Missing ''Start-up Private Company'' from the cash flow exemption list. 2. Forgetting that a private start-up company loses this exemption if it has defaulted in filing annual return u/s 92 or financial statements u/s 137. 3. Saying a Section 8 company prepares a P&L account — it prepares an Income & Expenditure Account.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'CASH FLOW EXEMPT = O-S-D-S (OPC, Small Co, Dormant Co, Start-up Pvt Co with zero 92/137 default)!', 30, 'Section 2(40) of the Companies Act, 2013:
''financial statement'' in relation to a company, includes—
(i) a balance sheet as at the end of the financial year;
(ii) a profit and loss account, or in the case of a company carrying on any activity not for profit, an income and expenditure account for the financial year;
(iii) cash flow statement for the financial year;
(iv) a statement of changes in equity, if applicable; and
(v) any explanatory note annexed to, or forming part of, any document referred to in sub-clause (i) to sub-clause (iv):

Provided that the financial statement, with respect to One Person Company, small company and dormant company, may not include the cash flow statement.

Exemption Notification (for Private Companies, read proviso as):
Provided that the financial statement, with respect to one person company, small company, dormant company and private company (if such private company is a start-up) may not include the cash flow statement.
Explanation.—''start-up'' or ''start-up company'' means a private company incorporated under the Companies Act, 2013 or the Companies Act, 1956 and recognised as start-up in accordance with the notification issued by the Department of Industrial Policy and Promotion (DPIIT), Ministry of Commerce and Industry.
(Applicable to a private company which has not committed a default in filing its financial statements under section 137 or annual return under section 92 with the Registrar.)', true, 'Exemption Notification (13th June 2017): Proviso extended to Private Start-up companies (subject to no default u/s 137 or Sec 92).', 'What it does — It lists the five documents that make up a company''s financial statements and exempts four categories of companies from preparing a cash flow statement.
Who it binds — Every company preparing annual financial statements under Section 129.
When it bites — At the close of each financial year when the Board approves and files financial statements.
What happens — A standard company must include a balance sheet, profit and loss account (or income and expenditure account for non-profit companies), cash flow statement, statement of changes in equity where applicable, and explanatory notes.
The exception / carve-out — OPC, small company, dormant company, and a DIPP-recognised start-up private company may omit the cash flow statement; however, a private company loses that benefit if it has defaulted in filing under Section 137 or Section 92.', 'Example 1 — A private company has paid-up capital of Rs. 6 crore and turnover of Rs. 75 crore (within the May 2027 small company limits of Rs. 10 crore / Rs. 100 crore) and is not a holding, subsidiary, or Section 8 company. As a small company, its financial statements need not include a cash flow statement.
Example 2 — A DIPP-recognised private start-up company has turnover of Rs. 120 crore (not a small company), but failed to file its annual return under Section 92 for the previous year. Because of that Section 92 default, it loses the start-up exemption and must include a cash flow statement.', 'ICAI combines Section 2(40) with Section 2(85) (small company limits) and the 2017 exemption notification, testing whether a start-up private company or small company needs a cash flow statement and the Sec 92/137 default bar.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (700, 1, 'Sec 2(44)', 'Definition of "Global Depository Receipt (GDR)"', 'Companies Act, 2013', '2026-27', null, '1. Key Elements: An instrument in the form of a depository receipt (by whatever name called), (a) created by a FOREIGN depository outside India, and (b) authorised by the Indian company issuing such receipts.
2. Governing Section: Read with Section 41 (issue of GDRs after passing Special Resolution in general meeting).', null, 'ICAI Trap: Confusing GDR (created outside India by foreign depository for an Indian company''s shares) with IDR (Indian Depository Receipt created in India by domestic depository for a foreign company).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'GDR 2(44) = Created by FOREIGN Depository outside India + Authorised by Indian Co (u/s 41 SR)!', 34, 'Section 2(44) of the Companies Act, 2013:
''Global Depository Receipt'' means any instrument in the form of a depository receipt, by whatever name called, created by a foreign depository outside India and authorised by a company making an issue of such depository receipts;', false, null, 'What it does — It defines a Global Depository Receipt as a depository receipt instrument issued overseas through a foreign depository on the authority of an Indian company.
Who it binds — Indian companies raising equity capital abroad under Section 41 and the foreign depositories issuing the receipts.
When it bites — When an Indian company passes a special resolution under Section 41 to issue depository receipts in a foreign market.
What happens — Underlying Indian shares are issued to a custodian while the foreign depository outside India issues GDRs to overseas investors.
The exception / carve-out — There is no carve-out; any name used overseas still qualifies so long as it is created by a foreign depository outside India and authorised by the company.', 'Example 1 — An Indian listed company passes a special resolution under Section 41 and authorises a Luxembourg depository bank to issue Euro-denominated depository receipts backed by its equity shares. Those receipts are GDRs under Section 2(44).
Example 2 — A UK company issues depository receipts in Mumbai through an Indian domestic depository. That is an Indian Depository Receipt (IDR), not a GDR.', 'ICAI contrasts GDR (created outside India by a foreign depository for an Indian company u/s 41) with IDR (created in India for a foreign company u/s 390).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (701, 1, 'Sec 2(50)', 'Definition of "Issued Capital"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: That portion of authorised share capital which the company offers/issues from time to time for subscription by investors or existing members.
2. Capital Hierarchy: Authorised Capital [Sec 2(8)] >= Issued Capital [Sec 2(50)] >= Subscribed Capital [Sec 2(86)] >= Called-up Capital [Sec 2(15)] >= Paid-up Capital [Sec 2(64)].', null, 'ICAI Trap: Confusing Issued Capital (offered for subscription) with Subscribed Capital (actually accepted/taken up by subscribers).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'ISSUED 2(50) = Slice of Authorised Capital offered for subscription!', 37, 'Section 2(50) of the Companies Act, 2013:
''issued capital'' means such capital as the company issues from time to time for subscription;', false, null, 'What it does — It defines issued capital as the portion of share capital that the company actually offers from time to time for subscription.
Who it binds — The company making a share offer and its directors ensuring offers stay within authorised capital.
When it bites — Whenever a company floats an issue of shares by public offer, rights issue, or private placement.
What happens — The nominal value of shares offered for subscription forms issued capital, which may equal or be less than authorised capital, and may exceed subscribed capital if an issue is under-subscribed.
The exception / carve-out — There is no carve-out; unissued authorised capital remains outside issued capital until offered for subscription.', 'Example 1 — A company has authorised capital of Rs. 100 lakh (10 lakh shares of Rs. 10 each) and offers 6 lakh shares of Rs. 10 each for subscription, out of which investors subscribe for 5.5 lakh shares. Issued capital is Rs. 60 lakh, whereas subscribed capital is Rs. 55 lakh.
Example 2 — Two years later, the company offers 2 lakh more shares out of its remaining authorised capital. Issued capital rises from Rs. 60 lakh to Rs. 80 lakh.', 'ICAI distinguishes issued capital from authorised, subscribed, called-up and paid-up capital in numerical share-capital classification questions.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (702, 1, 'Sec 2(53)', 'Definition of "Manager"', 'Companies Act, 2013', '2026-27', null, '1. Only an Individual: A firm or body corporate CANNOT be a manager.
2. Scope of Power: Must have management of the WHOLE, or SUBSTANTIALLY THE WHOLE, of the company''s affairs (contrast with Managing Director who has ''substantial powers of management'').
3. Subject to Board: Acts under the superintendence, control and direction of the Board of Directors.
4. Flexible Form: Includes a director or any other person occupying that position, by whatever name called, whether under a contract of service or not.', null, 'ICAI Trap: 1. Thinking a Manager MUST be a director (a non-director individual can be Manager, unlike MD who must be a director). 2. Confusing ''whole or substantially the whole'' (Manager) with ''substantial powers'' (Managing Director u/s 2(54)).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'MANAGER 2(53) = Individual + Whole/Substantially Whole Affairs + Under Board Control (+/- Contract of Service)!', 40, 'Section 2(53) of the Companies Act, 2013:
''manager'' means an individual who, subject to the superintendence, control and direction of the Board of Directors, has the management of the whole, or substantially the whole, of the affairs of a company, and includes a director or any other person occupying the position of a manager, by whatever name called, whether under a contract of service or not;', false, null, 'What it does — It defines a manager as an individual running the whole or substantially the whole of a company''s affairs under Board supervision.
Who it binds — Any individual exercising overall executive control over the entire company, whether or not called ''Manager'' and whether or not under an employment contract.
When it bites — When testing KMP status under Section 2(51)(i), officer status under Section 2(59), or Section 196 limits (barring simultaneous MD and Manager).
What happens — A director or outside individual managing substantially all affairs under the Board''s control becomes the statutory Manager.
The exception / carve-out — Only an individual qualifies (not a body corporate or firm), and an individual managing only a single department or branch is not a Manager.', 'Example 1 — An individual (not on the Board) is engaged under a consultancy agreement to run the entire operations of a company subject to Board directions. Even without a contract of service or directorship, she is a ''manager'' under Section 2(53).
Example 2 — An executive manages only the company''s Southern region factory while the Board and MD run the rest. He does not manage the whole or substantially the whole of the affairs, so he is not a ''manager'' under Section 2(53).', 'ICAI contrasts Manager [Sec 2(53): whole/substantially whole affairs, need not be a director] with Managing Director [Sec 2(54): substantial powers, must be a director].', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (703, 1, 'Sec 2(54)', 'Definition of "Managing Director"', 'Companies Act, 2013', '2026-27', null, '1. Director Prerequisite: An individual MUST first be a director duly appointed to the Board; a non-director CANNOT be appointed Managing Director.
2. Four Modes of Entrustment: By (a) Articles of Association, (b) agreement with company, (c) General Meeting resolution, or (d) Board resolution.
3. Substantial Powers of Management: Covers key executive powers (by whatever name called).
4. Explanation — Five Routine Administrative Acts Excluded:
   (1) Affixing common seal to any document;
   (2) Drawing/endorsing any cheque on company bank account;
   (3) Drawing/endorsing any negotiable instrument;
   (4) Signing any share certificate;
   (5) Directing registration of transfer of any share.', null, 'ICAI Trap: 1. Calling a director who is only authorised to sign cheques and share certificates a ''Managing Director'' — the Explanation excludes routine administrative acts. 2. Claiming a non-director can be appointed MD.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'MD 2(54) = Must be Director + Substantial Powers (4 sources); Routine Acts (Seal-Cheque-NI-Cert-Transfer) DON''T count!', 41, 'Section 2(54) of the Companies Act, 2013:
''managing director'' means a director who, by virtue of the articles of a company or an agreement with the company or a resolution passed in its general meeting, or by its Board of Directors, is entrusted with substantial powers of management of the affairs of the company and includes a director occupying the position of managing director, by whatever name called.

Explanation.—For the purposes of this clause, the power to do administrative acts of a routine nature when so authorised by the Board such as the power to affix the common seal of the company to any document or to draw and endorse any cheque on the account of the company in any bank or to draw and endorse any negotiable instrument or to sign any certificate of share or to direct registration of transfer of any share, shall not be deemed to be included within the substantial powers of management;', false, null, 'What it does — It defines a Managing Director as a director entrusted with substantial powers of management through the articles, an agreement, a general meeting resolution, or a Board resolution.
Who it binds — Directors holding executive management powers under any title (such as CEO-cum-MD or President) and the company.
When it bites — Whenever testing whether a person is an MD for KMP (Section 2(51)), Section 196 appointment limits, or managerial remuneration.
What happens — A person must first be a duly appointed director; if entrusted with substantial management powers by any of the four modes, they are a Managing Director regardless of designation.
The exception / carve-out — Under the Explanation, routine administrative acts authorised by the Board (affixing common seal, drawing/endorsing cheques or negotiable instruments, signing share certificates, or directing registration of share transfers) are not substantial powers of management.', 'Example 1 — A company passes a Board resolution authorising Director A solely to sign cheques up to Rs. 5 lakh and sign share certificates. Under the Explanation to Section 2(54), these are routine administrative acts, so Director A is NOT a Managing Director.
Example 2 — Mr. B is NOT a director of Beta Ltd., though the Board passes a resolution calling him ''Managing Director'' with broad powers. Under Section 2(54), he cannot be MD because an individual who is not a director cannot be Managing Director.', 'ICAI tests whether routine cheque-signing/share-certificate authority makes a director an MD (no, per the Explanation) and whether a non-director can be appointed MD (no).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (704, 1, 'Sec 2(55)', 'Definition of "Member"', 'Companies Act, 2013', '2026-27', null, '1. Three Ways to Become a Member:
   (i) Subscriber to MOA: Deemed to have agreed to become a member; automatically becomes member on registration (even before register entry or share allotment);
   (ii) Agreement in Writing + Register Entry: TWO cumulative conditions — agreed in writing AND name entered in Register of Members;
   (iii) Depository Beneficial Owner: Holds shares AND name entered as beneficial owner in depository (NSDL/CDSL) records.
2. Member vs Shareholder: In a guarantee/unlimited company without share capital, there are members but no shareholders; conversely, a bearer/unregistered transferee is not yet a member until register entry.', null, 'ICAI Trap: 1. Thinking a person who buys shares via transfer or signs a share application becomes a member BEFORE their name is entered in the Register of Members (under limb (ii), BOTH written agreement AND register entry are mandatory). 2. Thinking MOA subscriber isn''t a member until payment/entry.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'MEMBER 2(55) = 1. MOA Subscriber (auto) | 2. Agree in Writing + Register Entry | 3. Depository Beneficial Owner!', 42, 'Section 2(55) of the Companies Act, 2013:
''member'', in relation to a company, means—
(i) the subscriber to the memorandum of the company who shall be deemed to have agreed to become member of the company, and on its registration, shall be entered as member in its register of members;
(ii) every other person who agrees in writing to become a member of the company and whose name is entered in the register of members of the company;
(iii) every person holding shares of the company and whose name is entered as a beneficial owner in the records of a depository;', false, null, 'What it does — It lays down the three exclusive ways a person becomes a member of a company.
Who it binds — Subscribers to the memorandum, share applicants/transferees, demat shareholders, and the company maintaining its register of members.
When it bites — At incorporation (for subscribers), on allotment or share transfer (for physical members), and on demat credit (for beneficial owners).
What happens — A subscriber to the memorandum is deemed to have agreed and becomes a member on registration; any other physical-mode person becomes a member only when they both agree in writing and have their name entered in the register of members; a demat investor holding shares becomes a member upon entry as beneficial owner in depository records.
The exception / carve-out — Under limb (ii), written agreement alone without entry in the register of members (or register entry without written consent) does not confer membership.', 'Example 1 — Mr. A signs the MOA of a new company as a subscriber for 100 shares. On the company''s registration, even if the clerk delays entering his name in the register of members, Mr. A is deemed a member under Section 2(55)(i).
Example 2 — Ms. B applies in writing for 500 shares and receives an allotment letter, but her name has not yet been entered in the register of members (and shares are not in demat). Under Section 2(55)(ii), both written agreement and register entry are needed, so she is not yet a member.', 'ICAI tests all three limbs of Section 2(55), especially contrasting MOA subscribers (deemed member on registration) with allottees/transferees (requiring both written agreement and register entry).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (705, 1, 'Sec 2(56)', 'Definition of "Memorandum"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: The company''s fundamental constitution (MOA), whether as originally framed or as altered under any previous company law or the 2013 Act.
2. Governing Sections: Read with Section 4 (Contents & Tables A–E) and Section 13 (Alteration of Memorandum).', null, 'ICAI Trap: Ignoring pre-2013 MOA clauses or forgetting that once altered and registered under Section 13, the altered MOA is the ''memorandum'' under Section 2(56).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'MOA 2(56) = Charter as Originally Framed or Altered under Previous/2013 Act!', 43, 'Section 2(56) of the Companies Act, 2013:
''memorandum'' means the memorandum of association of a company as originally framed or as altered from time to time in pursuance of any previous company law or of this Act;', false, null, 'What it does — It defines memorandum as the company''s memorandum of association, whether in its original form or as validly altered under earlier company laws or the 2013 Act.
Who it binds — Every company, its members, and outsiders dealing with it under the doctrine of constructive notice.
When it bites — Whenever the Act refers to a company''s memorandum (for objects, capital, liability, name, or registered-office state).
What happens — The operative memorandum is always the latest validly altered version registered with the Registrar.
The exception / carve-out — There is no carve-out; informal changes not registered under Section 13 never form part of the memorandum.', 'Example 1 — A company incorporated in 1998 altered its objects clause in 2010 under the 1956 Act and changed its name in 2024 under Section 13 of the 2013 Act. Its current ''memorandum'' under Section 2(56) reflects both valid alterations.
Example 2 — A company passes a special resolution to alter its objects clause but has not yet registered it with ROC under Section 13(10). The un-registered draft is not yet the operative memorandum.', 'ICAI pairs Section 2(56) with Sections 4 and 13 to confirm that ''memorandum'' means the original document as validly altered from time to time.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (706, 1, 'Sec 2(58)', 'Definition of "Notification"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: A notification takes legal effect as a ''notification'' under the Act only when published in the Official Gazette.
2. Relevance: Governs enforcement dates (Sec 1(3)), exemptions (Sec 462), rule amendments (such as G.S.R. 880(E) for Small Companies).', null, 'ICAI Trap: Treating a press release or informal FAQ on the MCA portal as a statutory ''notification''. Only publication in the Official Gazette qualifies under Section 2(58).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'NOTIFICATION 2(58) = Must be published in the OFFICIAL GAZETTE!', 45, 'Section 2(58) of the Companies Act, 2013:
''notification'' means a notification published in the Official Gazette and the expression ''notify'' shall be construed accordingly;', false, null, 'What it does — It defines notification as a notification published in the Official Gazette.
Who it binds — The Central Government, regulators, and companies relying on statutory exemptions or commencements.
When it bites — Whenever the Act says a provision, rule, or exemption shall be notified.
What happens — Publication in the Official Gazette is what gives a notification statutory force; internal memos or un-gazetted press notes do not qualify.
The exception / carve-out — There is no carve-out; ''notify'' everywhere in the Act carries this Official Gazette requirement.', 'Example 1 — The Central Government raised small-company thresholds via G.S.R. 880(E) dated 1 December 2025 published in the Official Gazette. That publication makes it a valid ''notification'' under Section 2(58).
Example 2 — A draft policy note uploaded for public comments without Official Gazette publication is not a ''notification'' under Section 2(58).', 'ICAI tests this definition directly in MCQs asking where a ''notification'' must be published (Official Gazette).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (707, 1, 'Sec 2(59)', 'Definition of "Officer"', 'Companies Act, 2013', '2026-27', null, '1. Inclusive List: Covers (a) any Director, (b) Manager, (c) Key Managerial Personnel (CEO, MD, CS, WTD, CFO, designated officer), and (d) any Shadow Person on whose directions/instructions the Board or even ONE or more directors is/are accustomed to act.
2. Contrast with Sec 2(60): Section 2(59) defines ''officer'' broadly (even one director accustomed to act!), whereas Section 2(60) defines ''officer who is in default'' for penalties (requiring the Board as a whole to be accustomed to act, excluding professional advice).', null, 'ICAI Trap: Thinking only salaried employees or KMPs are ''officers''. Any director (even non-executive) and any shadow controller directing even one director is an ''officer'' under Section 2(59).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'OFFICER 2(59) = Director + Manager + KMP + Shadow Controller (even of 1 director)!', 46, 'Section 2(59) of the Companies Act, 2013:
''officer'' includes any director, manager or key managerial personnel or any person in accordance with whose directions or instructions the Board of Directors or any one or more of the directors is or are accustomed to act;', false, null, 'What it does — It gives ''officer'' an inclusive definition covering directors, managers, KMP, and anyone whose instructions the Board or even a single director habitually follows.
Who it binds — Directors, managers, KMPs, and shadow controllers exercising behind-the-scenes influence.
When it bites — Whenever the Act imposes a duty, service rule (Section 20), or status requirement on an ''officer''.
What happens — Even a person holding no formal title becomes an ''officer'' if one or more directors are accustomed to act on their directions or instructions.
The exception / carve-out — Unlike Section 2(60)(v), Section 2(59) contains no explicit professional-capacity proviso, though professional advice given purely as such does not make directors ''accustomed to act'' under direction.', 'Example 1 — A company''s non-executive director, its Company Secretary (KMP), and its CFO (KMP) are all ''officers'' under Section 2(59).
Example 2 — A founder holds no Board seat or job title, yet two directors routinely obey his written operational instructions. Under Section 2(59), he is an ''officer'' of the company.', 'ICAI distinguishes ''officer'' [Sec 2(59)] from ''officer who is in default'' [Sec 2(60)]: Section 2(59) catches shadow influence over even one director, while Section 2(60) governs penalty liability.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (708, 1, 'Sec 2(63)', 'Definition of "Ordinary or Special Resolution"', 'Companies Act, 2013', '2026-27', null, '1. Cross-Reference: Anchored to Section 114.
2. Ordinary Resolution [Sec 114(1)]: Notice duly given + votes cast in favour (by show of hands, poll, electronic means, or postal ballot, incl. casting vote of Chairman if any) EXCEED votes cast against (> 50% of valid votes cast).
3. Special Resolution [Sec 114(2)]: Intention to propose as SR specified in notice + notice duly given + votes cast in favour are NOT LESS THAN THREE TIMES votes cast against (>= 75% of valid votes cast).', null, 'ICAI Trap: Counting abstentions or invalid ballots in the denominator, or forgetting that for a Special Resolution the notice must explicitly specify the intention to propose the resolution as a special resolution.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'Sec 2(63) -> Sec 114: OR = >50% (>1x against); SR = >=75% (>=3x against + Notice specified)!', 49, 'Section 2(63) of the Companies Act, 2013:
''ordinary or special resolution'' means an ordinary resolution, or as the case may be, special resolution referred to in section 114;', false, null, 'What it does — It defines ordinary resolution and special resolution by pointing directly to the voting thresholds and notice rules in Section 114.
Who it binds — Shareholders voting at general meetings or by postal ballot, and the Chairman counting votes.
When it bites — Whenever the Act requires either an ordinary resolution (e.g., Sec 16(1) name rectification) or a special resolution (e.g., Sec 13/14 MOA/AOA alteration).
What happens — An ordinary resolution passes when valid votes in favour exceed valid votes against; a special resolution requires prior notice specifying it as a special resolution and votes in favour at least three times the votes against.
The exception / carve-out — Abstentions and invalid votes are ignored when applying Section 114 ratios; only votes actually cast for or against are compared.', 'Example 1 — Out of 100 members present, 60 vote in favour, 20 vote against, and 20 abstain on a special resolution (with due notice). Votes in favour (60) equal 3 x votes against (20), so the 3x threshold under Section 114(2) is met and the SR passes.
Example 2 — On an ordinary resolution, 41 vote in favour, 40 vote against, and 19 abstain. Because 41 > 40, the ordinary resolution passes.', 'ICAI links Section 2(63) to Section 114, testing the 3x ratio for special resolutions, notice specification, and excluding abstentions from the denominator.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (709, 1, 'Sec 2(65)', 'Definition of "Postal Ballot"', 'Companies Act, 2013', '2026-27', null, '1. Dual Voting Modes: Covers BOTH physical voting by post AND voting through any electronic mode (e-voting).
2. Governing Rules: Read with Section 110 and Rule 22 of Companies (Management and Administration) Rules, 2014 (e.g., mandatory for change of objects with unutilised IPO money u/s 13(8)).', null, 'ICAI Trap: Thinking ''postal ballot'' only means paper ballots sent through India Post. Section 2(65) explicitly includes voting through any electronic mode.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'POSTAL BALLOT 2(65) = Post OR Electronic Mode (Sec 110)!', 51, 'Section 2(65) of the Companies Act, 2013:
''postal ballot'' means voting by post or through any electronic mode;', false, null, 'What it does — It defines postal ballot to mean voting either by physical post or through any electronic mode.
Who it binds — Companies conducting shareholder votes under Section 110 (such as Section 13(8) object alteration with unutilised public issue funds).
When it bites — Whenever the Act or Rules require a resolution to be passed by postal ballot.
What happens — A resolution assented to by the requisite majority through postal or electronic ballot is deemed to have been duly passed at a general meeting convened in that behalf.
The exception / carve-out — Under Section 110(1) proviso, companies required to provide e-voting under Section 108 may transact postal-ballot items at a general meeting with e-voting facility.', 'Example 1 — A listed company has unutilised IPO funds and proposes changing its objects under Section 13(8) by passing a special resolution through remote electronic voting. Under Section 2(65), electronic voting qualifies as ''postal ballot''.
Example 2 — An unlisted public company sends physical postal ballot forms to shareholders; that also qualifies under Section 2(65).', 'ICAI tests that electronic voting falls inside ''postal ballot'' under Section 2(65) and links it to Section 110 and Section 13(8).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (710, 1, 'Sec 2(66)', 'Definition of "Prescribed"', 'Companies Act, 2013', '2026-27', null, '1. Delegated Rule-Making: Whenever any section says ''as may be prescribed'', the details (limits, forms, fees, procedures) sit in the Rules framed by the Central Government under Section 469.
2. Why Important: The Companies Act, 2013 is rule-based legislation (470 sections, 7 schedules, 29 chapters, each with Rules — e.g., Rule 2(1)(t) prescribes Rs 10 Cr / Rs 100 Cr for Sec 2(85)).', null, 'ICAI Trap: Thinking ''prescribed'' means stated in the company''s Articles or SEBI guidelines. It strictly means prescribed by Rules made under the Companies Act, 2013.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PRESCRIBED 2(66) = Look into the RULES made under the Act!', 52, 'Section 2(66) of the Companies Act, 2013:
''prescribed'' means prescribed by rules made under this Act;', false, null, 'What it does — It clarifies that wherever the Act uses the word prescribed, it refers to Rules framed under the Act.
Who it binds — Every company following forms, limits, fees, and timelines delegated to Rules.
When it bites — In dozens of provisions across the Act — such as Small Company caps in Rule 2(1)(t) or OPC eligibility in Rule 3.
What happens — The statutory limit or form in the Act operates alongside the corresponding Rule, and amending the Rule changes the operative figure without amending the parent Act.
The exception / carve-out — There is no carve-out; where no rule has been prescribed yet (such as minimum paid-up capital u/s 2(68) or 2(71)), the prescribed requirement is nil.', 'Example 1 — Section 2(85) sets statutory upper caps and lets the active small-company limits be ''as may be prescribed''. Under Section 2(66), those active limits (Rs. 10 crore capital and Rs. 100 crore turnover) sit in Rule 2(1)(t) of the Companies (Specification of definitions details) Rules, 2014.
Example 2 — Section 2(68) refers to minimum paid-up capital ''as may be prescribed''; since no rule prescribes an amount, no minimum capital is required.', 'ICAI uses ''prescribed'' to test why Rule amendments (like G.S.R. 880(E)) change thresholds without amending the Act text.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (711, 1, 'Sec 2(69)', 'Definition of "Promoter"', 'Companies Act, 2013', '2026-27', null, '1. Three Independent Limbs (any ONE suffices):
   (a) Named as promoter in a prospectus OR identified in the Annual Return u/s 92;
   (b) Has control over company affairs (directly/indirectly) as shareholder, director, or otherwise;
   (c) Person on whose advice, directions or instructions the Board is accustomed to act.
2. Professional Capacity Proviso: Sub-clause (c) does NOT apply to a person acting merely in a professional capacity (attorney, CA, technical/functional expert).
3. ICAI Module Ch 2 Judicial Context: A promoter stands in a fiduciary position (Erlanger v. New Sombrero); need not be associated with initial formation — one who later helps arrange floating capital is also a promoter (Lagunas Nitrate; Twycross v. Grant; Whaley Bridge).', null, 'ICAI Trap (Module Ch 2 Illustration): Saying a person MUST be associated with the initial formation of the company to be a promoter. False — anyone who later raises capital, controls affairs, or directs the Board (outside professional capacity) can be a promoter.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PROMOTER 2(69) = Named (Prospectus/Sec 92 AR) OR Control OR Board-Puppeteer (NOT pure Professionals)!', 54, 'Section 2(69) of the Companies Act, 2013:
''promoter'' means a person—
(a) who has been named as such in a prospectus or is identified by the company in the annual return referred to in section 92, or
(b) who has control over the affairs of the company, directly or indirectly whether as a shareholder, director or otherwise; or
(c) in accordance with whose advice, directions or instructions the Board of Directors of the company is accustomed to act:

Provided that nothing in sub-clause (c) shall apply to a person who is acting merely in a professional capacity;', false, null, 'What it does — It identifies who the law treats as a promoter of a company under any of three tests: formal naming, actual control, or habitual direction of the Board.
Who it binds — Founders, controlling shareholders, and behind-the-scenes controllers (making them liable for incorporation fraud u/s 7 and prospectus misstatements u/s 34/35).
When it bites — Whenever a person is named in a prospectus or Section 92 annual return, exercises control over affairs, or has a Board accustomed to act on their instructions.
What happens — A promoter need not have been present at initial formation and occupies a fiduciary position towards the company.
The exception / carve-out — Under the Proviso to sub-clause (c), a chartered accountant, advocate, or technical expert acting merely in a professional capacity is not treated as a promoter.', 'Example 1 — An advocate and a Chartered Accountant advise a company''s Board on tax structuring and regulatory filings purely in their professional capacity, and the Board routinely accepts their advice. By the Proviso to Section 2(69)(c), they are NOT promoters.
Example 2 — Two years after incorporation, an investor acquires control over the affairs of the company or helps float its capital and directs the Board. Even though not involved in initial formation, he is a promoter under Section 2(69)(b)/(c).', 'ICAI tests the professional-capacity carve-out and asks True/False whether a promoter must be associated with the initial formation of the company (False).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (712, 1, 'Sec 2(70)', 'Definition of "Prospectus"', 'Companies Act, 2013', '2026-27', null, '1. Wide Scope: Covers (a) any document described/issued as a prospectus, (b) Red Herring Prospectus [Sec 32], (c) Shelf Prospectus [Sec 31], and (d) ANY notice, circular, advertisement or other document inviting offers from the PUBLIC for subscription or purchase of any securities of a body corporate.
2. Public Invitation Test: Any invitation to the public (not merely private placement u/s 42) transforms a circular or ad into a prospectus attracting Sections 26, 34, and 35.', null, 'ICAI Trap: Thinking a newspaper advertisement or circular inviting public to buy shares is not a ''prospectus'' because it isn''t titled ''Prospectus''. Any document inviting public offers for securities is a prospectus under Sec 2(70).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'PROSPECTUS 2(70) = Described as Prospectus + Red Herring + Shelf + Any Public Invite (Notice/Circular/Ad)!', 55, 'Section 2(70) of the Companies Act, 2013:
''prospectus'' means any document described or issued as a prospectus and includes a red herring prospectus or shelf prospectus or any notice, circular, advertisement or other document inviting offers from the public for the subscription or purchase of any securities of a body corporate;', false, null, 'What it does — It defines prospectus broadly to include formal prospectuses, red herring and shelf prospectuses, and any notice, circular or advertisement inviting public offers for securities.
Who it binds — Public companies and bodies corporate issuing securities to the public (private companies are barred from inviting the public u/s 2(68)(iii)).
When it bites — Whenever a document invites offers from the public for subscribing or buying securities of a body corporate.
What happens — Once a document qualifies as a prospectus, statutory disclosure rules (Section 26), filing requirements, and criminal/civil misstatement liability (Sections 34 and 35) apply.
The exception / carve-out — An offer made strictly on a private placement basis to identified persons under Section 42 (not inviting the public) is not a prospectus.', 'Example 1 — A company issues a glossy brochure and newspaper circular inviting retail investors to subscribe to its secured debentures. Even without the title ''Prospectus'', it invites offers from the public for securities and is a prospectus under Section 2(70).
Example 2 — A company circulates a Private Placement Offer-cum-Application Letter (PAS-4) strictly to 40 identified institutional investors under Section 42 without public invitation. It is not a prospectus.', 'ICAI links Section 2(70) with Chapter III (Sections 26, 31, 32, 42) to test whether a public advertisement or circular counts as a prospectus.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (713, 1, 'Sec 2(74)', 'Definition of "Register of Companies"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: Official master register of incorporated companies maintained by the Registrar of Companies (ROC).
2. Format: Maintained on paper OR in any electronic mode (e.g., MCA21 electronic registry).
3. Link: Relevant for incorporation registration (Sec 7(2)), name changes (Sec 13(3), Sec 16(3)), and strike-off (Sec 12(9) / Sec 10A(3)).', null, 'ICAI Trap: Confusing ''Register of Companies'' (kept by ROC u/s 2(74)) with ''Register of Members'' (kept by the company u/s 88).', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'REGISTER OF COS 2(74) = ROC''s official registry (Paper or MCA Electronic Mode)!', 57, 'Section 2(74) of the Companies Act, 2013:
''register of companies'' means the register of companies maintained by the Registrar on paper or in any electronic mode under this Act;', false, null, 'What it does — It defines the register of companies as the official register maintained by the Registrar on paper or electronically.
Who it binds — The Registrar of Companies maintaining corporate records and companies whose status is entered or removed.
When it bites — On incorporation, name change, conversion, or removal of a company''s name.
What happens — Recording in the electronic MCA register carries the exact legal force of a paper register entry.
The exception / carve-out — There is no carve-out; do not confuse this ROC register with a company''s own register of members under Section 88.', 'Example 1 — When a company changes its name under Section 13, the Registrar enters the new name in the electronic MCA21 registry in place of the old name. That electronic registry is the ''register of companies'' under Section 2(74).
Example 2 — A company maintains its shareholder list under Section 88; that is the ''register of members'', not the ''register of companies''.', 'ICAI distinguishes the Registrar''s ''register of companies'' [Sec 2(74)] from the company''s ''register of members'' [Sec 88].', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (714, 1, 'Sec 2(75)', 'Definition of "Registrar"', 'Companies Act, 2013', '2026-27', null, '1. Five Covered Ranks: Registrar, Additional Registrar, Joint Registrar, Deputy Registrar, and Assistant Registrar.
2. Core Functions: Registering companies and discharging statutory functions under the Companies Act, 2013.', null, 'ICAI Trap: Thinking only the head Registrar of Companies (ROC) can register documents or issue certificates, overlooking Additional, Joint, Deputy, and Assistant Registrars.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'REGISTRAR 2(75) = R-A-J-D-A (Registrar, Additional, Joint, Deputy, Assistant)!', 58, 'Section 2(75) of the Companies Act, 2013:
''Registrar'' means a Registrar, an Additional Registrar, a Joint Registrar, a Deputy Registrar or an Assistant Registrar, having the duty of registering companies and discharging various functions under this Act;', false, null, 'What it does — It defines Registrar to include five ranks of registration officers from Registrar down to Assistant Registrar.
Who it binds — Companies filing forms with MCA/ROC and the officers exercising statutory powers of the Registrar.
When it bites — Whenever the Act directs a document to be filed with, registered by, or certified by the Registrar.
What happens — Acts performed by an Additional, Joint, Deputy, or Assistant Registrar carry the same statutory authority as those of the Registrar.
The exception / carve-out — There is no carve-out; all five ranks qualify provided they hold the duty of registering companies and discharging functions under the Act.', 'Example 1 — A Certificate of Incorporation under Section 7(2) is digitally signed by an Assistant Registrar of Companies. Under Section 2(75), it is validly issued by the ''Registrar''.
Example 2 — A Special Resolution in Form MGT-14 is registered by a Deputy Registrar; that registration satisfies Section 117 and Section 13.', 'ICAI tests the five ranks covered under ''Registrar'' in Section 2(75) via MCQs.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (715, 1, 'Sec 2(78)', 'Definition of "Remuneration"', 'Companies Act, 2013', '2026-27', null, '1. Broad Scope: Any money OR its equivalent given or passed to any person for services rendered.
2. Perquisites Included: Expressly includes perquisites as defined under the Income-tax Act, 1961 [succeeded by Income-tax Act, 2025 w.e.f. 1-4-2026] (e.g., rent-free accommodation, car, club fees, ESOP perquisite value).', null, 'ICAI Trap: Excluding non-cash perks (such as company car or rent-free flat) from ''remuneration''. Section 2(78) explicitly covers money''s equivalent and Income-tax Act perquisites.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'REMUNERATION 2(78) = Money + Money-Equivalent + Income-tax Perquisites!', 61, 'Section 2(78) of the Companies Act, 2013:
''remuneration'' means any money or its equivalent given or passed to any person for services rendered by him and includes perquisites as defined under the Income-tax Act, 1961;', false, null, 'What it does — It defines remuneration broadly as money or its equivalent paid for services rendered, including perquisites under the Income-tax Act.
Who it binds — Companies paying directors, KMPs, or employees and disclosing remuneration in Board reports or annual returns.
When it bites — Whenever calculating managerial or employee remuneration limits and disclosures under the Act.
What happens — Non-monetary benefits and perquisites valued under the Income-tax Act count alongside cash salary and commission.
The exception / carve-out — Payments unrelated to services rendered (such as pure dividend on shares held or genuine reimbursement of business expenses) are outside remuneration.', 'Example 1 — A Managing Director receives Rs. 40 lakh cash salary plus a rent-free apartment valued as a perquisite under the Income-tax Act at Rs. 6 lakh. Under Section 2(78), total remuneration includes both (Rs. 46 lakh).
Example 2 — The same MD receives Rs. 3 lakh dividend on equity shares she owns; that dividend is a return on investment, not for services rendered, so it is not remuneration.', 'ICAI tests whether perquisites under the Income-tax Act form part of ''remuneration'' under Section 2(78) (yes).', '2026-12-06 13:08:11', '2026-12-25 18:54:33'),
  (716, 1, 'Sec 2(86)', 'Definition of "Subscribed Capital"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Meaning: That part of issued capital which has actually been subscribed (agreed to be taken) by the members for the time being.
2. Position in Hierarchy: Lies between Issued Capital [Sec 2(50)] and Called-up Capital [Sec 2(15)].', null, 'ICAI Trap: Equating subscribed capital with paid-up capital; if shares are partly paid, subscribed capital equals full face value of subscribed shares while paid-up capital is only the paid portion.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'SUBSCRIBED 2(86) = Part of Issued Capital actually taken up by Members!', 64, 'Section 2(86) of the Companies Act, 2013:
''subscribed capital'' means such part of the capital which is for the time being subscribed by the members of a company;', false, null, 'What it does — It defines subscribed capital as the portion of capital currently subscribed by the members of the company.
Who it binds — The company and its members holding allotted or subscribed shares.
When it bites — On subscription to the memorandum and on every subsequent allotment or forfeiture of shares.
What happens — Subscribed capital equals the aggregate face value of shares held by members for the time being, whether fully paid or partly paid.
The exception / carve-out — There is no carve-out; unsubscribed issued shares and shares validly forfeited are not part of subscribed capital.', 'Example 1 — A company issues 1,00,000 shares of Rs. 10 each (issued capital Rs. 10 lakh), and investors subscribe for 90,000 shares paying Rs. 6 per share on application/allotment. Subscribed capital is 90,000 x Rs. 10 = Rs. 9 lakh (while paid-up capital is Rs. 5.4 lakh).
Example 2 — When the remaining 10,000 shares are later subscribed, subscribed capital increases to Rs. 10 lakh.', 'ICAI asks numerical classification questions separating authorised, issued, subscribed, called-up, and paid-up capital.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (717, 1, 'Sec 2(89)', 'Definition of "Total Voting Power"', 'Companies Act, 2013', '2026-27', null, '1. Poll-Based Hypothetical Full-Attendance Test: Equals total votes castable ON A POLL for that specific matter assuming ALL eligible voting members (or proxies) attend and vote.
2. Why Crucial: Governs the >=20% threshold for Associate Company [Sec 2(6)], >50% threshold for Subsidiary [Sec 2(87)], and >=51% DVR threshold for Government Company [Sec 2(45)].
3. Preference Shares: Preference shares generally have no voting power on general matters (except u/s 47(2) if dividend is in arrears for >= 2 years or on matters directly affecting their rights).', null, 'ICAI Trap: Including non-voting preference shares in the denominator of ''total voting power'' for Associate/Subsidiary calculations, or assuming everyone gets 1 vote per rupee regardless of DVR ratios.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'TOTAL VOTING POWER 2(89) = 100% Eligible Poll Votes on THAT Matter!', 67, 'Section 2(89) of the Companies Act, 2013:
''total voting power'', in relation to any matter, means the total number of votes which may be cast in regard to that matter on a poll at a meeting of a company if all the members thereof or their proxies having a right to vote on that matter are present at the meeting and cast their votes;', false, null, 'What it does — It defines total voting power on a matter as the maximum number of poll votes that could be cast if every eligible voting member or proxy turned up and voted.
Who it binds — Companies computing voting percentages for Associate (Sec 2(6)), Subsidiary (Sec 2(87)), or Government company (Sec 2(45) DVR) tests.
When it bites — Whenever a company has shares with differential voting rights (DVRs) or non-voting preference shares alongside equity shares.
What happens — You count voting power on a poll rather than paid-up share value or show-of-hands headcount; non-voting preference shares do not enter the denominator unless Section 47(2) gives them a vote on that matter.
The exception / carve-out — Votes are measured ''in regard to that matter'', so shares carrying a right to vote only on specified resolutions enter the denominator only for those resolutions.', 'Example 1 — A company has 10,000 equity shares (1 vote each = 10,000 votes) and 5,000 non-voting preference shares (Rs. 100 each). For computing Associate/Subsidiary status on general matters, total voting power under Section 2(89) is 10,000 votes, ignoring the preference shares.
Example 2 — If a company has 1,000 Class A equity shares (1 vote each = 1,000 votes) and 1,000 Class B DVR shares (10 votes each = 10,000 votes), total voting power is 11,000 votes.', 'ICAI embeds non-voting preference shares or DVR shares inside Associate/Subsidiary questions to test whether you use Section 2(89) poll voting power instead of share capital.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (718, 1, 'Sec 2(90)', 'Definition of "Tribunal"', 'Companies Act, 2013', '2026-27', null, '1. Statutory Forum: Refers to the National Company Law Tribunal (NCLT) constituted under Section 408 (constituted on 1st June, 2016).
2. Key Chapter II Role: Winding up / regulation / unlimited liability orders for incorporation fraud under Section 7(7) (note: Section 2(41) FY alignment and Section 14 conversion moved from NCLT to Central Government / RD!).', null, 'ICAI Trap: Attributing powers to the Tribunal (NCLT) that were transferred to the Central Government (Regional Director), such as Section 2(41) financial year alignment or Section 14 public-to-private conversion.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'TRIBUNAL 2(90) = NCLT constituted u/s 408!', 68, 'Section 2(90) of the Companies Act, 2013:
''Tribunal'' means the National Company Law Tribunal constituted under section 408;', false, null, 'What it does — It identifies the word Tribunal throughout the Act as the National Company Law Tribunal (NCLT) established under Section 408.
Who it binds — Companies, shareholders, creditors, and petitioners appearing before corporate adjudicating forums.
When it bites — Whenever a section assigns jurisdiction to the Tribunal (such as Section 7(7) fraud orders, Section 66 capital reduction, or Section 130/131 reopening/revision of accounts).
What happens — Applications under those provisions must be filed before the NCLT bench rather than a civil court or High Court.
The exception / carve-out — Several administrative approvals formerly handled by NCLT (including Section 2(41) financial year changes and Section 14 conversions) now sit with the Central Government (Regional Director).', 'Example 1 — A company is proved post-incorporation to have been formed fraudulently under Section 7(7). Only the ''Tribunal'' (NCLT constituted under Section 408) can order its winding up or removal of name — the ROC cannot cancel incorporation on its own.
Example 2 — A company seeks to change its financial year for foreign consolidation under Section 2(41); it applies to the Central Government (RD), NOT the Tribunal.', 'ICAI tests which matters still go to the Tribunal (NCLT u/s 408, like Sec 7(7)) versus matters shifted to Central Government/RD (like Sec 2(41) and Sec 14).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (719, 1, 'Sec 2(92)', 'Definition of "Unlimited Company"', 'Companies Act, 2013', '2026-27', null, '1. No Liability Cap: A company whose Memorandum places NO limit on the liability of its members.
2. Key Distinction from Partnership: An unlimited company is still a separate legal entity — creditors CANNOT sue members directly; only the liquidator can call on members to contribute in full during winding up.
3. Forms: May be formed with or without share capital (Tables D & E of Schedule I; Articles Tables I & J).', null, 'ICAI Trap: Thinking creditors of an unlimited company can directly sue individual members for company debts while it is a going concern. Because it is a body corporate, creditors sue only the company; unlimited liability operates on winding up.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'UNLIMITED CO 2(92) = No cap on member liability, yet separate entity (creditors sue company, liquidator calls members)!', 70, 'Section 2(92) of the Companies Act, 2013:
''unlimited company'' means a company not having any limit on the liability of its members;', false, null, 'What it does — It defines an unlimited company as a company whose memorandum places no ceiling on the liability of its members.
Who it binds — Members of an unlimited company (whether formed with or without share capital).
When it bites — In the event of winding up, if the company''s assets are insufficient to discharge its debts and liabilities.
What happens — Members must contribute without any statutory cap until debts are satisfied; however, the company remains a separate legal entity, so creditors cannot sue members personally outside winding up.
The exception / carve-out — An unlimited company may convert into a limited company under Section 18 (subject to Section 65 reserve share capital rules and pre-conversion debt continuity).', 'Example 1 — An unlimited company with share capital owes Rs. 50 lakh on winding up beyond its asset value. The liquidator can require members to contribute the full Rs. 50 lakh shortfall regardless of the face value of their shares.
Example 2 — A supplier whose Rs. 5 lakh invoice is unpaid by an active unlimited company sues an individual shareholder directly. The suit against the shareholder fails because the company is a separate legal person; the supplier must sue the company.', 'ICAI tests whether an unlimited company lacks separate legal personality (false — it still has separate legal personality) and links it to MOA/AOA model tables D, E, I, J and Section 18 conversion.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (720, 1, 'Sec 2(93)', 'Definition of "Voting Right"', 'Companies Act, 2013', '2026-27', null, '1. Covered Channels: Covers a member''s right to vote (a) in any meeting of the company (in person, proxy where allowed, or e-voting), OR (b) by means of postal ballot [Sec 2(65) & Sec 110].
2. Read With Sec 47: Equity shareholders vote on every resolution; preference shareholders vote only on resolutions directly affecting their rights (or winding up/capital reduction, or if dividend unpaid for >= 2 years).', null, 'ICAI Trap: Thinking debenture holders have voting rights (barred by Sec 71(2)), or omitting postal ballot from ''voting right''.', 'LOW', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'VOTING RIGHT 2(93) = Member''s right to vote at Meeting OR Postal Ballot!', 71, 'Section 2(93) of the Companies Act, 2013:
''voting right'' means the right of a member of a company to vote in any meeting of the company or by means of postal ballot;', false, null, 'What it does — It defines voting right as a member''s right to vote at any company meeting or by postal ballot.
Who it binds — Members entitled to vote under Section 47 and companies conducting meetings or postal ballots.
When it bites — Whenever a resolution is put to vote at a general meeting or via postal/electronic ballot.
What happens — Votes cast by postal ballot (including electronic mode u/s 2(65)) carry equal statutory status as votes cast in a meeting.
The exception / carve-out — Debenture holders have no voting rights (Section 71(2)), and a subsidiary holding pre-existing shares in its holding company under Section 19(1)(c) cannot exercise voting rights on those shares.', 'Example 1 — An equity shareholder votes electronically through a postal ballot under Section 110 without attending a physical meeting. Under Section 2(93), she has validly exercised her voting right.
Example 2 — A subsidiary holds 2% equity shares in its holding company acquired prior to becoming a subsidiary (Section 19(1)(c)). It has no voting right on those shares at the holding company''s general meeting.', 'ICAI tests this definition alongside Section 2(65) (postal ballot), Section 47 (equity vs preference voting rights), and Section 19 (subsidiary voting bar).', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (721, 1, 'Sec 2(95)', 'Words & Expressions Not Defined in Companies Act', 'Companies Act, 2013', '2026-27', null, '1. Three Borrowed Statutes (when a securities/market term is used but NOT defined in the Companies Act, 2013):
   (1) Securities Contracts (Regulation) Act, 1956 (SCRA);
   (2) Securities and Exchange Board of India Act, 1992 (SEBI Act);
   (3) Depositories Act, 1996.
2. Internal Aid Rule: Applied only when the word is NOT already defined in the Companies Act, 2013.', null, 'ICAI Exam Trap: Adding the RBI Act, 1934 or FEMA, 1999 to the three fallback statutes in Section 2(95), or applying SCRA/SEBI definitions even when the Companies Act already defines the term.', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'CLAUSE', 'SEC 2(95) FALLBACK = S-S-D (SCRA 1956, SEBI Act 1992, Depositories Act 1996)!', 72, 'Section 2(95) of the Companies Act, 2013:
words and expressions used and not defined in this Act but defined in the Securities Contracts (Regulation) Act, 1956 or the Securities and Exchange Board of India Act, 1992 or the Depositories Act, 1996 shall have the meanings respectively assigned to them in those Acts.', false, null, 'What it does — It supplies definitions for securities-law terms used in the Companies Act without their own Companies Act definition by borrowing meanings from three securities statutes.
Who it binds — Courts, regulators, and companies interpreting securities-related terms in the Act.
When it bites — Only when a word or expression is used in the Companies Act, is NOT defined in the Companies Act, and IS defined in one of the three named Acts.
What happens — The meaning assigned in the Securities Contracts (Regulation) Act, 1956, the SEBI Act, 1992, or the Depositories Act, 1996 governs.
The exception / carve-out — If the Companies Act itself defines the term (or the context requires otherwise under the opening words of Section 2), the Companies Act definition prevails.', 'Example 1 — A section uses a capital-market expression that has no separate definition in Section 2 of the Companies Act, 2013, but is defined in the Depositories Act, 1996. Under Section 2(95), the Depositories Act meaning applies.
Example 2 — ''Debenture'' IS defined in Section 2(30) of the Companies Act, 2013; therefore Section 2(95) does not override Section 2(30) with an outside statute''s definition.', 'ICAI asks students to identify the exact three statutes named in Section 2(95) (SCRA 1956, SEBI Act 1992, Depositories Act 1996) and distinguish them from distractors like RBI Act or Partnership Act.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (722, 2, 'Doctrine: CN & IM', 'Doctrines of Constructive Notice & Indoor Management (Turquand''s Rule)', 'Companies Act, 2013', '2026-27', null, '1. Constructive Notice (Protects COMPANY against outsiders):
   - MOA & AOA are public documents (Sec 399). Outsiders are deemed to know their contents and true meaning (Ernest v. Nicholls).
   - Illustration (Kotla Venkataswamy / Module Example): If AOA requires cheques > Rs. 1 lakh to be signed by 2 directors, a vendor accepting a Rs. 2.20 lakh cheque signed by only 1 director cannot claim against the company.
2. Indoor Management / Turquand''s Rule (Protects OUTSIDERS against internal irregularities):
   - Exception to Constructive Notice. Outsiders need NOT inquire into internal meetings or resolutions (Royal British Bank v. Turquand — bond valid even without actual GM resolution).
3. Five Exceptions Where Indoor Management Fails:
   (1) Actual knowledge of irregularity;
   (2) Negligence / failure to make inquiry in suspicious circumstances;
   (3) Forgery (Ruben v. Great Fingall — forged signatures are nullities);
   (4) Question on very existence of agency;
   (5) Pre-condition / act ultra vires the company itself.', null, 'ICAI Trap: 1. Calling Indoor Management an ''extension'' or ''alternative'' to Constructive Notice — it is an EXCEPTION (Module MCQ!). 2. Extending Indoor Management protection to a forged share certificate or forged seal — forgery is ALWAYS void ab initio. 3. Allowing an insider/director with actual knowledge of irregularity to rely on Turquand''s Rule.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'DOCTRINE', 'CONSTRUCTIVE = Outsider must read MOA/AOA | INDOOR MGMT = Exception! 5 Exceptions: K-N-F-A-U (Knowledge, Negligence, Forgery, Agency absent, Ultra vires)!', 22, 'ICAI Module Ch 2 (Section 9) — Common Law Doctrines Read with Sections 17 & 399 of the Companies Act, 2013:
1. Doctrine of Constructive Notice (Ernest v. Nicholls; Kotla Venkataswamy v. Chinta Ramamurthy):
   Under Section 399, once registered with the Registrar of Companies, the Memorandum and Articles become public documents open to electronic inspection on payment of prescribed fee (and members receive copies u/s 17 within 7 days). Every person dealing with the company is presumed to have read, understood in their true perspective, and had constructive notice of the contents of MOA and AOA. Absence of actual notice is no excuse.
2. Doctrine of Indoor Management / Turquand''s Rule (Royal British Bank v. Turquand):
   Acting as an exception to Constructive Notice, outsiders dealing with a company are entitled to presume that internal proceedings and requirements prescribed by the MOA/AOA (such as passing required Board/GM resolutions) have been duly complied with.
3. Five Exceptions to Indoor Management (where Constructive Notice revives and outsider is NOT protected):
   (a) Knowledge of irregularity (outsider has actual notice of internal defect);
   (b) Negligence (irregularity discoverable with minimum effort, or suspicious circumstances inviting inquiry);
   (c) Forgery (document is forged — forgery is null and void ab initio, never binds company);
   (d) Question as to very existence of agency (officer lacked apparent authority even for that role);
   (e) Act ultra vires the company itself (pre-condition required before company itself has power).', false, null, 'What it does — It pairs two opposing doctrines: Constructive Notice protects the company by presuming outsiders know what is in the public MOA and AOA, while Indoor Management (Turquand''s Rule) protects outsiders from hidden internal irregularities.
Who it binds — Companies and every outsider contracting or lending to them.
When it bites — Whenever a dispute asks whether a contract signed by company officers binds the company despite a defect in compliance.
What happens — If the defect is visible on the face of the MOA or AOA (such as requiring two directors'' signatures for cheques above Rs. 1 lakh), Constructive Notice defeats the outsider''s claim. If the MOA/AOA permit the act subject to an internal resolution, Indoor Management lets the outsider presume that internal resolution was duly passed.
The exception / carve-out — An outsider loses Indoor Management protection in five cases: actual knowledge of irregularity, negligence in suspicious circumstances, forgery, absence of agency, or an act ultra vires the company itself.', 'Example 1 — A company''s articles require cheques above Rs. 1 lakh to be signed by at least two directors. A vendor accepts a Rs. 2.20 lakh cheque signed by only one director (ICAI Module Example). Under Constructive Notice, the vendor is deemed to know the AOA rule and cannot recover when the bank dishonours it.
Example 2 — Articles empower directors to borrow on bonds if authorised by a general meeting resolution. Directors issue a bond to Turquand without passing the resolution (Royal British Bank v. Turquand). Because passing a resolution is an internal step, Indoor Management protects Turquand and the company is bound — unless Turquand knew of the defect or the signatures were forged.', 'ICAI tests whether Indoor Management is an exception to Constructive Notice, asks for the five exceptions (especially forgery, actual knowledge, and negligence), and sets cheque/borrowing scenarios around AOA restrictions.', '2026-12-06 13:08:11', '2026-12-06 13:08:11'),
  (724, 3, 'Sec 447', 'Punishment for Fraud', 'Companies Act, 2013', '2026-27', null, '1. Trigger threshold (Tier 1): Fraud >= Rs 10 lakh OR >= 1% of turnover of the company (whichever is lower), OR fraud involving public interest:
2. Tier 1 Punishment: Imprisonment 6 months to 10 years (minimum 3 years if public interest involved) AND fine from 1x to 3x the amount involved in fraud.
3. Tier 2 (2nd Proviso — below threshold AND no public interest): Fraud < Rs 10 lakh and < 1% of turnover (whichever is lower) AND no public interest -> Imprisonment up to 5 years OR fine up to Rs 50 lakh OR both.
4. Explanation defines ''fraud'' (any act, omission, concealment, or abuse of position with intent to deceive, gain undue advantage, or injure interests, whether or not wrongful gain/loss occurs), ''wrongful gain'', and ''wrongful loss''.', null, 'Applying the 6-month minimum jail and 1x-3x fine blindly to a Rs 2 lakh non-public-interest fraud, or forgetting that ''fraud'' exists even without actual wrongful gain or wrongful loss.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', '10L or 1% Turnover (lower) / Public Interest -> 6m (3y PI) to 10y + 1x-3x Fine; Below & No PI -> up to 5y OR Rs 50L OR both.', 21, '447. Punishment for fraud.—Without prejudice to any liability including repayment of any debt under this Act or any other law for the time being in force, any person who is found to be guilty of fraud, involving an amount of at least ten lakh rupees or one per cent. of the turnover of the company, whichever is lower shall be punishable with imprisonment for a term which shall not be less than six months but which may extend to ten years and shall also be liable to fine which shall not be less than the amount involved in the fraud, but which may extend to three times the amount involved in the fraud:
Provided that where the fraud in question involves public interest, the term of imprisonment shall not be less than three years:
Provided further that where the fraud involves an amount less than ten lakh rupees or one per cent. of the turnover of the company, whichever is lower, and does not involve public interest, any person guilty of such fraud shall be punishable with imprisonment for a term which may extend to five years or with fine which may extend to fifty lakh rupees or with both.
Explanation.—For the purposes of this section—
(i) "fraud" in relation to affairs of a company or any body corporate, includes any act, omission, concealment of any fact or abuse of position committed by any person or any other person with the connivance in any manner, with intent to deceive, to gain undue advantage from, or to injure the interests of, the company or its shareholders or its creditors or any other person, whether or not there is any wrongful gain or wrongful loss;
(ii) "wrongful gain" means the gain by unlawful means of property to which the person gaining is not legally entitled;
(iii) "wrongful loss" means the loss by unlawful means of property to which the person losing is legally entitled.', true, '2017 & 2019 Amendments introduced the 2-tier threshold (Rs 10 lakh or 1% of turnover, whichever is lower) for non-public-interest fraud.', 'Section 447 is the overarching fraud-punishment clause cross-referenced throughout Chapters III and IV (including Sections 34, 36, 38, 46, 56, and 66). It operates on a strict two-tier punishment matrix. Where the fraud involves at least Rs 10 lakh or 1% of the company''s turnover (whichever is lower), the offender faces mandatory imprisonment of 6 months to 10 years (minimum 3 years if public interest is involved) PLUS a mandatory fine of 1x to 3x the fraud amount. Under the Second Proviso, where the fraud involves less than the lower of Rs 10 lakh or 1% of turnover AND does not involve public interest, punishment drops to imprisonment up to 5 years, OR fine up to Rs 50 lakh, OR both. Crucially, the Explanation defines ''fraud'' broadly to include any act, omission, concealment, or abuse of position with intent to deceive, gain undue advantage, or injure interests — even if no actual wrongful gain or wrongful loss results.', 'Example 1 — Turnover comparison: A company has Rs 6 crore turnover (1% = Rs 6 lakh). A fraud of Rs 7 lakh (no public interest) exceeds the lower of Rs 10 lakh and Rs 6 lakh, so Tier 1 mandatory 6m-10y jail + 1x-3x fine applies!
Example 2 — Below threshold: Same company, fraud of Rs 4 lakh with no public interest -> falls under Tier 2 (up to 5 years jail or up to Rs 50 lakh fine or both).', 'High-frequency numerical/case question testing the ''Rs 10 lakh or 1% of turnover, whichever is lower'' threshold and public-interest 3-year minimum.', '2026-12-06 13:37:19', '2026-12-06 13:37:19'),
  (726, 27, 'Sec 125', 'Investor Education and Protection Fund (IEPF)', 'Companies Act, 2013', '2026-27', null, '1. CG establishes IEPF; credits include: CG grants/donations, 7-year unpaid dividends (Sec 124(5)), matured deposits/debentures & application money due for refund remaining unclaimed for 7 YEARS, disgorgement amounts u/s 38(3), and Sec 90/124(6) shares.
2. Fund utilisation (Sec 125(3)): Investor education/awareness/protection, distribution of disgorged amounts to identifiable victims, and REFUNDS of unclaimed dividends/matured deposits/debentures/shares to rightful claimants.
3. Claimant right (Sec 125(4)): Any entitled person may apply to the IEPF Authority (Form IEPF-5) for refund of transferred money or shares.
4. IEPF Authority accounts audited by CAG and laid annually before both Houses of Parliament.', null, 'Thinking money or shares transferred to IEPF are permanently forfeited — Sec 125(4) lets rightful claimants reclaim both money and shares from the IEPF Authority!', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'IEPF = 7y Unclaimed (Div/Dep/Deb/App Money) + Sec 38/90/124(6) | Uses = Education + Refunds + Disgorgement | Audit by CAG.', 3, '125. Investor Education and Protection Fund.— (1) The Central Government shall establish a
Fund to be called the Investor Education and Protection Fund (herein referred to as the Fund).
(2) There shall be credited to the Fund—
(a) the amount given by the Central Government by way of grants after due appropriation made
by Parliament by law in this behalf for being utilised for the purposes of the Fund;
(b) donations given to the Fund by the Central Government, State Governments, companies or
any other institution for the purposes of the Fund;

1. Subs. by Act 21 of 2015, s. 11,. for "unpaid or unclaimed dividend has been transferred under sub-section (5) shall also be"
(w.e.f. 29-5-2015).
2. Ins. by s. 11, ibid. (w.e.f. 29-5-2015).

(c) the amount in the Unpaid Dividend Account of companies transferred to the Fund under sub-
section (5) of section 124;
(d) the amount in the general revenue account of the Central Government which had been
transferred to that account under sub-section (5) of section 205A of the Companies Act, 1956 (1 of
1956), as it stood immediately before the commencement of the Companies (Amendment) Act, 1999
(21 of 1999), and remaining unpaid or unclaimed on the commencement of this Act;
(e) the amount lying in the Investor Education and Protection Fund under section 205C of the
Companies Act, 1956 (1 of 1956);
(f) the interest or other income received out of investments made from the Fund;
(g) the amount received under sub-section (4) of section 38;
(h) the application money received by companies for allotment of any securities and due for
refund;
(i) matured deposits with companies other than banking companies;
(j) matured debentures with companies;
(k) interest accrued on the amounts referred to in clauses (h) to (j);

(l) sale proceeds of fractional shares arising out of issuance of bonus shares, merger and
amalgamation for seven or more years;
(m) redemption amount of preference shares remaining unpaid or unclaimed for seven or more
years; and
(n) such other amount as may be prescribed:
Provided that no such amount referred to in clauses (h) to (j) shall form part of the Fund unless such
amount has remained unclaimed and unpaid for a period of seven years from the date it became due for
payment.
(3) The Fund shall be utilised for—
(a) the refund in respect of unclaimed dividends, matured deposits, matured debentures, the
application money due for refund and interest thereon;
(b) promotion of investors'' education, awareness and protection;
(c) distribution of any disgorged amount among eligible and identifiable applicants for shares or
debentures, shareholders, debenture-holders or depositors who have suffered losses due to wrong
actions by any person, in accordance with the orders made by the Court which had ordered
disgorgement;
(d) reimbursement of legal expenses incurred in pursuing class action suits under sections 37 and
245 by members, debenture-holders or depositors as may be sanctioned by the Tribunal; and
(e) any other purpose incidental thereto,
in accordance with such rules as may be prescribed:
Provided that the person whose amounts referred to in clauses (a) to (d) of sub-section (2) of section
205C transferred to Investor Education and Protection Fund, after the expiry of the period of seven years
as per provisions of the Companies Act, 1956 (1 of 1956), shall be entitled to get refund out of the Fund
in respect of such claims in accordance with rules made under this section.
Explanation.—The disgorged amount refers to the amount received through disgorgement or disposal
of securities.
(4) Any person claiming to be entitled to the amount referred in sub-section (2) may apply to the
authority constituted under sub-section (5) for the payment of the money claimed.

(5) The Central Government shall constitute, by notification, an authority for administration of the
Fund consisting of a chairperson and such other members, not exceeding seven and a chief executive
officer, as the Central Government may appoint.
(6) The manner of administration of the Fund, appointment of chairperson, members and chief
executive officer, holding of meetings of the authority shall be in accordance with such rules as may be
prescribed.
(7) The Central Government may provide to the authority such offices, officers, employees and other
resources in accordance with such rules as may be prescribed.
(8) The authority shall administer the Fund and maintain separate accounts and other relevant records
in relation to the Fund in such form as may be prescribed after consultation with the Comptroller and
Auditor-General of India.
(9) It shall be competent for the authority constituted under sub-section (5) to spend money out of the
Fund for carrying out the objects specified in sub-section (3).
(10) The accounts of the Fund shall be audited by the Comptroller and Auditor-General of India at
such intervals as may be specified by him and such audited accounts together with the audit report
thereon shall be forwarded annually by the authority to the Central Government.
(11) The authority shall prepare in such form and at such time for each financial year as may be
prescribed its annual report giving a full account of its activities during the financial year and forward a
copy thereof to the Central Government and the Central Government shall cause the annual report and the
audit report given by the Comptroller and Auditor-General of India to be laid before each House of
Parliament.', false, '', 'Section 125 establishes the Investor Education and Protection Fund (IEPF) administered by the IEPF Authority to safeguard unclaimed investor wealth. Alongside Central Government grants, IEPF collects 7-year unclaimed dividends, 7-year unclaimed matured deposits, debentures, and application monies (plus interest), disgorged gains under Section 38(3), and shares transferred under Sections 90 and 124(6). Crucially, IEPF is not a forfeiture pool: under Section 125(3)-(4), funds are used for investor education, victim compensation from disgorgements, and refunding rightful claimants who apply to the IEPF Authority. Accounts undergo CAG audit and are tabled before Parliament.', 'Example 1 — Reclaiming shares & dividend: Eight years after missing dividends, an heir locates old share certificates transferred to IEPF u/s 124(6); he applies to the IEPF Authority u/s 125(4) to reclaim both shares and dividends.', 'Tested on credits to IEPF (7-year unclaimed deposits/debentures/dividends), utilisation purposes, and claimant refund right u/s 125(4).', '2026-12-07 13:27:55', '2026-12-07 13:27:55'),
  (727, 28, 'Sec 129A', 'Periodical Financial Results (Unlisted Companies)', 'Companies Act, 2013', '2026-27', null, '1. Central Government may require prescribed classes of UNLISTED companies to:
2. (a) Prepare financial results on a periodical basis in prescribed form;
3. (b) Obtain Board approval and complete audit OR limited review of such periodical results; and
4. (c) File a copy with the Registrar within 30 DAYS of completion of the relevant period with prescribed fees.', null, 'Confusing Sec 129A (for prescribed UNLISTED companies) with SEBI LODR quarterly results (for LISTED companies).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 129A (2020) = Large Unlisted Cos -> Periodical Results + Board Approval + Audit/Limited Review + File ROC in 30d.', 3, '129A. Periodical financial results.—The Central Government may, require such class or classes of unlisted companies, as may be prescribed,—
(a) to prepare the financial results of the company on such periodical basis and in such form as may be prescribed;
(b) to obtain approval of the Board of Directors and complete audit or limited review of such periodical financial results in such manner as may be prescribed; and
(c) file a copy with the Registrar within a period of thirty days of completion of the relevant period with such fees as may be prescribed.', true, 'Inserted by Companies (Amendment) Act, 2020 (w.e.f. 22-01-2021) to empower CG to mandate periodical financial results for prescribed large unlisted companies.', 'Section 129A was newly inserted by the Companies (Amendment) Act, 2020 to bring listed-company-style financial discipline to large unlisted companies with wide public stakes. It empowers the Central Government to require prescribed classes of unlisted companies to prepare periodical financial results, obtain Board approval plus an audit or limited review, and file a copy with the Registrar within 30 days of period completion.', 'Example 1 — Unlisted governance: Once prescribed rules notify a class of large unlisted companies, they must get Board-approved periodical results limited-reviewed and filed with ROC within 30 days.', 'Direct MCQ/short note on the 2020-inserted Sec 129A: unlisted companies, audit/limited review, and 30-day ROC filing.', '2026-12-07 13:27:55', '2026-12-07 13:27:55'),
  (728, 28, 'Sec 131', 'Voluntary Revision of Financial Statements or Board''s Report', 'Companies Act, 2013', '2026-27', null, '1. If directors believe financial statements (Sec 129) or Board''s Report (Sec 134) do NOT comply with Sec 129 or Sec 134, company may revise them in respect of any of the 3 PRECEDING FINANCIAL YEARS — ONLY after obtaining prior approval of NCLT.
2. NCLT gives notice to Central Government and Income-tax authorities and considers their representations.
3. Copy of NCLT order filed with ROC; revised FS/Report may be prepared ONLY ONCE in respect of a particular financial year.
4. Detailed reasons for revision must be disclosed in the Board''s Report for the relevant FY.', null, 'Allowing voluntary revision for 8 years (3 preceding FYs only!) or more than once for the same FY (strictly once per FY!).', 'MEDIUM', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 131 (Voluntary) = Non-compliance 129/134 -> NCLT Approval -> Notice CG & IT -> Max 3 Preceding FYs (Once per FY Only).', 5, '131. Voluntary revision of financial statements or Board''s report.—(1) If it appears to the
directors of a company that—
(a) the financial statement of the company; or
(b) the report of the Board,
do not comply with the provisions of section 129 or section 134 they may prepare revised financial
statement or a revised report in respect of any of the three preceding financial years after obtaining
approval of the Tribunal on an application made by the company in such form and manner as may be
prescribed and a copy of the order passed by the Tribunal shall be filed with the Registrar:
Provided that the Tribunal shall give notice to the Central Government and the Income-tax authorities
and shall take into consideration the representations, if any, made by that Government or the authorities
before passing any order under this section:
Provided further that such revised financial statement or report shall not be prepared or filed more
than once in a financial year:
Provided also that the detailed reasons for revision of such financial statement or report shall also be
disclosed in the Board''s report in the relevant financial year in which such revision is being made.
(2) Where copies of the previous financial statement or report have been sent out to members or
delivered to the Registrar or laid before the company in general meeting, the revisions must be confined
to—
(a) the correction in respect of which the previous financial statement or report do not comply
with the provisions of section 129 or section 134; and
(b) the making of any necessary consequential alternation.
(3) The Central Government may make rules as to the application of the provisions of this Act in
relation to revised financial statement or a revised director''s report and such rules may, in particular—
(a) make different provisions according to which the previous financial statement or report are
replaced or are supplemented by a document indicating the corrections to be made;
(b) make provisions with respect to the functions of the company''s auditor in relation to the
revised financial statement or report;
(c) require the directors to take such steps as may be prescribed.', false, '', 'Section 131 lets directors voluntarily fix non-compliant financial statements (Section 129) or Board''s Reports (Section 134) for any of the 3 immediately preceding financial years — strictly with prior NCLT approval. Before deciding, NCLT notifies and hears the Central Government and Income-tax authorities, and the order is filed with ROC. Revision can be undertaken only once for a given financial year, limited strictly to correcting the Section 129/134 non-compliance, with detailed reasons disclosed in the Board''s Report.', 'Example 1 — 3-FY limit & one-time rule: In FY 2026-27, directors spot a Schedule III error in FY 2024-25 statements; they can apply to NCLT u/s 131 (within 3 preceding FYs), provided FY 2024-25 has not already been revised.', 'Tested on the 3-preceding-FY cap, once-per-FY restriction, and notice to CG & Income-tax authorities.', '2026-12-07 13:27:55', '2026-12-07 13:27:55'),
  (729, 28, 'Sec 137', 'Copy of Financial Statement to be Filed with Registrar (Form AOC-4)', 'Companies Act, 2013', '2026-27', null, '1. Adopted at AGM: File FS + CFS + attachments in Form AOC-4 (AOC-4 CFS / AOC-4 XBRL) within 30 DAYS of AGM date.
2. Not adopted / Adjourned AGM: File un-adopted FS within 30 DAYS of AGM (taken as provisional), then file adopted FS within 30 DAYS of adjourned AGM.
3. AGM NOT held: File FS + statement of facts & reasons within 30 DAYS of the latest date on which AGM should have been held.
4. OPC: File within 180 DAYS from closure of financial year!
5. Penalty u/s 137(3) (2020 Amendment): Co Rs 10,000 + Rs 100/day (max Rs 2,00,000); MD/CFO (or Board-charged director / all directors) Rs 10,000 + Rs 100/day (max Rs 50,000).', null, 'Giving an OPC 30 days instead of 180 days from FY closure (OPCs don''t hold AGMs!), or waiting for an adjourned AGM before filing (provisional un-adopted FS MUST be filed within 30 days of original AGM!).', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'AOC-4 in 30d of AGM (or Un-adopted Provisional 30d + Adjourned 30d, or Due Date 30d if no AGM) | OPC = 180d from FY Close | Penalty: 10k+100/d (Max 2L/50k).', 11, '137. Copy of financial statement to be filed with Registrar.— (1) A copy of the financial
statements, including consolidated financial statement, if any, along with all the documents which are
required to be or attached to such financial statements under this Act, duly adopted at the annual general
meeting of the company, shall be filed with the Registrar within thirty days of the date of annual general
meeting in such manner, with such fees or additional fees as may be prescribed within the time specified
under section 403:
Provided that where the financial statements under sub-section (1) are not adopted at annual general
meeting or adjourned annual general meeting, such unadopted financial statements along with the
required documents under sub-section (1) shall be filed with the Registrar within thirty days of the date of
annual general meeting and the Registrar shall take them in his records as provisional till the financial
statements are filed with him after their adoption in the adjourned annual general meeting for that
purpose:
Provided further that financial statements adopted in the adjourned annual general meeting shall be
filed with the Registrar within thirty days of the date of such adjourned annual general meeting with such
fees or such additional fees as may be prescribed within the time specified under section 403:
Provided also that a One Person Company shall file a copy of the financial statements duly adopted
by its member, along with all the documents which are required to be attached to such financial
statements, within one hundred eighty days from the closure of the financial year:
Provided also that a company shall, along with its financial statements to be filed with the Registrar,
attach the accounts of its subsidiary or subsidiaries which have been incorporated outside India and which
have not established their place of business in India.
(2) Where the annual general meeting of a company for any year has not been held, the financial
statements along with the documents required to be attached under sub-section (1), duly signed along with
the statement of facts and reasons for not holding the annual general meeting shall be filed with the
Registrar within thirty days of the last date before which the annual general meeting should have been
held and in such manner, with such fees or additional fees as may be prescribed within the time specified,
under section 403.
(3) If a company fails to file the copy of the financial statements under sub-section (1) or sub-section (2), before the expiry of the period specified therein, the company shall be liable to a penalty of ten thousand rupees and in case of continuing failure, with a further penalty of one hundred rupees for each day during which such failure continues, subject to a maximum of two lakh rupees, and the managing director and the Chief Financial Officer of the company, if any, and, in the absence of the managing director and the Chief Financial Officer, any other director who is charged by the Board with the responsibility of complying with the provisions of this section, and, in the absence of any such director, all the directors of the company, shall be liable to a penalty of ten thousand rupees and in case of continuing failure, with a further penalty of one hundred rupees for each day after the first during which such failure continues, subject to a maximum of fifty thousand rupees.', true, '2020 Amendment fixed Sec 137(3) penalties at Rs 10,000 + Rs 100/day, max Rs 2,00,000 (Company) and Rs 50,000 (MD/CFO/designated director).', 'Section 137 mandates filing financial statements with the Registrar in Form AOC-4 (AOC-4 CFS / XBRL where applicable). Normally, adopted financial statements are filed within 30 days of the AGM. If the AGM fails to adopt them (or is adjourned), the un-adopted statements must still be filed within 30 days as provisional records, followed by adopted ones within 30 days of the adjourned AGM; if no AGM is held at all, file within 30 days of the AGM due date with reasons. One Person Companies enjoy 180 days from financial-year close. Under the 2020-amended Section 137(3), late filing attracts Rs 10,000 + Rs 100/day (max Rs 2 lakh company; Rs 50,000 MD/CFO).', 'Example 1 — Provisional filing on adjournment: AGM on 25 Sep adjourns without adopting accounts; company must file un-adopted FS by 25 Oct, then file adopted FS within 30 days of the adjourned AGM.
Example 2 — OPC filing: An OPC''s FY closes 31 March 2026; Form AOC-4 is due within 180 days (by 27 Sep 2026).', 'High-yield question on the 30-day provisional filing for un-adopted/adjourned AGMs, OPC 180-day window, and 2020 penalties.', '2026-12-07 13:27:55', '2026-12-07 13:27:55'),
  (730, 29, 'Sec 145', 'Auditor to Sign Audit Reports, etc.', 'Companies Act, 2013', '2026-27', null, '1. Person appointed as auditor (or, for a firm/LLP, ONLY a partner practising in India who is a CA u/s 141(2)) shall sign the auditor''s report or sign/certify any other document of the company.
2. Qualifications, observations, or comments on financial transactions/matters having any adverse effect on the functioning of the company mentioned in the auditor''s report MUST be READ BEFORE THE COMPANY IN GENERAL MEETING and be open to inspection by any member.', null, 'Thinking ALL audit report paragraphs must be read aloud at AGM — Sec 145 requires reading ONLY qualifications, observations, or comments having an adverse effect on the company''s functioning!', 'LOW', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 145 = CA Auditor Signs + Adverse Remarks MUST Be Read in GM & Open to Member Inspection.', 7, '145. Auditor to sign audit reports, etc.— The person appointed as an auditor of the company shall
sign the auditor''s report or sign or certify any other document of the company in accordance with the
provisions of sub-section (2) of section 141, and the qualifications, observations or comments on financial
transactions or matters, which have any adverse effect on the functioning of the company mentioned in
the auditor''s report shall be read before the company in general meeting and shall be open to inspection
by any member of the company.', false, '', 'Section 145 mandates that only the appointed auditor (or a Chartered Accountant partner in case of an audit firm) may sign the audit report or certify company documents. Crucially, any qualifications, observations, or comments in the audit report that adversely affect the functioning of the company must be read out before the company in general meeting and kept open for inspection by any member.', 'Example 1 — Reading adverse remarks: An audit report contains a qualified opinion on unrecorded contingent liabilities affecting going concern; it must be read aloud at the AGM u/s 145.', 'MCQ on who signs the audit report and when remarks must be read out in general meeting.', '2026-12-07 13:27:55', '2026-12-07 13:27:55'),
  (731, 87, 'Sec 6', 'Minimum Number of Partners & 6-Month Personal Liability', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Every LLP must have at least 2 partners (no upper limit).
2. Sec 6(2): If partners drop below 2 and LLP carries on business for > 6 MONTHS while sole partner knows it, that sole partner is PERSONALLY LIABLE for obligations incurred after those 6 months.', null, 'Applying Sec 3A Companies Act wording without noting LLP''s 2-partner minimum with no maximum cap.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Min 2 Partners (No Max) | Solo > 6 Months with Knowledge = Unlimited Personal Liability!', 3, '(1) Every LLP shall have at least two partners. (2) If at any time the number of partners of an LLP is reduced below two and the LLP carries on business for more than six months while the number is so reduced, the person who is the only partner of the LLP during the time that it so carries on business after those six months and has the knowledge of the fact that it is carrying on business with him alone, shall be liable personally for the obligations of the LLP incurred during that period.', false, null, 'Section 6 mandates at least two partners for every LLP with no upper ceiling. If membership drops to one and the LLP continues business for more than 6 months while the sole partner knows this fact, that partner loses limited-liability protection and becomes personally liable for all obligations incurred after the 6-month window.', 'Example 1 — Sole partner liability: After one partner exits on 1 Jan, the remaining partner continues trading past 1 July knowing he is alone; he is personally liable for post-1 July debts u/s 6(2).', 'High-yield case question on the 6-month grace period and personal liability trigger u/s 6(2).', '2026-12-07 14:35:54', '2026-12-07 14:35:54'),
  (732, 87, 'Sec 28', 'Extent of Liability of Partner', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Partner is NOT personally liable, directly or indirectly, for an obligation of the LLP solely by reason of being a partner.
2. Personal liability arises ONLY for the partner''s OWN wrongful act or omission (Sec 28(2)), NOT for another partner''s wrongful act/omission!', null, 'Holding an innocent partner personally liable for a co-partner''s fraud — Sec 28(2) protects innocent partners.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 28 = Shielded from LLP Debts & Other Partners'' Wrongs; Liable ONLY for Own Wrongful Act.', 6, '(1) A partner is not personally liable, directly or indirectly, for an obligation referred to in sub-section (3) of section 27 solely by reason of being a partner of the limited liability partnership. (2) The provisions of sub-section (3) of section 27 and sub-section (1) of this section shall not affect the personal liability of a partner for his own wrongful act or omission, but a partner shall not be personally liable for the wrongful act or omission of any other partner of the limited liability partnership.', false, null, 'Section 28 codifies limited liability for partners: a partner is not personally liable for LLP obligations merely by being a partner. While Section 28(2) preserves personal liability for a partner''s own wrongful act or omission, a partner is never personally liable for another partner''s wrongful act or omission.', 'Example 1 — Co-partner negligence: Partner A negligently causes loss to a client; LLP and Partner A are liable, while innocent Partner B is shielded u/s 28(2).', 'Case question distinguishing liability of LLP (Sec 27) vs innocent partner vs negligent partner (Sec 28).', '2026-12-07 14:35:54', '2026-12-07 14:35:54'),
  (733, 87, 'Sec 35', 'Annual Return of LLP (Form 11)', 'Limited Liability Partnership Act, 2008', '2026-27', null, '1. Every LLP must file Annual Return in Form 11 with ROC within 60 DAYS of closure of its financial year (i.e., by 30 May for 31 March FY!).
2. 2021 Penalty: LLP & each DP liable to Rs 100/day, max Rs 1,00,000 (LLP) and Rs 50,000 (DP).', null, 'Counting 60 days from an AGM (LLPs have no AGM!) instead of 60 days from FY close.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'section', 'Sec 35 = Form 11 within 60 Days of FY Close (30 May) | Penalty Rs 100/day (Max 1L LLP / 50k DP).', 82, '(1) Every limited liability partnership shall file an annual return duly authenticated with the Registrar within sixty days of closure of its financial year in such form and manner and accompanied by such fee as may be prescribed (Form 11). (2) Default in filing attracts a penalty of Rs 100 per day subject to maximum Rs 1,00,000 for LLP and Rs 50,000 for every designated partner.', false, null, 'Section 35 requires every LLP to file an Annual Return in Form 11 with the Registrar within 60 days of the close of its financial year (by 30 May for a 31 March year-end). Under the 2021 Amendment, late filing attracts Rs 100 per day, capped at Rs 1 lakh for the LLP and Rs 50,000 for each Designated Partner.', 'Example 1 — May 30 deadline: For FY ending 31 March 2026, Form 11 is due on or before 30 May 2026 u/s 35.', 'Tested on Form 11 60-day deadline and comparing Form 11 (60d) with Form 8 (30 Oct).', '2026-12-07 14:35:54', '2026-12-07 14:35:54'),
  (734, 32, 'Sec 8', 'Realisation and Repatriation of Foreign Exchange', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Applies whenever any foreign exchange is due or has accrued to a Person Resident in India (PRI)
2. PRI must take all reasonable steps to realise and repatriate the foreign exchange to India
3. Standard export realisation period: 9 months from the date of export
4. Warehouse exports outside India: 15 months from the date of shipment
5. Unit in SEZ / Status Holder / EOU / RBI-approved extensions follow RBI Master Directions', null, 'Writing 6 months or 12 months instead of the statutory 9 months (and 15 months for overseas warehouse exports) for realisation and repatriation of export proceeds.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '9 Months Normal, 15 Months Warehouse — Bring Every Dollar Home under Sec 8!', 7, 'Section 8 of FEMA, 1999: Save as otherwise provided in this Act, where any amount of foreign exchange is due or has accrued to any person resident in India, such person shall take all reasonable steps to realise and repatriate to India such foreign exchange within such period and in such manner as may be specified by the Reserve Bank. Under FEM (Export of Goods and Services) Regulations, export proceeds must generally be realised and repatriated within 9 months from the date of export (15 months for goods exported to a warehouse established outside India).', false, null, 'Section 8 imposes a positive statutory duty on every Person Resident in India to take all reasonable steps to bring back (''realise and repatriate'') any foreign exchange due or accrued to them within the RBI-prescribed timeframe. For exports of goods and software, the normal period is 9 months from the date of export, extended to 15 months when goods are exported to an overseas warehouse.', 'Example 1 — Delayed export collection: An Indian IT firm exports software on 1st January 2026 but leaves the USD 80,000 invoice uncollected abroad until December 2026 without RBI/AD Bank extension. Since 9 months expired on 30th September 2026, it breaches Section 8.
Example 2 — Overseas warehouse shipment: An exporter ships machinery to its approved warehouse in Rotterdam. Under FEMA export regulations, it gets 15 months from shipment to realise and repatriate proceeds.', 'Frequently tested date-counting question: calculate the last date for repatriation using 9 months from date of export (or 15 months for overseas warehouse exports).', '2026-12-07 14:38:23', '2026-12-07 14:38:23'),
  (735, 32, 'Sec 15', 'Power to Compound Contravention', 'Foreign Exchange Management Act, 1999', '2026-27', null, '1. Any contravention under Section 13 may be compounded upon voluntary application by the contravener
2. Compounding authority must dispose of the application within 180 days from receipt of application
3. Power exercised by Director/authorised officers of Directorate of Enforcement or authorised RBI officers
4. Once compounded, no proceeding or further proceeding under Section 13 can be initiated or continued
5. Compounding cannot be claimed for the same/similar contravention committed within 3 years of an earlier compounding', null, 'Confusing the 90-day penalty payment window (Section 14) with the 180-day compounding disposal timeline (Section 15), or forgetting that compounding bars any further Section 13 proceedings.', 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', '180 Days to Compound under Sec 15 — Pay the Fee, End All Proceedings!', 10, 'Section 15 of FEMA, 1999: (1) Any contravention under section 13 may, on an application made by the person committing such contravention, be compounded within one hundred and eighty days from the date of receipt of application by the Director of Enforcement or such other officers of the Directorate of Enforcement and officers of the Reserve Bank as may be authorised in this behalf by the Central Government in such manner as may be prescribed. (2) Where a contravention has been compounded under sub-section (1), no proceeding or further proceeding, as the case may be, shall be initiated or continued against the person committing such contravention under that section.', false, null, 'Section 15 offers a voluntary settlement route for FEMA contraventions punishable under Section 13. On application by the contravener, an authorised officer of the RBI or Directorate of Enforcement must compound the contravention within 180 days of receiving the application. Once compounded and the compounding sum is paid, no Section 13 adjudication proceeding can be initiated or continued.', 'Example 1 — Voluntary compounding of delayed reporting: An Indian startup misses filing FC-GPR within 30 days of receiving foreign FDI. It applies to RBI under Section 15. RBI disposes of the application within 180 days, and on payment of the compounding fee all Section 13 liability ends.
Example 2 — Immunity after compounding: After RBI issues a compounding order and collects the fee, a separate officer attempts to start Section 13 adjudication for the same delay. Section 15(2) bars any further proceeding.', 'Frequently tested: state the 180-day disposal timeline under Section 15, the compounding authorities (RBI vs ED), and the legal effect of compounding (bar on further proceedings).', '2026-12-07 14:38:23', '2026-12-07 14:38:23');
select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));

commit;
