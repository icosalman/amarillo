# build_v2_location_pages.ps1
# Generates unique 20-Block Class 46 + Class 44 Location Page Elementor JSON templates for:
# Bushland (79012), Canyon (79015), Hereford (79045), Borger (79007)
# Zero doorway copy-pasting: each city has genuinely distinct terrain, ZIPs, landmarks, roofing pain points & unique FAQs!

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

function New-LocationPageLayout($cfg) {
    # BLOCK 01: HERO (60/40 Image + H1 + City Context + Dual CTAs)
    $b01 = @"
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:32px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:12.5px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:12px;">$($cfg.badge)</div>
    <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,40px);font-weight:800;line-height:1.18;margin:0 0 14px 0;">$($cfg.h1)</h1>
    <p style="color:#F1F5F9;font-size:16.5px;line-height:1.6;margin:0 0 14px 0;font-weight:600;">$($cfg.subhead)</p>
    <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 22px 0;">$($cfg.heroIntro)</p>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:14px 22px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">&#9742; Call (806) 699-8464</a>
      <a href="#loc-quote" style="background:#FFFFFF;color:#0B2545;padding:14px 22px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">Free $($cfg.city) Inspection &rarr;</a>
    </div>
  </div>
  <div>
    <img src="$($cfg.heroImg)" alt="$($cfg.heroAlt)" width="640" height="357" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:14px;box-shadow:0 16px 36px rgba(0,0,0,0.35);display:block;">
  </div>
</div>
"@
    $sec01 = New-Container @((New-Html $b01)) "#0B2545" "48" "44" $true

    # BLOCK 03: TRUST BAR (4 equal Mode B cells)
    $trustItems = @(
        @{ title = "Local Panhandle Network"; sub = "Serving $($cfg.county)" }
        @{ title = "High-Performance Systems"; sub = "Owens Corning, GAF &amp; Metal" }
        @{ title = "Texas HB 2102 Compliant"; sub = "Legal deductible integrity" }
        @{ title = "100% Free Inspections"; sub = "21-point photo audits" }
    )
    $sec03 = New-Container @((New-Html (New-TrustStripHtml $trustItems))) "#F1F5F9" "24" "24" $true

    # BLOCK 04 & 05: CITY ENTITY INTRO + SLIM QUOTE BAR
    $b0405 = @"
<div style="max-width:1180px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 14px 0;">$($cfg.introHeading)</h2>
  <div style="color:#334155;font-size:15.5px;line-height:1.75;margin-bottom:24px;">$($cfg.introBody)</div>
  <div id="loc-quote" style="background:#0F2D52;border-radius:14px;padding:20px 24px;">
    <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:12px;">
      <strong style="color:#FFFFFF;font-size:17px;">Schedule a Free Roof Inspection in $($cfg.city), TX ($($cfg.zip))</strong>
      <span style="color:#CBD5E1;font-size:13px;">24/7 Emergency Dispatch &bull; Written Estimates</span>
    </div>
    <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;">
      <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="text" name="lead_area" placeholder="$($cfg.city) Address or ZIP ($($cfg.zip))*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="hidden" name="lead_service" value="Roofing Inquiry - $($cfg.city) TX">
      <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;">Request $($cfg.city) Callback &rarr;</button>
    </form>
    <div class="arc-form-status" style="display:none;margin-top:10px;padding:10px;border-radius:8px;font-size:14px;font-weight:600;"></div>
  </div>
</div>
"@
    $sec0405 = New-Container @((New-Html $b0405)) "#FFFFFF" "48" "48" $true

    # BLOCK 06 & 07: SERVICES OFFERED IN CITY + LOCAL PAIN POINTS
    $svcCards = ($cfg.services | ForEach-Object {
        "<div style='background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;'><h3 style='color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;'><a href='$($_.url)' style='color:#023E8A;text-decoration:none;'>$($_.title) &rarr;</a></h3><p style='color:#475569;font-size:14.5px;line-height:1.6;margin:0;'>$($_.desc)</p></div>"
    }) -join "`n"
    $painLis = ($cfg.painPoints | ForEach-Object { "<li style='margin-bottom:10px;'>$_</li>" }) -join "`n"

    $b0607 = @"
<div style="max-width:1180px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 18px 0;">Roofing &amp; Exterior Capabilities in $($cfg.city), TX</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;margin-bottom:36px;">
    $svcCards
  </div>
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:10px;padding:24px;">
    <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 12px 0;">Why $($cfg.city) Properties Face Distinct Weather &amp; Structural Stress</h2>
    <ul style="padding-left:20px;margin:0;color:#1E293B;font-size:15px;line-height:1.7;">
      $painLis
    </ul>
  </div>
</div>
"@
    $sec0607 = New-Container @((New-Html $b0607)) "#F8FAFC" "52" "52" $true

    # BLOCK 08-12: ALTERNATING VISUAL BLOCK + LOCAL NEIGHBORHOODS & LANDMARKS + COST FACTORS
    $locHoods = ($cfg.neighborhoods | ForEach-Object { "<li style='margin-bottom:8px;'>$_</li>" }) -join "`n"
    $b0812 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:32px;align-items:center;margin-bottom:40px;">
    <div>
      <img src="$($cfg.altImg)" alt="$($cfg.altAlt)" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:12px;box-shadow:0 10px 24px rgba(11,37,69,0.1);display:block;">
    </div>
    <div>
      <h2 style="color:#0B2545;font-size:23px;font-weight:800;margin:0 0 12px 0;">$($cfg.materialTitle)</h2>
      <div style="color:#334155;font-size:15.5px;line-height:1.7;">$($cfg.materialBody)</div>
    </div>
  </div>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:26px;">
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:24px;">
      <h2 style="color:#0B2545;font-size:21px;font-weight:800;margin:0 0 12px 0;">$($cfg.city) Neighborhoods, Highways &amp; Corridors Served</h2>
      <ul style="padding-left:20px;margin:0;color:#334155;font-size:14.5px;line-height:1.65;">
        $locHoods
      </ul>
    </div>
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:24px;">
      <h2 style="color:#0B2545;font-size:21px;font-weight:800;margin:0 0 12px 0;">Roof Repair &amp; Replacement Cost Factors in $($cfg.city)</h2>
      <p style="color:#334155;font-size:14.5px;line-height:1.65;margin:0 0 10px 0;">Project quotes in $($cfg.city) depend on total roof squares (100 sq. ft.), roof pitch steepness, tear-off layers, rotted OSB decking replacement, and material selection (UL 2218 Class 4 shingles vs. 24-gauge standing seam metal or commercial TPO).</p>
      <p style="color:#023E8A;font-size:14px;font-weight:700;margin:0;">Texas HB 2102 Reminder: Insurance deductibles cannot legally be waived in Texas. Dispatched contractors provide itemized scopes and legal documentation.</p>
    </div>
  </div>
</div>
"@
    $sec0812 = New-Container @((New-Html $b0812)) "#FFFFFF" "56" "56" $true

    # BLOCK 17-20: MID CTA + UNIQUE FAQS + REVERSE SILO LINKS + DISCLAIMER
    $sibLinks = ($cfg.siblings | ForEach-Object {
        "<a href='$($_.url)' style='background:#FFFFFF;border:1px solid #CBD5E1;border-radius:8px;padding:12px 16px;text-decoration:none;color:#023E8A;font-weight:700;font-size:14.5px;'>$($_.label) &rarr;</a>"
    }) -join "`n"

    $b1720 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="background:linear-gradient(135deg,#0B2545 0%,#023E8A 100%);border-radius:14px;padding:28px 26px;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:16px;margin-bottom:40px;">
    <div>
      <h2 style="color:#FFFFFF;font-size:22px;font-weight:800;margin:0 0 6px 0;">Schedule Your Free $($cfg.city) Roof Assessment Today</h2>
      <p style="color:#E2E8F0;font-size:15px;margin:0;">Fast Panhandle dispatch from Amarillo along $($cfg.corridor) for leaks, hail checks, and full replacements.</p>
    </div>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">&#9742; Call (806) 699-8464</a>
      <a href="#loc-quote" style="background:#FFFFFF;color:#0B2545;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">Request Quote</a>
    </div>
  </div>
  <h2 style="color:#0B2545;font-size:24px;font-weight:800;margin:0 0 18px 0;">Frequently Asked Questions About $($cfg.city) Roofing</h2>
  $(New-FaqAccordionHtml $cfg.faqs)
  <div style="margin-top:36px;padding-top:28px;border-top:1px solid #E2E8F0;">
    <h3 style="color:#0B2545;font-size:19px;font-weight:800;margin:0 0 14px 0;">Explore Core Hubs &amp; Nearby Communities</h3>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="/" style="background:#0B2545;color:#FFFFFF;border-radius:8px;padding:12px 16px;text-decoration:none;font-weight:700;font-size:14.5px;">&larr; Amarillo Roofing Home</a>
      $sibLinks
    </div>
  </div>
  $(New-DisclaimerHtml "$($cfg.city), $($cfg.county), and the surrounding Texas Panhandle")
</div>
"@
    $sec1720 = New-Container @((New-Html $b1720)) "#F8FAFC" "52" "60" $true

    return @($sec01, $sec03, $sec0405, $sec0607, $sec0812, $sec1720)
}

$locConfigs = @(
    @{
        file = "loc_bushland.json"
        slug = "bushland-tx-roofing"
        city = "Bushland"
        zip = "79012"
        county = "Potter County"
        corridor = "Interstate 40 West &amp; FM 2381"
        badge = "BUSHLAND TX (79012) ACREAGE &amp; RANCH ROOFING"
        h1 = "Roofing Contractor in Bushland, TX: Roof Repair &amp; Replacement"
        subhead = "24/7 emergency leak tarping, Class 4 impact shingles, and 24-gauge metal roofs engineered for Bushland&#39;s open-plains wind shear."
        heroIntro = "Amarillo Roofing Contractor connects property owners across Bushland (ZIP 79012) with experienced local residential, ranch, and workshop roofing crews equipped for straight-line prairie gusts and severe dry-line hail."
        heroImg = "{{IMG_METAL}}"
        heroAlt = "Standing seam charcoal metal roof on a Bushland Texas ranch home on open plains"
        introHeading = "Reliable Roofing Systems for Bushland Acreage Homes, Barns &amp; Ranches"
        introBody = "<p>Situated roughly 10 miles west of Amarillo along Interstate 40 and Farm to Market Road 2381, Bushland properties sit across open High Plains prairie without hills or dense timberlines to buffer straight-line outflow winds. From custom stone residences in Bushland Springs and Quail Springs to detached metal shops and equestrian barns near Bushland High School, roofs in 79012 experience intense wind uplift and early dry-line supercell hail before storms enter Amarillo city limits.</p>"
        services = @(
            @{ title = "24/7 Emergency Leak &amp; Tarp Dispatch"; url = "/emergency-roof-repair/"; desc = "Immediate waterproof tarping for torn shingles and wind-lifted ranch outbuilding panels along I-40 West." }
            @{ title = "Class 4 Residential Roof Replacement"; url = "/residential-roofing/"; desc = "UL 2218 Class 4 shingles and hidden-clip standing seam steel roofs unlocking TDI-542 Texas insurance discounts." }
            @{ title = "Hail &amp; Storm Claim Documentation"; url = "/storm-damage-roofing/"; desc = "Free 21-point photo test-square audits and legal Texas HB 2102 insurance documentation." }
            @{ title = "Seamless Gutters &amp; Barn Drainage"; url = "/gutter-installation/"; desc = "Custom 6-inch seamless aluminum gutters protecting multi-acre concrete slabs from clay soil shifting." }
        )
        painPoints = @(
            "<strong>Unobstructed Prairie Wind Shear:</strong> Flat acreage parcels around FM 2381 expose roof eaves to 60–80 mph gusts that break cheap shingle adhesive seals.",
            "<strong>Dry-Line Hail Corridor:</strong> Western Potter County is often the first ground-zero zone where spring supercells drop golf-ball hail (1.75 in.+).",
            "<strong>Detached Ranch Workshops &amp; RV Garages:</strong> Broad low-slope metal shops often suffer backed-out rubber washers and ridge cap leaks requiring standing seam or silicone coating retrofits."
        )
        altImg = "{{IMG_HAIL}}"
        altAlt = "Free 21-point hail damage inspection on Bushland TX roof"
        materialTitle = "Class 4 Impact Shingles &amp; 24-Gauge Metal for Bushland Homes"
        materialBody = "<p>Because standard 3-tab shingles routinely fail after one or two Bushland hail seasons, upgrading to <strong>UL 2218 Class 4 shingles</strong> or <strong>24-gauge standing seam steel</strong> delivers superior storm survivability and qualifies Texas homeowners for 15%–25% annual insurance discounts via TDI Form TDI-542.</p>"
        neighborhoods = @(
            "<strong>Subdivisions:</strong> Bushland Springs, Quail Springs, Coyote Run, Highland Park, and custom acreage along Bushland Road.",
            "<strong>School Corridors:</strong> Homes around Bushland High School, Middle School, and Elementary campus.",
            "<strong>Highway Frontage:</strong> Ranches, shops, and businesses along I-40 West, Historic Route 66, and FM 2381."
        )
        faqs = @(
            @{ q = "Who should I call for storm damage roof repair in Bushland, TX?"; a = "Call Amarillo Roofing Contractor at (806) 699-8464 to connect with insured local roofing professionals serving Bushland (79012). Dispatched crews handle 24/7 emergency tarping, free 21-point photographic inspections, and HB 2102 compliant claim scopes." }
            @{ q = "Is standing seam metal roofing worth it for Bushland ranches and shops?"; a = "Yes. 24-gauge standing seam metal resists 140+ mph open-plains winds, features concealed fasteners that never back out from thermal expansion, carries a Class A fire rating, and lasts 50+ years with minimal upkeep." }
            @{ q = "How quickly can emergency roof tarping reach Bushland from Amarillo?"; a = "Bushland is only a 12 to 15-minute drive west from Amarillo along I-40, allowing available storm dispatch crews to respond rapidly for urgent leak tarping and shingle blow-off stabilization." }
            @{ q = "Do Class 4 shingles lower homeowners insurance premiums in Bushland?"; a = "Yes. Installing UL 2218 Class 4 impact-resistant shingles or qualifying metal roofing entitles Bushland homeowners to apply for a 15% to 25% annual property insurance discount with major Texas carriers via Form TDI-542." }
        )
        siblings = @(
            @{ label = "24/7 Emergency Roofing"; url = "/emergency-roof-repair/" }
            @{ label = "Residential Roofing"; url = "/residential-roofing/" }
            @{ label = "Canyon TX Roofing"; url = "/canyon-tx-roofing/" }
            @{ label = "Storm Damage Audit"; url = "/storm-damage-roofing/" }
        )
    }
    @{
        file = "loc_canyon.json"
        slug = "canyon-tx-roofing"
        city = "Canyon"
        zip = "79015"
        county = "Randall County"
        corridor = "I-27 &amp; US-87 South"
        badge = "CANYON TX (79015) &amp; RANDALL COUNTY ROOFING"
        h1 = "Roofing Contractor in Canyon, TX: Roof Repair &amp; Hail Restoration"
        subhead = "Storm-resistant residential roofing, 24/7 emergency leak tarping, and free 21-point photo audits for Canyon &amp; Randall County properties."
        heroImg = "{{IMG_HERO}}"
        heroAlt = "Architectural shingle roof on a home in Canyon Texas"
        introHeading = "Engineered Roofing for Canyon Neighborhoods &amp; Palo Duro Wind Exposure"
        introBody = "<p>Home to West Texas A&amp;M University (WTAMU) and bordering the dramatic terrain drop of Palo Duro Canyon, Canyon (ZIP 79015) combines older brick homes near the historic town square with modern subdivisions expanding toward Soncy Road and Palisades. Strong up-canyon thermal gusts and severe Randall County hailstorms test pipe flashings, ridge caps, and shingle seals year-round.</p>"
        services = @(
            @{ title = "24/7 Emergency Leak Response"; url = "/emergency-roof-repair/"; desc = "Immediate tarping and urgent leak containment across Canyon and Randall County." }
            @{ title = "Class 4 Residential Roofs"; url = "/residential-roofing/"; desc = "High-wind 130 mph Class 4 shingles and residential metal roofs qualifying for TDI-542 discounts." }
            @{ title = "Hail Damage Restoration"; url = "/storm-damage-roofing/"; desc = "Free 21-point pre-claim inspections and itemized Texas HB 2102 insurance documentation." }
            @{ title = "Commercial &amp; Campus Flat Roofs"; url = "/commercial-roofing/"; desc = "TPO, EPDM, and silicone roof coatings for retail storefronts along 4th Avenue and US-87." }
        )
        painPoints = @(
            "<strong>Canyon &amp; Rim Updraft Gusts:</strong> Properties toward Palo Duro Canyon and Country Club Road experience turbulent localized wind eddies that lift improperly nailed ridge caps and drip edges.",
            "<strong>Older Downtown &amp; WTAMU Housing Stock:</strong> Historic Canyon homes and student rentals often hide aging plank decking or weathered neoprene plumbing boots that leak silently.",
            "<strong>Randall County Hail Swaths:</strong> South-moving dry-line supercells regularly sweep between Canyon and Happy, fracturing shingle fiberglass mats."
        )
        altImg = "{{IMG_SHINGLES}}"
        altAlt = "Class 4 impact-resistant shingle installation in Canyon TX"
        materialTitle = "Protecting Canyon Investments With Impact-Rated Roof Assemblies"
        materialBody = "<p>Whether safeguarding a single-family home near Hunsley Hills or multi-family student housing near WTAMU, upgrading to <strong>synthetic underlayment + ice-and-water valley shield + UL 2218 Class 4 shingles</strong> eliminates recurring wind blow-offs and minimizes out-of-pocket repairs over time.</p>"
        neighborhoods = @(
            "<strong>Central Canyon &amp; WTAMU:</strong> Town Square, 4th Avenue corridor, Buffalo Stadium area, and historic university blocks.",
            "<strong>Subdivisions &amp; Acreage:</strong> Hunsley Hills, Timbercreek Canyon, Palisades, Lake Tanglewood perimeter, and Soncy Road/FM 2590.",
            "<strong>Highway Corridors:</strong> Properties along I-27, US Highway 60, and US Highway 87."
        )
        faqs = @(
            @{ q = "How quickly can a roofer inspect hail damage in Canyon, TX?"; a = "Because Canyon is just 18 miles south of Amarillo via I-27, local inspection crews typically schedule free 21-point photographic roof audits within 24 hours—and dispatch faster for active leaks." }
            @{ q = "Do Canyon rental properties and student homes qualify for Class 4 roofs?"; a = "Yes. Multi-family duplexes and rental homes near WTAMU benefit enormously from Class 4 shingles or metal roofing, cutting maintenance calls and reducing landlord property insurance costs." }
            @{ q = "Does Timbercreek Canyon or Palo Duro acreage need special metal roofing specs?"; a = "Homes nestled along canyon rims face intense localized wind gusts and brush-fire exposure; Class A fire-rated 24-gauge standing seam metal or Class 4 architectural shingles with 6-nail fastening are ideal." }
            @{ q = "Are Canyon roofers required to follow Texas HB 2102 deductible rules?"; a = "Yes. Texas HB 2102 applies statewide across Randall County. All reputable roofing partners provide verified invoicing and strictly avoid illegal deductible absorption or rebates." }
        )
        siblings = @(
            @{ label = "24/7 Emergency Roofing"; url = "/emergency-roof-repair/" }
            @{ label = "Storm Damage Audit"; url = "/storm-damage-roofing/" }
            @{ label = "Bushland TX Roofing"; url = "/bushland-tx-roofing/" }
            @{ label = "Hereford TX Roofing"; url = "/hereford-tx/" }
        )
    }
    @{
        file = "loc_hereford.json"
        slug = "hereford-tx"
        city = "Hereford"
        zip = "79045"
        county = "Deaf Smith County"
        corridor = "US Highway 60 &amp; US-385"
        badge = "HEREFORD TX (79045) RESIDENTIAL &amp; AG ROOFING"
        h1 = "Roofing Contractor in Hereford, TX: Residential &amp; Commercial Roofs"
        subhead = "Storm restoration, Class 4 home roof replacements, agricultural metal buildings, and commercial TPO systems across Deaf Smith County."
        heroImg = "{{IMG_TPO}}"
        heroAlt = "Commercial TPO flat roof and warehouse protection in Hereford TX"
        introHeading = "Dependable Roofing Services for Hereford Homes, Businesses &amp; Ag Operations"
        introBody = "<p>Serving the &#39;Beef Capital of the World&#39; across Deaf Smith County (ZIP 79045), Hereford properties face heavy open-plains windstorms along US-60 and US-385, alkaline dust buildup, and severe southwest Panhandle hail. From residential neighborhoods around Tierra Blanca Creek and West Park to large agricultural feedlot offices, metal grain barns, and downtown retail flat roofs, we connect you with crews equipped for both residential and industrial scopes.</p>"
        services = @(
            @{ title = "24/7 Emergency Leak &amp; Tarp Dispatch"; url = "/emergency-roof-repair/"; desc = "Rapid emergency tarping and storm blow-off stabilization across Hereford and Deaf Smith County." }
            @{ title = "Residential Class 4 Replacement"; url = "/residential-roofing/"; desc = "Impact-rated dimensional shingles and standing seam metal for Hereford family homes." }
            @{ title = "Commercial &amp; Ag Flat Roofs"; url = "/commercial-roofing/"; desc = "Heat-welded TPO membranes, silicone coatings, and steel barn retrofits along US-60." }
            @{ title = "Hail &amp; Storm Insurance Claims"; url = "/storm-damage-roofing/"; desc = "Free 21-point photographic test-square documentation before calling your insurance adjuster." }
        )
        painPoints = @(
            "<strong>Unbroken Southwest Wind Fetch:</strong> Storms pushing northeast up the US-60 corridor strike Hereford with full unbuffered prairie velocity.",
            "<strong>Agricultural &amp; Industrial Roof Coatings:</strong> Low-slope steel sheds and feed-mill warehouses often suffer seam rust and fastener pull-out requiring elastomeric silicone restoration.",
            "<strong>Severe Granule Erosion &amp; UV Cracking:</strong> Summer heat paired with blowing Panhandle grit rapidly ages thin architectural shingles."
        )
        altImg = "{{IMG_METAL}}"
        altAlt = "Metal roof installation suitable for Hereford agricultural and ranch properties"
        materialTitle = "Metal Retrofits, TPO Membranes &amp; Class 4 Shingles in Hereford"
        materialBody = "<p>For residential roofs in Hereford, <strong>UL 2218 Class 4 shingles</strong> provide crucial hail defense and annual TDI-542 insurance savings. For commercial shops and agricultural warehouses, high-solids <strong>silicone roof coatings</strong> or <strong>60-mil TPO overlays</strong> seal aging metal seams without shutting down daily facility operations.</p>"
        neighborhoods = @(
            "<strong>Hereford Residential Areas:</strong> Tierra Blanca Park neighborhoods, Avenue H &amp; 15th Street residential blocks, and Suggs Acres.",
            "<strong>Commercial &amp; Ag Corridors:</strong> US Highway 60 (West 1st Street), US-385, Industrial Park, and feedlot/dairy operations across Deaf Smith County.",
            "<strong>Nearby Communities:</strong> Dawn, Umbarger, Dimmitt, and Friona highway routes."
        )
        faqs = @(
            @{ q = "Do Hereford roofers handle large agricultural steel barns and warehouses?"; a = "Yes. Our network connects Deaf Smith County owners with commercial crews experienced in flute-fill TPO overlays, silicone elastomeric metal coatings, and industrial skylight/seam sealing." }
            @{ q = "Can I get a free 21-point hail inspection in Hereford, TX (79045)?"; a = "Yes. Property owners across Hereford can request a completely free, no-obligation photographic roof and gutter inspection before opening a storm insurance claim." }
            @{ q = "What shingles survive Hereford hailstorms best?"; a = "UL 2218 Class 4 impact-resistant SBS modified shingles withstand 2-inch steel ball testing and 130 mph winds far better than standard asphalt shingles, while earning 15%–25% Texas insurance credits." }
            @{ q = "Do you serve emergency roof leaks in Deaf Smith County?"; a = "Yes. Call (806) 699-8464 anytime for 24/7 emergency dispatch and temporary storm tarping across Hereford and surrounding farms." }
        )
        siblings = @(
            @{ label = "Commercial Flat Roofing"; url = "/commercial-roofing/" }
            @{ label = "24/7 Emergency Roofing"; url = "/emergency-roof-repair/" }
            @{ label = "Canyon TX Roofing"; url = "/canyon-tx-roofing/" }
            @{ label = "Hail Claim Guide"; url = "/2026/09/27/hail-damage-roof-repair-amarillo-guide/" }
        )
    }
    @{
        file = "loc_borger.json"
        slug = "borger-tx-roofing"
        city = "Borger"
        zip = "79007"
        county = "Hutchinson County"
        corridor = "SH-136 &amp; SH-207"
        badge = "BORGER TX (79007) &amp; HUTCHINSON COUNTY ROOFING"
        h1 = "Roofing Contractor in Borger, TX: Residential &amp; Commercial Services"
        subhead = "Storm damage restoration, Class 4 shingle replacements, commercial TPO systems, and 24/7 leak repair serving Borger &amp; Hutchinson County."
        heroImg = "{{IMG_CRAFT}}"
        heroAlt = "Roofers installing synthetic underlayment and metal flashing in Borger TX"
        introHeading = "Trusted Roofing Solutions for Borger Homes &amp; Industrial Facilities"
        introBody = "<p>Located in Hutchinson County near the Canadian River breaks and Lake Meredith, Borger (ZIP 79007) experiences intense canyon wind turbulence, rapid winter freeze-thaw cycles, and severe hailstorms moving northeast off the Caprock. From established homes near Bunavista, Coronado Circle, and Frank Phillips College to industrial support buildings along Cedar Street and Highway 136, local properties require durable fastening and watertight flashing.</p>"
        services = @(
            @{ title = "24/7 Emergency Leak &amp; Tarp Dispatch"; url = "/emergency-roof-repair/"; desc = "Immediate waterproof tarping for sudden rain leaks and wind-torn ridge caps in 79007." }
            @{ title = "Class 4 Residential Roofs"; url = "/residential-roofing/"; desc = "Complete tear-offs, decking upgrades, and Class 4 impact shingles built for Panhandle winds." }
            @{ title = "Commercial Flat &amp; Industrial Roofs"; url = "/commercial-roofing/"; desc = "Heat-welded TPO, EPDM, and silicone coatings for petrochemical support shops and retail blocks." }
            @{ title = "Seamless Gutters &amp; Exterior Siding"; url = "/gutter-installation/"; desc = "Heavy-duty 6-inch seamless gutters and hail-resistant fiber-cement siding installations." }
        )
        painPoints = @(
            "<strong>Canadian River Breaks Wind Turbulence:</strong> Shifting canyon topography accelerates localized wind shear across Bunavista and lakeside neighborhoods.",
            "<strong>Freeze-Thaw Decking &amp; Flashing Stress:</strong> Sharp winter freezes followed by bright afternoon sun expand and crack brittle rubber plumbing boots and chimney caulk.",
            "<strong>Industrial &amp; Commercial Parapet Wear:</strong> Flat commercial roofs along Borger&#39;s retail and industrial corridors require chemical-resistant and heat-welded seam integrity."
        )
        altImg = "{{IMG_SHINGLES}}"
        altAlt = "High-wind Class 4 shingle installation for Borger TX homeowners"
        materialTitle = "High-Wind &amp; Freeze-Thaw Ready Roofs for Hutchinson County"
        materialBody = "<p>Pairing <strong>breathable synthetic underlayment</strong>, <strong>aluminum drip edge</strong>, and <strong>high-wind 6-nail Class 4 shingles</strong> ensures Borger homes stay watertight through both spring hailstorms and icy North Panhandle winter cold fronts—all while qualifying for Texas TDI-542 insurance savings.</p>"
        neighborhoods = @(
            "<strong>Borger Neighborhoods:</strong> Bunavista, Coronado Circle, Country Club Hills, Huber Park, and homes around Frank Phillips College.",
            "<strong>Commercial &amp; Industrial Corridors:</strong> Main Street, Cedar Street, State Highway 136, and State Highway 207.",
            "<strong>Nearby Hutchinson County:</strong> Fritch (Lake Meredith), Stinnett, Phillips, and Sanford."
        )
        faqs = @(
            @{ q = "Do roofing crews in your network serve Fritch and Stinnett as well as Borger?"; a = "Yes. Dispatched crews cover Borger (79007), Fritch near Lake Meredith, Stinnett, and surrounding Hutchinson County communities along SH-136 and SH-207." }
            @{ q = "What causes roof leaks around chimney and vent pipes in older Borger homes?"; a = "Extreme Panhandle temperature drops dry out and crack rubber neoprene pipe boots within 8 to 10 years, while wind vibrations loosen older chimney counter-flashing. Replacing boots with lifetime silicone-sleeved flashings permanently solves these leaks." }
            @{ q = "Are free hail damage roof inspections available in Borger, TX?"; a = "Yes. Call (806) 699-8464 to schedule a completely free 21-point photographic roof inspection in Borger before contacting your insurance carrier." }
            @{ q = "Can Borger commercial warehouses get flat roof coatings instead of full replacement?"; a = "If core testing confirms dry underlying insulation, fluid-applied silicone coatings can waterproof aging flat or metal warehouse roofs at a fraction of full tear-off cost." }
        )
        siblings = @(
            @{ label = "24/7 Emergency Roofing"; url = "/emergency-roof-repair/" }
            @{ label = "Commercial Flat Roofing"; url = "/commercial-roofing/" }
            @{ label = "Storm Damage Audit"; url = "/storm-damage-roofing/" }
            @{ label = "Exterior Siding"; url = "/siding/" }
        )
    }
)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
foreach ($cfg in $locConfigs) {
    $containers = New-LocationPageLayout $cfg
    $jsonStr = $containers | ConvertTo-Json -Depth 12
    $outFile = "e:\Documents\Downloads\Amarillo\v2_rebuild\$($cfg.file)"
    [System.IO.File]::WriteAllText($outFile, $jsonStr, $utf8NoBom)
    Write-Output "Generated $($cfg.file) ($($containers.Count) containers, $($jsonStr.Length) chars)"
}
