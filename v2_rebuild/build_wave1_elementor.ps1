# build_wave1_elementor.ps1
# Generates Class 46 20-Block Elementor JSON templates for Wave 1 Pages 1-5
# Zero wpautop breakage, AEO BLUF 40-60w callout boxes, GEO EAV comparison tables, Reverse Silo links

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

function New-Wave1ServicePageLayout($cfg) {
    $bcHtml = "<div style='font-size:13px;color:#94A3B8;margin:0 0 14px 0;'><a href='/' style='color:#CBD5E1;text-decoration:none;'>Home</a>"
    if ($cfg.parentSlug) {
        $bcHtml += " &rsaquo; <a href='/$($cfg.parentSlug)/' style='color:#CBD5E1;text-decoration:none;'>$($cfg.parentName)</a>"
    }
    $bcHtml += " &rsaquo; <span style='color:#FED7AA;'>$($cfg.shortName)</span></div>"

    # BLOCK 01: HERO (60/40 Image + Breadcrumb + Badge + H1 + Subhead + Intro + Dual CTAs)
    $b01 = @"
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:34px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
    $bcHtml
    <div style="display:inline-block;background:rgba(234,88,12,0.18);border:1px solid rgba(234,88,12,0.45);color:#FED7AA;font-size:12.5px;font-weight:700;padding:5px 12px;border-radius:999px;margin-bottom:12px;">$($cfg.badge)</div>
    <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,40px);font-weight:800;line-height:1.18;margin:0 0 14px 0;">$($cfg.h1)</h1>
    <p style="color:#F1F5F9;font-size:16.5px;line-height:1.6;margin:0 0 14px 0;font-weight:600;">$($cfg.subhead)</p>
    <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 22px 0;">$($cfg.heroIntro)</p>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:14px 22px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">&#9742; Call (806) 699-8464</a>
      <a href="#service-quote" style="background:#FFFFFF;color:#0B2545;padding:14px 22px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15.5px;">Free Inspection &rarr;</a>
    </div>
  </div>
  <div>
    <img src="$($cfg.heroImg)" alt="$($cfg.heroAlt)" width="800" height="533" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:14px;box-shadow:0 16px 36px rgba(0,0,0,0.35);display:block;">
  </div>
</div>
"@
    $sec01 = New-Container @((New-Html $b01)) "#0B2545" "44" "44" $true

    # BLOCK 03: TRUST BAR (4 equal Mode B cards)
    $sec03 = New-Container @((New-Html (New-TrustStripHtml $cfg.trustItems))) "#F1F5F9" "24" "24" $true

    # BLOCK 04: AEO BLUF QUESTION + 40-60w CALLOUT + ENTITY INTRO + BLOCK 05: SLIM QUOTE BAR
    $b0405 = @"
<div style="max-width:1180px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 14px 0;">$($cfg.introHeading)</h2>
  <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:18px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer:</strong> $($cfg.blufAnswer)</p>
  </div>
  <div style="color:#334155;font-size:15.5px;line-height:1.75;margin-bottom:26px;">$($cfg.introBody)</div>
  <div id="service-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;box-shadow:0 10px 28px rgba(11,37,69,0.14);">
    <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:14px;">
      <strong style="color:#FFFFFF;font-size:17.5px;">$($cfg.quoteTitle)</strong>
      <span style="color:#CBD5E1;font-size:13px;">Amarillo &bull; Canyon &bull; Bushland &bull; Pampa &bull; Free Assessment</span>
    </div>
    <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;align-items:center;">
      <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
      <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
      <input type="text" name="lead_area" placeholder="Amarillo Neighborhood or ZIP*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
      <input type="hidden" name="lead_service" value="$($cfg.serviceName)">
      <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Request Free Callback &rarr;</button>
    </form>
    <div class="arc-form-status" style="display:none;margin-top:10px;padding:10px;border-radius:8px;font-size:14px;font-weight:600;"></div>
  </div>
</div>
"@
    $sec0405 = New-Container @((New-Html $b0405)) "#FFFFFF" "48" "48" $true

    # BLOCK 06: WHAT IS INCLUDED + BLOCK 07: SERVICE TYPES / SCENARIOS
    $inclLis = ($cfg.included | ForEach-Object { "<li style='margin-bottom:8px;'><strong>&#10003;</strong> $_</li>" }) -join ""
    $typeCards = ($cfg.types | ForEach-Object {
        "<div style='background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;'><h3 style='color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;'>$($_.name)</h3><p style='color:#475569;font-size:14.5px;line-height:1.65;margin:0;'>$($_.desc)</p></div>"
    }) -join ""
    $b0607 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:10px;padding:22px 24px;margin-bottom:36px;">
    <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 12px 0;">What Is Included in Our $($cfg.shortName) Service</h2>
    <ul style="list-style:none;padding:0;margin:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:8px 24px;color:#1E293B;font-size:15px;line-height:1.6;">
      $inclLis
    </ul>
  </div>
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 18px 0;">$($cfg.typesHeading)</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(265px,1fr));gap:18px;">
    $typeCards
  </div>
</div>
"@
    $sec0607 = New-Container @((New-Html $b0607)) "#F8FAFC" "52" "52" $true

    # BLOCK 08 & 09: ALTERNATING IMAGE + AEO DEEP-DIVE SECTIONS
    $b0809 = @"
<div style="max-width:1180px;margin:0 auto;display:flex;flex-direction:column;gap:42px;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:32px;align-items:center;">
    <div>
      <img src="$($cfg.alt1Img)" alt="$($cfg.alt1Alt)" width="800" height="533" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:12px;box-shadow:0 10px 24px rgba(11,37,69,0.1);display:block;">
    </div>
    <div>
      <h2 style="color:#0B2545;font-size:24px;font-weight:800;margin:0 0 12px 0;">$($cfg.alt1Title)</h2>
      <div style="color:#334155;font-size:15.5px;line-height:1.7;">$($cfg.alt1Body)</div>
    </div>
  </div>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:32px;align-items:center;">
    <div>
      <h2 style="color:#0B2545;font-size:24px;font-weight:800;margin:0 0 12px 0;">$($cfg.alt2Title)</h2>
      <div style="color:#334155;font-size:15.5px;line-height:1.7;">$($cfg.alt2Body)</div>
    </div>
    <div>
      <img src="$($cfg.alt2Img)" alt="$($cfg.alt2Alt)" width="800" height="533" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:12px;box-shadow:0 10px 24px rgba(11,37,69,0.1);display:block;">
    </div>
  </div>
</div>
"@
    $sec0809 = New-Container @((New-Html $b0809)) "#FFFFFF" "56" "56" $true

    # BLOCK 10 (4 Steps) + BLOCK 11 (Warning Signs) + BLOCK 12 (Cost & Insurance Guide)
    $stepsHtml = ""
    $idx = 1
    foreach ($st in $cfg.steps) {
        $stepsHtml += "<div style='background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:18px;'><div style='color:#EA580C;font-weight:800;font-size:14px;margin-bottom:6px;'>STEP $idx</div><h3 style='color:#0B2545;font-size:17px;font-weight:700;margin:0 0 6px 0;'>$($st.title)</h3><p style='color:#475569;font-size:14px;line-height:1.55;margin:0;'>$($st.desc)</p></div>"
        $idx++
    }
    $sympLis = ($cfg.symptoms | ForEach-Object { "<li style='margin-bottom:8px;'>$_</li>" }) -join ""
    $costLis = ($cfg.costDrivers | ForEach-Object { "<li style='margin-bottom:8px;'>$_</li>" }) -join ""

    $b1012 = @"
<div style="max-width:1180px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,28px);font-weight:800;margin:0 0 18px 0;">How It Works: 4-Step $($cfg.shortName) Process</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:16px;margin-bottom:40px;">
    $stepsHtml
  </div>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:26px;">
    <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:24px;">
      <h2 style="color:#0B2545;font-size:21px;font-weight:800;margin:0 0 12px 0;">When to Book: Warning Signs to Watch For</h2>
      <ul style="padding-left:20px;color:#334155;font-size:14.5px;line-height:1.65;margin:0 0 14px 0;">
        $sympLis
      </ul>
      <div style="background:#FEF2F2;border-left:4px solid #DC2626;padding:12px 14px;border-radius:6px;color:#7F1D1D;font-size:14px;font-weight:600;">$($cfg.bookingTrigger)</div>
    </div>
    <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:24px;">
      <h2 style="color:#0B2545;font-size:21px;font-weight:800;margin:0 0 12px 0;">$($cfg.costHeading)</h2>
      <ul style="padding-left:20px;color:#334155;font-size:14.5px;line-height:1.65;margin:0 0 14px 0;">
        $costLis
      </ul>
      <div style="background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 14px;border-radius:6px;color:#1E3A8A;font-size:14px;font-weight:600;">$($cfg.costNote)</div>
    </div>
  </div>
</div>
"@
    $sec1012 = New-Container @((New-Html $b1012)) "#F1F5F9" "56" "56" $true

    # BLOCK 14 (Why Choose) + BLOCK 15 (GEO Spec Comparison Table) + BLOCK 16 (Local Pain Points)
    $whyLis = ($cfg.whyBullets | ForEach-Object { "<li style='margin-bottom:8px;'>&#10003; $_</li>" }) -join ""
    $thCells = ($cfg.compHeaders | ForEach-Object { "<th style='padding:14px 16px;'>$_</th>" }) -join ""
    $tableRows = ""
    $rIdx = 0
    foreach ($row in $cfg.compRows) {
        $bg = if ($rIdx % 2 -eq 0) { "#F8FAFC" } else { "#FFFFFF" }
        $tds = ""
        $cIdx = 0
        foreach ($cell in $row) {
            if ($cIdx -eq 0) { $tds += "<td style='padding:12px 16px;font-weight:700;color:#0B2545;'>$cell</td>" }
            elseif ($cIdx -eq 1) { $tds += "<td style='padding:12px 16px;color:#023E8A;font-weight:600;'>$cell</td>" }
            else { $tds += "<td style='padding:12px 16px;color:#475569;'>$cell</td>" }
            $cIdx++
        }
        $tableRows += "<tr style='background:$bg;border-bottom:1px solid #E2E8F0;'>$tds</tr>"
        $rIdx++
    }

    $b1416 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:28px;margin-bottom:40px;">
    <div>
      <h2 style="color:#0B2545;font-size:23px;font-weight:800;margin:0 0 12px 0;">Why Choose Our Amarillo Network</h2>
      <ul style="list-style:none;padding:0;margin:0;color:#334155;font-size:15px;line-height:1.7;">
        $whyLis
      </ul>
    </div>
    <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:12px;padding:24px;">
      <h2 style="color:#0B2545;font-size:23px;font-weight:800;margin:0 0 12px 0;">Local Amarillo Challenges &amp; Panhandle Factors</h2>
      <div style="color:#334155;font-size:15px;line-height:1.7;">$($cfg.localPain)</div>
    </div>
  </div>
  <h2 style="color:#0B2545;font-size:23px;font-weight:800;margin:0 0 14px 0;">$($cfg.compHeading)</h2>
  <div style="overflow-x:auto;border:1px solid #E2E8F0;border-radius:12px;">
    <table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;background:#FFFFFF;min-width:560px;">
      <thead><tr style="background:#0B2545;color:#FFFFFF;">$thCells</tr></thead>
      <tbody>$tableRows</tbody>
    </table>
  </div>
</div>
"@
    $sec1416 = New-Container @((New-Html $b1416)) "#FFFFFF" "56" "56" $true

    # BLOCK 17 (Areas) + BLOCK 18 (Mid CTA) + BLOCK 19 (5 FAQs) + BLOCK 20 (Reverse Silo) + Mode B Disclaimer
    $relLinks = ($cfg.related | ForEach-Object {
        "<a href='$($_.url)' style='background:#FFFFFF;border:1px solid #CBD5E1;border-radius:8px;padding:12px 16px;text-decoration:none;color:#023E8A;font-weight:700;font-size:14.5px;'>$($_.label) &rarr;</a>"
    }) -join ""

    $parentBtn = ""
    if ($cfg.parentSlug) {
        $parentBtn = "<a href='/$($cfg.parentSlug)/' style='background:#EA580C;color:#FFFFFF;border-radius:8px;padding:12px 16px;text-decoration:none;font-weight:700;font-size:14.5px;'>&uarr; $($cfg.parentName) Hub</a>"
    }

    $b1720 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="margin-bottom:32px;">
    <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 10px 0;">Amarillo Neighborhoods &amp; Texas Panhandle Coverage</h2>
    <p style="color:#334155;font-size:15px;line-height:1.7;margin:0;">
      Full service across <strong>Wolflin, Puckett, Olsen Park, Sleepy Hollow, The Colonies, Downtown Amarillo, Westgate</strong>, and regional hubs:
      <a href="/bushland-tx-roofing/" style="color:#023E8A;font-weight:600;">Bushland TX</a> &middot;
      <a href="/canyon-tx-roofing/" style="color:#023E8A;font-weight:600;">Canyon TX</a> &middot;
      <a href="/hereford-tx/" style="color:#023E8A;font-weight:600;">Hereford TX</a> &middot;
      <a href="/borger-tx-roofing/" style="color:#023E8A;font-weight:600;">Borger TX</a> &middot;
      <a href="/pampa-tx-roofing/" style="color:#023E8A;font-weight:600;">Pampa TX</a>.
    </p>
  </div>
  <div style="background:linear-gradient(135deg,#0B2545 0%,#023E8A 100%);border-radius:14px;padding:28px 26px;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:16px;margin-bottom:40px;">
    <div>
      <h2 style="color:#FFFFFF;font-size:22px;font-weight:800;margin:0 0 6px 0;">$($cfg.midCtaHeading)</h2>
      <p style="color:#E2E8F0;font-size:15px;margin:0;">24/7 Panhandle dispatch and free 21-point photographic roof evaluations across Amarillo.</p>
    </div>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">&#9742; Call (806) 699-8464</a>
      <a href="#service-quote" style="background:#FFFFFF;color:#0B2545;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">Get Free Quote</a>
    </div>
  </div>
  <h2 style="color:#0B2545;font-size:24px;font-weight:800;margin:0 0 18px 0;">Frequently Asked Questions: $($cfg.shortName) in Amarillo, TX</h2>
  $(New-FaqAccordionHtml $cfg.faqs)
  <div style="margin-top:36px;padding-top:28px;border-top:1px solid #E2E8F0;">
    <h3 style="color:#0B2545;font-size:19px;font-weight:800;margin:0 0 14px 0;">Related Roofing Services &amp; Pillar Hubs</h3>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="/" style="background:#0B2545;color:#FFFFFF;border-radius:8px;padding:12px 16px;text-decoration:none;font-weight:700;font-size:14.5px;">&larr; Amarillo Roofing Home</a>
      $parentBtn
      $relLinks
    </div>
  </div>
  $(New-DisclaimerHtml "Amarillo, Potter County, Randall County, and the Texas Panhandle")
</div>
"@
    $sec1720 = New-Container @((New-Html $b1720)) "#F8FAFC" "52" "60" $true

    return @($sec01, $sec03, $sec0405, $sec0607, $sec0809, $sec1012, $sec1416, $sec1720)
}

$imgBase = "https://amarilloroofingcontractor.com/wp-content/uploads/2026/11"

$wave1ConfigsP1to5 = @(
    # PAGE 1: /emergency-roof-repair/roof-tarping/
    @{
        file = "wave1_p1.json"; slug = "roof-tarping"; parentSlug = "emergency-roof-repair"; parentName = "24/7 Emergency Roofing"
        title = "Emergency Roof Tarping & Storm Cover in Amarillo, TX"
        badge = "24/7 STORM DISPATCH &bull; 2&ndash;4 HR RESPONSE"
        h1 = "Emergency Roof Tarping &amp; Storm Cover in Amarillo, TX"
        subhead = "Active storm damage? Heavy-duty 6-mil reinforced waterproof tarping installed within 2&ndash;4 hours across Amarillo &amp; Potter/Randall Counties."
        heroIntro = "When a Texas Panhandle dry-line storm tears off shingles or punctures your roof deck, every minute risks structural OSB saturation and ceiling collapse. Our network dispatches crews equipped with 6-mil reinforced poly tarps and 1x3 furring-strip battens to stop intrusion tonight."
        heroImg = "$imgBase/wave1_emergency_tarping_night.jpg"
        heroAlt = "Emergency waterproof roof tarping installation on storm-damaged Amarillo TX home at night"
        trustItems = @(
            @{ title = "2&ndash;4 Hr Emergency Dispatch"; sub = "Potter &amp; Randall County crews" }
            @{ title = "6-Mil Reinforced Poly Tarps"; sub = "1x3 furring-strip batten anchored" }
            @{ title = "Insurance-Reimbursable"; sub = "Itemized tarp invoice provided" }
            @{ title = "Texas HB 2102 Compliant"; sub = "Legal deductible handling only" }
        )
        introHeading = "What Is Emergency Roof Tarping in Amarillo, TX?"
        blufAnswer = "Emergency roof tarping is a temporary waterproofing service deployed immediately after wind or hail exposes your roof deck in Amarillo. Crews anchor 6-mil reinforced polyethylene tarps using 1x3 furring-strip battens and galvanized cap nails on 24-inch centers, stopping water intrusion for 15&ndash;45 days until permanent repairs are completed."
        introBody = "<p>Amarillo sits in NOAA&rsquo;s highest hail-frequency zone and experiences 60&ndash;80 mph straight-line outflow gusts during spring and summer thunderstorms. Exposed OSB sheathing absorbs water within hours, triggering insulation compression, rafter swelling, and mold colonization within 24&ndash;48 hours.</p><p>Standard Texas HO-3 and HO-5 insurance policies require policyholders to take reasonable steps to mitigate further damage after a storm. A battened waterproof tarp with timestamped documentation fulfills this legal duty before transitioning to <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>a free 21-point hail claim inspection</a>.</p>"
        quoteTitle = "Storm Blow Off Shingles Tonight? Request 24/7 Tarping Dispatch"
        serviceName = "Emergency Roof Tarping Amarillo TX"
        shortName = "Emergency Roof Tarping"
        included = @(
            "On-site structural roof breach &amp; safety triage",
            "6-mil woven-scrim reinforced waterproof poly tarp coverage",
            "1x3 wood furring-strip battening with 1.5&rdquo; galvanized cap nails",
            "Ridge-line and eave overhang anchorage built for 60+ mph winds",
            "Before-and-after timestamped photography for your adjuster",
            "Itemized emergency mitigation invoice (Texas HB 2102 compliant)"
        )
        typesHeading = "Emergency Tarping Scenarios We Stabilize Across Amarillo"
        types = @(
            @{ name = "Hail &amp; Straight-Line Wind Blow-Off"; desc = "Securing exposed OSB decking when 60&ndash;80 mph dry-line gusts rip tabs and ridge caps away from steep residential slopes." }
            @{ name = "Fallen Limb Deck Punctures"; desc = "Covering broken sheathing caused by cottonwood or elm limbs while assessing rafter and truss stability for permanent carpentry." }
            @{ name = "Shattered Skylight Containment"; desc = "Weatherproofing hail-cracked skylight domes and lifted curbs until permanent skylight flashing replacement can be scheduled." }
            @{ name = "Ridge &amp; Valley Breach Dry-In"; desc = "Anchoring ridge-crossing batten tarps over torn ridge vents or open W-metal valleys where rainfall volume concentrates heavily." }
        )
        alt1Img = "$imgBase/emergency-roof-tarping-amarillo.jpg"
        alt1Alt = "Professional batten-anchored blue waterproof roof tarp protecting residential shingles in Amarillo TX"
        alt1Title = "How Long Can an Emergency Roof Tarp Safely Stay in Place?"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> A professionally battened 6-mil reinforced tarp protects an Amarillo roof for 15 to 45 days&mdash;long enough for insurance adjuster inspection and permanent shingle delivery.</div><p>At Amarillo&rsquo;s 3,600-foot elevation, intense High Plains UV radiation breaks down unreinforced blue plastic tarps quickly. Simple stapled tarps regularly tear loose during the next Panhandle gust, turning minor wind damage into costly interior drywall collapse. Our crews screw or cap-nail 1x3 batten strips along seams and perimeter overhangs so the dry-in holds firm until permanent restoration.</p>"
        alt2Img = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        alt2Alt = "Roofing inspector documenting hail hits and test square damage for Texas insurance claim"
        alt2Title = "Does Homeowners Insurance Reimburse Emergency Tarping?"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Yes. Most Texas homeowners policies cover reasonable emergency mitigation expenses to prevent secondary interior water damage when supported by timestamped photos and an itemized invoice.</div><p>Under Texas HB 2102 (Insurance Code Chapter 707), emergency tarping is billed transparently as a mitigation line item&mdash;never wrapped into illegal deductible waivers. After stabilization, transition seamlessly to our <a href='/storm-damage-roofing/' style='color:#023E8A;font-weight:700;'>storm damage restoration hub</a> or <a href='/emergency-roof-repair/active-roof-leak-repair/' style='color:#023E8A;font-weight:700;'>same-day active leak repair</a>.</p>"
        steps = @(
            @{ title = "Call 24/7 Dispatch"; desc = "Call (806) 699-8464 and report exposed roof areas, active drips, and Amarillo ZIP code." }
            @{ title = "2&ndash;4 Hour Mobilization"; desc = "Dispatched crew arrives with harnesses, 6-mil poly tarps, 1x3 battens, and cap nails." }
            @{ title = "Battened Installation"; desc = "Tarp spans over the ridge to prevent water channeling underneath and locks down on 24&rdquo; centers." }
            @{ title = "Photo Log &amp; Scope"; desc = "Receive timestamped mitigation photos, itemized invoice, and permanent repair scheduling." }
        )
        symptoms = @(
            "Exposed OSB plywood or dark felt paper visible after wind blow-off",
            "Active rainwater dripping through light fixtures, vents, or drywall seams",
            "Missing hip or ridge cap shingles exposing the attic ridge slot",
            "Tree branch impact leaving a visible hole or sagging roof deck plane",
            "Hail-cracked skylight dome leaking into interior living spaces"
        )
        bookingTrigger = "Safety Warning: Never climb a wet or wind-swept roof with ladders during storm conditions. Place containment buckets inside and call (806) 699-8464."
        costHeading = "Emergency Roof Tarping Cost &amp; Coverage Factors"
        costDrivers = @(
            "Square footage of exposed roof breach and number of tarps required",
            "Roof pitch steepness (9/12+ requires full safety harness rigging)",
            "Two-story height &amp; complex valley/ridge anchorage perimeter",
            "Daytime vs. late-night storm dispatch timing",
            "Temporary OSB sheathing or ridge-vent patching included"
        )
        costNote = "Verified storm mitigation invoices and timestamped photo logs are formatted for Texas homeowners insurance reimbursement claims."
        whyBullets = @(
            "24/7 live phone intake routing directly to Amarillo storm crews",
            "1x3 wood batten anchorage built for 60+ mph Panhandle outflow winds",
            "Zero staple-only shortcuts that rip away within 24 hours",
            "Timestamped pre-repair proof preserving adjuster evidence",
            "Full Texas HB 2102 compliance &mdash; honest, itemized invoicing"
        )
        localPain = "<p>Wolflin, Puckett, Olsen Park, and exposed West Amarillo subdivisions take the full brunt of dry-line outflow boundaries sweeping off the High Plains. Unbattened hardware-store tarps become wind sails in under an hour, damaging neighboring vehicles and worsening ceiling collapse.</p>"
        compHeading = "DIY Stapled Plastic Tarp vs. Battened 6-Mil Emergency Roof Tarp"
        compHeaders = @("Protection Metric", "Professional 6-Mil Battened Tarp", "DIY Stapled Poly Sheet")
        compRows = @(
            @("Wind Uplift Resistance", "60&ndash;80 mph via 1x3 wood battens", "Fails under 35&ndash;45 mph gusts"),
            @("Ridge Seal Integrity", "Draped cleanly over ridge peak", "Water runs underneath top edge"),
            @("Material Strength", "6-mil+ woven-scrim polyethylene", "2&ndash;3 mil blue tarp tears easily"),
            @("Adjuster Proof", "Timestamped photos + itemized bill", "Risk of disputed secondary damage")
        )
        midCtaHeading = "Storm Exposure Tonight? Dispatch a Tarp Crew Now."
        faqs = @(
            @{ q = "How fast can emergency roof tarping be deployed in Amarillo?"; a = "Calling (806) 699-8464 connects you to our 24/7 Amarillo emergency dispatcher immediately. Depending on storm volume across Potter and Randall Counties, local tarp crews typically mobilize within 2 to 4 hours." }
            @{ q = "Will my Texas homeowners insurance reimburse emergency tarping costs?"; a = "Yes. Most Texas HO-3 and HO-5 policies include a duty-to-mitigate clause and reimburse reasonable emergency tarping costs when supported by an itemized mitigation invoice and timestamped photographs." }
            @{ q = "How long can a roof tarp safely remain on my Amarillo home?"; a = "A properly battened 6-mil reinforced polyethylene tarp is designed for temporary protection of 15 to 45 days while your insurance adjuster inspects and approves a permanent repair scope." }
            @{ q = "Can a roofer legally waive my insurance deductible in Texas for tarping?"; a = "No. Under Texas House Bill 2102 (Insurance Code Chapter 707), waiving, absorbing, or rebating any portion of a property insurance deductible is illegal. Emergency tarping is billed separately." }
            @{ q = "What type of tarp is used for Panhandle wind-uplift conditions?"; a = "Emergency crews use 6-mil minimum reinforced polyethylene tarps anchored with 1x3 furring-strip battens and 1.5-inch galvanized cap nails on 24-inch centers to resist 60-80 mph gusts." }
        )
        related = @(
            @{ url = "/emergency-roof-repair/active-roof-leak-repair/"; label = "Same-Day Active Leak Repair" }
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free 21-Point Hail Inspection" }
            @{ url = "/storm-damage-roofing/"; label = "Storm Damage Restoration" }
        )
    },

    # PAGE 2: /emergency-roof-repair/active-roof-leak-repair/
    @{
        file = "wave1_p2.json"; slug = "active-roof-leak-repair"; parentSlug = "emergency-roof-repair"; parentName = "24/7 Emergency Roofing"
        title = "Same-Day Active Roof Leak Repair in Amarillo, TX"
        badge = "ACTIVE WATER INTRUSION &bull; SAME-DAY CREW"
        h1 = "Same-Day Active Roof Leak Repair in Amarillo, TX"
        subhead = "Ceiling dripping or attic saturated right now? Same-day leak-stop crews trace water intrusion thermally and seal active breaches across Amarillo."
        heroIntro = "Every 24 hours of uncontained attic moisture saturates R-30 insulation, warps OSB roof decking, and triggers drywall collapse. Call (806) 699-8464 to dispatch emergency leak technicians equipped with thermal moisture cameras, EPDM pipe boots, elastomeric sealants, and interior containment kits."
        heroImg = "$imgBase/wave1_ceiling_leak_attic_inspection.jpg"
        heroAlt = "Roofer inspecting active pipe boot leak and water-stained OSB decking inside dark Amarillo TX attic"
        trustItems = @(
            @{ title = "Same-Day Dispatch"; sub = "2&ndash;6 hr Amarillo leak response" }
            @{ title = "Thermal Leak Tracing"; sub = "Pinpoints true entry vs. ceiling spot" }
            @{ title = "Interior Containment"; sub = "Protects drywall &amp; electrical" }
            @{ title = "Texas HB 2102 Compliant"; sub = "Transparent itemized invoicing" }
        )
        introHeading = "What Is Same-Day Active Roof Leak Repair in Amarillo?"
        blufAnswer = "Same-day active roof leak repair means an emergency roofing crew arrives within 2&ndash;6 hours in Amarillo to halt ongoing interior water intrusion using FLIR thermal moisture detection, immediate EPDM pipe boot swaps, flashing re-sealing, and temporary membrane patches&mdash;paired with interior plastic containment and HB 2102 documentation."
        introBody = "<p>Water rarely drips straight down from where a roof actually failed. Across pitched homes in Puckett, Sleepy Hollow, and Canyon Rim, rain travels 3 to 15 feet downhill along sloped rafters and ceiling trusses before bubbling interior drywall. Simply slapping roof cement onto a random shingle above the stain misses the true breach.</p><p>Dispatched leak specialists inspect both exterior penetrations and attic framing with infrared cameras, separating urgent one-visit fixes from structural <a href='/roof-leak-repair-amarillo/' style='color:#023E8A;font-weight:700;'>roof leak diagnostics</a> or <a href='/chimney-skylight-flashing-repair/' style='color:#023E8A;font-weight:700;'>chimney &amp; skylight flashing repair</a>.</p>"
        quoteTitle = "Active Ceiling Drip? Request Same-Day Emergency Leak-Stop"
        serviceName = "Same-Day Active Roof Leak Repair"
        shortName = "Same-Day Active Leak Repair"
        included = @(
            "Interior drywall &amp; attic moisture saturation assessment",
            "Thermal infrared moisture tracing from stain back to roof breach",
            "Emergency EPDM/thermoplastic plumbing pipe boot replacement",
            "Temporary elastomeric membrane &amp; storm flashing breach sealing",
            "Creased or missing shingle patch-in along windward slopes",
            "Timestamped diagnostic photos &amp; written permanent repair scope"
        )
        typesHeading = "High-Frequency Active Leak Failures We Fix Same-Day"
        types = @(
            @{ name = "Cracked Neoprene Pipe Boots"; desc = "High Plains UV radiation at 3,600 ft cracks standard rubber vent collars in 8&ndash;12 years, dumping vertical rain directly into bathrooms." }
            @{ name = "Lifted Valley &amp; Step Flashing"; desc = "Driving horizontal wind rain pushes water behind corroded W-valley pans or separated brick chimney counter-flashing seams." }
            @{ name = "Puncture &amp; Wind-Torn Shingles"; desc = "Exposed roofing nails, popped decking fasteners, and wind-ripped shingle tabs create pinhole leaks over attic rafters." }
            @{ name = "Broken Ridge Vents &amp; Turbines"; desc = "Hail-cracked plastic ridge vent baffles and unsealed exhaust turbine bases channel storm runoff right down hallway ceilings." }
        )
        alt1Img = "$imgBase/wave1_pipe_boot_leak_repair.jpg"
        alt1Alt = "Split black neoprene plumbing pipe boot leaking rainwater along attic 2x6 rafter"
        alt1Title = "How We Trace Hidden Roof Leaks Without Destructive Cutting"
        alt1Body = "<div style='background:#FEF2F2;border-left:4px solid #DC2626;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Roof intrusion points typically sit 3&ndash;15 feet uphill from interior ceiling rings. Thermal moisture meters spot 2&ndash;4&deg;F evaporative temperature drops in wet OSB and batt insulation without tearing out dry drywall.</div><p>By pairing attic moisture probing with exterior pipe boot and flashing testing, technicians isolate whether intrusion comes from a single failed neoprene boot or widespread hail-mat fractures requiring <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>full storm claim documentation</a>.</p>"
        alt2Img = "$imgBase/wave1_chimney_step_flashing_repair.jpg"
        alt2Alt = "Roofing technicians installing waterproof underlayment and galvanized metal flashing edge"
        alt2Title = "Does Texas Insurance Cover Emergency Active Leak Repairs?"
        alt2Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Sudden storm-caused leaks (wind blow-off, hail punctures, tree impacts) are typically covered under Texas HO-3/HO-5 dwelling &amp; mitigation coverage, whereas gradual wear leaks from 15-year-old boots fall under homeowner maintenance.</div><p>Crews cross-reference storm dates with NOAA Potter/Randall radar logs and supply itemized HB 2102 invoices so your adjuster distinguishes sudden peril damage cleanly.</p>"
        steps = @(
            @{ title = "24/7 Urgent Intake"; desc = "Call (806) 699-8464 to describe drip location, ceiling bulging, and storm timing." }
            @{ title = "Thermal + Attic Audit"; desc = "Crew scans attic OSB framing and traces moisture downhill back to exact penetration." }
            @{ title = "Immediate Waterproofing"; desc = "Replace failed pipe boots, seal flashing gaps, or patch torn shingles same day." }
            @{ title = "Drywall &amp; Scope Plan"; desc = "Get permanent repair scope if wider storm damage warrants insurance restoration." }
        )
        symptoms = @(
            "Active water dripping near recessed lighting, fans, or smoke detectors",
            "Sagging drywall ceiling paint blister or expanding brown water ring",
            "Damp musty attic odor or wet insulation spotted around vent stacks",
            "Water running down fireplace masonry or interior closet walls",
            "Intermittent ceiling drips triggered only during wind-driven east/west rains"
        )
        bookingTrigger = "Urgent Containment Tip: Place a large bucket under the center bulge, relocate furniture, and call (806) 699-8464 rather than climbing wet eaves."
        costHeading = "Same-Day Active Leak Repair Cost Drivers in Amarillo"
        costDrivers = @(
            "Localized boot/flashing replacement ($350&ndash;$850 avg) vs. multi-plane patches",
            "Emergency polymer membrane &amp; temporary tarp staging ($1,200&ndash;$3,500 complex)",
            "Saturated OSB plywood decking sheet replacement needs",
            "Two-story steep roof access &amp; fall-protection rigging",
            "Urgent same-day after-hours storm mobilization"
        )
        costNote = "Written itemized pricing delivered upfront. Covered storm-event mitigation invoices are formatted for adjuster reimbursement under HB 2102."
        whyBullets = @(
            "Same-day emergency mobilization across Amarillo, Canyon &amp; Bushland",
            "Thermal imaging traces uphill water paths accurately on the first visit",
            "Upgrades brittle neoprene boots to UV-stabilized EPDM/silicone sleeves",
            "Interior plastic containment protects flooring and electronics",
            "Seamless hand-off to <a href='/emergency-roof-repair/roof-tarping/' style='color:#023E8A;'>full roof tarping</a> if storm prevents patching"
        )
        localPain = "<p>Panhandle temperatures swing more than 100&deg;F between January freezes and July afternoons, pulling mortar counter-flashing loose and splitting rubber plumbing collars faster than in humid climates. Leaving a single boot leak unattended turns a $400 fix into a $6,000 mold and ceiling tear-out.</p>"
        compHeading = "Active Roof Leak Delay Timeline: Hours Elapsed vs. Interior Damage Cost"
        compHeaders = @("Time Elapsed", "Structural Impact Stage", "Typical Cost Escalation")
        compRows = @(
            @("0&ndash;4 Hours", "Localized OSB wetting &amp; boot breach", "Minimal ($350&ndash;$850 targeted fix)"),
            @("4&ndash;24 Hours", "Attic R-30 insulation saturation", "+$800&ndash;$2,400 added restoration"),
            @("24&ndash;48 Hours", "Mold spore colonization in drywall backing", "+$3,000&ndash;$8,000 remediation"),
            @("72+ Hours", "Drywall sag/collapse &amp; rafter staining", "+$8,000&ndash;$25,000+ rebuild")
        )
        midCtaHeading = "Stop Water Intrusion Today &mdash; Dispatch a Same-Day Crew."
        faqs = @(
            @{ q = "How quickly can a same-day roof leak crew arrive in Amarillo?"; a = "Our emergency dispatch answers 24/7 at (806) 699-8464. Same-day response typically means arrival within 2 to 6 hours across Potter and Randall Counties." }
            @{ q = "Why is my ceiling leaking when it is not raining in Amarillo?"; a = "Ceiling leaks during dry weather typically indicate stored moisture in saturated OSB decking or insulation from an earlier rain event, or an HVAC condensate drain line failure." }
            @{ q = "Can an emergency roof leak repair fix my problem permanently?"; a = "Same-day repairs stop active water intrusion using temporary waterproof patches, pipe boot replacements, and membrane sealing; large-area storm damage requires a scheduled permanent scope within 7 to 21 days." }
            @{ q = "How much does same-day emergency roof leak repair cost in Amarillo?"; a = "Emergency leak repair in Amarillo typically ranges from $350-$850 for single-source pipe boot or flashing fixes, and $1,200-$3,500 for multi-area intrusion with interior containment." }
            @{ q = "Does Texas HB 2102 affect my emergency roof leak repair claim?"; a = "Yes. Under Texas HB 2102, roofing contractors cannot waive or rebate your deductible. Emergency leak repair is charged as a separate mitigation line item." }
        )
        related = @(
            @{ url = "/emergency-roof-repair/roof-tarping/"; label = "Emergency Roof Tarping" }
            @{ url = "/roof-leak-repair-amarillo/"; label = "Roof Leak Repair Amarillo" }
            @{ url = "/chimney-skylight-flashing-repair/"; label = "Chimney &amp; Flashing Repair" }
        )
    },

    # PAGE 3: /residential-roofing/metal-roofing/
    @{
        file = "wave1_p3.json"; slug = "metal-roofing"; parentSlug = "residential-roofing"; parentName = "Residential Roofing"
        title = "Metal Roofing in Amarillo, TX &mdash; Standing Seam & R-Panel"
        badge = "40&ndash;70 YR LIFESPAN &bull; 140 MPH WIND RATED"
        h1 = "Metal Roofing in Amarillo, TX &mdash; Standing Seam &amp; R-Panel Systems"
        subhead = "24-gauge Galvalume standing seam and 26-gauge R-panel metal roofs built for 140 mph Texas Panhandle winds, Hail Alley impacts, and lower attic cooling bills."
        heroIntro = "Tired of replacing hail-battered asphalt shingles every 12 to 15 years? Heavy-gauge metal roofing delivers a 40&ndash;70 year lifespan, UL 2218 Class 4 hail certification, and cool-roof solar reflectance tailored for Amarillo&rsquo;s extreme High Plains climate."
        heroImg = "$imgBase/standing-seam-metal-roof-panhandle.jpg"
        heroAlt = "24-gauge charcoal Galvalume standing seam metal roof on Texas Panhandle home near Amarillo"
        trustItems = @(
            @{ title = "40&ndash;70 Year Lifespan"; sub = "Outlasts 2&ndash;3 shingle cycles" }
            @{ title = "UL 2218 Class 4 Rated"; sub = "Qualifies for TDI-542 credits" }
            @{ title = "140 MPH Wind Uplift"; sub = "Concealed-clip standing seam" }
            @{ title = "Texas HB 2102 Compliant"; sub = "Transparent written scopes" }
        )
        introHeading = "What Metal Roofing System Holds Up Best in Amarillo, TX?"
        blufAnswer = "For Amarillo residential homes, 24-gauge Galvalume AZ55 concealed-fastener standing seam metal roofing provides the highest storm performance: 140 mph wind uplift resistance, UL 2218 Class 4 impact certification, and a 50&ndash;70 year lifespan. 26-gauge exposed-fastener R-panel serves agricultural barns, shops, and budget metal upgrades effectively."
        introBody = "<p>At 3,600 feet elevation, Amarillo combines intense summer UV index, 60&ndash;80 mph dry-line winds, and annual quarter-to-softball hail threats. Galvalume AZ55 steel coated with PVDF (Kynar 500) resin resists fading, thermal oil-canning, and corrosion while reflecting solar heat to cut July cooling bills.</p><p>Before selecting a profile, compare standing seam against <a href='/residential-roofing/class-4-impact-shingles/' style='color:#023E8A;font-weight:700;'>Class 4 SBS impact-resistant shingles</a> or book a <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point hail claim audit</a> to check if storm damage qualifies toward an upgrade.</p>"
        quoteTitle = "Request a Free Metal Roofing Estimate in Amarillo, TX"
        serviceName = "Metal Roofing Installation Amarillo"
        shortName = "Metal Roofing"
        included = @(
            "21-point deck, rafter span &amp; attic ventilation structural inspection",
            "Full tear-off &amp; OSB decking inspection (or engineered batten over-lay)",
            "High-temperature peel-and-stick ice/water membrane in valleys &amp; eaves",
            "Synthetic breathable underlayment under 24-ga or 26-ga steel panels",
            "24-ga standing seam concealed floating clips OR 26-ga R-panel screws",
            "UL 2218 Class 4 &amp; TDI Form 542 documentation for insurer discount"
        )
        typesHeading = "Metal Roofing Profiles Installed Across Amarillo &amp; Panhandle"
        types = @(
            @{ name = "24-Gauge Standing Seam"; desc = "Concealed floating fasteners eliminate exposed screw leaks and thermal washer failure; engineered for 140 mph wind uplift and 50&ndash;70 yr residential service." }
            @{ name = "26-Gauge Exposed R-Panel"; desc = "Cost-effective structural ribbed panels ideal for barndominiums, rural workshops, detached garages, and Panhandle ranch outbuildings." }
            @{ name = "Stone-Coated Steel Shingles"; desc = "26-gauge G-90/Galvalume interlocking panels topped with UV-resistant stone granules&mdash;combining HOA-friendly tile/shake look with Class 4 hail strength." }
            @{ name = "Metal Retrofit Over-Lays"; desc = "Sub-purlin framing installed over structurally sound single-layer roofs to save $1,500&ndash;$3,500 in tear-off while creating a cooling thermal air gap." }
        )
        alt1Img = "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg"
        alt1Alt = "Contractors rolling high-temp synthetic underlayment and metal drip edge on Amarillo roof deck"
        alt1Title = "Standing Seam vs. R-Panel: Which Prevents Amarillo Leaks Best?"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Standing seam hides every fastener beneath interlocking raised seams, letting steel expand freely through 115&deg;F Panhandle temperature swings. Exposed R-panel uses rubber-washered screws that require re-tightening every 10&ndash;15 years.</div><p>On primary residential homes in Wolflin, Colonies, or Bushland, concealed standing seam avoids hundreds of exposed penetrations through your roof plane, delivering decades of leak-free service.</p>"
        alt2Img = "$imgBase/class-4-impact-shingles-amarillo.jpg"
        alt2Alt = "Heavy-duty Class 4 impact-resistant residential roofing materials in Amarillo TX"
        alt2Title = "Do Texas Insurers Give Discounts for Metal Roofs?"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Yes. Most Texas property carriers offer 15&ndash;30% annual premium reductions via Texas Department of Insurance Form TDI-542 when you install UL 2218 Class 4 certified metal panels (note: check cosmetic-damage exclusions carefully).</div><p>Our partner network supplies full manufacturer UL 2218 Class 4 certificates upon project sign-off so you can submit Form TDI-542 immediately to your insurance agent.</p>"
        steps = @(
            @{ title = "21-Point Deck Audit"; desc = "Verify rafter framing, roof pitch, ventilation balance, and existing shingle layers." }
            @{ title = "Profile &amp; Gauge Spec"; desc = "Choose 24-ga standing seam, stone-coated steel, or R-panel with PVDF paint color." }
            @{ title = "High-Temp Dry-In"; desc = "Install high-temperature ice/water shield and synthetic underlayment across deck." }
            @{ title = "Custom Panel Lock"; desc = "Roll-form custom lengths, mechanically lock seams, and deliver TDI-542 paperwork." }
        )
        symptoms = @(
            "Replacing hail-damaged asphalt shingles more than once every 10 years",
            "High July cooling bills driven by radiant heat soak through dark shingle attics",
            "Open-plains wind exposure tearing shingle tabs off west-facing gables",
            "Desire for permanent 50+ year roofing before retirement or ranch expansion",
            "Exposed R-panel EPDM screw washers dry-rotting and dripping into shop bays"
        )
        bookingTrigger = "Note on Cosmetic Exclusions: Always ask your Texas insurer whether a Class 4 metal policy includes a cosmetic-hail exclusion endorsement before installation."
        costHeading = "Metal Roofing Cost Factors in Amarillo, TX"
        costDrivers = @(
            "System selection: 26-ga R-panel ($7.50&ndash;$12/sq ft) vs. 24-ga standing seam ($12&ndash;$18/sq ft)",
            "Stone-coated steel architectural profiles ($14&ndash;$22/sq ft installed)",
            "Roof complexity: dormers, valleys, skylights &amp; custom chimney crickets",
            "Full asphalt tear-off vs. engineered purlin retrofit over-lay",
            "High-temp butyl ice/water membrane coverage over full eaves &amp; valleys"
        )
        costNote = "On a 2,000 sq ft Amarillo home ($15,000&ndash;$44,000), a 50&ndash;70 yr metal system eliminates 2 to 3 future asphalt re-roofing cycles."
        whyBullets = @(
            "True 24-gauge Galvalume AZ55 residential standing seam steel",
            "High-temperature underlayment engineered for 160&deg;F+ metal deck heat",
            "On-site continuous roll-forming eliminates horizontal end-lap seams",
            "Full Texas HB 2102 compliance &amp; TDI Form 542 discount documentation",
            "Connects cleanly with <a href='/gutter-installation/6-inch-seamless-gutters/' style='color:#023E8A;'>6-inch seamless gutters</a> for rapid metal runoff"
        )
        localPain = "<p>Smooth metal sheds rainwater up to twice as fast as granular shingles&mdash;making 5-inch builder gutters overflow onto Amarillo&rsquo;s expansive clay soil. Pairing standing seam with 6-inch gutters prevents foundation heaving along perimeter walls.</p>"
        compHeading = "Amarillo Metal Roof System Comparison: Standing Seam vs. R-Panel vs. Stone-Coated"
        compHeaders = @("Specification", "24-Ga Standing Seam", "26-Ga R-Panel", "Stone-Coated Steel")
        compRows = @(
            @("Wind Uplift Rating", "140 mph (concealed clip)", "90&ndash;110 mph (exposed screw)", "120 mph (interlocking)"),
            @("Hail Rating (UL 2218)", "Class 4", "Class 3&ndash;4", "Class 4"),
            @("Expected Lifespan", "50&ndash;70 years", "30&ndash;45 years", "40&ndash;50 years"),
            @("TDI-542 Savings", "15&ndash;30% discount potential", "10&ndash;20% discount potential", "15&ndash;25% discount potential"),
            @("Ideal Use Case", "Primary Amarillo homes", "Barns, shops &amp; ag roofs", "HOA shingle/tile look")
        )
        midCtaHeading = "Upgrade to a 50-Year Hail-Ready Metal Roof in Amarillo."
        faqs = @(
            @{ q = "How long does metal roofing last in Amarillo climate?"; a = "24-gauge Galvalume standing seam metal roofs installed in Amarillo reliably last 50 to 70 years when properly fastened and ventilated, compared to 15 to 20 years for standard asphalt shingles." }
            @{ q = "Will metal roofing lower my Amarillo homeowners insurance premium?"; a = "Most Texas insurers offer 15% to 30% annual premium discounts for UL 2218 Class 4 impact-rated metal roofs via Texas Department of Insurance Form TDI-542 certification." }
            @{ q = "Is metal roofing loud when it rains in Texas?"; a = "Not when installed over solid OSB or plywood decking with insulation, where interior rain sound levels remain around 46 to 52 dB, comparable to asphalt shingles." }
            @{ q = "How much does metal roofing cost in Amarillo, TX?"; a = "Residential metal roofing in Amarillo averages $7.50-$12.00 per sq ft for 26-gauge R-panel, $12-$18 per sq ft for 24-gauge standing seam, and $14-$22 per sq ft for stone-coated steel." }
            @{ q = "Can metal roofing be installed over existing asphalt shingles in Amarillo?"; a = "Yes, Texas codes permit one overlay layer when decking is structurally sound, though full tear-off is often recommended to inspect for hidden Panhandle hail damage." }
        )
        related = @(
            @{ url = "/residential-roofing/class-4-impact-shingles/"; label = "Class 4 Impact Shingles" }
            @{ url = "/gutter-installation/6-inch-seamless-gutters/"; label = "6-Inch Seamless Gutters" }
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free 21-Point Hail Audit" }
        )
    },

    # PAGE 4: /residential-roofing/class-4-impact-shingles/
    @{
        file = "wave1_p4.json"; slug = "class-4-impact-shingles"; parentSlug = "residential-roofing"; parentName = "Residential Roofing"
        title = "Class 4 Impact-Resistant Shingles Amarillo TX | UL 2218"
        badge = "UL 2218 CLASS 4 &bull; TDI FORM 542 &bull; 15&ndash;25% SAVINGS"
        h1 = "Class 4 Impact-Resistant Shingles in Amarillo, TX &mdash; UL 2218 Certified"
        subhead = "Protect your home from Hail Alley storms with SBS-modified Class 4 shingles earning 15&ndash;25% Texas TDI-542 insurance premium discounts."
        heroIntro = "In Amarillo&rsquo;s 4&ndash;6 annual hail events, ordinary architectural shingles suffer bruised fiberglass mats and rapid granule stripping. Rubberized SBS polymer Class 4 shingles pass the 2-inch steel ball impact drop from 20 feet&mdash;cutting repeat claim headaches and saving money every year on your Texas policy."
        heroImg = "$imgBase/class-4-impact-shingles-amarillo.jpg"
        heroAlt = "UL 2218 Class 4 impact-resistant SBS-modified architectural shingles on Amarillo TX home"
        trustItems = @(
            @{ title = "UL 2218 Class 4 Rated"; sub = "2-inch steel ball drop tested" }
            @{ title = "15&ndash;25% TDI-542 Credit"; sub = "Lower TX insurance premiums" }
            @{ title = "SBS Polymer Matrix"; sub = "Flexible from &minus;30&deg;F to 180&deg;F" }
            @{ title = "130 MPH Wind Warranty"; sub = "ASTM D3161 Class F uplift" }
        )
        introHeading = "What Are Class 4 Impact-Resistant Shingles &amp; Why Do They Save Money in Texas?"
        blufAnswer = "Class 4 impact-resistant shingles earn 15&ndash;25% Texas TDI Form TDI-542 homeowners insurance premium credits in Amarillo because UL 2218 Class 4 testing proves resistance to 2-inch steel ball impacts without mat cracking. SBS rubber-modified asphalt stays elastic in winter cold and summer heat, eliminating brittle hail fractures."
        introBody = "<p>Conventional oxidized asphalt becomes glass-brittle below 20&deg;F in January and softens under 150&deg;F+ Panhandle roof deck temperatures in July. Adding styrene-butadiene-styrene (SBS) synthetic rubber creates flexible shock absorption so quarter-to-golf-ball hail bounces cleanly without fracturing the fiberglass reinforcement mat.</p><p>Whether you are recovering from a storm via <a href='/storm-damage-roofing/' style='color:#023E8A;font-weight:700;'>hail insurance restoration</a> or comparing shingle systems against <a href='/residential-roofing/metal-roofing/' style='color:#023E8A;font-weight:700;'>standing seam metal roofing</a>, our network documents your TDI-542 upgrade cleanly.</p>"
        quoteTitle = "Get a Class 4 Impact Shingle Upgrade Quote + Free Roof Audit"
        serviceName = "Class 4 Impact-Resistant Shingles Amarillo"
        shortName = "Class 4 Impact Shingles"
        included = @(
            "Free 21-point pre-install inspection to check hail claim eligibility",
            "Full tear-off to inspect and replace soft or delaminated OSB decking",
            "Synthetic moisture-barrier underlayment &amp; valley ice/water shield",
            "UL 2218 Class 4 SBS-modified shingles (6-nail high-wind pattern)",
            "Class 4 impact-rated hip &amp; ridge caps + balanced ridge ventilation",
            "Official UL 2218 manufacturer certificate for Texas Form TDI-542"
        )
        typesHeading = "Top Class 4 Impact Shingle Options for Amarillo Homes"
        types = @(
            @{ name = "SBS-Modified Architectural"; desc = "Rubberized asphalt blends (Malarkey Vista/Legacy, Atlas StormMaster) deliver top impact shock absorption and granule retention without oil bleeding." }
            @{ name = "Heavyweight Designer Shingles"; desc = "Multi-layer laminated profiles replicating slate or cedar shake aesthetics while carrying full UL 2218 Class 4 hail and 130 mph wind ratings." }
            @{ name = "Cool-Roof Granule Class 4"; desc = "Light-reflective ceramic granules lower Amarillo summer attic deck temperatures while keeping SBS mat resilience intact." }
            @{ name = "Storm Claim RCV Upgrades"; desc = "When insurance pays to replace standard hail-damaged shingles, homeowners pay only the incremental material difference to jump to Class 4." }
        )
        alt1Img = "$imgBase/amarillo-roofing-hero.jpg"
        alt1Alt = "Completed Class 4 charcoal architectural shingle roof on brick Amarillo ranch home"
        alt1Title = "How Much Does Class 4 Save via Texas Form TDI-542?"
        alt1Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> On an average $2,400/year Amarillo homeowners policy, a 15&ndash;25% TDI-542 discount saves $360&ndash;$600 annually&mdash;paying back the $1,600&ndash;$3,000 Class 4 upgrade differential in roughly 3&ndash;7 years.</div><p>To activate the credit, simply email your contractor-supplied UL 2218 Class 4 product sheet and signed Texas Form TDI-542 to your insurance carrier right after final inspection.</p>"
        alt2Img = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        alt2Alt = "Inspector measuring hail impacts in a 10x10 test square on Amarillo shingles"
        alt2Title = "Should You Tear Off Old Shingles Before Installing Class 4?"
        alt2Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Yes. Although Texas code permits two layers, overlaying Class 4 shingles over old asphalt traps attic heat, voids most manufacturer impact warranties, and hides soft hail-damaged OSB decking.</div><p>Full tear-off allows crews to install high-temp valley shield, flush metal drip edge, and 6-nail Class F fastening directly into solid decking.</p>"
        steps = @(
            @{ title = "21-Pt Claim Inspection"; desc = "Check existing roof for 8&ndash;10 hail hits per square before buying out-of-pocket." }
            @{ title = "Class 4 Brand Pick"; desc = "Select SBS shingle line, color blend, and verify UL 2218 + 130 mph wind specs." }
            @{ title = "Tear-Off &amp; 6-Nail Install"; desc = "Strip old roof, upgrade synthetic underlayment, and fasten with 6 nails/shingle." }
            @{ title = "TDI-542 Credit Filing"; desc = "Receive signed manufacturer certificate and TDI-542 form to cut annual premiums." }
        )
        symptoms = @(
            "Shingles older than 12&ndash;15 years shedding dark ceramic granules into gutters",
            "Recent Amarillo hailstorm leaving soft black bruises across south/west slopes",
            "Rising Texas wind/hail insurance deductibles (1%&ndash;2% of dwelling value)",
            "Previous 3-tab shingles curling or tearing off in 55+ mph Panhandle winds",
            "Replacing a roof ahead of home sale where Class 4 boosts buyer appraisal value"
        )
        bookingTrigger = "Smart Timing: If your existing roof already has hail damage, get a free 21-point inspection first&mdash;your storm claim may cover the base roof cost."
        costHeading = "Class 4 Impact Shingle Upgrade Pricing in Amarillo"
        costDrivers = @(
            "Incremental material upgrade: +$0.80 to +$1.50 per sq ft over standard architectural",
            "Typical 2,000 sq ft Amarillo home differential: $1,600&ndash;$3,000 upgrade cost",
            "Ridge cap upgrades (Class 4 rated hip/ridge required by TDI-542)",
            "OSB sheathing replacement if storm leaks rotted existing decking",
            "Roof pitch steepness, valley flashing &amp; starter-strip wind sealing"
        )
        costNote = "HB 2102 Notice: Contractors cannot legally absorb deductibles, but pairing an RCV storm claim with a small Class 4 differential keeps net cost low."
        whyBullets = @(
            "Verified UL 2218 Class 4 SBS-modified shingle lines &amp; matching Class 4 ridge caps",
            "6-nail high-wind installation pattern standard for Panhandle gusts",
            "Complete TDI-542 + UL 2218 certificate packet provided at completion",
            "Pre-install <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;'>free hail inspection</a> checks if insurance covers base replacement",
            "Zero fake warranties &mdash; full manufacturer &amp; partner workmanship backing"
        )
        localPain = "<p>With Amarillo homeowners deductibles climbing to 2% of insured home value ($5,000+ out-of-pocket per claim), upgrading to Class 4 SBS shingles pays for itself by preventing a single repeat hail claim over the next 20 years.</p>"
        compHeading = "Class 4 SBS Impact Shingles vs. Standard Architectural Shingles"
        compHeaders = @("Performance Metric", "Class 4 SBS Modified Shingles", "Standard Architectural Shingles")
        compRows = @(
            @("Hail Rating (UL 2218)", "Class 4 (2&rdquo; steel ball, 20 ft)", "Class 1&ndash;2 typical"),
            @("TX TDI-542 Discount", "15&ndash;25% annual premium credit", "None (0% credit)"),
            @("Wind Uplift (ASTM D3161)", "Class F (110&ndash;130 mph rated)", "Class D (90 mph typical)"),
            @("Cold Flexibility", "&minus;30&deg;F SBS elastic retention", "Brittle crack risk below 20&deg;F"),
            @("Amarillo Lifespan", "25&ndash;35 years realistic", "15&ndash;20 years realistic")
        )
        midCtaHeading = "Cut Your Texas Insurance Premium with UL 2218 Class 4 Shingles."
        faqs = @(
            @{ q = "How do I get the Texas TDI-542 insurance discount for Class 4 shingles?"; a = "Submit the product UL 2218 Class 4 test certificate along with Texas Department of Insurance Form TDI-542 to your homeowners insurer to receive a 15% to 25% premium credit." }
            @{ q = "What is the difference between Class 3 and Class 4 impact shingles?"; a = "UL 2218 Class 3 passes a 1.75-inch steel ball drop, whereas Class 4 withstands a 2.0-inch ball drop from 20 feet and qualifies for Texas TDI-542 insurance discounts." }
            @{ q = "Are Class 4 shingles worth it in Amarillo, TX?"; a = "Yes. At a $0.80-$1.50/sq ft upgrade cost and 15%-25% annual Texas insurance savings, Class 4 SBS-modified shingles typically pay back within 3 to 8 years in Hail Alley." }
            @{ q = "What SBS shingle brands are available for Amarillo homes?"; a = "Popular UL 2218 Class 4 SBS-modified shingles in Amarillo include Malarkey Vista, Malarkey Legacy, Atlas StormMaster Shake and Slate, and impact-rated architectural lines." }
            @{ q = "Can I install Class 4 shingles over my existing roof in Amarillo?"; a = "Texas building code allows up to two layers if decking is sound, though full tear-off is recommended to inspect sheathing and maximize Class 4 hail warranty coverage." }
        )
        related = @(
            @{ url = "/residential-roofing/metal-roofing/"; label = "Metal Roofing Amarillo" }
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free Hail Roof Inspection" }
            @{ url = "/storm-damage-roofing/"; label = "Storm &amp; Hail Restoration" }
        )
    },

    # PAGE 5: /storm-damage-roofing/free-hail-roof-inspection/
    @{
        file = "wave1_p5.json"; slug = "free-hail-roof-inspection"; parentSlug = "storm-damage-roofing"; parentName = "Storm & Hail Damage Roofing"
        title = "Free Hail Damage Roof Inspection Amarillo TX | 21-Pt Audit"
        badge = "100% FREE &bull; 21-POINT PHOTO AUDIT &bull; NO OBLIGATION"
        h1 = "Free Hail Damage Roof Inspection in Amarillo, TX &mdash; 21-Point Photo Audit"
        subhead = "Get an adjuster-ready 21-point photographic roof audit documenting hail strike density before opening a Texas claim. Zero cost, zero pressure, HB 2102 compliant."
        heroIntro = "Opening an insurance claim before confirming functional hail density puts an unnecessary zero-payout claim on your CLUE report. Our 21-point audit counts strikes per 10x10 test square, inspects soft metals, and cross-checks NOAA storm dates before you call your carrier."
        heroImg = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        heroAlt = "Roofing inspector marking chalk hail strike count inside a 10x10 test square in Amarillo TX"
        trustItems = @(
            @{ title = "100% Free Audit"; sub = "Zero fee &amp; zero contract pressure" }
            @{ title = "21-Point Photo Protocol"; sub = "All 4 roof slopes &amp; soft metals" }
            @{ title = "8&ndash;10 Hit Threshold"; sub = "HAAG adjuster test-square metric" }
            @{ title = "Texas HB 2102 Compliant"; sub = "Legal documentation standards" }
        )
        introHeading = "What Does a Free 21-Point Hail Roof Inspection Find in Amarillo?"
        blufAnswer = "A free 21-point photographic roof audit documents 8&ndash;10 functional hail strikes per 10x10-foot test square across all roof slopes&mdash;the HAAG Engineering adjuster benchmark for replacement&mdash;measuring granule loss, fiberglass mat bruising, flashing dents, and NOAA storm dates so Amarillo homeowners only file justified claims."
        introBody = "<p>More than 80% of hail damage in Amarillo cannot be seen from the driveway. Hailstones crush protective ceramic granules and snap the underlying fiberglass mat without ripping shingles away. Within 12&ndash;24 months of Panhandle UV exposure, those crushed spots blister and leak.</p><p>If our audit finds active breaches, you can trigger <a href='/emergency-roof-repair/roof-tarping/' style='color:#023E8A;font-weight:700;'>immediate emergency roof tarping</a>; if a full replacement scope is approved, you can choose <a href='/residential-roofing/class-4-impact-shingles/' style='color:#023E8A;font-weight:700;'>UL 2218 Class 4 shingles</a> to earn insurance credits moving forward.</p>"
        quoteTitle = "Book Your Free 21-Point Hail &amp; Wind Roof Inspection"
        serviceName = "Free Hail Damage Roof Inspection Amarillo"
        shortName = "Free Hail Roof Inspection"
        included = @(
            "Chalked 10x10-ft test-square strike counts on North, South, East &amp; West slopes",
            "High-resolution close-up photos of fiberglass mat fractures &amp; granule loss",
            "Collateral soft-metal check: gutters, downspouts, box vents &amp; turbine dents",
            "Chimney flashing, pipe boot collar &amp; skylight seal damage inspection",
            "Directional hail angle verification paired with Potter/Randall NOAA radar logs",
            "Attic OSB decking check for dark water rings or popped sheathing nails"
        )
        typesHeading = "What Our 21-Point Photo Report Checks Beyond Shingles"
        types = @(
            @{ name = "Test-Square Strike Density"; desc = "Chalking 100-sq-ft squares per directional slope to confirm if storm hits meet the 8&ndash;10 strike threshold adjusters require." }
            @{ name = "Soft-Metal &amp; Gutter Corroboration"; desc = "Measuring aluminum vent caps, valleys, and gutters to prove hailstone diameter (quarter vs. golf-ball size) and fall direction." }
            @{ name = "Wind Creasing &amp; Uplift Seal"; desc = "Lifting shingle tabs gently to inspect broken tar seal strips and nail pull-through along high-exposure Panhandle eaves." }
            @{ name = "Window Screens &amp; AC Fin Audit"; desc = "Documenting ground-level collateral damage to siding, patio covers, and condenser fins that adjusters use to validate storm dates." }
        )
        alt1Img = "$imgBase/emergency-roof-tarping-amarillo.jpg"
        alt1Alt = "Storm-damaged Amarillo roof slope protected after initial hail inspection"
        alt1Title = "How Many Hail Strikes Per Square Trigger Replacement in Texas?"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Insurance carriers generally approve full slope or roof replacement when an inspection verifies 8 to 10 functional hail fractures within a 10x10-foot (100 sq ft) test square, corroborated by soft-metal dent evidence.</div><p>Because adjusters evaluate directional slopes individually, a roof might qualify for full replacement on West and North planes facing Amarillo&rsquo;s prevailing storm track even when the East plane shows minimal damage.</p>"
        alt2Img = "$imgBase/seamless-gutters-siding-amarillo.jpg"
        alt2Alt = "Aluminum gutters and exterior siding inspected for collateral hail dents in Amarillo"
        alt2Title = "Does Filing a Roof Inspection Hurry My Insurance Premiums?"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Getting an independent 21-point contractor inspection creates zero claim record. Unlike calling your carrier directly, nothing goes on your CLUE report until you choose to open an official claim based on confirmed evidence.</div><p>And under Texas HB 2102, legitimate local inspectors never force contract signatures before showing you photos.</p>"
        steps = @(
            @{ title = "Book 30-Min Audit"; desc = "Call (806) 699-8464 or submit your ZIP for next-day Amarillo inspection slots." }
            @{ title = "21-Point Roof Climb"; desc = "Inspector measures all slopes, vents, gutters, flashing, and attic sheathing." }
            @{ title = "Review Photo Packet"; desc = "Walk through timestamped bruise photos and NOAA storm data on your phone/tablet." }
            @{ title = "Decide Pressure-Free"; desc = "If damage meets claim thresholds, schedule adjuster walk-through; if fine, pay $0." }
        )
        symptoms = @(
            "A recent Panhandle hailstorm dropped 1-inch+ stones within 5 miles of your ZIP",
            "Dark asphalt granules collecting inside downspout splash blocks after rain",
            "Visible dimples on metal mailbox, patio awning, aluminum fascia, or gutters",
            "Neighbors on your Amarillo block suddenly getting roof replacements",
            "Insurance policy approaching Texas&rsquo;s 1-year post-storm claim reporting limit"
        )
        bookingTrigger = "Deadline Check: Most Texas property policies enforce 180-day to 365-day claim reporting windows from the official storm date."
        costHeading = "Inspection Pricing &amp; Texas Claim Threshold Guide"
        costDrivers = @(
            "Inspection Cost: $0 (100% free 21-point photo audit across Amarillo)",
            "Adjuster Threshold: 8&ndash;10 verified bruises per 10x10 test square",
            "RCV vs. ACV Policy Type: Determines depreciation recovery after completion",
            "Collateral Coverage: Dented gutters, screens &amp; garage doors often bundled",
            "Texas HB 2102 Law: Policyholders always pay their contractual deductible"
        )
        costNote = "Free photo reports include zero obligation and protect you from unnecessary zero-payout CLUE claim filings."
        whyBullets = @(
            "21-point photo audit spans shingles, soft metals, gutters &amp; attic framing",
            "Prevents filing weak claims by verifying strike density first",
            "NOAA storm radar date matching for Potter &amp; Randall Counties",
            "Adjuster walk-through coordination when functional damage is found",
            "100% Texas HB 2102 compliant &mdash; zero illegal deductible rebates"
        )
        localPain = "<p>After major spring hailstorms sweep through Amarillo, out-of-state &ldquo;storm chasers&rdquo; knock on doors promising free roofs and deductible waivers. Always verify hail thresholds locally with HB 2102-compliant documentation before letting anyone file on your policy.</p>"
        compHeading = "Free Pre-Claim 21-Point Audit vs. Calling Your Carrier Blindly"
        compHeaders = @("Claim Factor", "21-Point Pre-Claim Audit First", "Filing Claim Without Inspection")
        compRows = @(
            @("CLUE Report Risk", "Zero record if no damage exists", "Zero-payout claim stays 5&ndash;7 yrs"),
            @("Evidence Readiness", "Chalked test squares &amp; metal dents", "Relies solely on adjuster 20-min climb"),
            @("Collateral Scope", "Includes gutters, vents &amp; AC fins", "Collateral items often overlooked"),
            @("Inspection Fee", "$0 &mdash; Free &amp; no obligation", "Risk of higher policy renewal rate")
        )
        midCtaHeading = "Had Recent Hail? Verify Your Roof Before Calling Insurance."
        faqs = @(
            @{ q = "How soon after a hailstorm should I get a roof inspection in Amarillo?"; a = "Schedule a free inspection within 7 to 14 days after a storm so fresh granule displacement is documented cleanly within your policy reporting deadline." }
            @{ q = "Is a free roof inspection truly free with no hidden costs in Amarillo?"; a = "Yes. Our 21-point photographic roof inspection carries zero cost and zero obligation, in full compliance with Texas HB 2102." }
            @{ q = "How many hail strikes per square foot does it take to file a claim in Texas?"; a = "Industry HAAG Engineering standards typically require at least 8 functional hail strikes per 100 sq ft test square to justify full slope or roof replacement." }
            @{ q = "Can I trust a free contractor inspection or should I hire a public adjuster?"; a = "A free contractor inspection documents physical evidence at zero cost; if a claim is disputed, the photo package can also be shared with a licensed Texas public adjuster." }
            @{ q = "What happens after my free hail inspection in Amarillo?"; a = "You receive a written summary, timestamped photo report, and scope estimate with zero pressure or obligation to sign a contract on the spot." }
        )
        related = @(
            @{ url = "/storm-damage-roofing/"; label = "Storm Damage Restoration Hub" }
            @{ url = "/residential-roofing/class-4-impact-shingles/"; label = "Class 4 Impact Shingles" }
            @{ url = "/2026/09/27/hail-damage-roof-repair-amarillo-guide/"; label = "Amarillo Hail Claim Guide" }
        )
    }
)

$outDir = "e:\Documents\Downloads\Amarillo\v2_rebuild"
foreach ($cfg in $wave1ConfigsP1to5) {
    $sections = New-Wave1ServicePageLayout $cfg
    $json = ConvertTo-Json -InputObject $sections -Depth 16 -Compress
    $outPath = Join-Path $outDir $cfg.file
    [System.IO.File]::WriteAllText($outPath, $json, (New-Object System.Text.UTF8Encoding($false)))
    Write-Output "Generated $($cfg.file) ($($sections.Count) Elementor sections, $($json.Length) bytes)"
}
