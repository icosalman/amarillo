# build_wave2_elementor.ps1 - Builds Wave 2 Pages 1-5 in Class 46 Elementor Flexbox JSON
. "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1"

$outDir = "e:\Documents\Downloads\Amarillo\v2_rebuild"

function New-Wave2PageLayout {
    param(
        [string]$BreadcrumbHtml,
        [string]$BadgeText,
        [string]$H1Text,
        [string]$HeroSub,
        [string]$HeroImg,
        [string]$HeroAlt,
        [string]$BlufHeading,
        [string]$BlufBody,
        [string]$TableHeading,
        [string]$TableHtml,
        [string]$BodyHeading,
        [string]$BodyHtml,
        [array]$Faqs,
        [string]$SiloLinksHtml,
        [string]$ServiceSelectDefault
    )

    $sections = New-Object System.Collections.ArrayList

    # 1. Hero 60/40
    $heroLeft = @"
<div style="font-size:13px;color:#CBD5E1;margin-bottom:10px;">$BreadcrumbHtml</div>
<div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid #EA580C;color:#FED7AA;font-size:12px;font-weight:700;padding:4px 10px;border-radius:999px;margin-bottom:12px;">$BadgeText</div>
<h1 style="font-size:34px;line-height:1.18;font-weight:800;color:#FFFFFF;margin:0 0 14px;">$H1Text</h1>
<p style="font-size:16.5px;line-height:1.6;color:#E2E8F0;margin:0 0 20px;">$HeroSub</p>
<div style="display:flex;flex-wrap:wrap;gap:12px;align-items:center;">
  <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:13px 22px;border-radius:8px;font-weight:800;font-size:15px;text-decoration:none;display:inline-block;">Call (806) 699-8464</a>
  <a href="#service-quote" style="background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.35);color:#FFFFFF;padding:13px 20px;border-radius:8px;font-weight:700;font-size:15px;text-decoration:none;display:inline-block;">Free 21-Point Inspection</a>
</div>
"@
    $heroRight = @"
<div style="border-radius:14px;overflow:hidden;border:2px solid rgba(255,255,255,0.18);box-shadow:0 16px 36px rgba(0,0,0,0.35);">
  <img src="$HeroImg" alt="$HeroAlt" width="800" height="450" style="width:100%;height:auto;display:block;" loading="eager" decoding="sync">
</div>
"@
    $heroCols = @(
        (New-Container -Elements @((New-Html $heroLeft)) -WidthPct 58 -Padding @{unit="px";top="10";right="18";bottom="10";left="0"}),
        (New-Container -Elements @((New-Html $heroRight)) -WidthPct 42 -Padding @{unit="px";top="10";right="0";bottom="10";left="10"})
    )
    [void]$sections.Add((New-Container -Elements $heroCols -Direction "row" -BgColor "#0B2545" -Padding @{unit="px";top="44";right="20";bottom="44";left="20"}))

    # 2. Trust Strip
    [void]$sections.Add((New-Container -Elements @((New-Html (New-TrustStripHtml))) -BgColor "#F8FAFC" -Padding @{unit="px";top="14";right="20";bottom="14";left="20"}))

    # 3. AEO BLUF Quick-Answer Box
    $blufHtml = @"
<div style="background:#FFF7ED;border-left:5px solid #EA580C;border-radius:10px;padding:20px 24px;box-shadow:0 4px 14px rgba(11,37,69,0.05);">
  <h2 style="font-size:21px;font-weight:800;color:#0B2545;margin:0 0 8px;">$BlufHeading</h2>
  <p style="font-size:15.5px;line-height:1.68;color:#1E293B;margin:0;">$BlufBody</p>
</div>
"@
    [void]$sections.Add((New-Container -Elements @((New-Html $blufHtml)) -Padding @{unit="px";top="28";right="20";bottom="12";left="20"}))

    # 4. Technical Comparison Table
    $tblBlock = @"
<h2 style="font-size:24px;font-weight:800;color:#0B2545;margin:0 0 14px;">$TableHeading</h2>
<div style="overflow-x:auto;border:1px solid #E2E8F0;border-radius:10px;background:#FFFFFF;">
  $TableHtml
</div>
"@
    [void]$sections.Add((New-Container -Elements @((New-Html $tblBlock)) -Padding @{unit="px";top="16";right="20";bottom="18";left="20"}))

    # 5. Deep Local Body & Process
    $bodyBlock = @"
<h2 style="font-size:24px;font-weight:800;color:#0B2545;margin:0 0 12px;">$BodyHeading</h2>
<div style="font-size:15.5px;line-height:1.72;color:#334155;">$BodyHtml</div>
"@
    [void]$sections.Add((New-Container -Elements @((New-Html $bodyBlock)) -BgColor "#F8FAFC" -Padding @{unit="px";top="26";right="20";bottom="26";left="20"}))

    # 6. FAQs
    $faqHtml = @"
<h2 style="font-size:24px;font-weight:800;color:#0B2545;margin:0 0 16px;">Frequently Asked Questions</h2>
$(New-FaqAccordionHtml $Faqs)
"@
    [void]$sections.Add((New-Container -Elements @((New-Html $faqHtml)) -Padding @{unit="px";top="26";right="20";bottom="20";left="20"}))

    # 7. Reverse Silo Links + Sticky Quote Form + Mode B Disclaimer
    $quoteHtml = @"
<div id="service-quote" style="background:#0B2545;color:#FFFFFF;border-radius:14px;padding:28px 24px;margin-bottom:20px;">
  <h2 style="font-size:24px;font-weight:800;color:#FFFFFF;margin:0 0 8px;">Request Your Free 21-Point Amarillo Roof Inspection</h2>
  <p style="font-size:15px;color:#CBD5E1;margin:0 0 18px;">Zero-obligation photo documentation compliant with Texas HB 2102. Call <a href="tel:8066998464" style="color:#FDBA74;font-weight:800;text-decoration:none;">(806) 699-8464</a> or submit below:</p>
  <form class="arc-v2-form" data-arc-form="service" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px;">
    <input type="text" name="name" placeholder="Full Name *" required style="padding:12px;border-radius:8px;border:none;font-size:14.5px;">
    <input type="tel" name="phone" placeholder="Phone Number *" required style="padding:12px;border-radius:8px;border:none;font-size:14.5px;">
    <input type="text" name="zip" placeholder="Amarillo / Panhandle ZIP *" required style="padding:12px;border-radius:8px;border:none;font-size:14.5px;">
    <input type="hidden" name="service" value="$ServiceSelectDefault">
    <button type="submit" style="background:#EA580C;color:#FFFFFF;border:none;border-radius:8px;padding:12px 18px;font-weight:800;font-size:15px;cursor:pointer;">Request Free Audit</button>
  </form>
  <div class="arc-form-msg" style="margin-top:10px;font-size:14px;color:#FED7AA;"></div>
</div>
<div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:16px 20px;margin-bottom:16px;font-size:14.5px;color:#334155;">
  <strong style="color:#0B2545;">Related Amarillo Roofing Guides:</strong> $SiloLinksHtml
</div>
$(New-DisclaimerHtml)
"@
    [void]$sections.Add((New-Container -Elements @((New-Html $quoteHtml)) -Padding @{unit="px";top="12";right="20";bottom="34";left="20"}))

    return ($sections | ConvertTo-Json -Depth 20 -Compress)
}

# =========================================================
# P1: /residential-roofing/roof-replacement/
# =========================================================
$p1 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/residential-roofing/" style="color:#93C5FD;text-decoration:none;">Residential Roofing</a> &rsaquo; Roof Replacement' `
    -BadgeText 'FULL TEAR-OFF &bull; POTTER &amp; RANDALL COUNTIES' `
    -H1Text 'Full Roof Replacement in Amarillo, TX: Complete Tear-Off Systems' `
    -HeroSub 'Replace hail-bruised, wind-lifted, or 20-year-old roofs with complete deck-down tear-offs, synthetic underlayment, ice-and-water valley shields, and balanced ridge ventilation built for 3,600-foot Panhandle weather.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/amarillo-roofing-hero.jpg' `
    -HeroAlt 'New architectural shingle roof replacement on an Amarillo Texas brick ranch home' `
    -BlufHeading 'When Does an Amarillo Home Need Full Roof Replacement Instead of Repair?' `
    -BlufBody 'An Amarillo home needs full roof replacement when hail causes 8 to 10+ mat fractures per 10x10-foot test square, shingles exceed 15-20 years under 3,600-foot UV degradation, or brittle tabs fail repairability testing. A complete tear-off replaces compromised felt, valley metal, and pipe boots down to the OSB decking.' `
    -TableHeading 'Amarillo Roof Replacement System Comparison' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Roofing System</th><th style="padding:12px;">Hail Rating</th><th style="padding:12px;">Wind Uplift</th><th style="padding:12px;">Typical Lifespan</th><th style="padding:12px;">TDI-542 Credit</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">UL 2218 Class 4 SBS Shingles</td><td style="padding:12px;">Class 4 (2&quot; Steel Ball)</td><td style="padding:12px;">130 mph (6-nail)</td><td style="padding:12px;">25-30+ yrs</td><td style="padding:12px;">15%-25% Eligible</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">24-Ga Standing Seam Metal</td><td style="padding:12px;">Class 4 (Galvalume)</td><td style="padding:12px;">140+ mph Concealed Clip</td><td style="padding:12px;">40-50+ yrs</td><td style="padding:12px;">Policy Dependent</td></tr><tr><td style="padding:12px;font-weight:700;">Standard Architectural Shingles</td><td style="padding:12px;">Class 2-3</td><td style="padding:12px;">110-130 mph</td><td style="padding:12px;">15-18 yrs in TX</td><td style="padding:12px;">Not Eligible</td></tr></tbody></table>' `
    -BodyHeading 'What a Code-Compliant Amarillo Tear-Off Includes' `
    -BodyHtml '<p>Overlaying new shingles over old hail-damaged layers traps summer attic heat and hides rotted OSB decking. Our referred Amarillo crews perform full tear-offs down to the wood deck, replace soft sheathing, install metal drip edge along eaves and rakes, lay breathable synthetic underlayment, seal valleys, upgrade elastomeric or lead pipe boots, and complete a magnetic nail sweep across driveways and lawns.</p>' `
    -Faqs @(
        @{ q="How long does a residential roof replacement take in Amarillo?"; a="Most single-family homes in Amarillo (1,800 to 2,800 sq ft) are torn off, dried in, and completed in 1 to 2 days, weather permitting, including full magnetic nail cleanup." },
        @{ q="Do I need a City of Amarillo permit for a full roof replacement?"; a="Yes, full structural roof replacements in Amarillo require municipal permitting and adherence to International Residential Code (IRC) wind and drip-edge standards." },
        @{ q="Can a contractor waive my Texas roof replacement deductible?"; a="No. Under Texas House Bill 2102 (Insurance Code Ch. 707), waiving, absorbing, or rebating an insurance deductible is illegal in Texas." },
        @{ q="Should I upgrade to Class 4 shingles during replacement?"; a="Yes, upgrading to UL 2218 Class 4 SBS-modified shingles frequently qualifies Amarillo homeowners for 15%-25% annual TDI-542 wind/hail insurance premium discounts." }
    ) `
    -SiloLinksHtml '<a href="/residential-roofing/" style="color:#EA580C;font-weight:700;">Residential Roofing Hub</a> &bull; <a href="/residential-roofing/class-4-impact-shingles/" style="color:#0B2545;">Class 4 Impact Shingles</a> &bull; <a href="/residential-roofing/metal-roofing/" style="color:#0B2545;">Standing Seam Metal</a> &bull; <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="color:#0B2545;">Free 21-Point Inspection</a>' `
    -ServiceSelectDefault 'Full Roof Replacement'

[System.IO.File]::WriteAllText("$outDir\wave2_p1.json", $p1, [System.Text.Encoding]::UTF8)

# =========================================================
# P2: /storm-damage-roofing/hail-damage-roof-repair/
# =========================================================
$p2 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/storm-damage-roofing/" style="color:#93C5FD;text-decoration:none;">Storm &amp; Hail</a> &rsaquo; Hail Damage Roof Repair' `
    -BadgeText 'PANHANDLE HAIL ALLEY &bull; HB 2102 COMPLIANT' `
    -H1Text 'Hail Damage Roof Repair in Amarillo, TX: Test-Square Restoration' `
    -HeroSub 'Identify true fiberglass mat fractures, soft-metal vent dents, and granule loss after Amarillo hailstorms before filing a claim or signing a scope.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/hail-damage-roof-inspection-amarillo.jpg' `
    -HeroAlt 'Roofing inspector chalking a 10x10 hail damage test square on an Amarillo roof' `
    -BlufHeading 'How Is Hail Damage Verified on an Amarillo Roof?' `
    -BlufBody 'Hail damage in Amarillo is verified by chalking 10x10-foot (100 sq ft) test squares on all four compass slopes, checking for 8-10+ bruised mat fractures per square, and photographing collateral dents on soft-metal box vents, HVAC condenser fins, and 6-inch seamless gutters.' `
    -TableHeading 'True Hail Bruising vs. Non-Storm Blistering' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Inspection Indicator</th><th style="padding:12px;">True Hail Impact</th><th style="padding:12px;">Thermal Blistering / Wear</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Fiberglass Mat Feel</td><td style="padding:12px;">Soft, crushed dimple under thumb pressure</td><td style="padding:12px;">Hard, rigid mat underneath popped bubble</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Pattern</td><td style="padding:12px;">Random directional hits on windward slopes</td><td style="padding:12px;">Uniform across sun-baked south/west slopes</td></tr><tr><td style="padding:12px;font-weight:700;">Collateral Proof</td><td style="padding:12px;">Dented box vents, screens, HVAC fins, gutters</td><td style="padding:12px;">No soft-metal spatter or dents</td></tr></tbody></table>' `
    -BodyHeading 'Why Pre-Claim Photo Documentation Protects Homeowners' `
    -BodyHtml '<p>Calling your insurer before confirming qualifying hail hits can leave a zero-payout inquiry on your CLUE loss history. Our referred Amarillo inspectors document every slope, ridge cap, and soft-metal fixture first—and if damage qualifies, provide clean, HB 2102 compliant documentation for your adjuster.</p>' `
    -Faqs @(
        @{ q="What size hail damages asphalt shingles in Amarillo?"; a="Hailstones 1 inch (quarter-sized) and larger—especially when driven by 50-70 mph Panhandle winds—regularly fracture standard asphalt shingle mats." },
        @{ q="How long do I have to file a Texas hail roof claim?"; a="Most Texas homeowner policies require notice within 365 days (1 year) of the storm date, though prompt inspection prevents secondary attic leaks." },
        @{ q="Does hail damage always require a full replacement?"; a="Not always. Localized soft-metal vent or ridge cap damage can often be repaired cleanly without triggering a full deductible claim." }
    ) `
    -SiloLinksHtml '<a href="/storm-damage-roofing/" style="color:#EA580C;font-weight:700;">Storm &amp; Hail Hub</a> &bull; <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="color:#0B2545;">Free 21-Point Hail Inspection</a> &bull; <a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/" style="color:#0B2545;">Complete Amarillo Hail Claim Guide</a>' `
    -ServiceSelectDefault 'Hail Damage Roof Repair'

[System.IO.File]::WriteAllText("$outDir\wave2_p2.json", $p2, [System.Text.Encoding]::UTF8)

# =========================================================
# P3: /storm-damage-roofing/wind-damage-roof-repair/
# =========================================================
$p3 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/storm-damage-roofing/" style="color:#93C5FD;text-decoration:none;">Storm &amp; Hail</a> &rsaquo; Wind Damage Roof Repair' `
    -BadgeText '60-80 MPH DRY-LINE GUSTS &bull; AMARILLO TX' `
    -H1Text 'Wind Damage Roof Repair in Amarillo, TX: Creased &amp; Uplifted Shingles' `
    -HeroSub 'Stop wind-lifted tabs, horizontal hinge creases, and broken factory seal strips caused by High Plains dry-line gusts before the next rainstorm.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_wind_damage_shingles.jpg' `
    -HeroAlt 'Wind damaged asphalt shingles with horizontal crease lines and lifted tabs in Amarillo TX' `
    -BlufHeading 'How Do You Spot Wind Damage on an Amarillo Roof?' `
    -BlufBody 'Wind damage appears as horizontal crease lines across the top of shingle tabs, missing shingles along windward eaves and rakes, or lifted tabs whose factory asphalt seal strips have delaminated in 60+ mph Panhandle gusts. Left unsealed, wind-driven rain penetrates directly under the deck.' `
    -TableHeading 'Amarillo Wind Damage Repair vs. Replacement Guide' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Wind Symptom</th><th style="padding:12px;">Typical Cause</th><th style="padding:12px;">Recommended Fix</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Isolated Missing Shingles</td><td style="padding:12px;">High-nailing or localized 60+ mph gust</td><td style="padding:12px;">Targeted shingle weave-in &amp; 6-nail reseal</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Widespread Horizontal Creasing</td><td style="padding:12px;">Repeated uplift bending brittle tabs</td><td style="padding:12px;">Slope or full replacement (fails brittle test)</td></tr><tr><td style="padding:12px;font-weight:700;">Lifted Rake / Eave Drip Edge</td><td style="padding:12px;">Missing starter strip or under-fastened metal</td><td style="padding:12px;">Re-fasten drip edge &amp; install starter course</td></tr></tbody></table>' `
    -BodyHeading 'Why 6-Nail High-Wind Fastening Matters in Amarillo' `
    -BodyHtml '<p>Standard 4-nail shingle installation frequently fails along Amarillo rakes and ridges during spring dry-line fronts. Our referred contractors use 6-nail ASTM D3161 Class F high-wind fastening patterns, dedicated starter strips along all eaves and rakes, and hand-tabbing where needed on steep pitches.</p>' `
    -Faqs @(
        @{ q="Are creased shingles covered by homeowner insurance in Texas?"; a="Yes, if horizontal creasing and broken seal strips are documented as storm wind damage and exceed your policy deductible, insurers commonly cover slope or full replacement." },
        @{ q="What is the brittle test for wind-damaged shingles?"; a="When attempting to lift an adjacent shingle to slide in a replacement tab, aged UV-baked shingles crack or tear—proving spot repair is not viable." },
        @{ q="How fast can crews tarp or repair active wind blow-offs?"; a="For active exposed decking, 24/7 emergency crews can dispatch for heavy-duty battened tarping within hours." }
    ) `
    -SiloLinksHtml '<a href="/storm-damage-roofing/" style="color:#EA580C;font-weight:700;">Storm &amp; Hail Hub</a> &bull; <a href="/emergency-roof-repair/roof-tarping/" style="color:#0B2545;">24/7 Emergency Tarping</a> &bull; <a href="/residential-roofing/class-4-impact-shingles/" style="color:#0B2545;">130 MPH Class 4 Shingles</a>' `
    -ServiceSelectDefault 'Wind Damage Roof Repair'

[System.IO.File]::WriteAllText("$outDir\wave2_p3.json", $p3, [System.Text.Encoding]::UTF8)

# =========================================================
# P4: /storm-damage-roofing/roof-insurance-claim-documentation/
# =========================================================
$p4 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/storm-damage-roofing/" style="color:#93C5FD;text-decoration:none;">Storm &amp; Hail</a> &rsaquo; Insurance Claim Documentation' `
    -BadgeText 'TEXAS HB 2102 &bull; INS. CODE CH. 707' `
    -H1Text 'Roof Insurance Claim Documentation in Amarillo, TX (HB 2102 Guide)' `
    -HeroSub 'Get clean 21-point photo audits, code-required upgrade lists, and transparent RCV/deductible documentation before your Texas adjuster inspection.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/hail-damage-roof-inspection-amarillo.jpg' `
    -HeroAlt 'Detailed photographic roof damage documentation for Texas HB 2102 compliance' `
    -BlufHeading 'What Documentation Do Texas Insurers Require for Hail Roof Claims?' `
    -BlufBody 'Texas insurers require time-stamped overview and close-up photos of chalked 10x10 test squares, soft-metal collateral dents, municipal IRC code-required items (drip edge, ice-and-water valley shield), and under Texas HB 2102, written proof of full deductible payment before releasing Recoverable Depreciation (RCV).' `
    -TableHeading 'Texas HB 2102 &amp; Claim Documentation Checklist' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Claim Stage</th><th style="padding:12px;">Homeowner Requirement</th><th style="padding:12px;">Texas Legal / Code Standard</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Pre-Claim Audit</td><td style="padding:12px;">21-point photo report confirming qualifying hits</td><td style="padding:12px;">Protects CLUE loss history</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Contract Signing</td><td style="padding:12px;">Itemized scope + full deductible responsibility</td><td style="padding:12px;">Texas HB 2102 / Ins. Code Ch. 707</td></tr><tr><td style="padding:12px;font-weight:700;">Final RCV Release</td><td style="padding:12px;">Completion photos + deductible payment proof</td><td style="padding:12px;">Required by carriers for RCV holdback</td></tr></tbody></table>' `
    -BodyHeading 'Transparent Documentation—Never Unauthorized Public Adjusting' `
    -BodyHtml '<p>We never offer illegal deductible waivers or act as unauthorized public adjusters. Instead, our referred Amarillo roofing specialists provide factual, high-resolution physical condition reports and local building-code documentation so you and your adjuster have accurate scope facts.</p>' `
    -Faqs @(
        @{ q="Is it illegal for a roofer to pay or waive my deductible in Texas?"; a="Yes. Since September 1, 2019, Texas House Bill 2102 makes it illegal for contractors to waive, absorb, rebate, or offset your insurance deductible." },
        @{ q="What is the difference between ACV and RCV on a roof claim?"; a="ACV (Actual Cash Value) is the depreciated payout issued first; RCV (Recoverable Depreciation) is the remaining balance released after repairs are completed and deductible payment is documented." },
        @{ q="Can I get a free photo audit before calling my insurance agent?"; a="Yes—request a zero-obligation 21-point inspection first so you know whether damage exceeds your deductible." }
    ) `
    -SiloLinksHtml '<a href="/storm-damage-roofing/" style="color:#EA580C;font-weight:700;">Storm &amp; Hail Hub</a> &bull; <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="color:#0B2545;">Free 21-Point Hail Inspection</a> &bull; <a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/" style="color:#0B2545;">Complete Amarillo Hail Claim Guide</a>' `
    -ServiceSelectDefault 'Insurance Claim Documentation'

[System.IO.File]::WriteAllText("$outDir\wave2_p4.json", $p4, [System.Text.Encoding]::UTF8)

# =========================================================
# P5: /commercial-roofing/epdm-rubber-roofing/
# =========================================================
$p5 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/commercial-roofing/" style="color:#93C5FD;text-decoration:none;">Commercial Roofing</a> &rsaquo; EPDM Rubber Roofing' `
    -BadgeText 'COMMERCIAL B2B &bull; I-40 &amp; I-27 CORRIDORS' `
    -H1Text 'EPDM Rubber Roof Repair &amp; Replacement in Amarillo, TX' `
    -HeroSub 'Stop commercial flat-roof seam shrinkage, parapet termination leaks, and UV membrane splitting on Amarillo warehouses, retail centers, and offices.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_epdm_rubber_roof.jpg' `
    -HeroAlt 'Commercial black EPDM rubber flat roof seam tape repair in Amarillo TX' `
    -BlufHeading 'How Long Do EPDM Rubber Roofs Last in Amarillo, Texas?' `
    -BlufBody 'A 0.060-mil reinforced EPDM rubber roof lasts 20 to 25+ years in Amarillo when seams, flashings, and parapet termination bars are maintained. Most flat-roof leaks on older EPDM buildings come from adhesive seam shrinkage or deteriorated pitch-pan seals rather than membrane failure.' `
    -TableHeading 'EPDM Repair vs. TPO / Silicone Recover Options' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Commercial Option</th><th style="padding:12px;">Best Use Case</th><th style="padding:12px;">Key Panhandle Benefit</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">EPDM Seam Tape &amp; Flashing Repair</td><td style="padding:12px;">Localized seam splits or curb leaks</td><td style="padding:12px;">Fastest low-cost leak containment</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Silicone Roof Coating Recover</td><td style="padding:12px;">Sound EPDM with &lt;25% wet insulation</td><td style="padding:12px;">Avoids tear-off + adds white UV reflectivity</td></tr><tr><td style="padding:12px;font-weight:700;">Full 60/80-Mil TPO Replacement</td><td style="padding:12px;">Saturated insulation or hail-torn EPDM</td><td style="padding:12px;">Hot-air welded seams &amp; R-30 polyiso</td></tr></tbody></table>' `
    -BodyHeading 'Solving Panhandle Thermal Shock on Rubber Membranes' `
    -BodyHtml '<p>Amarillo commercial roofs swing from below-freezing winter nights to 100&deg;F+ summer afternoons, causing older glue-seamed EPDM laps to pull apart. Our referred commercial crews clean, prime, and install cured EPDM seam tape, rebuild rooftop HVAC curb flashings, and perform moisture scans before recommending replacement.</p>' `
    -Faqs @(
        @{ q="Can a leaking EPDM roof be repaired instead of replaced?"; a="Yes—if an infrared moisture scan shows less than 25% saturated insulation, targeted seam tape repair or a silicone coating recover can extend roof life 10-20 years." },
        @{ q="Why do EPDM seams fail in West Texas?"; a="Extreme UV and freeze-thaw thermal expansion stress older liquid-adhesive seams and shrink rubber flashing around HVAC units and parapet walls." },
        @{ q="Do you inspect commercial flat roofs along I-40 and I-27?"; a="Yes, free commercial flat-roof assessments are available across Amarillo, Canyon, Dumas, and Pampa." }
    ) `
    -SiloLinksHtml '<a href="/commercial-roofing/" style="color:#EA580C;font-weight:700;">Commercial Roofing Hub</a> &bull; <a href="/commercial-roofing/tpo-flat-roofing/" style="color:#0B2545;">TPO Flat Roofing</a> &bull; <a href="/commercial-roofing/commercial-roof-coatings/" style="color:#0B2545;">Silicone Roof Coatings</a>' `
    -ServiceSelectDefault 'EPDM Rubber Roofing'

[System.IO.File]::WriteAllText("$outDir\wave2_p5.json", $p5, [System.Text.Encoding]::UTF8)

Write-Output "BUILT WAVE 2 PAGES 1-5"
