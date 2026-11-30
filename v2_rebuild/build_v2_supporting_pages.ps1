# build_v2_supporting_pages.ps1
# Generates Elementor JSON templates for:
# 1. /about-us/ (Mode B Transparent Network & Standards)
# 2. /contact/ (High-Converting Free Inspection & 24/7 Emergency Dispatch)
# 3. Hail Damage Roof Repair Guide (Flagship AEO/GEO Blog Post)

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

# --- 1. ABOUT US PAGE ---
$aboutHero = @"
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:32px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:12.5px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:12px;">OUR NETWORK &amp; QUALITY STANDARDS</div>
    <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,40px);font-weight:800;line-height:1.18;margin:0 0 14px 0;">About Amarillo Roofing Contractor</h1>
    <p style="color:#F1F5F9;font-size:16.5px;line-height:1.6;margin:0 0 20px 0;">Connecting Texas Panhandle homeowners and commercial property owners with qualified, insured local roofing specialists committed to honest inspections and code-compliant builds.</p>
    <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:14px 22px;border-radius:10px;font-weight:700;text-decoration:none;">&#9742; Call (806) 699-8464</a>
  </div>
  <div>
    <img src="{{IMG_CRAFT}}" alt="Skilled local roofers installing breathable underlayment and metal flashing in Amarillo TX" width="640" height="357" fetchpriority="high" loading="eager" style="width:100%;height:auto;border-radius:14px;display:block;">
  </div>
</div>
"@

$aboutBody = @"
<div style="max-width:1040px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:26px;font-weight:800;margin:0 0 14px 0;">How Our Amarillo Roofing Referral Network Protects Property Owners</h2>
  <p style="color:#334155;font-size:16px;line-height:1.75;margin:0 0 16px 0;">
    After major spring hailstorms strike Potter and Randall Counties, Amarillo neighborhoods are flooded with temporary out-of-state storm chasers making impossible promises—including illegal offers to "waive deductibles." Amarillo Roofing Contractor was created to give High Plains property owners a trustworthy, transparent local resource.
  </p>
  <p style="color:#334155;font-size:16px;line-height:1.75;margin:0 0 28px 0;">
    As an independent local referral and roofing information platform, we route inspection requests, 24/7 emergency tarping needs, and replacement inquiries to experienced, insured Panhandle roofing professionals who build to City of Amarillo wind codes and Texas statutory rules.
  </p>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:18px;margin-bottom:32px;">
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
      <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">Zero High-Pressure Tactics</h3>
      <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Pre-claim 21-point photo audits help you verify whether storm damage actually warrants an insurance claim first.</p>
    </div>
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
      <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">Strict Texas HB 2102 Integrity</h3>
      <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">We exclusively connect homeowners with contractors who follow Texas Insurance Code deductible documentation rules.</p>
    </div>
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
      <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">Panhandle-Tested Specs</h3>
      <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Emphasis on UL 2218 Class 4 shingles, 24-gauge standing seam steel, and heat-welded TPO membranes.</p>
    </div>
  </div>
  <div style="display:flex;flex-wrap:wrap;gap:12px;margin-bottom:24px;">
    <a href="/emergency-roof-repair/" style="background:#EA580C;color:#FFFFFF;padding:12px 18px;border-radius:8px;font-weight:700;text-decoration:none;">24/7 Emergency Roofing</a>
    <a href="/residential-roofing/" style="background:#0B2545;color:#FFFFFF;padding:12px 18px;border-radius:8px;font-weight:700;text-decoration:none;">Residential Roofing</a>
    <a href="/storm-damage-roofing/" style="background:#023E8A;color:#FFFFFF;padding:12px 18px;border-radius:8px;font-weight:700;text-decoration:none;">Storm Damage Audit</a>
  </div>
  $(New-DisclaimerHtml "Amarillo and the surrounding Texas Panhandle")
</div>
"@
$aboutJson = @((New-Container @((New-Html $aboutHero)) "#0B2545" "48" "44" $true), (New-Container @((New-Html $aboutBody)) "#FFFFFF" "56" "60" $true)) | ConvertTo-Json -Depth 12

# --- 2. CONTACT PAGE ---
$contactHero = @"
<div style="text-align:center;max-width:780px;margin:0 auto;">
  <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:12.5px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:12px;">24/7 DISPATCH &amp; FREE ESTIMATES</div>
  <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,40px);font-weight:800;line-height:1.18;margin:0 0 12px 0;">Request Your Free 21-Point Roof Inspection in Amarillo, TX</h1>
  <p style="color:#E2E8F0;font-size:16.5px;line-height:1.6;margin:0;">Need immediate emergency roof tarping or an obligation-free hail assessment? Call <a href="tel:8066998464" style="color:#FBBF24;font-weight:700;text-decoration:underline;">(806) 699-8464</a> or submit the form below.</p>
</div>
"@
$contactBody = @"
<div style="max-width:1100px;margin:0 auto;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:28px;align-items:start;">
    <div style="background:#0B2545;border-radius:16px;padding:30px;color:#FFFFFF;">
      <h2 style="color:#FFFFFF;font-size:22px;font-weight:800;margin:0 0 14px 0;">Direct Dispatch Information</h2>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 18px 0;">Serving residential homes, rural ranches, and commercial facilities across the Texas Panhandle.</p>
      <div style="margin-bottom:14px;"><strong style="color:#FBBF24;display:block;font-size:13px;">24/7 PHONE LINE</strong><a href="tel:8066998464" style="color:#FFFFFF;font-size:22px;font-weight:800;text-decoration:none;">(806) 699-8464</a></div>
      <div style="margin-bottom:14px;"><strong style="color:#FBBF24;display:block;font-size:13px;">PRIMARY SERVICE AREA</strong><span style="color:#E2E8F0;font-size:15px;">Amarillo, Bushland (79012), Canyon (79015), Hereford (79045) &amp; Borger (79007)</span></div>
      <div><strong style="color:#FBBF24;display:block;font-size:13px;">AVAILABILITY</strong><span style="color:#E2E8F0;font-size:15px;">24/7 Emergency Leak Dispatch &bull; Mon–Sat Standard Inspections</span></div>
    </div>
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:16px;padding:30px;">
      <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 16px 0;">Schedule Your Free Inspection</h2>
      <form class="arc-lead-form" style="display:grid;gap:14px;">
        <input type="text" name="lead_name" placeholder="Full Name*" required style="padding:13px 14px;border-radius:8px;border:1px solid #CBD5E1;font-size:15px;">
        <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:13px 14px;border-radius:8px;border:1px solid #CBD5E1;font-size:15px;">
        <input type="text" name="lead_area" placeholder="Street / Neighborhood &amp; ZIP Code*" required style="padding:13px 14px;border-radius:8px;border:1px solid #CBD5E1;font-size:15px;">
        <select name="lead_service" style="padding:13px 14px;border-radius:8px;border:1px solid #CBD5E1;font-size:15px;">
          <option value="24/7 Emergency Leak / Tarp">24/7 Emergency Leak / Tarping</option>
          <option value="Free 21-Point Hail Inspection">Free 21-Point Hail Inspection</option>
          <option value="Residential Roof Replacement">Residential Roof Replacement</option>
          <option value="Commercial / Flat TPO">Commercial / Flat TPO</option>
          <option value="Seamless Gutters / Siding">Seamless Gutters / Exterior Siding</option>
        </select>
        <textarea name="lead_notes" rows="3" placeholder="Tell us about your roof concern, storm date, or urgent leak location" style="padding:13px 14px;border-radius:8px;border:1px solid #CBD5E1;font-size:15px;font-family:inherit;"></textarea>
        <button type="submit" style="padding:15px 22px;border-radius:10px;border:none;background:#EA580C;color:#FFFFFF;font-weight:800;font-size:16px;cursor:pointer;">Request Free Callback &rarr;</button>
      </form>
      <div class="arc-form-status" style="display:none;margin-top:12px;padding:12px;border-radius:8px;font-weight:600;"></div>
    </div>
  </div>
  $(New-DisclaimerHtml "Amarillo and the Texas Panhandle")
</div>
"@
$contactJson = @((New-Container @((New-Html $contactHero)) "#0B2545" "48" "44" $true), (New-Container @((New-Html $contactBody)) "#FFFFFF" "56" "64" $true)) | ConvertTo-Json -Depth 12

# --- 3. HAIL DAMAGE GUIDE BLOG POST ---
$hailHero = @"
<div style="max-width:960px;margin:0 auto;">
  <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:12.5px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:12px;">AMARILLO HOMEOWNER STORM &amp; INSURANCE GUIDE</div>
  <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,40px);font-weight:800;line-height:1.2;margin:0 0 14px 0;">Hail Damage Roof Repair in Amarillo, TX: Complete Homeowner &amp; Claim Guide</h1>
  <p style="color:#E2E8F0;font-size:16.5px;line-height:1.65;margin:0 0 20px 0;">How to verify hidden shingle hail bruising, meet the 365-day Texas claim deadline, comply with House Bill 2102 deductible laws, and qualify for up to 25% Class 4 insurance discounts.</p>
  <img src="{{IMG_HAIL}}" alt="21-point hail damage test square inspection on an Amarillo asphalt shingle roof" width="640" height="357" fetchpriority="high" loading="eager" style="width:100%;max-height:420px;object-fit:cover;border-radius:14px;display:block;">
</div>
"@

$hailFaqs = @(
    @{ q = "How many hail hits per 10x10 square justify roof replacement in Amarillo?"; a = "Insurance adjusters typically approve full slope or roof replacement when an inspection verifies 8 to 10 distinct hail strikes or mat fractures within a 100-square-foot (10x10 ft) test square across directional slopes." }
    @{ q = "Is it legal for an Amarillo roofer to waive my deductible?"; a = "No. Under Texas House Bill 2102 (effective September 1, 2019), waiving, absorbing, or rebating any portion of an insurance deductible is illegal. Homeowners must pay their policy deductible directly and keep proof of payment for carrier depreciation release." }
    @{ q = "What is the deadline to file a hail roof claim in Texas?"; a = "Most Texas homeowners insurance policies allow 365 days from the verified storm occurrence date to file a claim, though some policies enforce 180-day windows. Always inspect soon after severe hail." }
)

$hailBody = @"
<div style="max-width:960px;margin:0 auto;color:#334155;font-size:16px;line-height:1.75;">
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:8px;padding:20px 22px;margin-bottom:28px;">
    <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Key Takeaways: Amarillo Hail Claims at a Glance</h2>
    <ul style="margin:0;padding-left:20px;color:#1E293B;font-size:15px;">
      <li><strong>Inspect Before Calling Insurance:</strong> A pre-claim <a href="/storm-damage-roofing/" style="color:#023E8A;font-weight:700;">21-point photo audit</a> prevents zero-dollar claim records on your CLUE history.</li>
      <li><strong>Stop Active Leaks Immediately:</strong> If rain is entering your ceiling now, prioritize <a href="/emergency-roof-repair/" style="color:#EA580C;font-weight:700;">24/7 emergency roof tarping</a> to fulfill policy mitigation duties.</li>
      <li><strong>HB 2102 Compliance:</strong> Never work with contractors offering to pay or waive your deductible—insurers require proof of deductible payment before releasing depreciation funds.</li>
      <li><strong>Upgrade to Class 4:</strong> Replacing with <a href="/residential-roofing/" style="color:#023E8A;font-weight:700;">UL 2218 Class 4 shingles</a> unlocks 15%–25% annual TX insurance credits (TDI Form TDI-542).</li>
    </ul>
  </div>

  <h2 style="color:#0B2545;font-size:25px;font-weight:800;margin:0 0 12px 0;">1. How Hail Actually Destroys Amarillo Asphalt Shingles</h2>
  <p>On the Texas High Plains, severe dry-line thunderstorms combine 1.0-inch to 2.5-inch hailstones with 60–80 mph horizontal winds. Unlike visible wind-torn shingle tabs, hail damage is deceptive: high-velocity ice impacts crush protective ceramic granules into the asphalt bitumen and crack the underlying fiberglass reinforcing mat. Even if no shingle blows off immediately, intense 3,600-foot elevation UV radiation rapidly oxidizes exposed bitumen spots—causing brittle leaks 6 to 18 months later.</p>

  <h2 style="color:#0B2545;font-size:25px;font-weight:800;margin:28px 0 12px 0;">2. Collateral Indicators Visible Without Climbing</h2>
  <p>Before climbing onto a steep roof deck, check ground-level soft metals for directional storm proof: dented aluminum downspout elbows, pockmarked AC condenser fins, chipped painted window trim, torn patio screens, and sand-like granule piles washing out of gutters.</p>

  <h2 style="color:#0B2545;font-size:25px;font-weight:800;margin:28px 0 12px 0;">3. Repair vs. Replacement Thresholds in Amarillo</h2>
  <div style="overflow-x:auto;border:1px solid #E2E8F0;border-radius:10px;margin:16px 0 28px 0;">
    <table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;background:#FFFFFF;">
      <thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px 16px;">Inspection Finding</th><th style="padding:12px 16px;">Recommended Action</th></tr></thead>
      <tbody>
        <tr style="background:#F8FAFC;border-bottom:1px solid #E2E8F0;"><td style="padding:12px 16px;font-weight:700;">Isolated Wind Blow-Off / &lt; 8 Years Old</td><td style="padding:12px 16px;">Targeted shingle &amp; flashing repair</td></tr>
        <tr style="background:#FFFFFF;border-bottom:1px solid #E2E8F0;"><td style="padding:12px 16px;font-weight:700;">8–10+ Hail Bruises per 10x10 Test Square</td><td style="padding:12px 16px;">Insurance restoration &amp; Class 4 replacement</td></tr>
        <tr style="background:#F8FAFC;"><td style="padding:12px 16px;font-weight:700;">Active Ceiling Water Intrusion</td><td style="padding:12px 16px;">Immediate <a href="/emergency-roof-repair/" style="color:#EA580C;font-weight:700;">24/7 emergency tarping</a> + structural check</td></tr>
      </tbody>
    </table>
  </div>

  <h2 style="color:#0B2545;font-size:25px;font-weight:800;margin:28px 0 16px 0;">Frequently Asked Questions</h2>
  $(New-FaqAccordionHtml $hailFaqs)

  <div style="background:#0B2545;color:#FFFFFF;border-radius:14px;padding:28px;margin:32px 0;text-align:center;">
    <h3 style="color:#FFFFFF;font-size:22px;font-weight:800;margin:0 0 10px 0;">Suspect Recent Hail Struck Your Amarillo Roof?</h3>
    <p style="color:#CBD5E1;font-size:15px;margin:0 0 18px 0;">Get a free, obligation-free 21-point photo assessment before calling your insurance carrier.</p>
    <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:13px 24px;border-radius:8px;font-weight:700;text-decoration:none;display:inline-block;margin-right:10px;">&#9742; Call (806) 699-8464</a>
    <a href="/contact/" style="background:#FFFFFF;color:#0B2545;padding:13px 24px;border-radius:8px;font-weight:700;text-decoration:none;display:inline-block;">Book Free Audit</a>
  </div>
  $(New-DisclaimerHtml "Amarillo, Bushland, Canyon, Hereford, Borger, and the Texas Panhandle")
</div>
"@
$hailJson = @((New-Container @((New-Html $hailHero)) "#0B2545" "48" "44" $true), (New-Container @((New-Html $hailBody)) "#FFFFFF" "52" "60" $true)) | ConvertTo-Json -Depth 12

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\v2_rebuild\page_about.json", $aboutJson, $utf8NoBom)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\v2_rebuild\page_contact.json", $contactJson, $utf8NoBom)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\v2_rebuild\post_hail_guide.json", $hailJson, $utf8NoBom)
Write-Output "Generated page_about.json, page_contact.json, and post_hail_guide.json successfully!"
