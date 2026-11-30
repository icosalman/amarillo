# build_v2_homepage.ps1
# Generates the exact 19-Block Class 35 Homepage Elementor JSON template for Amarillo Roofing Contractor (Mode B)

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

# --- BLOCK 02: HERO (60/40 Split, Image + Text + Trust Chips + Dual CTAs) ---
$heroHtml = @'
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:36px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:13px;font-weight:700;padding:6px 14px;border-radius:999px;margin-bottom:14px;letter-spacing:0.4px;">
      AMARILLO &amp; TEXAS PANHANDLE ROOFING NETWORK
    </div>
    <h1 style="color:#FFFFFF;font-size:clamp(28px,3.8vw,44px);font-weight:800;line-height:1.18;margin:0 0 16px 0;">
      Roofing Contractor in Amarillo, TX: Trusted Roof Repair &amp; Replacement
    </h1>
    <p style="color:#E2E8F0;font-size:17px;line-height:1.65;margin:0 0 20px 0;">
      Connect with experienced, insured local roofing professionals across Potter and Randall Counties for 24/7 emergency leak tarping, Class 4 hail-resistant roof replacements, and free 21-point photographic inspections.
    </p>
    <div style="display:flex;flex-wrap:wrap;gap:10px;margin-bottom:24px;">
      <span style="background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.2);color:#FFFFFF;padding:7px 13px;border-radius:8px;font-size:13px;font-weight:600;">&#10003; 24/7 Emergency Dispatch</span>
      <span style="background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.2);color:#FFFFFF;padding:7px 13px;border-radius:8px;font-size:13px;font-weight:600;">&#10003; Texas HB 2102 Compliant</span>
      <span style="background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.2);color:#FFFFFF;padding:7px 13px;border-radius:8px;font-size:13px;font-weight:600;">&#10003; Free 21-Point Photo Audit</span>
    </div>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="#quick-quote" style="background:#EA580C;color:#FFFFFF;padding:15px 26px;border-radius:10px;font-weight:700;font-size:16px;text-decoration:none;display:inline-block;box-shadow:0 6px 18px rgba(234,88,12,0.35);">Get Free Estimate &rarr;</a>
      <a href="tel:8066998464" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;font-size:16px;text-decoration:none;display:inline-block;">&#9742; Call (806) 699-8464</a>
    </div>
  </div>
  <div>
    <img src="{{IMG_HERO}}" alt="New Class 4 dark charcoal architectural shingle roof on a brick ranch home in Amarillo, Texas at sunset" width="1080" height="603" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:14px;box-shadow:0 18px 40px rgba(0,0,0,0.35);border:2px solid rgba(255,255,255,0.12);display:block;">
  </div>
</div>
'@
$block02Hero = New-Container @((New-Html $heroHtml)) "#0B2545" "52" "44" $true

# --- BLOCK 03: QUICK QUOTE BAR ---
$quoteBarHtml = New-QuickQuoteBarHtml "Request Your Free 21-Point Roof Inspection or Emergency Callback" "Serving Amarillo, Bushland, Canyon, Hereford &amp; Borger &bull; No Obligation" "Neighborhood or ZIP (e.g. 79106)"
$block03QuoteBar = New-Container @((New-Html $quoteBarHtml)) "#F8FAFC" "24" "24" $true

# --- BLOCK 04: TRUST STRIP (Even 5-Up Equal Grid) ---
$trustItems = @(
    @{ title = "Local Panhandle Network"; sub = "Covering Potter &amp; Randall Counties" }
    @{ title = "UL 2218 Class 4 Systems"; sub = "Owens Corning, GAF &amp; Standing Seam" }
    @{ title = "Texas HB 2102 Compliant"; sub = "Transparent &amp; legal claim guidance" }
    @{ title = "24/7 Emergency Triage"; sub = "Rapid tarping for active leaks" }
    @{ title = "100% Free Photo Audits"; sub = "Detailed 21-point roof assessments" }
)
$block04Trust = New-Container @((New-Html (New-TrustStripHtml $trustItems))) "#F1F5F9" "28" "28" $true

# --- BLOCK 05: ROOFING SERVICES GRID (6 Pillars / Core Services) ---
$servicesGridHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 32px auto;">
  <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">COMPLETE ROOFING &amp; EXTERIOR SOLUTIONS</div>
  <h2 style="color:#0B2545;font-size:clamp(24px,3vw,34px);font-weight:800;margin:0 0 12px 0;">Our Roofing Services for Amarillo Properties</h2>
  <p style="color:#475569;font-size:16px;line-height:1.6;margin:0;">Every service pillar is backed by local crews equipped for High Plains wind shear, convective hailstorms, and Texas building code standards.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(320px,1fr));gap:22px;max-width:1180px;margin:0 auto;">

  <div style="background:#FFFFFF;border:2px solid #EA580C;border-radius:14px;overflow:hidden;box-shadow:0 8px 24px rgba(234,88,12,0.1);display:flex;flex-direction:column;">
    <img src="{{IMG_EMERGENCY}}" alt="Emergency waterproof storm tarp protecting a residential roof in Amarillo TX" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <span style="display:inline-block;align-self:flex-start;background:#FEF2F2;color:#DC2626;font-size:12px;font-weight:700;padding:4px 10px;border-radius:6px;margin-bottom:10px;">24/7 PRIORITY DISPATCH</span>
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">24/7 Emergency Roof Repair</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">Immediate leak triage, heavy-duty storm tarping, and blown-off shingle stabilization to stop active water intrusion fast.</p>
      <a href="/emergency-roof-repair/" style="color:#EA580C;font-weight:700;text-decoration:none;font-size:15px;">Explore Emergency Roof Repair &rarr;</a>
    </div>
  </div>

  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:14px;overflow:hidden;box-shadow:0 4px 16px rgba(11,37,69,0.05);display:flex;flex-direction:column;">
    <img src="{{IMG_SHINGLES}}" alt="Class 4 impact-resistant architectural shingles on a residential home in Amarillo TX" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Residential Roofing &amp; Replacement</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">Full tear-offs, UL 2218 Class 4 impact-resistant shingles, and 24-gauge standing seam metal roofs rated for 130+ mph winds.</p>
      <a href="/residential-roofing/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:15px;">Explore Residential Roofing &rarr;</a>
    </div>
  </div>

  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:14px;overflow:hidden;box-shadow:0 4px 16px rgba(11,37,69,0.05);display:flex;flex-direction:column;">
    <img src="{{IMG_HAIL}}" alt="21-point hail damage roof inspection with chalk test square in Amarillo TX" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Hail &amp; Storm Damage Restoration</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">Comprehensive 21-point photo audits, hail bruise test-square documentation, and legal Texas HB 2102 insurance restoration.</p>
      <a href="/storm-damage-roofing/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:15px;">Explore Storm Damage Repair &rarr;</a>
    </div>
  </div>

  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:14px;overflow:hidden;box-shadow:0 4px 16px rgba(11,37,69,0.05);display:flex;flex-direction:column;">
    <img src="{{IMG_TPO}}" alt="White heat-welded commercial TPO flat roof on a warehouse in Amarillo TX" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Commercial &amp; Flat Roofing</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">Energy-efficient TPO, PVC, EPDM membranes, metal retrofits, and silicone coatings for warehouses, shops, and retail plazas.</p>
      <a href="/commercial-roofing/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:15px;">Explore Commercial Roofing &rarr;</a>
    </div>
  </div>

  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:14px;overflow:hidden;box-shadow:0 4px 16px rgba(11,37,69,0.05);display:flex;flex-direction:column;">
    <img src="{{IMG_GUTTERS}}" alt="Seamless 6-inch dark bronze aluminum rain gutters and downspout on Amarillo home" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Seamless Gutter Installation</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">On-site extruded 5-inch and 6-inch seamless aluminum gutters designed to protect Panhandle foundations from expansive clay soil shifting.</p>
      <a href="/gutter-installation/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:15px;">Explore Seamless Gutters &rarr;</a>
    </div>
  </div>

  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:14px;overflow:hidden;box-shadow:0 4px 16px rgba(11,37,69,0.05);display:flex;flex-direction:column;">
    <img src="{{IMG_METAL}}" alt="Charcoal standing seam metal roof and exterior siding on Texas Panhandle home" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:200px;object-fit:cover;display:block;">
    <div style="padding:22px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Exterior Siding Installation</h3>
      <p style="color:#475569;font-size:15px;line-height:1.6;margin:0 0 18px 0;flex:1;">Hail-resistant James Hardie fiber-cement, heavy-gauge steel, and insulated vinyl siding built to withstand blowing High Plains grit.</p>
      <a href="/siding/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:15px;">Explore Exterior Siding &rarr;</a>
    </div>
  </div>

</div>
'@
$block05Services = New-Container @((New-Html $servicesGridHtml)) "#FFFFFF" "64" "64" $true

# --- BLOCK 06: CORE STANDARDS (Mode B Replacement for [HOLD] Reviews) ---
$standardsHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 30px auto;">
  <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">OUR CORE NETWORK STANDARDS</div>
  <h2 style="color:#FFFFFF;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 12px 0;">Why Amarillo Property Owners Trust Our Network</h2>
  <p style="color:#CBD5E1;font-size:16px;line-height:1.6;margin:0;">We connect homeowners and commercial facility managers with insured local roofing contractors committed to transparent inspections and code-compliant craftsmanship.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:20px;max-width:1180px;margin:0 auto;">
  <div style="background:rgba(255,255,255,0.07);border:1px solid rgba(255,255,255,0.14);border-radius:14px;padding:24px;">
    <div style="color:#FBBF24;font-size:14px;font-weight:700;margin-bottom:10px;">PRIORITY RESPONSE</div>
    <h3 style="color:#FFFFFF;font-size:19px;font-weight:700;margin:0 0 10px 0;">Rapid Emergency Triage</h3>
    <p style="color:#E2E8F0;font-size:15px;line-height:1.6;margin:0;">When severe Panhandle wind gusts or midnight hail tear away shingles, fast tarping prevents thousands in interior ceiling and insulation damage.</p>
  </div>
  <div style="background:rgba(255,255,255,0.07);border:1px solid rgba(255,255,255,0.14);border-radius:14px;padding:24px;">
    <div style="color:#FBBF24;font-size:14px;font-weight:700;margin-bottom:10px;">STATUTORY INTEGRITY</div>
    <h3 style="color:#FFFFFF;font-size:19px;font-weight:700;margin:0 0 10px 0;">Texas HB 2102 Compliance</h3>
    <p style="color:#E2E8F0;font-size:15px;line-height:1.6;margin:0;">Zero illegal deductible waivers or hidden fees. Dispatched contractors provide itemized scopes and verified invoices required by Texas insurers.</p>
  </div>
  <div style="background:rgba(255,255,255,0.07);border:1px solid rgba(255,255,255,0.14);border-radius:14px;padding:24px;">
    <div style="color:#FBBF24;font-size:14px;font-weight:700;margin-bottom:10px;">HIGH PLAINS ENGINEERING</div>
    <h3 style="color:#FFFFFF;font-size:19px;font-weight:700;margin:0 0 10px 0;">130+ MPH Storm Systems</h3>
    <p style="color:#E2E8F0;font-size:15px;line-height:1.6;margin:0;">Every replacement emphasizes synthetic underlayment, six-nail high-wind fastening patterns, ice-and-water valley shields, and Class 4 impact specs.</p>
  </div>
</div>
'@
$block06Standards = New-Container @((New-Html $standardsHtml)) "#0B2545" "60" "60" $true

# --- BLOCK 07: ABOUT / NETWORK STORY & 4 KPIs ---
$aboutHtml = @'
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:36px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    <img src="{{IMG_CRAFT}}" alt="Roofing installers applying synthetic underlayment and metal drip edge on a roof deck in Amarillo TX" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:14px;box-shadow:0 12px 28px rgba(11,37,69,0.12);display:block;">
  </div>
  <div>
    <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">LOCAL TEXAS PANHANDLE NETWORK</div>
    <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 14px 0;">Built Specifically for Amarillo&#39;s High Plains Climate</h2>
    <p style="color:#334155;font-size:15.5px;line-height:1.7;margin:0 0 18px 0;">
      Amarillo Roofing Contractor connects property owners across Potter and Randall Counties with qualified local roofing specialists who understand Llano Estacado weather stressors. Instead of chasing out-of-state storm chasers who vanish after hail season, get paired with dependable Panhandle crews backed by transparent written scopes.
    </p>
    <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin-bottom:22px;">
      <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px;text-align:center;">
        <div style="color:#023E8A;font-size:22px;font-weight:800;">130+ MPH</div>
        <div style="color:#475569;font-size:13px;">High-Wind Specs</div>
      </div>
      <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px;text-align:center;">
        <div style="color:#023E8A;font-size:22px;font-weight:800;">UL 2218</div>
        <div style="color:#475569;font-size:13px;">Class 4 Impact Rated</div>
      </div>
      <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px;text-align:center;">
        <div style="color:#023E8A;font-size:22px;font-weight:800;">21-Point</div>
        <div style="color:#475569;font-size:13px;">Photo Roof Audit</div>
      </div>
      <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px;text-align:center;">
        <div style="color:#023E8A;font-size:22px;font-weight:800;">24/7</div>
        <div style="color:#475569;font-size:13px;">Emergency Triage</div>
      </div>
    </div>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="/about-us/" style="background:#0B2545;color:#FFFFFF;padding:12px 22px;border-radius:8px;font-weight:700;text-decoration:none;font-size:14px;">About Our Network</a>
      <a href="/contact/" style="background:#FFFFFF;border:2px solid #0B2545;color:#0B2545;padding:10px 20px;border-radius:8px;font-weight:700;text-decoration:none;font-size:14px;">Request Free Inspection</a>
    </div>
  </div>
</div>
'@
$block07About = New-Container @((New-Html $aboutHtml)) "#FFFFFF" "64" "64" $true

# --- BLOCK 08 & 09: WHY CHOOSE US + COMPLIANCE STANDARDS ---
$whyChooseHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 28px auto;">
  <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 10px 0;">Why Homeowners &amp; Businesses Choose Local Roofers</h2>
  <p style="color:#475569;font-size:16px;margin:0;">Practical engineering advantages over storm chasers and generic builders.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:18px;max-width:1180px;margin:0 auto 36px auto;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">No Storm-Chaser Risk</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Out-of-town crews disappear before workmanship issues appear. We match you with established local Texas Panhandle contractors.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">Pre-Claim Photo Proof</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Avoid zero-dollar claim records. You receive documented 10x10 hail test-square photos before contacting your insurance carrier.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">TDI-542 Insurance Credits</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Proper installation of UL 2218 Class 4 shingles qualifies homeowners for up to 15% to 25% annual Texas insurance premium discounts.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <h3 style="color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;">Thorough Site Protection</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Landscaping tarps, valley flashing upgrades, and multi-pass magnetic sweeps keep your driveway, tires, and yard clean.</p>
  </div>
</div>
<div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:12px;padding:20px 24px;max-width:1180px;margin:0 auto;display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:16px;text-align:center;">
  <div><strong style="color:#0B2545;display:block;font-size:15px;">Texas HB 2102 Compliant</strong><span style="color:#475569;font-size:13px;">Verified invoicing &amp; zero illegal deductible rebates</span></div>
  <div><strong style="color:#0B2545;display:block;font-size:15px;">UL 2218 Class 4 Systems</strong><span style="color:#475569;font-size:13px;">2-inch steel ball impact-tested roofing options</span></div>
  <div><strong style="color:#0B2545;display:block;font-size:15px;">ASTM &amp; IRC Code Fastening</strong><span style="color:#475569;font-size:13px;">Drip edge, synthetic underlayment &amp; ridge ventilation</span></div>
</div>
'@
$block0809Why = New-Container @((New-Html $whyChooseHtml)) "#F8FAFC" "60" "60" $true

# --- BLOCK 10: PRICING FACTORS & CLIMATE MATERIAL MATRIX ---
$costMatrixHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 28px auto;">
  <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 10px 0;">Amarillo Roofing Systems, Cost Drivers &amp; Climate Comparison</h2>
  <p style="color:#475569;font-size:16px;margin:0;">Every roof is quoted transparently after on-site measurement. Compare how major Panhandle roofing materials perform against hail, wind, and insurance savings.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:20px;max-width:1180px;margin:0 auto 28px auto;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-top:4px solid #023E8A;border-radius:12px;padding:24px;">
    <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">Residential Roof Repair &amp; Replacement Scope</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0 0 14px 0;">Pricing depends on total roofing squares (100 sq. ft.), steep-slope pitch, tear-off layers, OSB decking replacement, and material upgrade (Architectural vs. UL 2218 Class 4 vs. Standing Seam Metal). For storm claims, covered restoration costs are offset minus your policy deductible.</p>
    <a href="#quick-quote" style="background:#023E8A;color:#FFFFFF;padding:10px 18px;border-radius:8px;font-weight:700;text-decoration:none;font-size:14px;display:inline-block;">Request Written Estimate</a>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-top:4px solid #EA580C;border-radius:12px;padding:24px;">
    <h3 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 10px 0;">24/7 Emergency Tarping &amp; Commercial Flat Roofs</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0 0 14px 0;">Emergency containment costs vary by slope height, storm access, and damaged square footage. Commercial TPO, EPDM, and silicone coatings are quoted per square foot based on existing wet insulation core testing and HVAC curb flashing detail.</p>
    <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:10px 18px;border-radius:8px;font-weight:700;text-decoration:none;font-size:14px;display:inline-block;">Call (806) 699-8464 Now</a>
  </div>
</div>
<div style="overflow-x:auto;max-width:1180px;margin:0 auto;border-radius:12px;box-shadow:0 4px 16px rgba(11,37,69,0.06);border:1px solid #E2E8F0;">
  <table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;background:#FFFFFF;min-width:650px;">
    <thead>
      <tr style="background:#0B2545;color:#FFFFFF;">
        <th style="padding:14px 18px;">Roofing System</th>
        <th style="padding:14px 18px;">Wind Uplift Rating</th>
        <th style="padding:14px 18px;">Hail Impact Class</th>
        <th style="padding:14px 18px;">Expected Lifespan</th>
        <th style="padding:14px 18px;">Insurance &amp; Climate Fit</th>
      </tr>
    </thead>
    <tbody>
      <tr style="background:#F8FAFC;border-bottom:1px solid #E2E8F0;">
        <td style="padding:14px 18px;font-weight:700;color:#0B2545;">UL 2218 Class 4 Shingles</td>
        <td style="padding:14px 18px;color:#334155;">Up to 130 mph</td>
        <td style="padding:14px 18px;color:#334155;">Class 4 (2.0&quot; steel ball)</td>
        <td style="padding:14px 18px;color:#334155;">25 to 30 Years</td>
        <td style="padding:14px 18px;color:#334155;">15%–25% annual TX premium discount (TDI-542)</td>
      </tr>
      <tr style="background:#FFFFFF;border-bottom:1px solid #E2E8F0;">
        <td style="padding:14px 18px;font-weight:700;color:#0B2545;">24-Ga Standing Seam Metal</td>
        <td style="padding:14px 18px;color:#334155;">140+ mph</td>
        <td style="padding:14px 18px;color:#334155;">High puncture defense</td>
        <td style="padding:14px 18px;color:#334155;">50+ Years</td>
        <td style="padding:14px 18px;color:#334155;">Ideal for ranches &amp; open-plains acreage</td>
      </tr>
      <tr style="background:#F8FAFC;border-bottom:1px solid #E2E8F0;">
        <td style="padding:14px 18px;font-weight:700;color:#0B2545;">Commercial TPO Membrane</td>
        <td style="padding:14px 18px;color:#334155;">120 mph</td>
        <td style="padding:14px 18px;color:#334155;">ASTM D7158 Class H</td>
        <td style="padding:14px 18px;color:#334155;">20 to 25 Years</td>
        <td style="padding:14px 18px;color:#334155;">Heat-welded waterproof seams; high UV reflection</td>
      </tr>
      <tr style="background:#FFFFFF;">
        <td style="padding:14px 18px;font-weight:700;color:#0B2545;">Architectural Asphalt</td>
        <td style="padding:14px 18px;color:#334155;">110 mph</td>
        <td style="padding:14px 18px;color:#334155;">Class 1 to 3</td>
        <td style="padding:14px 18px;color:#334155;">15 to 20 Years</td>
        <td style="padding:14px 18px;color:#334155;">Cost-effective replacement for standard budgets</td>
      </tr>
    </tbody>
  </table>
</div>
'@
$block10Pricing = New-Container @((New-Html $costMatrixHtml)) "#FFFFFF" "64" "64" $true

# --- BLOCK 11 & 12: SYSTEM REFERENCE SHOWCASE ([HOLD] Job Portfolio) + 4-STEP PROCESS ---
$processShowcaseHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 28px auto;">
  <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">HOW WE WORK</div>
  <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 10px 0;">Our 4-Step Inspection &amp; Roofing Process</h2>
  <p style="color:#475569;font-size:16px;margin:0;">Predictable communication from your first phone call through final magnetic nail sweep.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr));gap:18px;max-width:1180px;margin:0 auto 44px auto;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <div style="width:36px;height:36px;border-radius:50%;background:#023E8A;color:#FFFFFF;font-weight:800;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">1</div>
    <h3 style="color:#0B2545;font-size:18px;font-weight:700;margin:0 0 8px 0;">21-Point Photo Audit</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Inspecting shingles, hail test squares, pipe boots, ridge caps, flashing, and attic decking for hidden water intrusion.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <div style="width:36px;height:36px;border-radius:50%;background:#023E8A;color:#FFFFFF;font-weight:800;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">2</div>
    <h3 style="color:#0B2545;font-size:18px;font-weight:700;margin:0 0 8px 0;">Clear Written Scope</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">You receive a transparent line-item estimate explaining repair vs. replacement thresholds and insurance documentation.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <div style="width:36px;height:36px;border-radius:50%;background:#023E8A;color:#FFFFFF;font-weight:800;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">3</div>
    <h3 style="color:#0B2545;font-size:18px;font-weight:700;margin:0 0 8px 0;">Engineered Installation</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Crews tear off damaged layers, replace rotted OSB decking, and fasten high-wind materials to manufacturer specs.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:22px;">
    <div style="width:36px;height:36px;border-radius:50%;background:#EA580C;color:#FFFFFF;font-weight:800;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">4</div>
    <h3 style="color:#0B2545;font-size:18px;font-weight:700;margin:0 0 8px 0;">Final Check &amp; Clean Site</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.6;margin:0;">Full perimeter inspection, gutter clearing, and multi-pass magnetic nail sweeps so your home and driveway stay safe.</p>
  </div>
</div>

<div style="text-align:center;max-width:780px;margin:0 auto 22px auto;">
  <h3 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 6px 0;">Roofing Systems &amp; Diagnostic Reference</h3>
  <p style="color:#64748B;font-size:14px;margin:0;">Visual specs of storm protection, hail assessment, and material assemblies installed across the High Plains.</p>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:16px;max-width:1180px;margin:0 auto;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;overflow:hidden;">
    <img src="{{IMG_EMERGENCY}}" alt="Emergency blue waterproof storm tarp installation" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:150px;object-fit:cover;display:block;">
    <div style="padding:12px;font-size:13.5px;font-weight:700;color:#0B2545;">24/7 Emergency Tarping &amp; Dry-In</div>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;overflow:hidden;">
    <img src="{{IMG_HAIL}}" alt="10x10 hail test square inspection with chalk marks" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:150px;object-fit:cover;display:block;">
    <div style="padding:12px;font-size:13.5px;font-weight:700;color:#0B2545;">10x10 Hail Bruise Test Square</div>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;overflow:hidden;">
    <img src="{{IMG_SHINGLES}}" alt="Class 4 impact-resistant architectural shingle assembly" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:150px;object-fit:cover;display:block;">
    <div style="padding:12px;font-size:13.5px;font-weight:700;color:#0B2545;">UL 2218 Class 4 Shingle Assembly</div>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;overflow:hidden;">
    <img src="{{IMG_TPO}}" alt="Heat-welded white TPO commercial membrane roof" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:150px;object-fit:cover;display:block;">
    <div style="padding:12px;font-size:13.5px;font-weight:700;color:#0B2545;">Commercial Heat-Welded TPO System</div>
  </div>
</div>
'@
$block1112Process = New-Container @((New-Html $processShowcaseHtml)) "#F1F5F9" "64" "64" $true

# --- BLOCK 13: LONG-FORM AUTHORITY BLOCK (AEO + GEO + Key Takeaways) ---
$authorityHtml = @'
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:36px;align-items:start;max-width:1180px;margin:0 auto;">
  <div>
    <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 14px 0;">Understanding Roofing in the Texas Panhandle</h2>
    <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 14px 0;">
      Roofing on the High Plains demands specialized engineering. Positioned on the Llano Estacado plateau at roughly 3,600 feet elevation under a semi-arid steppe climate (K&ouml;ppen classification BSk), Amarillo homes and commercial buildings endure straight-line convective winds exceeding 70 mph, intense ultraviolet radiation, rapid 40-degree thermal shock drops, and severe dry-line supercells producing dense hailstones.
    </p>
    <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 18px 0;">
      Standard builder-grade shingles rapidly lose protective ceramic granules under these cycles, exposing underlying asphalt fiberglass mat to micro-fracturing and hidden attic leaks. Upgrading to <strong>UL 2218 Class 4 impact-resistant shingles</strong> or <strong>24-gauge standing seam metal</strong> with synthetic underlayment and ice-and-water valley protection safeguards structural decking and lowers long-term ownership costs.
    </p>
    <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:8px;padding:18px 20px;margin-bottom:18px;">
      <h3 style="color:#023E8A;font-size:18px;font-weight:800;margin:0 0 10px 0;">Key Takeaways: Amarillo TX Roofing Standards</h3>
      <ul style="margin:0;padding-left:18px;color:#1E293B;font-size:14.5px;line-height:1.7;">
        <li><strong>Pre-Claim Proof:</strong> Obtain an independent <a href="/storm-damage-roofing/" style="color:#023E8A;font-weight:700;">21-point hail inspection</a> before opening an insurance claim to prevent zero-dollar claim records.</li>
        <li><strong>Immediate Triage:</strong> Active rain leaks require <a href="/emergency-roof-repair/" style="color:#EA580C;font-weight:700;">24/7 emergency roof tarping</a> to prevent ceiling collapse and mold growth.</li>
        <li><strong>Insurance Credits:</strong> Verified Class 4 roofs qualify Texas homeowners for 15%–25% annual discounts via TDI Form TDI-542.</li>
        <li><strong>Statutory Deadline:</strong> Most Texas policies allow 365 days from the storm event date to file verified hail restoration claims.</li>
      </ul>
    </div>
    <p style="color:#334155;font-size:15px;line-height:1.6;margin:0;">
      Read our detailed authority breakdown: <a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/" style="color:#023E8A;font-weight:700;">Complete Hail Damage Roof Repair &amp; Claim Guide for Amarillo, TX &rarr;</a>
    </p>
  </div>
  <div>
    <img src="{{IMG_METAL}}" alt="24-gauge standing seam metal roof on West Texas Panhandle ranch home built for extreme hail and wind" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:14px;box-shadow:0 12px 28px rgba(11,37,69,0.1);margin-bottom:18px;display:block;">
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
      <h3 style="color:#0B2545;font-size:17px;font-weight:800;margin:0 0 10px 0;">Common Roof Failure Modes in Amarillo</h3>
      <ul style="margin:0;padding-left:18px;color:#475569;font-size:14px;line-height:1.7;">
        <li><strong>Hail Bruising:</strong> Soft, spongy fiberglass fractures invisible from street level.</li>
        <li><strong>Wind Uplift Creasing:</strong> Straight-line gusts breaking shingle thermal adhesive strips.</li>
        <li><strong>Flashing Separation:</strong> Cracked neoprene pipe boots and chimney counter-flashing leaks.</li>
        <li><strong>Clay Soil Foundation Shift:</strong> Overflowing gutters causing foundation heave around slabs.</li>
      </ul>
    </div>
  </div>
</div>
'@
$block13Authority = New-Container @((New-Html $authorityHtml)) "#FFFFFF" "64" "64" $true

# --- BLOCK 14: SERVICE AREAS HUB ---
$areasHtml = @'
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:32px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">POTTER, RANDALL &amp; SURROUNDING COUNTIES</div>
    <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 14px 0;">Serving Amarillo, Bushland, Canyon, Hereford &amp; Borger</h2>
    <p style="color:#334155;font-size:15.5px;line-height:1.7;margin:0 0 14px 0;">
      Our referral network dispatches qualified local roofing teams across the greater Amarillo metro area—including <strong>Wolflin, Puckett, Olsen Park, Sleepy Hollow, The Colonies, City Lake, Downtown Amarillo</strong>, and the I-40 / Loop 335 commercial corridors.
    </p>
    <p style="color:#475569;font-size:15px;line-height:1.65;margin:0;">
      Explore dedicated city roofing resources engineered for your community&#39;s specific wind exposure and building styles.
    </p>
  </div>
  <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:12px;">
    <a href="/bushland-tx-roofing/" style="background:#FFFFFF;border:1px solid #CBD5E1;border-radius:10px;padding:14px 16px;text-decoration:none;color:#0B2545;font-weight:700;font-size:15px;display:flex;justify-content:space-between;align-items:center;"><span>Bushland, TX (79012)</span><span style="color:#EA580C;">&rarr;</span></a>
    <a href="/canyon-tx-roofing/" style="background:#FFFFFF;border:1px solid #CBD5E1;border-radius:10px;padding:14px 16px;text-decoration:none;color:#0B2545;font-weight:700;font-size:15px;display:flex;justify-content:space-between;align-items:center;"><span>Canyon, TX (79015)</span><span style="color:#EA580C;">&rarr;</span></a>
    <a href="/hereford-tx/" style="background:#FFFFFF;border:1px solid #CBD5E1;border-radius:10px;padding:14px 16px;text-decoration:none;color:#0B2545;font-weight:700;font-size:15px;display:flex;justify-content:space-between;align-items:center;"><span>Hereford, TX (79045)</span><span style="color:#EA580C;">&rarr;</span></a>
    <a href="/borger-tx-roofing/" style="background:#FFFFFF;border:1px solid #CBD5E1;border-radius:10px;padding:14px 16px;text-decoration:none;color:#0B2545;font-weight:700;font-size:15px;display:flex;justify-content:space-between;align-items:center;"><span>Borger, TX (79007)</span><span style="color:#EA580C;">&rarr;</span></a>
    <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:12px 16px;color:#1E3A8A;font-size:13.5px;font-weight:600;">Wolflin &amp; Puckett (79106 / 79109)</div>
    <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:12px 16px;color:#1E3A8A;font-size:13.5px;font-weight:600;">The Colonies &amp; Sleepy Hollow</div>
    <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:12px 16px;color:#1E3A8A;font-size:13.5px;font-weight:600;">Olsen Park &amp; Westgate</div>
    <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:12px 16px;color:#1E3A8A;font-size:13.5px;font-weight:600;">I-40 &amp; Loop 335 Corridors</div>
  </div>
</div>
'@
$block14Areas = New-Container @((New-Html $areasHtml)) "#F8FAFC" "56" "56" $true

# --- BLOCK 15: MID-PAGE CTA BANNER ---
$midCtaHtml = @'
<div style="background:linear-gradient(135deg,#0B2545 0%,#023E8A 100%);border-radius:16px;padding:34px 30px;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:20px;max-width:1180px;margin:0 auto;box-shadow:0 12px 30px rgba(11,37,69,0.2);">
  <div style="max-width:650px;">
    <h2 style="color:#FFFFFF;font-size:clamp(22px,2.8vw,28px);font-weight:800;margin:0 0 8px 0;">Dealing With an Active Roof Leak or Recent Hailstorm?</h2>
    <p style="color:#E2E8F0;font-size:15.5px;margin:0;">Request 24/7 emergency tarping or schedule a 100% free 21-point photographic roof assessment today.</p>
  </div>
  <div style="display:flex;flex-wrap:wrap;gap:12px;">
    <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:14px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">&#9742; Call (806) 699-8464</a>
    <a href="#final-quote" style="background:#FFFFFF;color:#0B2545;padding:14px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">Request Free Estimate</a>
  </div>
</div>
'@
$block15MidCta = New-Container @((New-Html $midCtaHtml)) "#FFFFFF" "28" "28" $true

# --- BLOCK 16: BLOG & ROOFING GUIDES ---
$guidesHtml = @'
<div style="text-align:center;max-width:780px;margin:0 auto 28px auto;">
  <div style="color:#EA580C;font-weight:700;font-size:13px;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;">HOMEOWNER RESOURCES &amp; GUIDES</div>
  <h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 10px 0;">Amarillo Storm, Insurance &amp; Material Guides</h2>
</div>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(290px,1fr));gap:20px;max-width:1180px;margin:0 auto;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;overflow:hidden;display:flex;flex-direction:column;">
    <img src="{{IMG_HAIL}}" alt="Amarillo hail damage roof inspection guide" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:175px;object-fit:cover;display:block;">
    <div style="padding:20px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:18px;font-weight:800;margin:0 0 8px 0;">Hail Damage Roof Repair in Amarillo: Homeowner &amp; Claim Guide</h3>
      <p style="color:#475569;font-size:14px;line-height:1.6;margin:0 0 14px 0;flex:1;">How to spot hail bruising, understand the 365-day Texas claim deadline, and navigate HB 2102 deductible rules legally.</p>
      <a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:14px;">Read Full Guide &rarr;</a>
    </div>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;overflow:hidden;display:flex;flex-direction:column;">
    <img src="{{IMG_EMERGENCY}}" alt="24/7 emergency roof tarping steps in Amarillo" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:175px;object-fit:cover;display:block;">
    <div style="padding:20px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:18px;font-weight:800;margin:0 0 8px 0;">What to Do During an Active Roof Leak or Storm Blow-Off</h3>
      <p style="color:#475569;font-size:14px;line-height:1.6;margin:0 0 14px 0;flex:1;">Immediate safety steps to minimize ceiling drywall collapse and schedule urgent waterproof tarping across Amarillo.</p>
      <a href="/emergency-roof-repair/" style="color:#EA580C;font-weight:700;text-decoration:none;font-size:14px;">View Emergency Triage Protocol &rarr;</a>
    </div>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;overflow:hidden;display:flex;flex-direction:column;">
    <img src="{{IMG_SHINGLES}}" alt="Class 4 shingles vs metal roofing comparison" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:175px;object-fit:cover;display:block;">
    <div style="padding:20px;flex:1;display:flex;flex-direction:column;">
      <h3 style="color:#0B2545;font-size:18px;font-weight:800;margin:0 0 8px 0;">Class 4 Impact Shingles vs. Standing Seam Metal in Amarillo</h3>
      <p style="color:#475569;font-size:14px;line-height:1.6;margin:0 0 14px 0;flex:1;">Compare wind uplift ratings, hail durability, and Texas insurance Form TDI-542 savings before replacing your roof.</p>
      <a href="/residential-roofing/" style="color:#023E8A;font-weight:700;text-decoration:none;font-size:14px;">Compare Residential Systems &rarr;</a>
    </div>
  </div>
</div>
'@
$block16Guides = New-Container @((New-Html $guidesHtml)) "#FFFFFF" "48" "56" $true

# --- BLOCK 17: FAQ ACCORDION (AEO BLUF 40-60 Words + FAQPage Schema Match) ---
$homeFaqs = @(
    @{
        q = "When should I repair vs. replace a storm-damaged roof in Amarillo?"
        a = "In Amarillo, roof replacement is warranted when an inspection reveals 8 to 10 verified hail strikes per 100-square-foot test square, widespread shingle mat fractures, or when shingles exceed 15 to 20 years of age and fail brittleness tests. Isolated leaks, localized wind blow-offs, or damaged flashing under 8 years old typically require targeted repair."
    }
    @{
        q = "Can I spot hail damage on my Amarillo roof from the ground?"
        a = "No. Over 80% of severe hail damage in Amarillo is invisible from the ground. High-density hailstones crush protective ceramic granules and fracture the underlying asphalt fiberglass matting without dislodging shingles. Over time, Panhandle UV exposure and thermal shock degrade exposed bitumen, creating hidden leaks that penetrate attic decking."
    }
    @{
        q = "Do you handle 24/7 emergency roof leak repair and tarping?"
        a = "Yes. Calling (806) 699-8464 connects you 24/7 with our Amarillo emergency dispatch line. Local crews prioritize active water leaks, wind-lifted shingles, and tree-impact breaches with heavy-duty waterproof tarping to protect interior drywall and flooring until permanent roof repairs are completed."
    }
    @{
        q = "How often should Amarillo roofs be inspected for storm damage?"
        a = "Amarillo homeowners should schedule comprehensive roof inspections at least twice annually, ideally in late spring following peak convective severe weather and in late fall before winter freeze-thaw cycles. Additionally, schedule an immediate 21-point photo inspection after any severe thunderstorm with 60+ mph winds or quarter-sized hail."
    }
    @{
        q = "What are the benefits of Class 4 impact-resistant shingles in Texas?"
        a = "UL 2218 Class 4 impact-resistant shingles withstand 2-inch steel ball impacts and straight-line Panhandle winds up to 130 mph. Under Texas Insurance Code guidelines via TDI Form TDI-542, installing Class 4 shingles qualifies homeowners for a 15% to 25% annual reduction on homeowners property insurance premiums."
    }
    @{
        q = "Are roof inspections really free and Texas HB 2102 compliant?"
        a = "Yes. Amarillo Roofing Contractor connects property owners with 100% free, obligation-free 21-point photographic roof and attic inspections. Dispatched local contractors provide detailed photo reports and itemized estimates in full compliance with Texas House Bill 2102, ensuring legal deductible handling with zero deceptive waivers."
    }
)
$faqHeaderHtml = '<div style="text-align:center;max-width:780px;margin:0 auto 26px auto;"><h2 style="color:#0B2545;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 8px 0;">Frequently Asked Questions About Amarillo Roofing</h2><p style="color:#475569;font-size:15.5px;margin:0;">Direct answers on hail claims, emergency dispatch, Class 4 insurance discounts, and Texas HB 2102 compliance.</p></div>'
$block17Faq = New-Container @((New-Html ($faqHeaderHtml + (New-FaqAccordionHtml $homeFaqs)))) "#F8FAFC" "60" "60" $true

# --- BLOCK 18 & 19: FINAL CTA QUOTE FORM + MODE B REFERRAL DISCLAIMER ---
$finalQuoteHtml = @"
<div id="final-quote" style="background:#0B2545;border-radius:16px;padding:40px 28px;max-width:1040px;margin:0 auto;color:#FFFFFF;">
  <div style="text-align:center;max-width:700px;margin:0 auto 24px auto;">
    <h2 style="color:#FFFFFF;font-size:clamp(24px,3vw,32px);font-weight:800;margin:0 0 10px 0;">Schedule Your Free Amarillo Roof Inspection Today</h2>
    <p style="color:#CBD5E1;font-size:16px;line-height:1.6;margin:0;">Need 24/7 emergency leak tarping or a free 21-point hail assessment? Request a fast callback or call <a href="tel:8066998464" style="color:#FBBF24;font-weight:700;text-decoration:underline;">(806) 699-8464</a> directly.</p>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:14px;max-width:860px;margin:0 auto;">
    <input type="text" name="lead_name" placeholder="Full Name*" required style="padding:13px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:15px;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:13px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:15px;">
    <input type="text" name="lead_area" placeholder="City / ZIP (e.g. Amarillo 79106)*" required style="padding:13px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:15px;">
    <select name="lead_service" style="padding:13px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:15px;">
      <option value="24/7 Emergency Leak / Tarp">24/7 Emergency Leak / Tarp</option>
      <option value="Free 21-Point Hail Inspection">Free 21-Point Hail Inspection</option>
      <option value="Residential Roof Replacement">Residential Roof Replacement</option>
      <option value="Commercial / Flat TPO">Commercial / Flat TPO</option>
      <option value="Gutters or Siding">Gutters or Siding</option>
    </select>
    <textarea name="lead_notes" rows="2" placeholder="Briefly describe leak, storm damage, or roof age (optional)" style="grid-column:1 / -1;padding:13px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14.5px;font-family:inherit;"></textarea>
    <button type="submit" style="grid-column:1 / -1;padding:15px 24px;border-radius:10px;border:none;background:#EA580C;color:#FFFFFF;font-weight:800;font-size:16px;cursor:pointer;">Request Free Written Estimate &amp; Callback &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:14px;padding:12px;border-radius:8px;text-align:center;font-weight:600;"></div>
  $(New-DisclaimerHtml "Amarillo, Bushland, Canyon, Hereford, Borger, and the Texas Panhandle")
</div>
"@
$block18Final = New-Container @((New-Html $finalQuoteHtml)) "#FFFFFF" "48" "64" $true

$homeContainers = @(
    $block02Hero,
    $block03QuoteBar,
    $block04Trust,
    $block05Services,
    $block06Standards,
    $block07About,
    $block0809Why,
    $block10Pricing,
    $block1112Process,
    $block13Authority,
    $block14Areas,
    $block15MidCta,
    $block16Guides,
    $block17Faq,
    $block18Final
)

$jsonStr = $homeContainers | ConvertTo-Json -Depth 12
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\v2_rebuild\home_v2_template.json", $jsonStr, $utf8NoBom)
Write-Output "Generated home_v2_template.json! Containers: $($homeContainers.Count), Size: $($jsonStr.Length) chars"
