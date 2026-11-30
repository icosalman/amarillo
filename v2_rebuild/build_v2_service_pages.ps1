# build_v2_service_pages.ps1
# Generates 20-Block Class 46 Service Page Elementor JSON templates for all 6 Core Service Pillars
# Zero duplicated layout boilerplate via parameterized New-ServicePageLayout helper

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

function New-ServicePageLayout($cfg) {
    # BLOCK 01: HERO (60/40 Image + H1 + Subhead + Symptom Intro + CTAs)
    $b01 = @"
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:32px;align-items:center;max-width:1180px;margin:0 auto;">
  <div>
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
    <img src="$($cfg.heroImg)" alt="$($cfg.heroAlt)" width="640" height="357" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:14px;box-shadow:0 16px 36px rgba(0,0,0,0.35);display:block;">
  </div>
</div>
"@
    $sec01 = New-Container @((New-Html $b01)) "#0B2545" "48" "44" $true

    # BLOCK 02 [HOLD]: No fake reviews shown until verified partner reviews exist
    # BLOCK 03: TRUST BAR (4 equal cells)
    $sec03 = New-Container @((New-Html (New-TrustStripHtml $cfg.trustItems))) "#F1F5F9" "24" "24" $true

    # BLOCK 04: ENTITY-RICH INTRO (Full width) + BLOCK 05: SLIM 3-FIELD QUOTE BAR
    $b04 = @"
<div style="max-width:1180px;margin:0 auto;">
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 14px 0;">$($cfg.introHeading)</h2>
  <div style="color:#334155;font-size:15.5px;line-height:1.75;margin-bottom:24px;">$($cfg.introBody)</div>
  <div id="service-quote" style="background:#0F2D52;border-radius:14px;padding:20px 24px;">
    <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:12px;">
      <strong style="color:#FFFFFF;font-size:17px;">$($cfg.quoteTitle)</strong>
      <span style="color:#CBD5E1;font-size:13px;">Serving Amarillo, Potter &amp; Randall Counties &bull; Free Assessment</span>
    </div>
    <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;">
      <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="text" name="lead_area" placeholder="Amarillo Neighborhood or ZIP*" required style="padding:12px 14px;border-radius:8px;border:none;font-size:14px;">
      <input type="hidden" name="lead_service" value="$($cfg.serviceName)">
      <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;">Request Free Callback &rarr;</button>
    </form>
    <div class="arc-form-status" style="display:none;margin-top:10px;padding:10px;border-radius:8px;font-size:14px;font-weight:600;"></div>
  </div>
</div>
"@
    $sec0405 = New-Container @((New-Html $b04)) "#FFFFFF" "48" "48" $true

    # BLOCK 06: WHAT IS INCLUDED + BLOCK 07: SERVICE TYPES [FLEX]
    $inclLis = ($cfg.included | ForEach-Object { "<li style='margin-bottom:8px;'><strong>&#10003;</strong> $_</li>" }) -join "`n"
    $typeCards = ($cfg.types | ForEach-Object {
        "<div style='background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;'><h3 style='color:#023E8A;font-size:18px;font-weight:700;margin:0 0 8px 0;'>$($_.name)</h3><p style='color:#475569;font-size:14.5px;line-height:1.65;margin:0;'>$($_.desc)</p></div>"
    }) -join "`n"
    $b0607 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:10px;padding:22px 24px;margin-bottom:36px;">
    <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 12px 0;">What Is Included in Our $($cfg.shortName) Service</h2>
    <ul style="list-style:none;padding:0;margin:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:8px 24px;color:#1E293B;font-size:15px;line-height:1.6;">
      $inclLis
    </ul>
  </div>
  <h2 style="color:#0B2545;font-size:clamp(22px,2.8vw,30px);font-weight:800;margin:0 0 18px 0;">$($cfg.typesHeading)</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;">
    $typeCards
  </div>
</div>
"@
    $sec0607 = New-Container @((New-Html $b0607)) "#F8FAFC" "52" "52" $true

    # BLOCK 08 & 09: ALTERNATING IMAGE + SERVICE DETAIL [FLEX]
    $b0809 = @"
<div style="max-width:1180px;margin:0 auto;display:flex;flex-direction:column;gap:42px;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:32px;align-items:center;">
    <div>
      <img src="$($cfg.alt1Img)" alt="$($cfg.alt1Alt)" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:12px;box-shadow:0 10px 24px rgba(11,37,69,0.1);display:block;">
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
      <img src="$($cfg.alt2Img)" alt="$($cfg.alt2Alt)" width="640" height="357" loading="lazy" decoding="async" style="width:100%;height:auto;border-radius:12px;box-shadow:0 10px 24px rgba(11,37,69,0.1);display:block;">
    </div>
  </div>
</div>
"@
    $sec0809 = New-Container @((New-Html $b0809)) "#FFFFFF" "56" "56" $true

    # BLOCK 10 (4 Steps) + BLOCK 11 (When to Book Symptoms) + BLOCK 12 (Cost Guide)
    $stepsHtml = ""
    $idx = 1
    foreach ($st in $cfg.steps) {
        $stepsHtml += "<div style='background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:18px;'><div style='color:#EA580C;font-weight:800;font-size:14px;margin-bottom:6px;'>STEP $idx</div><h3 style='color:#0B2545;font-size:17px;font-weight:700;margin:0 0 6px 0;'>$($st.title)</h3><p style='color:#475569;font-size:14px;line-height:1.55;margin:0;'>$($st.desc)</p></div>"
        $idx++
    }
    $sympLis = ($cfg.symptoms | ForEach-Object { "<li style='margin-bottom:8px;'>$_</li>" }) -join "`n"
    $costLis = ($cfg.costDrivers | ForEach-Object { "<li style='margin-bottom:8px;'>$_</li>" }) -join "`n"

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

    # BLOCK 13 [HOLD] Work Sample -> BLOCK 14 (Why Choose) + BLOCK 15 (Comparison Table) + BLOCK 16 (Local Pain Points)
    $whyLis = ($cfg.whyBullets | ForEach-Object { "<li style='margin-bottom:8px;'>&#10003; $_</li>" }) -join "`n"
    $tableRows = ""
    $rIdx = 0
    foreach ($row in $cfg.compRows) {
        $bg = if ($rIdx % 2 -eq 0) { "#F8FAFC" } else { "#FFFFFF" }
        $tableRows += "<tr style='background:$bg;border-bottom:1px solid #E2E8F0;'><td style='padding:12px 16px;font-weight:700;color:#0B2545;'>$($row.factor)</td><td style='padding:12px 16px;color:#475569;'>$($row.colA)</td><td style='padding:12px 16px;color:#023E8A;font-weight:600;'>$($row.colB)</td></tr>"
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
      <thead>
        <tr style="background:#0B2545;color:#FFFFFF;">
          <th style="padding:14px 16px;">$($cfg.compHeaders[0])</th>
          <th style="padding:14px 16px;">$($cfg.compHeaders[1])</th>
          <th style="padding:14px 16px;">$($cfg.compHeaders[2])</th>
        </tr>
      </thead>
      <tbody>$tableRows</tbody>
    </table>
  </div>
</div>
"@
    $sec1416 = New-Container @((New-Html $b1416)) "#FFFFFF" "56" "56" $true

    # BLOCK 17 (Areas Served) + BLOCK 18 (Mid CTA) + BLOCK 19 (Unique FAQs) + BLOCK 20 (Related Services Reverse Silo + Disclaimer)
    $relLinks = ($cfg.related | ForEach-Object {
        "<a href='$($_.url)' style='background:#FFFFFF;border:1px solid #CBD5E1;border-radius:8px;padding:12px 16px;text-decoration:none;color:#023E8A;font-weight:700;font-size:14.5px;'>$($_.label) &rarr;</a>"
    }) -join "`n"

    $b1720 = @"
<div style="max-width:1180px;margin:0 auto;">
  <div style="margin-bottom:32px;">
    <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 10px 0;">Amarillo Neighborhoods &amp; Panhandle Areas Covered</h2>
    <p style="color:#334155;font-size:15px;line-height:1.7;margin:0;">
      Full coverage across <strong>Wolflin, Puckett, Olsen Park, Sleepy Hollow, The Colonies, Downtown Amarillo, Westgate</strong>, and neighboring hubs:
      <a href="/bushland-tx-roofing/" style="color:#023E8A;font-weight:600;">Bushland TX</a> &middot;
      <a href="/canyon-tx-roofing/" style="color:#023E8A;font-weight:600;">Canyon TX</a> &middot;
      <a href="/hereford-tx/" style="color:#023E8A;font-weight:600;">Hereford TX</a> &middot;
      <a href="/borger-tx-roofing/" style="color:#023E8A;font-weight:600;">Borger TX</a>.
    </p>
  </div>
  <div style="background:linear-gradient(135deg,#0B2545 0%,#023E8A 100%);border-radius:14px;padding:28px 26px;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:16px;margin-bottom:40px;">
    <div>
      <h2 style="color:#FFFFFF;font-size:22px;font-weight:800;margin:0 0 6px 0;">$($cfg.midCtaHeading)</h2>
      <p style="color:#E2E8F0;font-size:15px;margin:0;">Direct local dispatch and free photographic roof evaluations across Amarillo.</p>
    </div>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">&#9742; Call (806) 699-8464</a>
      <a href="#service-quote" style="background:#FFFFFF;color:#0B2545;padding:13px 22px;border-radius:8px;font-weight:700;text-decoration:none;">Get Free Quote</a>
    </div>
  </div>
  <h2 style="color:#0B2545;font-size:24px;font-weight:800;margin:0 0 18px 0;">Frequently Asked Questions: $($cfg.shortName)</h2>
  $(New-FaqAccordionHtml $cfg.faqs)
  <div style="margin-top:36px;padding-top:28px;border-top:1px solid #E2E8F0;">
    <h3 style="color:#0B2545;font-size:19px;font-weight:800;margin:0 0 14px 0;">Related Roofing Services &amp; Hubs</h3>
    <div style="display:flex;flex-wrap:wrap;gap:12px;">
      <a href="/" style="background:#0B2545;color:#FFFFFF;border-radius:8px;padding:12px 16px;text-decoration:none;font-weight:700;font-size:14.5px;">&larr; Amarillo Roofing Home</a>
      $relLinks
    </div>
  </div>
  $(New-DisclaimerHtml "Amarillo, Potter County, and Randall County")
</div>
"@
    $sec1720 = New-Container @((New-Html $b1720)) "#F8FAFC" "52" "60" $true

    return @($sec01, $sec03, $sec0405, $sec0607, $sec0809, $sec1012, $sec1416, $sec1720)
}

$serviceConfigs = @(
    @{
        file = "service_emergency.json"
        slug = "emergency-roof-repair"
        badge = "24/7 EMERGENCY ROOF DISPATCH"
        h1 = "24/7 Emergency Roof Repair &amp; Tarping in Amarillo, TX"
        subhead = "Rapid emergency roof tarping, active leak triage, and storm blow-off containment across Potter and Randall Counties."
        heroIntro = "Water pouring through a ceiling light fixture or shingles ripped away by 70 mph Panhandle gusts cannot wait until next week. Call our 24/7 Amarillo dispatch line to connect with emergency roof crews equipped for urgent containment."
        heroImg = "{{IMG_EMERGENCY}}"
        heroAlt = "Emergency blue waterproof roof tarp anchored over storm-damaged shingles in Amarillo TX"
        trustItems = @(
            @{ title = "24/7 Dispatch Line"; sub = "Day, night &amp; weekend triage" }
            @{ title = "Heavy-Duty Tarping"; sub = "Weighted &amp; battened dry-in" }
            @{ title = "Active Leak Mitigation"; sub = "Flashing &amp; breach sealing" }
            @{ title = "Texas HB 2102 Safe"; sub = "Transparent emergency scopes" }
        )
        introHeading = "Fast Emergency Roof Stabilization Before Interior Damage Spreads"
        introBody = "<p>When dry-line thunderstorms or straight-line Panhandle wind gusts puncture your roof deck, every hour of water intrusion saturates attic fiberglass insulation, warps OSB sheathing, and risks drywall ceiling collapse. Calling our emergency line routes your address directly to available Amarillo storm crews ready to secure exposed decking with 6-mil reinforced waterproof tarps, furring strips, and storm flashing patches.</p><p>Once the active leak is stabilized, you can transition smoothly to our <a href='/storm-damage-roofing/' style='color:#023E8A;font-weight:700;'>hail and storm insurance restoration hub</a> or full <a href='/residential-roofing/' style='color:#023E8A;font-weight:700;'>residential roof replacement options</a>.</p>"
        quoteTitle = "Urgent Leak or Blow-Off? Request Immediate Callback"
        serviceName = "24/7 Emergency Roof Repair"
        shortName = "Emergency Roof Repair"
        included = @(
            "24/7 emergency intake &amp; rapid local crew routing",
            "Heavy-duty waterproof tarp installation with wood batten strips",
            "Temporary sealing around exposed skylights, vents &amp; chimneys",
            "High-resolution photographic documentation for insurance adjusters",
            "Interior moisture &amp; attic decking damage triage assessment",
            "Clear itemized written estimate before permanent repair begins"
        )
        typesHeading = "Emergency Roofing Situations We Triage 24/7"
        types = @(
            @{ name = "Emergency Roof Tarping"; desc = "Secured with wood furring strips and reinforced polyethylene sheeting to survive ongoing Amarillo wind gusts without tearing loose." }
            @{ name = "Active Ceiling &amp; Attic Leaks"; desc = "Tracing water travel down rafters from cracked pipe boots, lifted valley metal, or hail-punctured shingles." }
            @{ name = "High-Wind Shingle Blow-Offs"; desc = "Replacing torn shingle tabs and re-sealing wind-creased ridges along exposed gable eaves." }
            @{ name = "Debris &amp; Tree Limb Punctures"; desc = "Safe limb removal triage, temporary OSB sheathing patching, and dry-in waterproofing after severe weather." }
        )
        alt1Img = "{{IMG_HAIL}}"
        alt1Alt = "Inspector documenting storm and hail roof breaches for emergency claim"
        alt1Title = "Why Emergency Tarping Protects Your Insurance Claim"
        alt1Body = "<p>Under almost all Texas homeowners insurance policies, property owners have a legal duty to mitigate further damage after a storm event. Failing to tarp an active roof opening can result in insurers denying subsequent interior drywall, hardwood floor, or mold remediation claims.</p><p>Dispatched crews capture timestamped before-and-after photos of every torn shingle and puncture site so your adjuster has undisputed proof of the emergency mitigation work.</p>"
        alt2Img = "{{IMG_CRAFT}}"
        alt2Alt = "Roofers fastening drip edge and waterproof synthetic underlayment over roof deck"
        alt2Title = "From Temporary Dry-In to Code-Compliant Permanent Repair"
        alt2Body = "<p>Blue poly tarps are designed strictly for short-term protection until dry weather allows permanent carpentry and roofing. As soon as storms clear, crews inspect the damaged rafters, replace saturated OSB decking, install high-temp ice-and-water membrane, and restore matching UL 2218 shingles or standing seam panels.</p>"
        steps = @(
            @{ title = "Call 24/7 Dispatch"; desc = "Share your Amarillo neighborhood, leak severity, and roof type at (806) 699-8464." }
            @{ title = "Same-Day Triage &amp; Tarp"; desc = "Available emergency crews install battened waterproof tarps and stop active water entry." }
            @{ title = "21-Point Photo Proof"; desc = "Receive documented photos of wind or hail damage for your insurance claim file." }
            @{ title = "Permanent Restoration"; desc = "Complete permanent shingle, flashing, or metal replacement once weather stabilizes." }
        )
        symptoms = @(
            "Active water dripping from recessed lights, smoke detectors, or ceiling drywall",
            "Missing shingle sections exposing dark felt underlayment or bare plywood",
            "Sudden brown water rings spreading across hallway or bedroom ceilings",
            "Bent aluminum ridge vents, skylights, or chimney flashing after high winds",
            "Daylight visible inside the attic after hail or debris impact"
        )
        bookingTrigger = "Emergency Safety Tip: Never climb a wet, wind-swept, or lightning-exposed roof yourself. Place buckets indoors, move electronics away, and call (806) 699-8464 immediately."
        costHeading = "Emergency Tarping &amp; Urgent Repair Cost Drivers"
        costDrivers = @(
            "Total square footage requiring emergency tarp &amp; furring strip framing",
            "Roof slope steepness (two-story pitch requires harness safety rigging)",
            "After-hours storm mobilization vs. standard daytime dispatch",
            "Whether temporary OSB decking or flashing patches are needed",
            "Insurance policy reimbursement eligibility for emergency storm mitigation"
        )
        costNote = "In verified storm events, emergency tarping &amp; mitigation invoices are typically reimbursable under your policy&#39;s reasonable emergency repair clause."
        whyBullets = @(
            "24/7 emergency intake line routing directly to Amarillo storm crews",
            "Proper batten-strip tarping that does not blow off in 50+ mph Panhandle gusts",
            "Timestamped inspection photos protecting your Texas insurance claim",
            "Zero illegal deductible waivers — 100% Texas HB 2102 compliant",
            "Seamless transition to permanent <a href='/residential-roofing/' style='color:#023E8A;'>residential</a> or <a href='/commercial-roofing/' style='color:#023E8A;'>commercial</a> repairs"
        )
        localPain = "<p>Amarillo sits in an open prairie wind corridor where spring dry-line storms frequently produce 60–80 mph outflow winds after sunset. Loosely stapled DIY tarps regularly tear loose within hours, causing secondary ceiling damage.</p>"
        compHeading = "Temporary DIY Tarp vs. Professional Battened Emergency Dry-In"
        compHeaders = @("Protection Factor", "DIY Stapled Plastic", "Professional Battened Emergency Tarp")
        compRows = @(
            @{ factor = "Wind Resistance"; colA = "Tears off under 40 mph gusts"; colB = "Anchored with wood battens &amp; screws" }
            @{ factor = "Safety Risk"; colA = "High fall hazard on wet shingles"; colB = "Harness-secured storm crews" }
            @{ factor = "Shingle Preservation"; colA = "Can nail into wrong shingle courses"; colB = "Installed to minimize permanent damage" }
            @{ factor = "Insurance Proof"; colA = "Often lacks adjuster-ready photos"; colB = "Timestamped pre-repair photo log" }
        )
        midCtaHeading = "Active Leak Right Now? Dispatch an Emergency Roof Crew."
        faqs = @(
            @{ q = "How fast can emergency roof tarping be arranged in Amarillo?"; a = "Calling (806) 699-8464 puts your property in immediate priority triage. Depending on storm volume across Potter and Randall Counties, emergency crews typically mobilize for waterproof tarping and leak containment within a few hours to stop ongoing interior damage." }
            @{ q = "Will homeowners insurance cover emergency roof tarping costs?"; a = "Yes, most Texas homeowners policies require policyholders to prevent further water damage after a storm and reimburse reasonable emergency tarping expenses. Dispatched crews provide itemized invoices and timestamped photos specifically formatted for your adjuster." }
            @{ q = "How long can an emergency blue roof tarp safely remain on my home?"; a = "A properly battened heavy-duty tarp is designed as temporary protection for roughly 15 to 45 days while materials are ordered or insurance scopes are approved. Leaving standard poly tarps exposed to intense West Texas UV sunlight for months causes breakdown." }
            @{ q = "Should I poke a hole in a bulging wet drywall ceiling?"; a = "If water is pooling above sagging ceiling drywall, placing a large bucket underneath and gently puncturing the lowest center bulge with a screwdriver can relieve weight and prevent an entire ceiling panel from collapsing, while you wait for exterior tarping." }
            @{ q = "Do you handle after-hours commercial flat roof leaks too?"; a = "Yes. Our network connects Amarillo warehouse, retail, and office managers with commercial crews equipped for emergency TPO seam welding, EPDM patching, and scupper drain clearing 24/7." }
        )
        related = @(
            @{ label = "Storm &amp; Hail Restoration"; url = "/storm-damage-roofing/" }
            @{ label = "Residential Roofing"; url = "/residential-roofing/" }
            @{ label = "Commercial Flat Roofing"; url = "/commercial-roofing/" }
            @{ label = "Bushland TX Roofing"; url = "/bushland-tx-roofing/" }
        )
    }
    @{
        file = "service_residential.json"
        slug = "residential-roofing"
        badge = "UL 2218 CLASS 4 &amp; METAL SPECIALISTS"
        h1 = "Residential Roofing &amp; Roof Replacement in Amarillo, TX"
        subhead = "High-wind architectural shingles, UL 2218 Class 4 impact-resistant roofs, and 24-gauge standing seam metal engineered for the Texas Panhandle."
        heroIntro = "Your Amarillo home deserves more than builder-grade shingles that crack after a single dry-line hailstorm. Connect with skilled local installers delivering Class 4 impact protection, up to 25% TDI-542 insurance savings, and 130+ mph wind ratings."
        heroImg = "{{IMG_SHINGLES}}"
        heroAlt = "Newly installed dark charcoal Class 4 architectural shingles on an Amarillo home"
        trustItems = @(
            @{ title = "Class 4 Impact Options"; sub = "Owens Corning &amp; GAF systems" }
            @{ title = "130+ MPH Wind Specs"; sub = "6-nail high-wind fastening" }
            @{ title = "Up to 25% Ins. Savings"; sub = "Eligible for TDI Form TDI-542" }
            @{ title = "100% Free Audits"; sub = "Full attic &amp; decking inspection" }
        )
        introHeading = "Complete Residential Roof Replacements Built for High Plains Weather"
        introBody = "<p>Homes across Wolflin, Puckett, The Colonies, and suburban Randall County endure brutal 40-degree temperature swings, intense 3,600-foot elevation UV exposure, and violent spring hail. Replacing an aging 3-tab roof with a complete engineered system—synthetic underlayment, ice-and-water valley shield, metal drip edge, and proper ridge ventilation—doubles structural durability.</p><p>If a storm recently hit your neighborhood, review our <a href='/storm-damage-roofing/' style='color:#023E8A;font-weight:700;'>hail damage restoration protocol</a> or check <a href='/emergency-roof-repair/' style='color:#EA580C;font-weight:700;'>24/7 emergency leak repair</a> for urgent leaks.</p>"
        quoteTitle = "Get a Free Written Residential Roof Estimate"
        serviceName = "Residential Roof Replacement"
        shortName = "Residential Roofing"
        included = @(
            "Full tear-off down to inspectable structural OSB/plywood decking",
            "Replacement of soft, delaminated, or water-rotted decking boards",
            "Heavy-duty breathable synthetic underlayment &amp; valley ice-and-water shield",
            "New aluminum drip edge, pipe boot flashings &amp; step flashing along walls",
            "Balanced soffit-to-ridge attic ventilation to reduce Texas summer AC heat",
            "Multi-pass magnetic nail sweeps across driveways, walkways &amp; lawns"
        )
        typesHeading = "Residential Roofing Systems Available Across Amarillo"
        types = @(
            @{ name = "UL 2218 Class 4 Impact Shingles"; desc = "Polymer-modified SBS asphalt shingles tested against 2-inch steel ball impacts without cracking, unlocking Texas property insurance discounts." }
            @{ name = "Architectural Dimensional Shingles"; desc = "Heavyweight laminated fiberglass shingles rated up to 110–130 mph winds with rich multi-tone curb appeal." }
            @{ name = "24-Gauge Standing Seam Metal"; desc = "Concealed-fastener steel panels built to last 50+ years with zero exposed screws to back out during High Plains thermal expansion." }
            @{ name = "Targeted Leak &amp; Flashing Repair"; desc = "Precision replacement of cracked neoprene vent boots, lifted valley shingles, and loose chimney counter-flashing on younger roofs." }
        )
        alt1Img = "{{IMG_HERO}}"
        alt1Alt = "Amarillo brick ranch home with Class 4 architectural shingle roof"
        alt1Title = "Why UL 2218 Class 4 Shingles Pay for Themselves in Amarillo"
        alt1Body = "<p>Under Texas Department of Insurance guidelines (Form TDI-542), major carriers including State Farm, USAA, Allstate, and Texas Farm Bureau frequently grant <strong>15% to 25% annual homeowners premium discounts</strong> when an eligible UL 2218 Class 4 roof is installed.</p><p>Over a 10-year span in the Panhandle Hail Corridor, those annual premium savings often exceed the minor upgrade difference over standard shingles.</p>"
        alt2Img = "{{IMG_METAL}}"
        alt2Alt = "Standing seam metal roof on West Texas Panhandle home"
        alt2Title = "Standing Seam Metal vs.Exposed-Fastener R-Panel Roofs"
        alt2Body = "<p>Exposed-fastener agricultural panels rely on hundreds of rubber washers that dry out and crack under Amarillo&#39;s UV glare, causing slow drips within 7 to 10 years. Hidden-clip standing seam metal panels allow steel to expand and contract freely across extreme Texas temperature shifts without loosening fasteners.</p>"
        steps = @(
            @{ title = "Free 21-Point Audit"; desc = "On-site photo inspection of shingles, flashing, gutters, and interior attic sheathing." }
            @{ title = "Material &amp; Color Selection"; desc = "Compare Class 4 shingles and metal profiles with transparent written estimates." }
            @{ title = "1–2 Day Installation"; desc = "Clean tear-off, decking check, synthetic dry-in, and high-wind fastening." }
            @{ title = "Warranty &amp; TDI-542 Cert"; desc = "Final magnetic sweep and Class 4 impact certificate provided for your insurer." }
        )
        symptoms = @(
            "Excessive ceramic asphalt granules piling at the bottom of your gutter downspouts",
            "Curling, brittle, or cupped shingle edges on south- and west-facing roof slopes",
            "Horizontal wind creases where gusts bent and fatigued shingle tabs",
            "Dark attic water streaks near plumbing stacks, valleys, or chimney crickets",
            "Roof age exceeding 15 to 18 years in the High Plains sun"
        )
        bookingTrigger = "Upgrading your roof soon? Pair your replacement with custom 6-inch seamless gutters to direct heavy rain clear of Amarillo clay foundations."
        costHeading = "Residential Roof Replacement Cost Factors in Amarillo"
        costDrivers = @(
            "Total roof area measured in roofing squares (1 square = 100 sq. ft.)",
            "Material choice: Standard Architectural vs. Class 4 Impact vs. Standing Seam Metal",
            "Roof pitch steepness, multiple valleys, dormers, and complex hip geometry",
            "Number of existing shingle layers requiring tear-off and disposal",
            "Extent of rotted plywood decking or rusted chimney/skylight flashing replacement"
        )
        costNote = "Standard single-family residential roofs in Amarillo typically complete in 1 to 2 days with clear line-item pricing provided upfront."
        whyBullets = @(
            "Matched exclusively with established, insured Texas Panhandle roofing crews",
            "Upgrades to synthetic underlayment and metal valley liners instead of cheap felt",
            "6-nail high-wind fastening options engineered for 70+ mph outflow gusts",
            "Full TDI Form TDI-542 Class 4 documentation for homeowner insurance discounts",
            "Complete protection of landscaping, AC condensers, and driveways during tear-off"
        )
        localPain = "<p>Amarillo neighborhoods feature both historic 1950s Wolflin roofs with plank decking and newer multi-gable Colonies homes with steep valleys. Plank-decked homes often require solid OSB overlayment to meet modern building codes and hold Class 4 warranty validity.</p>"
        compHeading = "Architectural Shingles vs. Class 4 Impact vs. Standing Seam Metal"
        compHeaders = @("Specification", "Architectural Shingles", "Class 4 Impact / Standing Seam Metal")
        compRows = @(
            @{ factor = "Hail Impact Defense"; colA = "Standard Class 1–3 protection"; colB = "UL 2218 Class 4 (2-inch steel ball rated)" }
            @{ factor = "High-Wind Rating"; colA = "110 mph standard rating"; colB = "130 mph (Class 4) to 140+ mph (Metal)" }
            @{ factor = "Texas Ins. Discount"; colA = "Not eligible"; colB = "15%–25% annual discount (TDI Form TDI-542)" }
            @{ factor = "Typical Lifespan"; colA = "15–20 Years in Panhandle sun"; colB = "25–30 Yrs (Class 4) / 50+ Yrs (Metal)" }
        )
        midCtaHeading = "Protect Your Amarillo Home With a Storm-Ready Roof System."
        faqs = @(
            @{ q = "How long does residential roof replacement take in Amarillo, TX?"; a = "Most single-family shingle roof replacements in Amarillo are completed in 1 to 2 business days from tear-off to final magnetic cleanup. Complex steep-slope estates, extensive decking replacement, or custom standing seam metal installations typically require 3 to 5 days." }
            @{ q = "Does homeowners insurance give a discount for Class 4 roofs in Amarillo?"; a = "Yes. Most Texas property insurers offer 15% to 25% annual premium discounts when you install UL 2218 Class 4 impact-resistant shingles or qualifying metal roofing and submit a signed TDI Form TDI-542 certificate after completion." }
            @{ q = "Can new shingles be installed over an old layer of shingles in Amarillo?"; a = "While building codes sometimes permit a second shingle layer, it is strongly discouraged in Amarillo. Overlaying traps solar attic heat, hides rotted OSB decking, voids many manufacturer Class 4 warranties, and reduces wind uplift performance." }
            @{ q = "Do I need a building permit for roof replacement in Amarillo?"; a = "Full structural re-roofing and decking alterations inside Amarillo city limits follow City of Amarillo Building Safety inspection codes, including mandatory drip edge and ice-and-water valley/eave guidelines. Experienced local crews pull required permits directly." }
            @{ q = "What is the best roof color for lowering cooling bills in West Texas?"; a = "Lighter gray weathered tones, cool-roof reflective architectural granules, and reflective standing seam metal panels reflect significantly more solar infrared radiation than jet-black shingles, helping ease summer AC demand across the Panhandle." }
        )
        related = @(
            @{ label = "24/7 Emergency Repair"; url = "/emergency-roof-repair/" }
            @{ label = "Storm &amp; Hail Damage"; url = "/storm-damage-roofing/" }
            @{ label = "Seamless Gutters"; url = "/gutter-installation/" }
            @{ label = "Exterior Siding"; url = "/siding/" }
        )
    }
    @{
        file = "service_storm.json"
        slug = "storm-damage-roofing"
        badge = "21-POINT PHOTO AUDIT &amp; HB 2102 COMPLIANT"
        h1 = "Storm, Hail &amp; Wind Damage Roof Repair in Amarillo, TX"
        subhead = "Independent pre-claim 21-point hail inspections, soft-metal bruising documentation, and ethical Texas insurance restoration support."
        heroIntro = "Filing an insurance claim before verifying damage leaves permanent zero-dollar claim marks on your CLUE report. Get a free, photo-documented 21-point inspection from local Amarillo storm specialists before calling your carrier."
        heroImg = "{{IMG_HAIL}}"
        heroAlt = "Roofing specialist chalking hail impacts inside a 10x10 test square in Amarillo TX"
        trustItems = @(
            @{ title = "Free 21-Point Audit"; sub = "Zero-obligation photo report" }
            @{ title = "Test-Square Proof"; sub = "10x10 hail strike verification" }
            @{ title = "Texas HB 2102 Legal"; sub = "Zero illegal deductible rebates" }
            @{ title = "365-Day Claim Guide"; sub = "Code &amp; supplement support" }
        )
        introHeading = "Why Independent Hail Inspection Must Come Before Your Insurance Call"
        introBody = "<p>Because Amarillo sits directly inside the Great Plains hail corridor, over 80% of damaging hail bruising is invisible from street level. High-velocity hailstones fracture the fiberglass mat beneath asphalt granules, causing gradual waterproofing failure months later. Dispatched local storm crews conduct non-destructive chalk test-square inspections across all directional slopes plus soft-metal vents, gutters, and window beading.</p><p>If you currently have water dripping indoors, visit our <a href='/emergency-roof-repair/' style='color:#EA580C;font-weight:700;'>24/7 emergency roof tarping hub</a> first. For deeper legal &amp; claim timelines, read our <a href='/2026/09/27/hail-damage-roof-repair-amarillo-guide/' style='color:#023E8A;font-weight:700;'>Amarillo Hail Damage Homeowner Guide</a>.</p>"
        quoteTitle = "Schedule Your Free Post-Storm 21-Point Photo Inspection"
        serviceName = "Hail & Storm Damage Inspection"
        shortName = "Storm Damage Restoration"
        included = @(
            "Directional 10x10 foot hail test-square count across N/S/E/W slopes",
            "Soft-metal collateral dent audit (box vents, turbine caps, AC fins, gutters)",
            "Wind-lift &amp; creased shingle seal-strip integrity test",
            "Attic check for fractured rafters, water staining, and wet insulation",
            "Clear pre-claim recommendation: Monitor, Repair, or File Insurance Claim",
            "Itemized Xactimate-compatible code documentation (drip edge, ice/water shield)"
        )
        typesHeading = "Types of Panhandle Storm Damage Restored"
        types = @(
            @{ name = "Hail Mat Bruising &amp; Granule Loss"; desc = "Spongy indentations where hailstones crushed protective granules and snapped underlying fiberglass mats." }
            @{ name = "Straight-Line Wind Uplift"; desc = "60–80 mph outflow gusts breaking factory thermal sealant strips and creasing tabs across eaves and rakes." }
            @{ name = "Soft-Metal &amp; Accessory Dents"; desc = "Documenting aluminum gutters, furnace flues, skylights, and fascia wraps that prove directional storm trajectory." }
            @{ name = "Code-Upgrade Supplementation"; desc = "Ensuring final restoration includes mandatory City of Amarillo drip edge, valley shield, and ridge vents." }
        )
        alt1Img = "{{IMG_EMERGENCY}}"
        alt1Alt = "Emergency storm tarping protecting damaged Amarillo roof before full restoration"
        alt1Title = "Understanding Texas House Bill 2102 (Deductible Law)"
        alt1Body = "<p>Under Texas House Bill 2102 (effective September 1, 2019), it is a state Class B misdemeanor for any roofing contractor to pay, waive, rebate, or absorb a homeowner&#39;s insurance deductible.</p><p>Insurers now frequently demand proof of deductible payment before releasing recoverable depreciation funds. Our network connects you strictly with ethical, law-abiding Amarillo roofers who keep your claim 100% clean and legal.</p>"
        alt2Img = "{{IMG_SHINGLES}}"
        alt2Alt = "Upgraded Class 4 impact-resistant shingle replacement after storm claim"
        alt2Title = "Upgrading to UL 2218 Class 4 During an Insurance Restoration"
        alt2Body = "<p>When an insurer approves a full storm replacement, many Amarillo homeowners choose to pay only the small material upgrade difference to step up from basic 3-tab or Class 2 shingles to a <strong>UL 2218 Class 4 impact roof</strong>—securing superior future protection and annual TDI-542 premium discounts.</p>"
        steps = @(
            @{ title = "Free 21-Point Photo Audit"; desc = "Verify whether hail hits meet carrier replacement thresholds (typically 8+ hits/square)." }
            @{ title = "Claim Filing &amp; Scope"; desc = "Open your claim with confirmed storm dates and clear collateral damage photos." }
            @{ title = "Adjuster Walk-Through"; desc = "Local specialist meets your adjuster on-site to ensure no code items or slopes are missed." }
            @{ title = "Restoration &amp; Final Invoice"; desc = "Complete roof build plus legal HB 2102 invoice to release final carrier depreciation." }
        )
        symptoms = @(
            "Dented aluminum gutter downspouts, window screens, or mailbox tops",
            "Circular dark bruised spots missing ceramic granules on south/west roof slopes",
            "Granule sand collecting inside gutters or below downspout splash blocks",
            "Lifted or torn ridge cap shingles following dry-line thunderstorms",
            "Cracked skylight domes or dented roof exhaust turbine vents"
        )
        bookingTrigger = "Texas Filing Window: Most homeowners policies enforce a 365-day deadline from the storm event date. Schedule your free photo audit well before the window closes."
        costHeading = "How Storm Insurance Claims &amp; Out-of-Pocket Costs Work"
        costDrivers = @(
            "Your policy&#39;s Wind/Hail Deductible (often 1%–2% of home insured dwelling value in TX)",
            "Actual Cash Value (ACV) initial check vs. Recoverable Depreciation final payout",
            "Mandatory Texas HB 2102 deductible payment verification before final release",
            "Optional out-of-pocket upgrades (such as stepping up to Class 4 or Standing Seam)",
            "Collateral items included in scope: gutters, window wraps, garage doors &amp; siding"
        )
        costNote = "Never let any contractor file a claim before showing you chalk-circled photo evidence of qualifying storm damage."
        whyBullets = @(
            "Honest pre-claim filter: we tell you clearly if damage does NOT justify a claim",
            "Complete 21-point photo package covering roof slopes, attic, gutters, and siding",
            "Familiarity with City of Amarillo building code requirements for claim supplements",
            "100% strict compliance with Texas HB 2102 deductible laws",
            "Smooth coordination between storm <a href='/siding/' style='color:#023E8A;'>siding</a>, <a href='/gutter-installation/' style='color:#023E8A;'>gutters</a>, and roof restoration"
        )
        localPain = "<p>Spring and summer dry-line storms across western Potter County routinely drop 1.5-inch to 2.5-inch hailstones in localized swaths from Bushland through Westgate and Wolflin. Even homes across the street from undamaged roofs can suffer severe localized impact bruising.</p>"
        compHeading = "Pre-Claim 21-Point Inspection vs. Calling Insurance Blindly"
        compHeaders = @("Comparison Step", "Calling Insurer Without Inspection", "Free 21-Point Photo Audit First")
        compRows = @(
            @{ factor = "Claim Threshold Clarity"; colA = "Unknown until adjuster arrives"; colB = "Verified 10x10 test-square count first" }
            @{ factor = "CLUE Report Risk"; colA = "Zero-dollar denial hurts claim history"; colB = "Avoid unnecessary filings on minor wear" }
            @{ factor = "Collateral Evidence"; colA = "Soft-metal dents often overlooked"; colB = "Full roof, gutter, vent &amp; siding photo log" }
            @{ factor = "Code Compliance"; colA = "Initial scope may omit drip edge/shield"; colB = "Line-item code specs documented upfront" }
        )
        midCtaHeading = "Recent Hail or High Winds Hit Your Street? Get a Free 21-Point Audit."
        faqs = @(
            @{ q = "How many hail hits per square are needed for roof replacement in Amarillo?"; a = "While exact criteria vary by insurance carrier and policy endorsement, most adjusters approve full slope or roof replacement when an inspection documents 8 to 10 verified hail bruises or mat fractures within a 10x10-foot test square (100 sq. ft.) across directional slopes." }
            @{ q = "How long do Texas homeowners have to file a hail damage roof claim?"; a = "Most Texas residential property policies allow 365 days (one year) from the official storm occurrence date to file a wind or hail claim, though some newer policies restrict reporting to 180 days. Scheduling a prompt inspection prevents expired-window denials." }
            @{ q = "Can a roofing contractor legally waive my insurance deductible in Texas?"; a = "No. Under Texas House Bill 2102, paying, waiving, or rebating an insurance deductible is illegal and carries criminal and civil penalties for both contractor and homeowner. Always request verified, itemized invoicing." }
            @{ q = "Will filing a hail claim raise my Amarillo homeowners insurance rate?"; a = "Individual weather claims are generally classified as catastrophic Act-of-God events rather than fault claims, though regional ZIP-code storm losses affect overall rates. Inspecting first prevents filing zero-payout claims that sit on your CLUE record." }
            @{ q = "What if only my gutters or window screens look dented?"; a = "Dented soft aluminum gutters and torn screens are classic indicators of 1-inch+ hail capable of fracturing asphalt shingle mats. Even if shingles appear intact from the yard, bruised fiberglass mats fail months later under West Texas UV heat." }
        )
        related = @(
            @{ label = "Hail Damage Claim Guide"; url = "/2026/09/27/hail-damage-roof-repair-amarillo-guide/" }
            @{ label = "24/7 Emergency Tarping"; url = "/emergency-roof-repair/" }
            @{ label = "Residential Replacement"; url = "/residential-roofing/" }
            @{ label = "Canyon TX Roofing"; url = "/canyon-tx-roofing/" }
        )
    }
    @{
        file = "service_commercial.json"
        slug = "commercial-roofing"
        badge = "TPO, EPDM, PVC &amp; FLAT ROOF SYSTEMS"
        h1 = "Commercial Roofing &amp; Flat Roof Repair in Amarillo, TX"
        subhead = "Heat-welded single-ply TPO membranes, EPDM rubber, metal retrofits, and silicone coatings for warehouses, offices, and I-40 retail facilities."
        heroIntro = "Flat and low-slope commercial roofs across Amarillo face ponding storm runoff, brutal UV thermal cycling, and 70 mph uplift along parapets. Connect with experienced commercial crews delivering durable, energy-efficient waterproofing."
        heroImg = "{{IMG_TPO}}"
        heroAlt = "White single-ply TPO commercial flat roof on an industrial warehouse in Amarillo TX"
        trustItems = @(
            @{ title = "TPO &amp; PVC Heat-Welded"; sub = "ASTM Class H storm specs" }
            @{ title = "Silicone Coatings"; sub = "Extend life without tear-off" }
            @{ title = "Low-Disruption Work"; sub = "Keep daily operations open" }
            @{ title = "Free Core &amp; Drone Audit"; sub = "Detailed commercial scope" }
        )
        introHeading = "Engineered Commercial Flat Roof &amp; Metal Retrofit Solutions"
        introBody = "<p>From distribution warehouses along Interstate 40 East and industrial shops near Borger Highway to medical plazas and multi-family complexes in Amarillo, low-slope roofs demand airtight seam welding and unobstructed scupper drainage. Our commercial network evaluates wet insulation saturation, cracked pitch pans, and HVAC curb flashings to recommend either targeted restoration coatings or full mechanically fastened TPO/EPDM assemblies.</p><p>Need urgent leak containment over retail inventory? Use our <a href='/emergency-roof-repair/' style='color:#EA580C;font-weight:700;'>24/7 emergency commercial dispatch</a>.</p>"
        quoteTitle = "Request a Commercial Roof Assessment &amp; Proposal"
        serviceName = "Commercial Flat Roofing"
        shortName = "Commercial Roofing"
        included = @(
            "Full membrane seam, parapet wall, and coping cap inspection",
            "Thermal moisture &amp; insulation saturation evaluation prior to coating",
            "HVAC curb, pipe penetration, and pitch-pan flashing sealing",
            "Scupper, internal roof drain, and overflow drainage clearing",
            "Energy-reflective white cool-roof options to reduce warehouse HVAC loads",
            "Phased scheduling minimizing disruption to tenants, staff, and loading docks"
        )
        typesHeading = "Commercial Roofing Systems Installed in the Texas Panhandle"
        types = @(
            @{ name = "TPO Single-Ply Membranes"; desc = "Bright white heat-welded seams stronger than the sheet itself, reflecting summer UV radiation and slashing commercial cooling bills." }
            @{ name = "EPDM Rubber &amp; PVC Systems"; desc = "High-flexibility elastomerics and chemical-resistant PVC ideal for restaurants, grease exhausts, and mechanical rooftops." }
            @{ name = "Silicone &amp; Acrylic Roof Coatings"; desc = "Seamless fluid-applied restoration membranes over structurally dry modified bitumen or metal roofs—avoiding costly tear-off disruption." }
            @{ name = "Commercial Metal Retrofits"; desc = "Flute-fill insulation + TPO overlay or standing seam upgrades for aging industrial steel warehouses and agricultural barns." }
        )
        alt1Img = "{{IMG_TPO}}"
        alt1Alt = "Commercial retail building with energy-efficient white TPO roof membrane in Amarillo"
        alt1Title = "Restoring Aging Flat Roofs With Silicone Coatings vs. Full Tear-Off"
        alt1Body = "<p>If your existing commercial built-up roof (BUR), modified bitumen, or metal roof has dry insulation underneath, a high-solids <strong>silicone elastomeric roof coating</strong> seals micro-cracks, stops ponding water leaks, and frequently qualifies as a routine building maintenance expense rather than a capital tear-off.</p>"
        alt2Img = "{{IMG_HAIL}}"
        alt2Alt = "Commercial storm and hail inspection documentation on Amarillo flat roof"
        alt2Title = "Commercial Hail &amp; Wind Insurance Documentation"
        alt2Body = "<p>Commercial roofs across Amarillo frequently suffer hidden hail bruising to soft polyisocyanurate insulation boards beneath TPO/EPDM membranes. Detailed core and photo testing proves sub-membrane compression for commercial property policies.</p>"
        steps = @(
            @{ title = "Commercial Roof Survey"; desc = "Measure roof squares, inspect HVAC curbs, parapet walls, and core moisture." }
            @{ title = "Lifecycle Proposal"; desc = "Compare restoration coating vs. mechanically attached or adhered membrane options." }
            @{ title = "Low-Noise Installation"; desc = "Coordinate crane staging and staging zones around active business hours." }
            @{ title = "Warranty &amp; Care Plan"; desc = "Deliver NDL/material specs and optional bi-annual drain maintenance." }
        )
        symptoms = @(
            "Ponding rainwater standing on flat sections more than 48 hours after rain",
            "Blistering, alligatoring, or split seams on modified bitumen roofs",
            "Open lap seams or lifted flashing around rooftop HVAC and swamp cooler units",
            "Rust perforation and loosened fasteners on metal warehouse panels",
            "Ceiling tile stains inside retail aisles, offices, or bay warehouses"
        )
        bookingTrigger = "Proactive Commercial Check: Fixing failing seams or applying a silicone restoration coat before insulation gets wet saves up to 50% vs. full tear-off."
        costHeading = "Commercial Roof Cost &amp; Value Variables"
        costDrivers = @(
            "Total roof square footage and existing substrate (metal, concrete, wood, gypsum)",
            "Qualification for seamless roof coating vs. full tear-off &amp; polyiso insulation",
            "Number of rooftop HVAC units, exhaust fans, skylights, and parapet walls",
            "Membrane thickness (60-mil vs. 80-mil TPO) and wind-uplift fastening density",
            "Multi-year NDL (No Dollar Limit) manufacturer warranty options"
        )
        costNote = "Reflective white TPO and silicone systems substantially lower West Texas summer rooftop temperatures, easing commercial HVAC strain."
        whyBullets = @(
            "Specialists experienced in Amarillo I-40 industrial, retail, and agricultural facilities",
            "Honest dry-vs-wet insulation checks before recommending roof coatings",
            "Clean heat-welded TPO seams rated against 120 mph High Plains wind uplift",
            "Minimal interruption to warehouse loading bays and customer storefronts",
            "Full <a href='/storm-damage-roofing/' style='color:#023E8A;'>commercial hail documentation</a> for multi-unit property owners"
        )
        localPain = "<p>Flat roofs along Amarillo&#39;s commercial corridors take double punishment: afternoon solar UV heats dark EPDM/BUR roofs above 150°F, followed by sudden storm wind uplift at roof edges and unbaffled parapet walls.</p>"
        compHeading = "Silicone Roof Coating Restoration vs. Full TPO Replacement"
        compHeaders = @("Factor", "Silicone Roof Coating", "New TPO Membrane Replacement")
        compRows = @(
            @{ factor = "Best Application"; colA = "Structurally sound, dry substrate roofs"; colB = "Wet insulation or failing aged tear-offs" }
            @{ factor = "Business Disruption"; colA = "Minimal noise, zero tear-off debris"; colB = "Moderate crane/tear-off staging required" }
            @{ factor = "Ponding Water Defense"; colA = "Seamless, resists permanent ponding"; colB = "Tapered insulation fixes drainage slopes" }
            @{ factor = "Expected Lifecycle"; colA = "10–15+ Years (re-coatable)"; colB = "20–30 Years heat-welded system" }
        )
        midCtaHeading = "Need a Commercial Flat Roof Bid or Leak Assessment in Amarillo?"
        faqs = @(
            @{ q = "How do I know if my commercial flat roof can be coated instead of replaced?"; a = "A flat roof qualifies for silicone or elastomeric restoration coating only if the underlying insulation and structural deck are dry and intact. If moisture scans reveal saturated insulation exceeding 25% of the roof area, full tear-off and new TPO replacement is required." }
            @{ q = "Why is white TPO roofing so popular for Amarillo commercial buildings?"; a = "White heat-welded TPO reflects intense Texas Panhandle UV sunlight, lowering rooftop surface temperatures by 40 to 60 degrees compared to dark asphalt membranes while providing ASTM Class H resistance to 120 mph wind uplift and hail impact." }
            @{ q = "Can commercial roof work proceed while our store or warehouse stays open?"; a = "Yes. Experienced commercial crews coordinate dumpster placement, staging areas, and noisier fastening tasks around customer entrances and loading bay schedules so your daily operations continue smoothly." }
            @{ q = "What causes most flat roof leaks around Amarillo HVAC units?"; a = "Seasonal wind gusts vibrate rooftop units while extreme summer-to-winter temperature swings crack brittle pitch pockets and aged curb caulking. Proper heat-welded TPO curb boots and metal counter-flashing eliminate these recurring leaks." }
            @{ q = "Do commercial crews service surrounding towns like Hereford and Borger?"; a = "Yes. Commercial and agricultural crews cover Amarillo plus <a href='/borger-tx-roofing/' style='color:#023E8A;'>Borger</a> industrial shops, <a href='/hereford-tx/' style='color:#023E8A;'>Hereford</a> agricultural storage facilities, and <a href='/canyon-tx-roofing/' style='color:#023E8A;'>Canyon</a> commercial buildings." }
        )
        related = @(
            @{ label = "24/7 Emergency Repair"; url = "/emergency-roof-repair/" }
            @{ label = "Storm &amp; Hail Claims"; url = "/storm-damage-roofing/" }
            @{ label = "Borger TX Roofing"; url = "/borger-tx-roofing/" }
            @{ label = "Hereford TX Roofing"; url = "/hereford-tx/" }
        )
    }
    @{
        file = "service_gutters.json"
        slug = "gutter-installation"
        badge = "ON-SITE SEAMLESS ALUMINUM FABRICATION"
        h1 = "Seamless Gutter Installation &amp; Repair in Amarillo, TX"
        subhead = "Custom 5-inch and 6-inch seamless aluminum gutters, oversized 3x4 downspouts, and drainage solutions engineered for Panhandle cloudbursts."
        heroIntro = "In Amarillo&#39;s expansive clay soil, dumping thousands of gallons of roof runoff beside your slab leads to costly foundation heaving, cracks, and fascia rot. Protect your perimeter with heavy-gauge seamless gutters custom-extruded at your property."
        heroImg = "{{IMG_GUTTERS}}"
        heroAlt = "Custom dark bronze 6-inch seamless aluminum rain gutters on an Amarillo home"
        trustItems = @(
            @{ title = "On-Site Extrusion"; sub = "Continuous zero-seam runs" }
            @{ title = "5&quot; &amp; 6&quot; Heavy Gauge"; sub = ".027 / .032 aluminum specs" }
            @{ title = "3x4&quot; Downspouts"; sub = "High-volume storm capacity" }
            @{ title = "Hidden Screw Hangers"; sub = "No loose spikes backing out" }
        )
        introHeading = "Why Heavy-Gauge Seamless Gutters Matter on the High Plains"
        introBody = "<p>While Amarillo sees dry stretches, Panhandle supercells regularly drop 2 to 4 inches of rain in under an hour. Builder-grade sectional gutters leak at every seam, sag from weak spike-and-ferrule nails, and overflow directly onto perimeter clay soil. Seamless gutters rolled on-site eliminate mid-span joints and anchor into rafters with heavy internal screw hangers.</p><p>Replacing your roof? Combine your project with <a href='/residential-roofing/' style='color:#023E8A;font-weight:700;'>residential roof replacement</a> or inspect <a href='/siding/' style='color:#023E8A;font-weight:700;'>exterior siding protection</a>.</p>"
        quoteTitle = "Get a Free Seamless Gutter Measurement &amp; Quote"
        serviceName = "Seamless Gutter Installation"
        shortName = "Seamless Gutters"
        included = @(
            "On-site roll-forming to exact eave lengths with zero mid-run seams",
            "Heavy-gauge .027 or .032 aluminum K-style 5-inch or 6-inch profiles",
            "Internal hidden screw hangers spaced 24 inches (higher wind hold)",
            "Oversized 3x4 inch commercial-capacity downspouts &amp; concrete splash blocks",
            "Sealant-lined mitered corners and end caps with 20+ year leak defense",
            "Optional steel micro-mesh leaf &amp; hail-debris gutter guards"
        )
        typesHeading = "Gutter &amp; Drainage Options for Amarillo Homes"
        types = @(
            @{ name = "5-Inch Seamless K-Style"; desc = "Clean architectural fit for standard residential rooflines with single-story eaves and moderate roof pitches." }
            @{ name = "6-Inch High-Capacity Gutters"; desc = "Handles 40% more water volume during sudden Panhandle downpours—essential for steep roofs, valleys, and metal panels." }
            @{ name = "Oversized 3x4 Downspouts"; desc = "Prevents leaf and shingle granule clogs while shooting water 5+ feet away from foundation beams." }
            @{ name = "Hail-Damaged Gutter Replacement"; desc = "Documenting dented gutters and downspouts for inclusion in post-hail insurance restoration scopes." }
        )
        alt1Img = "{{IMG_GUTTERS}}"
        alt1Alt = "Seamless gutter and downspout routing water away from foundation"
        alt1Title = "Protecting Potter &amp; Randall County Clay Foundations"
        alt1Body = "<p>Amarillo sits atop shrink-swell clay soils that expand violently when saturated by overflowing roof valleys and shrink during West Texas droughts. Directing roof runoff cleanly through 6-inch gutters and extended downspouts prevents uneven slab lifting, sticking interior doors, and patio cracking.</p>"
        alt2Img = "{{IMG_METAL}}"
        alt2Alt = "Heavy-duty drainage paired with standing seam metal roof in Panhandle"
        alt2Title = "Special Sizing Required for Standing Seam Metal Roofs"
        alt2Body = "<p>Water cascades off smooth standing seam steel panels nearly twice as fast as textured asphalt shingles. Pairing a metal roof with undersized 5-inch gutters causes rainwater to overshoot the gutter lip completely—making <strong>6-inch seamless gutters + 3x4 downspouts</strong> mandatory on metal builds.</p>"
        steps = @(
            @{ title = "Perimeter Measurement"; desc = "Measure linear footage, roof pitch runoff load, and ideal downspout placement." }
            @{ title = "Color &amp; Profile Match"; desc = "Select from baked-enamel aluminum finishes matching fascia and siding trim." }
            @{ title = "On-Site Roll &amp; Hang"; desc = "Extrude continuous seamless lengths on-site and fasten with screw brackets." }
            @{ title = "Flow &amp; Pitch Check"; desc = "Verify proper slope toward every downspout and haul away old dented metal." }
        )
        symptoms = @(
            "Water pouring over gutter rims or behind fascia boards during heavy rain",
            "Gutter spikes pulling out of rotted wooden fascia tails",
            "Dented, hail-pockmarked gutter aprons and crushed downspout elbows",
            "Eroded soil trenches or standing puddles right beside your home&#39;s slab",
            "Peeling soffit paint or stained exterior brick beneath roof valleys"
        )
        bookingTrigger = "Notice Hail Dents on Your Gutters? Aluminum gutters show hail strikes clearly—schedule a free 21-point roof &amp; gutter audit before your storm claim window closes."
        costHeading = "Seamless Gutter Installation Cost Drivers"
        costDrivers = @(
            "Total linear footage of roofline eaves around home or shop",
            "Gutter width &amp; gauge upgrade (5-inch vs. 6-inch .032 heavy-duty aluminum)",
            "Number of mitered corners, second-story pitches, and 3x4 downspouts",
            "Replacement of water-damaged wooden fascia boards before hanging",
            "Addition of stainless micro-mesh gutter guards"
        )
        costNote = "Most single-family seamless gutter installations in Amarillo finish cleanly in half a day with upfront per-foot pricing."
        whyBullets = @(
            "True zero-seam fabrication rolled directly at your driveway",
            "Hidden internal screw hangers engineered to resist 70+ mph Panhandle gusts",
            "6-inch &amp; 3x4 high-volume sizing ready for intense West Texas cloudbursts",
            "Full hail dent documentation for insurance storm restoration scopes",
            "Clean coordination with new <a href='/residential-roofing/' style='color:#023E8A;'>roofing</a> and <a href='/siding/' style='color:#023E8A;'>siding</a> colors"
        )
        localPain = "<p>Amarillo trees like elms and cottonwoods drop heavy spring seed pods and fall leaves that clog narrow 2x3 downspouts, while storm winds rip away old nail-hung sectional gutters.</p>"
        compHeading = "Sectional Store Gutters vs. Custom On-Site Seamless Gutters"
        compHeaders = @("Feature", "DIY Sectional Gutters", "On-Site Seamless Aluminum (.027/.032)")
        compRows = @(
            @{ factor = "Leak Risk"; colA = "Joint seams every 10 ft split &amp; drip"; colB = "Zero seams along straight roof runs" }
            @{ factor = "Wind &amp; Fasteners"; colA = "Short spikes pull loose in fascia"; colB = "Hidden screw hangers anchored into rafters" }
            @{ factor = "Storm Volume"; colA = "Small 4–5 in. capacity overflows easily"; colB = "Available 6 in. + 3x4 in. oversized drops" }
            @{ factor = "Appearance"; colA = "Visible splices and uneven sagging"; colB = "Continuous custom-fitted architectural lines" }
        )
        midCtaHeading = "Stop Foundation Runoff &amp; Sagging Gutters Today."
        faqs = @(
            @{ q = "Should I get 5-inch or 6-inch seamless gutters in Amarillo, TX?"; a = "For most Amarillo homes with steep-pitched architectural shingles, large roof valleys, or standing seam metal roofs, 6-inch seamless gutters with 3x4 downspouts are strongly recommended. They hold 40% more storm volume during sudden Panhandle downpours without overshooting." }
            @{ q = "Are seamless gutters covered by hail insurance claims?"; a = "Yes, if storm hail visibly dents your existing aluminum gutters and downspouts, insurance carriers frequently include gutter replacement as collateral storm damage alongside roof restoration scopes." }
            @{ q = "How are seamless gutters attached so they do not blow off in Amarillo winds?"; a = "Quality seamless installations replace outdated gutter spikes with hidden internal aluminum screw hangers driven through the fascia directly into structural rafter tails every 24 inches, preventing sagging and wind detachment." }
            @{ q = "How long does it take to install seamless gutters on an average home?"; a = "A standard 150 to 250 linear-foot residential seamless gutter and downspout installation is rolled on-site and mounted within 3 to 5 hours." }
            @{ q = "Do seamless gutters protect my home&#39;s foundation in Potter County?"; a = "Yes. By capturing heavy roof runoff and discharging it 4 to 6 feet clear of your concrete perimeter via downspouts and splash blocks, seamless gutters reduce shrink-swell clay soil shifting around slabs." }
        )
        related = @(
            @{ label = "Residential Roofing"; url = "/residential-roofing/" }
            @{ label = "Exterior Siding"; url = "/siding/" }
            @{ label = "Storm Damage Claims"; url = "/storm-damage-roofing/" }
            @{ label = "Bushland TX Roofing"; url = "/bushland-tx-roofing/" }
        )
    }
    @{
        file = "service_siding.json"
        slug = "siding"
        badge = "FIBER-CEMENT, STEEL &amp; INSULATED VINYL"
        h1 = "Exterior Siding Installation &amp; Replacement in Amarillo, TX"
        subhead = "Hail-resistant James Hardie fiber-cement, heavy-gauge steel, and insulated vinyl siding engineered for High Plains wind, dust, and sun."
        heroIntro = "Cracked vinyl panels, rotting wood trim, and hail-pitted exterior walls destroy curb appeal and send summer cooling bills soaring. Upgrade your Amarillo home with impact-resistant siding built for West Texas weather."
        heroImg = "{{IMG_GUTTERS}}"
        heroAlt = "Crisp light-gray fiber-cement lap siding and dark bronze gutters on an Amarillo home"
        trustItems = @(
            @{ title = "James Hardie Fiber-Cement"; sub = "Fire, hail &amp; rot resistant" }
            @{ title = "Heavy-Gauge Steel"; sub = "Top dent &amp; wind endurance" }
            @{ title = "Storm Claim Support"; sub = "Hail-cracked siding audits" }
            @{ title = "R-Value Upgrades"; sub = "Housewrap &amp; foam insulation" }
        )
        introHeading = "Durable Exterior Cladding Engineered for Amarillo Hail &amp; Wind-Driven Grit"
        introBody = "<p>West Texas winds carry fine abrasive dust while severe hailstorms shatter brittle aged vinyl siding along north- and west-facing walls. Replacing damaged siding with <strong>James Hardie fiber-cement boards</strong>, seamless steel cladding, or thick insulated vinyl—paired with breathable housewrap and proper window flashing—seals your building envelope against drafts, moisture, and pests.</p><p>Coordinate your exterior remodel seamlessly with <a href='/gutter-installation/' style='color:#023E8A;font-weight:700;'>custom seamless gutters</a> and <a href='/residential-roofing/' style='color:#023E8A;font-weight:700;'>Class 4 residential roofing</a>.</p>"
        quoteTitle = "Request a Free Exterior Siding Inspection &amp; Estimate"
        serviceName = "Exterior Siding Replacement"
        shortName = "Exterior Siding"
        included = @(
            "Careful tear-off and inspection of underlying wall sheathing for hidden rot",
            "Breathable moisture-barrier housewrap &amp; window/door flashing tape",
            "Precision installation of fiber-cement, steel, or heavy-gauge insulated vinyl",
            "Custom aluminum fascia, soffit vent, and window trim wrapping",
            "Color-matched elastomeric caulking at all corners and trim joints",
            "Full hail-crack &amp; storm elevation documentation for insurance claims"
        )
        typesHeading = "Exterior Siding Materials Built for Amarillo Properties"
        types = @(
            @{ name = "James Hardie Fiber-Cement"; desc = "Non-combustible cementitious boards impervious to hail cracking, woodpeckers, termites, and extreme Panhandle temperature shifts." }
            @{ name = "Heavy-Gauge Steel Siding"; desc = "Seamless or lap steel cladding offering maximum wind-uplift strength and zero warping under relentless West Texas sun." }
            @{ name = "Insulated &amp; .046&quot; Vinyl Siding"; desc = "Thick hail-resistant vinyl backed with rigid contour foam for better noise damping and R-value energy savings." }
            @{ name = "Soffit, Fascia &amp; Trim Wraps"; desc = "Vented aluminum soffits and coil-wrapped fascia boards eliminating exterior repainting maintenance forever." }
        )
        alt1Img = "{{IMG_GUTTERS}}"
        alt1Alt = "Fiber-cement lap siding paired with stone trim and bronze downspouts"
        alt1Title = "Stopping Hidden Wall Rot &amp; High Summer AC Bills"
        alt1Body = "<p>Cracked siding corners and unsealed window flashing allow driving Panhandle rain to wick behind wall studs silently. Installing modern breathable weather-resistive barriers (WRB) with continuous foam underlayment lowers conductive summer heat transfer into living rooms.</p>"
        alt2Img = "{{IMG_HAIL}}"
        alt2Alt = "Inspecting storm and hail damage for insurance restoration"
        alt2Title = "Matching Discontinued Vinyl Siding After Hailstorms"
        alt2Body = "<p>When golf-ball hail shatters brittle vinyl on one elevation of your home, matching faded 15-year-old profiles is often impossible. Photo-documenting discontinued siding and damaged corner posts helps support full matching elevation scopes on storm claims.</p>"
        steps = @(
            @{ title = "Elevation Assessment"; desc = "Measure wall square footage, inspect trim, and document hail cracks." }
            @{ title = "Material &amp; Trim Choice"; desc = "Choose fiber-cement, steel, or insulated vinyl profiles and soffit finishes." }
            @{ title = "Wrap &amp; Install"; desc = "Apply housewrap, window flashing, and precision-spaced siding courses." }
            @{ title = "Final Seal &amp; Walkthrough"; desc = "Check caulk lines, vent airflow, and clear all fasteners from landscaping." }
        )
        symptoms = @(
            "Crescent-shaped cracks or holes punched through vinyl siding after hail",
            "Buckling, warped, or sun-faded panels on south and west walls",
            "Soft, flaking, or swollen wood composite siding near foundation splash zones",
            "Peeling paint on fascia boards and sagging soffit panels",
            "Drafty interior walls and rising summer/winter HVAC utility bills"
        )
        bookingTrigger = "Hail Punched Holes in Your Siding? Directional hailstorms often damage siding alongside roof slopes—have both documented in one free inspection."
        costHeading = "Amarillo Exterior Siding Replacement Cost Drivers"
        costDrivers = @(
            "Wall area (measured in 100 sq. ft. squares) and multi-story scaffolding needs",
            "Material selection: Insulated Vinyl vs. Steel vs. James Hardie Fiber-Cement",
            "Repair of water-damaged OSB wall sheathing or rotted sill trim",
            "Upgrades to continuous rigid foam board insulation and soffit/fascia wraps",
            "Window/door trim count and corner detailing"
        )
        costNote = "Fiber-cement and steel cladding carry higher upfront investment than vinyl, delivering decades of hail defense and superior home resale value."
        whyBullets = @(
            "Local crews skilled in HardiePlank blind-nailing, steel locks, and vinyl expansion",
            "Proper weather-barrier housewrap &amp; window flashing on every project",
            "Integrated <a href='/gutter-installation/' style='color:#023E8A;'>gutter</a>, soffit, and <a href='/residential-roofing/' style='color:#023E8A;'>roofing</a> exterior color coordination",
            "Full hail damage elevation photography for Texas property claims",
            "Upfront itemized quotes with zero hidden disposal fees"
        )
        localPain = "<p>Older Amarillo homes often suffer from decaying 1980s hardboard wood siding that swells whenever sprinkler spray or blowing rain hits lower courses. Replacing it with moisture-proof fiber-cement permanently solves trim rot.</p>"
        compHeading = "James Hardie Fiber-Cement vs. Heavy Vinyl vs. Steel Siding"
        compHeaders = @("Factor", "Thick Insulated Vinyl", "James Hardie Fiber-Cement / Steel")
        compRows = @(
            @{ factor = "Hail Impact Resistance"; colA = "Good (in warm weather); cracks if cold"; colB = "Superior year-round hail &amp; debris defense" }
            @{ factor = "High Plains UV &amp; Heat"; colA = "Can warp near dark trim or reflections"; colB = "Zero warping or melting in extreme heat" }
            @{ factor = "Fire &amp; Termite Safety"; colA = "Melts under high radiant heat"; colB = "Non-combustible &amp; pest-proof" }
            @{ factor = "Expected Lifespan"; colA = "20–30 Years"; colB = "40–50+ Years" }
        )
        midCtaHeading = "Refresh &amp; Hail-Proof Your Home&#39;s Exterior Siding Today."
        faqs = @(
            @{ q = "What siding holds up best to Amarillo hail and high winds?"; a = "James Hardie fiber-cement siding and heavy-gauge seamless steel siding offer the highest resistance to Amarillo hail impacts, 70+ mph wind gusts, and intense UV fading without cracking or warping during winter cold snaps." }
            @{ q = "Does homeowners insurance cover hail-damaged vinyl siding in Texas?"; a = "Yes. Cracks, holes, and chipped corner posts caused by verified hailstorms are typically covered under your dwelling policy, and discontinued profiles that cannot be matched may qualify for full elevation replacement." }
            @{ q = "Why does housewrap under siding matter so much in the Texas Panhandle?"; a = "Breathable weather-resistive barriers like Tyvek prevent wind-driven dust and blowing rainwater from infiltrating wall framing while allowing trapped interior humidity to escape safely, preventing hidden wall mold." }
            @{ q = "Can siding replacement be combined with new soffits, fascia, and gutters?"; a = "Yes. Replacing weathered fascia, vented aluminum soffits, and seamless gutters during a siding project provides a completely sealed exterior envelope and ensures clean color coordination." }
            @{ q = "How long does exterior siding installation take on a typical Amarillo home?"; a = "Most single-family exterior siding projects take 4 to 7 business days depending on home size, trim wrapping complexity, and whether damaged wall sheathing requires replacement." }
        )
        related = @(
            @{ label = "Residential Roofing"; url = "/residential-roofing/" }
            @{ label = "Seamless Gutters"; url = "/gutter-installation/" }
            @{ label = "Storm &amp; Hail Claims"; url = "/storm-damage-roofing/" }
            @{ label = "Canyon TX Roofing"; url = "/canyon-tx-roofing/" }
        )
    }
)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
foreach ($cfg in $serviceConfigs) {
    $containers = New-ServicePageLayout $cfg
    $jsonStr = $containers | ConvertTo-Json -Depth 12
    $outFile = "e:\Documents\Downloads\Amarillo\v2_rebuild\$($cfg.file)"
    [System.IO.File]::WriteAllText($outFile, $jsonStr, $utf8NoBom)
    Write-Output "Generated $($cfg.file) ($($containers.Count) containers, $($jsonStr.Length) chars)"
}
