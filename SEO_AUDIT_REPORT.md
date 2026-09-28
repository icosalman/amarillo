# Amarillo Roofing Contractor — Full On-Page SEO & Technical Audit

**Target Website:** `https://amarilloroofingcontractor.com/`  
**Audit Date:** September 28, 2026  
**Audited Pages:** 14 URLs found in XML sitemaps  

---

## 1. Quick Summary Table

| # | Page URL | Title (Length) | Meta Description | H1 Count | H2 Count | Schemas Detected | Word Count | Status & Key Issue |
|---|:---|:---|:---:|:---:|:---:|:---|:---:|:---|
| 1 | `/` (Homepage) | Roofing Contractor in Amarillo Tx... (57) | ❌ Missing | 1 | 20 | ❌ None | 1626 | **Critical:** Missing Schema & Meta Description |
| 2 | `/blog/` | Blog - Amarillo Roofing... (34) | ❌ Missing | 1 | 3 | WebPage, WebSite | 176 | Thin content, missing meta description |
| 3 | `/contact/` | Contact - Amarillo Roofing... (35) | ❌ Missing | ❌ 0 | 12 | WebPage, WebSite | 245 | **Critical:** No H1 heading tag |
| 4 | `/about-us/` | About Us - Amarillo Roofing... (36) | ❌ Missing | 1 | 12 | WebPage, WebSite | 945 | Needs AboutPage & LocalBusiness schema |
| 5 | `/hereford-tx/` | Hereford TX - Amarillo Roofing... (42) | ❌ Missing | 1 | 10 | RoofingContractor, FAQPage | 1030 | Missing meta description |
| 6 | `/residential-roofing/` | Residential Roofing in Amarillo... (54) | ✅ OK (142) | 1 | 13 | Service, FAQPage | 1347 | ✅ Fully Optimized |
| 7 | `/commercial-roofing/` | Commercial Roofing Amarillo TX... (54) | ✅ OK (142) | 1 | 19 | Service, FAQPage | 1483 | ✅ Fully Optimized |
| 8 | `/storm-damage-roofing/` | Storm Damage Roofing Amarillo... (51) | ✅ OK (143) | 1 | 15 | Service, FAQPage | 1472 | ✅ Fully Optimized |
| 9 | `/gutter-installation/` | Gutter Installation Amarillo TX... (52) | ✅ OK (149) | 1 | 31 | Service, FAQPage | 1633 | ✅ Fully Optimized |
| 10 | `/siding/` | Siding - Amarillo Roofing... (34) | ❌ Missing | 1 | 20 | Service, FAQPage | 1343 | Missing meta description, 1 image missing alt |
| 11 | `/canyon-tx-roofing/` | #1 Roofing Contractor in Canyon... (60) | ✅ OK (159) | 1 | 14 | RoofingContractor, FAQPage | 2671 | ✅ Excellent in-depth content |
| 12 | `/borger-tx-roofing/` | Roofing Contractor in Borger TX... (53) | ✅ OK (155) | ⚠️ 2 | 7 | RoofingContractor, FAQPage | 647 | ⚠️ **Duplicate H1 tags**, expand content |
| 13 | `/bushland-tx-roofing/` | Roofing Contractor in Bushland... (55) | ✅ OK (158) | ⚠️ 2 | 7 | RoofingContractor, FAQPage | 583 | ⚠️ **Duplicate H1 tags**, expand content |
| 14 | `/2026/09/27/hail-damage...` | How to Handle Roof Hail Damage... (59) | ✅ OK (160) | 1 | 8 | Article, WebPage | 776 | ✅ Fully Optimized |

---

## 2. Priority Action Items (Fix Checklist)

### 🔴 High Priority
1. **Homepage LocalBusiness / RoofingContractor Schema:**
   - Inject comprehensive JSON-LD schema on the homepage containing:
     - `@type`: `RoofingContractor`
     - Name, Address (NAP), Phone number, Geo coordinates
     - Service area (Amarillo, Canyon, Hereford, Borger, Bushland)
     - Opening hours, PriceRange, OpeningHoursSpecification
2. **Contact Page Missing H1:**
   - Add a clear primary H1: `<h1>Contact Amarillo Roofing Contractor</h1>`
3. **Double H1 Tags on City Pages:**
   - On `/borger-tx-roofing/`: Convert the second H1 to an `<h2>`.
   - On `/bushland-tx-roofing/`: Convert the second H1 to an `<h2>`.

### 🟡 Medium Priority
4. **Missing Meta Descriptions:**
   - `/` (Homepage)
   - `/about-us/`
   - `/contact/`
   - `/siding/`
   - `/hereford-tx/`
   - `/blog/`
5. **Thin Content Expansion:**
   - City landing pages `/borger-tx-roofing/` (647 words) and `/bushland-tx-roofing/` (583 words) should ideally be expanded to 1,000+ words matching Canyon TX.
