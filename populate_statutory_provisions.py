import sqlite3
import json

def populate_statutory_provisions():
    conn = sqlite3.connect("artharecall.db", timeout=10)
    conn.execute("PRAGMA journal_mode = WAL;")
    conn.execute("PRAGMA busy_timeout = 10000;")
    c = conn.cursor()

    # Dictionary of section_code -> bare_act_text
    provisions = {
        # Paper 2: Companies Act, 2013
        "Sec 3A": """Section 3A — Members severally liable in certain cases:
If at any time the number of members of a company is reduced, in the case of a public company, below seven, in the case of a private company, below two, and the company carries on business for more than six months while the number of members is so reduced:
Every person who is a member of the company during the time that it so carries on business after those six months and is cognizant of the fact that it is carrying on business with less than seven members or two members, as the case may be:
Shall be severally liable for the payment of the whole debts of the company contracted during that time, and may be severally sued therefor.""",

        "Sec 8": """Section 8 — Formation of companies with charitable objects, etc.:
(1) Where it is proved to the satisfaction of the Central Government that a person or an association of persons proposed to be registered under this Act as a limited company:
  (a) has in its objects the promotion of commerce, art, science, sports, education, research, social welfare, religion, charity, protection of environment or any such other object;
  (b) intends to apply its profits, if any, or other income in promoting its objects; and
  (c) intends to prohibit the payment of any dividend to its members,
the Central Government may, by licence issued in such manner as may be prescribed, allow that person or association to be registered as a limited company without the addition to its name of the word 'Limited', or as the case may be, the words 'Private Limited'.
(4) A company registered under this section shall not alter the provisions of its memorandum or articles except with previous approval of Central Government.
(5) A company registered under this section may convert itself into company of another kind only after complying with prescribed conditions.""",

        "Sec 10A": """Section 10A — Commencement of business, etc.:
(1) A company incorporated after the commencement of the Companies (Amendment) Act, 2019 and having a share capital shall not commence any business or exercise any borrowing powers unless:
  (a) a declaration is filed by a director within a period of one hundred and eighty days of the date of incorporation of the company in Form INC-20A with the Registrar, verified by a company secretary or a chartered accountant or a cost accountant in practice, that every subscriber to the memorandum has paid the value of the shares agreed to be taken by him on the date of making of such declaration; and
  (b) the company has filed with the Registrar a verification of its registered office as provided in sub-section (2) of section 12.
(2) If default is made in complying with requirements, company liable to penalty of Rs. 50,000 and every officer in default liable to penalty of Rs. 1,000/day during which default continues, not exceeding Rs. 1,00,000.""",

        "Sec 12": """Section 12 — Registered office of company:
(1) A company shall, within thirty days of its incorporation and at all times thereafter, have a registered office capable of receiving and acknowledging all communications and notices.
(2) The company shall furnish to the Registrar verification of its registered office within a period of thirty days of its incorporation in Form INC-22.
(3) Every company shall paint or affix its name and address of registered office outside every office or place in which its business is carried on in conspicuous position in legible letters in English and local language.
(5) Notice of every change of situation of registered office, verified in manner prescribed, shall be given to Registrar within thirty days of change.""",

        "Sec 19": """Section 19 — Subsidiary company not to hold shares in its holding company:
(1) No company shall, either by itself or through its nominees, hold any shares in its holding company and no holding company shall allot or transfer its shares to any of its subsidiary companies and any such allotment or transfer of shares of a company to its subsidiary company shall be void:
Provided that nothing in this sub-section shall apply:
  (a) where the subsidiary company holds such shares as the legal representative of a deceased member of the holding company; or
  (b) where the subsidiary company holds such shares as a trustee; or
  (c) where the subsidiary company is a shareholder even before it became a subsidiary company of the holding company:
Provided further that subsidiary company referred to in clause (c) shall have a right to vote at a meeting of holding company only in respect of shares held as legal representative or as trustee.""",

        "Sec 31": """Section 31 — Shelf prospectus:
(1) Any class or classes of companies, as the Securities and Exchange Board may provide by regulations, may file a shelf prospectus with the Registrar at the stage of the first offer of securities included therein which shall indicate a period not exceeding one year as the period of validity of such prospectus:
Provided that in respect of a second or subsequent offer of securities issued during the period of validity of that prospectus, no further prospectus is required.
(2) A company filing a shelf prospectus shall be required to file an information memorandum in Form PAS-2 containing all material facts relating to new charges created, changes in financial position of company since previous offer within prescribed time prior to issue of second or subsequent offer.""",

        "Sec 39": """Section 39 — Allotment of securities by company:
(1) No allotment of any securities of a company offered to the public for subscription shall be made unless the amount stated in the prospectus as the minimum amount has been subscribed and the sum payable on application for the amount so stated has been paid to and received by the company by cheque or other instrument.
(2) The amount payable on application on every security shall not be less than five per cent of the nominal amount of the security or such other percentage or amount as may be specified by SEBI.
(3) If the stated minimum amount has not been subscribed and the sum payable on application is not received within a period of thirty days from the date of issue of the prospectus, the amount received shall be returned within a period of fifteen days from closure of issue.""",

        "Sec 52": """Section 52 — Application of premiums received on issue of shares:
(1) Where a company issues shares at a premium, whether for cash or otherwise, a sum equal to aggregate amount of premium received on those shares shall be transferred to a 'securities premium account'.
(2) The securities premium account may be applied by company:
  (a) towards issue of unissued shares of company to members as fully paid bonus shares;
  (b) in writing off preliminary expenses of company;
  (c) in writing off expenses of, or commission paid or discount allowed on, any issue of shares or debentures;
  (d) in providing for premium payable on redemption of redeemable preference shares or debentures; or
  (e) for purchase of its own shares or other securities under section 68 (buy-back).
(3) For companies complying with Accounting Standards under Section 133, premium can only be used for bonus shares, writing off issue expenses of equity shares, and buy-back under section 68.""",

        "Sec 55": """Section 55 — Issue and redemption of preference shares:
(1) No company limited by shares shall issue any preference shares which are irredeemable.
(2) A company limited by shares may, if so authorised by its articles, issue preference shares which are liable to be redeemed within a period not exceeding twenty years from the date of their issue:
Provided that a company may issue preference shares for a period exceeding twenty years but not exceeding thirty years for infrastructure projects, subject to redemption of minimum ten per cent of such shares annually from twenty-first year onwards.
(3) Preference shares can be redeemed ONLY out of profits of company available for dividend or out of proceeds of fresh issue of shares made for purposes of redemption.""",

        "Sec 62(1)(a)": """Section 62(1)(a) — Further issue of share capital (Rights Issue):
Where at any time, a company having a share capital proposes to increase its subscribed capital by the issue of further shares, such shares shall be offered:
(a) to persons who, at the date of the offer, are holders of equity shares of the company in proportion, as nearly as circumstances admit, to the paid-up share capital on those shares by sending a letter of offer subject to the following conditions:
  (i) the offer shall be made by notice specifying the number of shares offered and limiting a time not being less than fifteen days (or such lesser days as prescribed, min 7 days) and not exceeding thirty days from date of offer within which offer, if not accepted, shall be deemed declined;
  (ii) unless articles otherwise provide, offer shall include right of renunciation in favour of any other person;
  (iii) after expiry of time specified in notice or on receipt of earlier intimation declining shares, Board may dispose of them in manner not disadvantageous to shareholders and company.""",

        "Sec 63": """Section 63 — Issue of fully paid-up bonus shares:
(1) A company may issue fully paid-up bonus shares to its members out of:
  (i) its free reserves;
  (ii) the securities premium account; or
  (iii) the capital redemption reserve account:
Provided that no issue of bonus shares shall be made by capitalising reserves created by the revaluation of assets.
(2) Conditions: Authorised by articles, recommended by Board, approved in general meeting, no default in payment of interest or principal of fixed deposits or debt securities, and all partly paid-up shares made fully paid-up.""",

        "Sec 68": """Section 68 — Power of company to purchase its own securities (Buy-back):
(1) A company may purchase its own shares or other specified securities out of:
  (a) its free reserves;
  (b) the securities premium account; or
  (c) the proceeds of the issue of any shares or other specified securities (not from proceeds of earlier issue of same kind of shares).
(2) Conditions for Buy-back:
  (a) authorised by its articles;
  (b) a special resolution passed at a general meeting (Board resolution sufficient if buy-back is <= 10% of total paid-up equity capital and free reserves);
  (c) buy-back is 25% or less of the aggregate of paid-up capital and free reserves of company (equity buy-back <= 25% of total paid-up equity capital in that financial year);
  (d) ratio of aggregate of secured and unsecured debts owed by company after buy-back is not more than twice the paid-up capital and its free reserves (Debt-Equity ratio <= 2:1);
  (e) all shares or other specified securities for buy-back are fully paid-up.""",

        "Sec 73": """Section 73 — Prohibition on acceptance of deposits from public:
(1) On and after commencement of this Act, no company shall invite, accept or renew deposits under this Act from public except in manner provided under Chapter V.
(2) A company may accept deposits from its members subject to passing of a resolution in general meeting and subject to rules:
  (a) issuance of circular to members showing financial position and credit rating;
  (b) filing copy of circular with Registrar at least 30 days before issue;
  (c) depositing on or before 30th April each year at least 20% of amount of deposits maturing during following financial year in a separate bank account called deposit repayment reserve account;
  (d) providing deposit insurance in manner prescribed;
  (e) certifying company has not committed default in repayment of deposits or interest.""",

        "Sec 76": """Section 76 — Acceptance of deposits from public by certain companies:
(1) A public company, having net worth of not less than one hundred crore rupees or turnover of not less than five hundred crore rupees, may accept deposits from persons other than its members subject to compliance with requirements of section 73(2) and rules:
Provided that such company shall be required to obtain rating from a recognised credit rating agency for informing the public.
(2) Every eligible company shall obtain credit rating at least once a year and copy sent to Registrar along with return of deposits in Form DPT-3.""",

        "Sec 77": """Section 77 — Duty to register charges, etc.:
(1) It shall be the duty of every company creating a charge within or outside India, on its property or assets or any of its undertakings, to register the particulars of the charge signed by company and charge-holder together with instruments creating or modifying such charge in Form CHG-1 (or CHG-9 for debentures) with Registrar within thirty days of its creation:
Provided that Registrar may, on application by company, allow registration within additional period:
  - within a period of sixty days of creation (normal 30 + additional 30 days) on payment of additional fees;
  - if not registered within sixty days, Registrar may grant further period of sixty days on payment of ad valorem fees.""",

        "Sec 96": """Section 96 — Annual general meeting:
(1) Every company other than a One Person Company shall in each year hold in addition to any other meetings, a general meeting as its annual general meeting and shall specify the meeting as such in the notices calling it:
Provided that not more than fifteen months shall elapse between the date of one annual general meeting of a company and that of the next:
Provided further that in case of first annual general meeting, it shall be held within a period of nine months from date of closing of first financial year; and in any other case, within a period of six months from date of closing of financial year.
(2) Every AGM shall be called during business hours (9 a.m. to 6 p.m.) on any day that is not a National Holiday, at registered office or some other place within city, town or village where registered office is situated.""",

        "Sec 101": """Section 101 — Notice of meeting:
(1) A general meeting of a company may be called by giving not less than clear twenty-one days' notice either in writing or through electronic mode.
Explanation: 'Clear 21 days' means 21 days excluding the day of service of notice and the day of meeting (plus 48 hours for post if sent by post).
(2) Notice may be given to every member, legal representative of deceased member, assignee of insolvent member, auditor, and every director.
(3) A general meeting may be called after giving shorter notice than twenty-one days if consent, in writing or by electronic mode, is accorded:
  - in case of an AGM, by not less than ninety-five per cent of members entitled to vote thereat;
  - in case of any other general meeting, by majority in number of members entitled to vote and holding not less than ninety-five per cent of paid-up share capital.""",

        "Sec 103": """Section 103 — Quorum for meetings:
(1) Unless the articles of the company provide for a larger number:
(a) in case of a public company:
  (i) five members personally present if the number of members as on the date of meeting is not more than one thousand;
  (ii) fifteen members personally present if the number of members as on the date of meeting is more than one thousand but up to five thousand;
  (iii) thirty members personally present if the number of members as on the date of meeting exceeds five thousand;
(b) in the case of a private company, two members personally present, shall be the quorum for a meeting of the company.
(2) If quorum is not present within half-an-hour from time appointed: meeting stands adjourned to same day in next week at same time and place, or if called by requisitionists under section 100, stands cancelled.""",

        "Sec 128": """Section 128 — Books of account, etc., to be kept by company:
(1) Every company shall prepare and keep at its registered office books of account and other relevant books and papers and financial statement for every financial year which give a true and fair view of the state of affairs of the company and explain the transactions effected both at registered office and its branches:
Provided that all or any books of account may be kept at such other place in India as Board of Directors may decide, and company shall within seven days file notice in writing with Registrar in Form AOC-5 giving full address of that other place.
(5) The books of account of every company relating to a period of not less than eight financial years immediately preceding a financial year shall be kept in good order.""",

        "Sec 138": """Section 138 — Internal audit:
(1) Such class or classes of companies as may be prescribed shall be required to appoint an internal auditor, who shall either be a chartered accountant or a cost accountant, or such other professional as may be decided by the Board to conduct internal audit of functions and activities of the company.
Rule 13 Companies (Accounts) Rules, 2014 Prescribed Classes:
- Every Listed Company (mandatory).
- Every Unlisted Public Company having during preceding FY:
  (a) Paid-up capital >= Rs. 50 Crores; OR
  (b) Turnover >= Rs. 200 Crores; OR
  (c) Outstanding loans/borrowings from banks/PFIs exceeding Rs. 100 Crores at any point; OR
  (d) Outstanding deposits exceeding Rs. 25 Crores at any point.
- Every Private Company having during preceding FY:
  (a) Turnover >= Rs. 200 Crores; OR
  (b) Outstanding loans/borrowings from banks/PFIs exceeding Rs. 100 Crores at any point.""",

        "Sec 140": """Section 140 — Removal, resignation of auditor and giving of special notice:
(1) The auditor appointed under section 139 may be removed from his office before expiry of his term only by a special resolution of company, after obtaining previous approval of Central Government in Form ADT-2 within thirty days of Board resolution, and holding general meeting within sixty days of receipt of Central Government approval.
(2) The auditor who has resigned from company shall file within thirty days from date of resignation, a statement in Form ADT-3 with company and Registrar (and CAG in case of Government companies) indicating reasons and other facts relevant with regard to his resignation.
(3) If auditor does not comply with sub-section (2), he shall be liable to penalty of Rs. 50,000 or an amount equal to remuneration of auditor, whichever is less, and continuing failure Rs. 500/day max Rs. 2,00,000.""",

        "Sec 141": """Section 141 — Eligibility, qualifications and disqualifications of auditors:
(1) A person shall be eligible for appointment as an auditor of a company only if he is a chartered accountant in practice. A firm whereof majority of partners practicing in India are qualified may be appointed by its firm name.
(3) The following persons shall NOT be eligible for appointment as an auditor of a company:
  (a) a body corporate other than a limited liability partnership;
  (b) an officer or employee of the company;
  (c) a person who is a partner, or who is in employment, of an officer or employee of company;
  (d) a person who, or his relative or partner:
      (i) is holding any security of or interest in company or its subsidiary, or its holding or associate company or subsidiary of such holding company (Relative may hold security of face value not exceeding Rs. 1,00,000; grace period of 60 days to take corrective action);
      (ii) is indebted to company, its subsidiary, holding, associate, or subsidiary of holding in excess of Rs. 5,00,000;
      (iii) has given a guarantee or provided security in connection with indebtedness of any third person in excess of Rs. 1,00,000;
  (e) a person or firm who, whether directly or indirectly, has business relationship with company, subsidiary, holding, associate;
  (g) a person who is in full time employment elsewhere or person holding appointment as auditor of more than twenty companies (excluding OPCs, dormant, small companies, and private companies having paid-up capital < Rs. 100 Crores);
  (h) a person convicted by court of an offence involving fraud and period of ten years has not elapsed from date of conviction."""
    }

    # GST core provisions
    gst_provisions = {
        "Sec 10": """Section 10 — Composition levy under CGST Act, 2017:
(1) Notwithstanding anything to the contrary contained in this Act but subject to provisions of sub-sections (3) and (4) of section 9, a registered person, whose aggregate turnover in the preceding financial year did not exceed one crore and fifty lakh rupees (Rs. 75 Lakhs for Special Category States), may opt to pay tax of:
  (a) Manufacturers: 1% of turnover in State/UT (0.5% CGST + 0.5% SGST);
  (b) Restaurant Service Providers: 5% of turnover in State/UT (2.5% CGST + 2.5% SGST);
  (c) Other Eligible Suppliers (Traders): 1% of turnover of taxable supplies in State/UT.
(2A) Mixed Service Providers / Small Service Providers Scheme: Aggregate turnover up to Rs. 50 Lakhs in preceding FY may pay tax at 6% (3% CGST + 3% SGST) on turnover in State/UT.
Disqualifications: Not applicable to suppliers of services (except restaurant or Section 10(1) marginal 10% limit), non-taxable goods (alcohol, 5 petroleum items), inter-State outward supplies, supplies through ECO liable under 52, or manufacturers of notified goods (pan masala, tobacco, ice cream, aerated water, fly ash bricks).""",

        "Sec 16": """Section 16 — Eligibility and conditions for taking input tax credit:
(1) Every registered person shall, subject to such conditions and restrictions as may be prescribed, be entitled to take credit of input tax charged on any supply of goods or services or both to him which are used or intended to be used in the course or furtherance of his business.
(2) Notwithstanding anything contained in this section, no registered person shall be entitled to credit of any input tax in respect of any supply unless:
  (a) he is in possession of a tax invoice or debit note issued by a supplier;
  (aa) the details of the invoice or debit note has been furnished by supplier in statement of outward supplies (GSTR-1) and communicated to recipient in GSTR-2B;
  (b) he has received the goods or services or both (deemed receipt under bill-to-ship-to);
  (ba) details of input tax credit in respect of said supply communicated to registered person under section 38 has not been restricted;
  (c) subject to section 41, the tax charged in respect of supply has been actually paid to Government; and
  (d) he has furnished the return under section 39 (GSTR-3B):
Second Proviso (180-Day Rule): Where a recipient fails to pay to supplier the amount towards value of supply along with tax within a period of one hundred and eighty days from date of issue of invoice, an amount equal to input tax credit availed shall be paid by him along with interest under section 50.""",

        "Sec 17(5)": """Section 17(5) — Blocked credits under CGST Act, 2017:
Notwithstanding anything contained in section 16(1) and section 18(1), input tax credit shall NOT be available in respect of:
(a) Motor vehicles for transportation of persons having approved seating capacity of not more than thirteen persons (including driver), except when used for making taxable supplies of: (i) further supply, (ii) transportation of passengers, (iii) imparting training on driving.
(b) (i) Food and beverages, outdoor catering, beauty treatment, health services, cosmetic and plastic surgery, leasing/renting of motor vehicles, life and health insurance (except where inward supply used for making outward taxable supply of same category or where statutory obligation under law); (ii) Membership of club, health and fitness centre; (iii) Travel benefits extended to employees on vacation.
(c) Works contract services when supplied for construction of an immovable property (other than plant and machinery) except where input service for further works contract.
(d) Goods or services received by taxable person for construction of immovable property on his own account including when used in course of business.
(h) Goods lost, stolen, destroyed, written off or disposed of by way of gift or free samples."""
    }

    provisions.update(gst_provisions)

    count = 0
    for code, text in provisions.items():
        c.execute("SELECT id FROM sections WHERE section_code = ?", (code,))
        row = c.fetchone()
        if row:
            c.execute("UPDATE sections SET bare_act_text = ? WHERE id = ?", (text.strip(), row[0]))
            count += 1
            print(f"Updated bare act text for: {code}")
        else:
            print(f"Section code not found in DB: {code}")

    conn.commit()
    conn.close()
    print(f"\nSuccessfully populated bare act text for {count} sections!")

if __name__ == "__main__":
    populate_statutory_provisions()
