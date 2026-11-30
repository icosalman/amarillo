import urllib.request, json

url = "https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=https://amarilloroofingcontractor.com/&strategy=mobile"

print("Running Google PageSpeed Insights API for mobile...")
req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})

try:
    with urllib.request.urlopen(req, timeout=90) as resp:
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
            
        # Render-blocking resources
        rb = audits.get("render-blocking-resources", {})
        print("\n--- Render Blocking Resources ---")
        print(f"  Wasted ms: {rb.get('numericValue')} ms")
        for item in rb.get("details", {}).get("items", []):
            print(f"    - {item.get('url')} (Wasted: {item.get('wastedMs')} ms, Size: {item.get('totalBytes')} bytes)")

        # Network requests breakdown in critical chain
        crit = audits.get("critical-request-chains", {})
        print("\n--- Critical Request Chains ---")
        chains = crit.get("details", {}).get("chains", {})
        def print_chains(ch, depth=0):
            for k, v in ch.items():
                req = v.get("request", {})
                print(f"  {'  '*depth}-> {req.get('url')[:90]} (start: {req.get('startTime'):.2f}s, end: {req.get('endTime'):.2f}s)")
                if "children" in v:
                    print_chains(v["children"], depth+1)
        print_chains(chains)
        
        with open("pagespeed_full_result.json", "w", encoding="utf-8") as f:
            json.dump(lh, f, indent=2)
        print("\nSaved full result to pagespeed_full_result.json")

except Exception as e:
    print("PageSpeed API error:", e)
