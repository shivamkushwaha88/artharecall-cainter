# ArthaRecall ➔ heyartha.com Integration Guide
**Author:** Shivam Kushwaha  
**Target Attempt:** CA Intermediate May 2027 (Group 1 & Group 2)  
**Primary Platform:** `heyartha.com`  
**Dedicated Subdomain:** `exams.heyartha.com`  

---

## 🏛️ Executive Architectural Summary

ArthaRecall is designed as a zero-cost, high-performance study engine and statutory memory vault. To integrate it seamlessly into **`heyartha.com`**, you have two deployment pathways:

```mermaid
graph TD
    User["CA Student / User"]
    MainWeb["heyartha.com (Main Portal)"]
    Subdomain["exams.heyartha.com (Streamlit Active Recall UI)"]
    API["FastAPI Engine (api.py)"]
    Vault[("SQLite Master Vault (artharecall.db)")]
    BoS["ICAI May 2027 Updates & Corrigenda"]

    User --> MainWeb
    User --> Subdomain
    MainWeb -->|Option A: Direct Subdomain Route| Subdomain
    MainWeb -->|Option B: REST Sync / Headless| API
    Subdomain --> Vault
    API --> Vault
    BoS --> Vault
```

---

## 🚀 Option A: Subdomain Route (`exams.heyartha.com`) — Recommended

This gives you a dedicated, standalone, interactive active-recall study room with microphone answering and voice-out revision.

### Step 1: Deploy to Streamlit Community Cloud (100% Free Forever)
1. Push this project folder (`Project 88`) to a GitHub repository (e.g. `github.com/shivam/artharecall`).
2. Log into [share.streamlit.io](https://share.streamlit.io/) with your GitHub account.
3. Select your repository, branch `main`, and main file `app.py`.
4. Under **Settings ➔ Secrets**, add:
   ```toml
   GEMINI_API_KEY = "your_free_gemini_api_key"
   ```
5. Click **Deploy**. Your app will be live on a public URL in 60 seconds!

### Step 2: Connect `exams.heyartha.com` Custom Subdomain
1. In your domain DNS manager (Cloudflare, GoDaddy, Namecheap, etc.) for `heyartha.com`:
   * Add a **CNAME** record:
     * **Name:** `exams`
     * **Target:** `share.streamlit.io` (or your cloud host CNAME)
2. In Streamlit Cloud App Settings:
   * Navigate to **Settings ➔ Custom Domain**
   * Enter `exams.heyartha.com`
   * SSL certificates are generated automatically!

### Step 3: Add Navigation Link on `heyartha.com`
In your `heyartha.com` navigation bar or footer, add an "Exams / Aptiva" tab:
```html
<a href="https://exams.heyartha.com" class="nav-link font-bold text-amber-400">
  ⚖️ CA Inter Active Recall Vault (May 2027)
</a>
```

---

## ⚡ Option B: Headless API Integration (`api.py`)

If you want the memory vault and active-recall cards to appear natively inside your existing Next.js / React frontend on `heyartha.com`, run the included **`api.py`** backend:

### Start the REST API:
```bash
uvicorn api:app --host 0.0.0.0 --port 8000 --reload
```

### Key API Endpoints:
* `GET /api/subjects`: Returns all 8 papers for Group 1 and Group 2.
* `GET /api/chapters/{paper_code}`: Returns sequential chapters with section counts.
* `GET /api/sections/chapter/{chapter_id}`: Returns sections with verbatim statutory text, limits, mnemonics, and traps.
* `GET /api/amendments/may2027`: Returns all recent ICAI amendments (Small Co 10/100 Cr, Rule 3C ₹4L, Rule 3D ₹8L, UPS 80CCD(3A), ECO 9(5), Rule 86B).
* `GET /api/recall/due`: Returns cards due today for spaced repetition.
* `POST /api/recall/evaluate`: Deterministic threshold + logic scoring with automatic Leitner bucket adjustment.

---

## 📦 Pinned Local Launcher

To launch the system on Windows at any time, run:
```powershell
run_app.bat
```
or
```powershell
python -m streamlit run app.py
```
