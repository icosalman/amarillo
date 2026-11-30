import urllib.request, json

url = "https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=https://amarilloroofingcontractor.com/residential-roofing/&strategy=mobile"

print("Running Google PageSpeed Insights API for Residential Roofing (Mobile)...")
req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})

try:
    with urllib.request.urlopen(req, timeout=120) as resp:
        data = json.loads(resp.read().decode())
        
        lh = data.get("lighthouseResult", {})
        categories = lh.get("categories", {})
        perf = categories.get("performance", {}).get("score", 0) * 100
        print(f"\n=== GOOGLE PAGESPEED PERFORMANCE SCORE: {perf:.0f} ===")
        
        audits = lh.get("audits", {})
        
        metrics = [
            "first-contentful-paint",
            "largest-contentful-paint",
            "total-blocking-time",
            "cumulative-layout-shift",
            "speed-index"
        ]
        print("\n--- Core Web Vitals ---")
        for m in metrics:
            a = audits.get(m, {})
            print(f"  {a.get('title')}: {a.get('displayValue')} (score: {a.get('score')})")
            
        # LCP Element!
        lcp_elem = audits.get("largest-contentful-paint-element", {})
        print("\n--- LCP Element Identified by Google ---")
        items = lcp_elem.get("details", {}).get("items", [])
        for item in items:
            node = item.get("node", {})
            print("  HTML snippet:", node.get("snippet"))
            print("  Selector:", node.get("selector"))
            print("  Node label:", node.get("nodeLabel"))
            
        # Opportunities
        print("\n--- Top Opportunities ---")
        for k, a in audits.items():
            if a.get("details", {}).get("type") == "opportunity" and a.get("numericValue", 0) > 100:
                print(f"  {a.get('title')}: Wasted {a.get('displayValue', '')} ({a.get('numericValue'):.0f} ms)")
                for it in a.get("details", {}).get("items", [])[:3]:
                    print(f"     -> {it.get('url')} (Wasted: {it.get('wastedBytes', it.get('wastedMs', ''))})")

        with open("res_pagespeed_mobile.json", "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2)
        print("\nSaved full result to res_pagespeed_mobile.json")
except Exception as e:
    print("Error running PageSpeed API:", e)
