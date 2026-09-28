# Amarillo Roofing Contractor — SEO Audit & Automation Suite

This workspace contains the automated audit scripts, SEO technical checks, schema tools, and enhancement files for **[Amarillo Roofing Contractor](https://amarilloroofingcontractor.com/)**.

---

## 🛠 Available Audit Scripts

| Script | Purpose | Command |
|---|---|---|
| `crawl_audit.js` | Crawls all pages from sitemaps, analyzes Titles, Meta Descriptions, Headings (H1/H2), Schemas, Word count, and Alt tags | `node crawl_audit.js` |
| `check_sitemaps.js` | Inspects live XML sitemaps | `node check_sitemaps.js` |
| `check_tech.js` | Analyzes website tech stack, caching, and server headers | `node check_tech.js` |
| `check_ssl.js` | Validates SSL certificate & HTTPS redirects | `node check_ssl.js` |
| `check_address.js` / `check_nap.js` | Verifies NAP (Name, Address, Phone) consistency across pages | `node check_nap.js` |
| `extract_schema.js` | Extracts JSON-LD schema blocks from live pages | `node extract_schema.js` |

Full page-by-page audit findings are documented in **`SEO_AUDIT_REPORT.md`**.

---

## 🔄 Cross-Device Sync Guide (Office PC ⇄ Home PC)

### 1. Daily Workflow
* **At Office (End of Day):**
  ```bash
  git add .
  git commit -m "Describe today's updates"
  git push
  ```
* **At Home (Before Starting Work):**
  ```bash
  git pull
  ```
* **At Home (End of Session):**
  ```bash
  git add .
  git commit -m "Home updates"
  git push
  ```
* **At Office Next Morning:**
  ```bash
  git pull
  ```

---

## ⚙️ Initial GitHub Remote Setup
If you haven't linked this repository to GitHub yet:
1. Create a new private repository on [GitHub](https://github.com/new) named `amarillo-roofing-seo`.
2. Run the following commands in this directory:
   ```bash
   git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/amarillo-roofing-seo.git
   git push -u origin main
   ```
