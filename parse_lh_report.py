import json

with open("lh_report.json", "r", encoding="utf-8") as f:
    lh = json.load(f)

perf = lh.get("categories", {}).get("performance", {}).get("score", 0) * 100
print(f"=== LOCAL LIGHTHOUSE PERFORMANCE SCORE: {perf:.0f} ===")

audits = lh.get("audits", {})
for m in ["first-contentful-paint", "largest-contentful-paint", "total-blocking-time", "cumulative-layout-shift", "speed-index"]:
    a = audits.get(m, {})
    print(f"  {a.get('title')}: {a.get('displayValue')} ({a.get('numericValue'):.0f} ms, score: {a.get('score')})")

print("\n--- LCP Element ---")
lcp_items = audits.get("largest-contentful-paint-element", {}).get("details", {}).get("items", [])
for it in lcp_items:
    node = it.get("node", {})
    print("  Snippet:", node.get("snippet"))
    print("  Selector:", node.get("selector"))
    print("  Node Label:", node.get("nodeLabel"))

print("\n--- Top Opportunities to Improve Speed ---")
for k, v in audits.items():
    if v.get("details", {}).get("type") == "opportunity" and v.get("numericValue", 0) > 100:
        print(f"  {v.get('title')}: Wasted {v.get('numericValue'):.0f} ms ({v.get('displayValue')})")
        for item in v.get("details", {}).get("items", [])[:3]:
            print(f"    - {item.get('url', item.get('node', {}).get('snippet', ''))[:80]}")
