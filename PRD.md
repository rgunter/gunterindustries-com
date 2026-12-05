# Product Requirements Document (PRD) — GunterIndustriesLLC.com (`c:\code\gunterindustries-com`)

**Domain:** `https://www.gunterindustriesllc.com` (Monitoring `gunterindustries.com` drop after Dec 29, 2026)  
**Owner:** Gunter Industries LLC (Texas SOS File `#6000058198` | EIN `43-3157427` | Mercury `••7724`)  
**Founder & Managing Member:** Ryan D. Gunter, MD, MPH  
**Repository Root:** `c:\code\gunterindustries-com\`

---

## 0. PRD Master Roadmap & Phase Checklist (`[x]` Done / `[🟡]` In Progress / `[ ]` Remaining)
- `[x]` **Phase 1 — HTTPS Stealth Teaser Launch (`index.html`, `stealth-teaser.html`):** Live on `https://www.gunterindustriesllc.com` with valid Let's Encrypt HTTPS and zero IP leakage while USPTO provisionals are filed.
- `[x]` **Phase 2 — Practitioner-Inclusive Full Commercial Storefront (`full-site-draft.html` — "By a Practitioner, For Practitioners"):** Welcomes MDs, DOs, NPs, PAs, and Practice Staff; highlights **ReferralNet™ (`100% Free Forever` — Designate Your Office Referral Specialist)**, **Pepper™ (`Invite-Only 25-Practitioner Founding Beta` with Walk-and-Talk AES-256 Vault & zero public price tag)**, and **Salt™ (`1-Line Coming Soon Badge`)**.
- `[x]` **Phase 3 — 0-Token 1-Click Stealth/Public Switcher (`deploy-toggle-stealth.ps1`):** Automated 4-guardrail IP/commercial audit passing `-DryRun`.
- `[ ]` **Phase 4 — Public Storefront Cutover & Domain Follow-Ups:**
  - `[ ]` Run `.\deploy-toggle-stealth.ps1 -Mode Public -Push` once `09_USPTO.pdf` and `10_USPTO.pdf` are e-filed.
  - `[ ]` Switch Squarespace billing card to Mercury (`••7724`) once `$1,000` ACH clears & monitor `gunterindustries.com` drop after **Dec 29, 2026**.

---

## 1. Executive Summary & Plain-English Positioning ("By a Practitioner, For Practitioners")
`GunterIndustriesLLC.com` is the official corporate and B2B product showcase for **Gunter Industries LLC**.

To maximize credibility with practicing physicians (MDs/DOs), nurse practitioners (NPs), physician assistants (PAs), practice managers, and hospital compliance officers—while protecting proprietary trade secrets and patent timelines—the website follows four strict communication and commercial laws:
1. **Plain-English Clarity & Practitioner-Inclusive Positioning ("By a Practitioner, For Practitioners"):**
   - Explicitly welcomes **Physicians (MDs/DOs), Nurse Practitioners (NPs), Physician Assistants (PAs), and Practice Staff** across primary care and specialty settings so mid-level practitioners are never alienated by physician-only phrasing.
   - Explains *what* our tools accomplish in clear, everyday healthcare language while never exposing underlying hardware chip part numbers, clipboard transfer protocols, database engines, scraper logic, or statistical formulas.
2. **Focused 2-Flagship Rollout (**Pepper™** + **ReferralNet™**, with **Salt™** as a 1-Line "Coming Soon" Badge):**
   - We only advertise products that are real, battle-tested, and ready today (**Pepper™** and **ReferralNet™**).
   - **Salt™** is listed strictly as a simple, unpriced 1-line badge (*"🧂 Salt™ — Practice & Clinician Liaison CRM (Coming Soon)"*) so there is zero overpromising and zero price negotiation over future features.
3. **ReferralNet™ Is 100% Free Forever for Medical Practices (Coordinator Ground-Truthing Flywheel):**
   - Practitioners (MDs, DOs, NPs, PAs) and medical practices **never** pay for **ReferralNet™**.
   - The primary call-to-action on the website invites every visiting practitioner or practice manager—whether or not they join Pepper™—to **designate and register their office's Referral Specialist / Coordinator for free**.
   - As designated office referral coordinators use ReferralNet™ daily across Greater Houston (`72,610+` clinicians, `13,950+` primary-source verified board/national badges including TMB, ABMS, ANCC, and NCCPA, `935,557+` plan links across `23` carrier pipelines), their real-world ground-truthing exposes "ghost network" inaccuracies. Gunter Industries monetizes ReferralNet™ by selling directory accuracy audits to insurance carriers—never by charging practitioners.
4. **Pepper™ Invite-Only Founding Practitioner Beta (No Public Dollar Price Tag on the Website):**
   - Public website visitors see **Pepper™ Clinical** as an **Invite-Only Founding Practitioner Beta (Strictly Limited to the First 25 Practitioners — MDs, DOs, NPs & PAs)** with a *"Request Founding Beta Invitation"* call to action and **zero published dollar price** on the public site.
   - Keeping dollar figures off the public website protects pricing flexibility, creates insider word-of-mouth prestige, and keeps competitors, hospital administrators, and insurance carriers in the dark.

---

## 2. Internal Pricing Stair-Step & AI Model Standard (Confidential — Not Published on Public Website)
1. **Baseline Clinical AI Brain (Top-Tier Flagship `Carbon` Model Only):**
   - Pepper™ never downgrades to a "lite" model for clinical reasoning or surgical modifier coaching. Every subscribed physician runs on the flagship **Carbon** reasoning tier (`VERTEX_MODEL_CHAT`), which costs Gunter Industries LLC roughly `$15–$25/mo` per active doctor under Vertex AI Context Caching.
2. **Internal Cohort Stair-Step Pricing (Shared Directly with Invited Physicians & Practice Partners):**
   - **Stage 1 — Founding Physician Beta Cohort (First 25 Trusted Physicians / Practice Partners):**
     - **30-Day Free Trial Pilot** transitioning into **`$99 / month` locked in for life** (50% off the `$199/mo` standard rate), provided their office also designates its Referral Coordinator on **ReferralNet™**.
   - **Stage 2 — Early Access Cohort (Physicians #26 – #100):** **`$149 / month` locked in for life**.
   - **Stage 3 — Standard Retail & Group Licensing (Physician #101+):** **`$199 / month` per clinician**, with 20%–30% volume discounts for multi-physician groups (`3+` and `10+` clinicians).

---

## 3. Sustainable Surgeon-Founder Operations, Legal & IP Scale-Up Roadmap
1. **Phase A (Users 1–25 — 3 to 6 Months Invite-Only Beta):** Roll out incrementally (3–5 trusted colleagues at a time) using the stock snap-on ABS USB shell (plus optional 3D-printed enclosures from PCBWay/JLCPCB at `~$2.50/unit`) and 5 pre-flashed spare USB receivers on hand. Firmware updates deploy wirelessly in 25 seconds via Bluetooth OTA.
2. **Phase B (Legal, USPTO Provisional Patent & Security Checkpoints During Beta):** File **USPTO Provisional Patent Applications** (`$65–$130` fee) covering (a) the Encrypted Mobile-to-USB HID EHR Multi-Box Stepper & Stoplight Billing Coach and (b) the ReferralNet™ Coordinator Ground-Truthed Carrier Directory Audit Engine. Keep Master Gem prompts, Salt™ weights, and scraper logic as private **Trade Secrets**. Have Munsch Hardt review a 2-page **Beta Tester Terms of Use & BAA Addendum**.
3. **Phase C (Scaling Past 25+ Physicians):** Once recurring revenue exceeds `$2,500/mo`, allocate `~10%` to outsource USB flashing/shipping and bring on trusted sales/marketing or AI dev colleagues on performance commission.

