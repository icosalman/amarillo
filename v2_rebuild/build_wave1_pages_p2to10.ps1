# build_wave1_pages_p2to10.ps1
# Wave 1 Pages 2-10: HTML Content Functions + Deployment
# Append to build_wave1_pages.ps1 or run after it (parent IDs already fetched)
# Mode B, Class 46 20-Block, AEO BLUF, GEO EAV Tables, Reverse Silo

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

if (-not $WpUser) { $WpUser = if ($env:WP_USER) { $env:WP_USER } else { "admin" } }
if (-not $WpAppPass) { $WpAppPass = $env:WP_APP_PASS }
if (-not $WpAppPass) { Write-Error "Set `$WpAppPass or `$env:WP_APP_PASS before running."; return }
$baseUrl   = "https://amarilloroofingcontractor.com"
$auth      = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$hdr       = @{ Authorization = "Basic $auth" }
$jsonHdr   = @{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }
$imgBase   = "$baseUrl/wp-content/uploads/2026/11"
$imgW1     = "$baseUrl/wp-content/uploads/2026/11"

# =========================================================================
# HELPER: Deploy one page as WP hierarchical child + raw HTML content
# =========================================================================
function Deploy-WavePage($title, $slug, $parentSlug, $htmlContent, $isRoot = $false) {
    $parentId = 0
    if (-not $isRoot -and $parentSlug) {
        $parentPages = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$parentSlug&status=any" -Headers $hdr
        if ($parentPages.Count -gt 0) { $parentId = $parentPages[0].id }
    }
    $existing = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$slug&status=any" -Headers $hdr
    $body = @{ title = $title; slug = $slug; status = "publish"; content = $htmlContent; template = "elementor_header_footer" }
    if ($parentId -gt 0) { $body.parent = $parentId }
    $bodyJson = $body | ConvertTo-Json -Depth 5
    if ($existing.Count -gt 0) {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$($existing[0].id)" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Updated: $slug (ID: $($page.id), parent: $parentId) -> $($page.link)"
    } else {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Created: $slug (ID: $($page.id), parent: $parentId) -> $($page.link)"
    }
    return $page.id
}

# =========================================================================
# PAGE 2 (Pillar 1): /emergency-roof-repair/active-roof-leak-repair/
# Primary KW: same day roof leak repair Amarillo TX
# =========================================================================
function Get-ActiveLeakPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<!-- BREADCRUMB -->
<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/emergency-roof-repair/" style="color:#023E8A;text-decoration:none;">24/7 Emergency Roofing</a> &rsaquo;
  <span style="color:#475569;">Same-Day Active Leak Repair</span>
</nav>

<!-- BLOCK 01: HERO -->
<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(220,38,38,0.25);border:1px solid rgba(220,38,38,0.5);color:#FCA5A5;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">&#9888; ACTIVE WATER INTRUSION &bull; SAME-DAY DISPATCH</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Same-Day Active Roof Leak Repair in Amarillo, TX</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Ceiling dripping or attic saturated? Emergency leak-stop crews arrive same day in Amarillo. Call now&mdash;water damage doubles every 24 hours.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Active roof leaks in the Texas Panhandle escalate quickly: OSB decking absorbs moisture within hours, drywall deteriorates, and mold colonizes in 24&ndash;48 hours at Amarillo&rsquo;s summer humidity levels. Our network dispatches trained emergency leak-stop crews with pipe boot replacement kits, temporary membrane patches, interior plastic containment, and thermal moisture meters.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#DC2626;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; Call (806) 699-8464 NOW</a>
        <a href="#leak-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Same-Day Dispatch &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Emergency same-day roof leak repair in Amarillo TX - attic water intrusion inspection" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- BLOCK 03: TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#FEF2F2;border:1px solid #FECACA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Same-Day Emergency Response</div><div style="color:#475569;font-size:13px;">Amarillo &amp; Texas Panhandle</div></div>
  </div>
  <div style="background:#FEF2F2;border:1px solid #FECACA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Thermal Moisture Detection</div><div style="color:#475569;font-size:13px;">Trace leak source precisely</div></div>
  </div>
  <div style="background:#FEF2F2;border:1px solid #FECACA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Plastic Containment Installed</div><div style="color:#475569;font-size:13px;">Protect interiors during repair</div></div>
  </div>
  <div style="background:#FEF2F2;border:1px solid #FECACA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- BLOCK 04: AEO BLUF INTRO -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Is Same-Day Active Roof Leak Repair in Amarillo?</h2>
  <div style="background:#FEF2F2;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Same-day active roof leak repair means an emergency crew arrives within hours to stop water entering your Amarillo home&mdash;using thermal moisture meters to pinpoint the source, temporary waterproof membrane patches at pipe boots or flashing failures, interior plastic containment to protect ceilings, and an HB 2102-compliant invoice for insurance documentation.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">The Texas Panhandle averages 4&ndash;6 significant hail events annually, and Amarillo&rsquo;s clay-heavy soil creates foundation movement that stresses pipe boot flashings and valley seams year-round. When a ceiling stain appears or attic drip starts, the intrusion point is rarely directly above the visible water&mdash;thermal imaging and systematic probing are needed to trace the true source.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Our emergency leak-stop service deploys crews with FLIR thermal cameras, moisture meters, temporary polymer membrane patches, and interior plastic sheeting to stop the immediate damage while permanent repair is scheduled. Every job includes timestamped documentation for insurance claims under <strong>Texas HB 2102</strong>.</p>
</div>

<!-- BLOCK 05: QUICK QUOTE BAR -->
<div id="leak-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#9889; Request Same-Day Leak Repair Now</div>
    <div style="color:#CBD5E1;font-size:13px;">Amarillo &bull; Canyon &bull; Bushland &bull; Borger &bull; Pampa</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Amarillo ZIP or Neighborhood" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Same-Day Active Roof Leak Repair">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#DC2626;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Stop My Leak &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- BLOCK 06: WHAT IS INCLUDED -->
<div style="background:#FEF2F2;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;padding:22px 24px;margin-bottom:36px;">
  <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 14px 0;">What Our Same-Day Leak Repair Service Includes</h2>
  <ul style="list-style:none;padding:0;margin:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:8px 24px;color:#1E293B;font-size:15px;line-height:1.65;">
    <li><strong>&#10003;</strong> Thermal moisture detection to trace leak origin precisely</li>
    <li><strong>&#10003;</strong> Emergency pipe boot replacement or temporary cap-and-seal</li>
    <li><strong>&#10003;</strong> Valley flashing re-seal with elastomeric membrane</li>
    <li><strong>&#10003;</strong> Interior plastic containment system (ceiling &amp; walls)</li>
    <li><strong>&#10003;</strong> Roof deck assessment for OSB saturation depth</li>
    <li><strong>&#10003;</strong> Timestamped photo report for insurance adjuster</li>
    <li><strong>&#10003;</strong> Written scope of permanent repair recommendations</li>
    <li><strong>&#10003;</strong> HB 2102-compliant itemized mitigation invoice</li>
  </ul>
</div>

<!-- BLOCK 07: COMMON LEAK SOURCES -->
<h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Most Common Amarillo Roof Leak Sources We Repair Same-Day</h2>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;margin-bottom:48px;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#DC2626;font-size:17px;font-weight:700;margin:0 0 8px 0;">Pipe Boot Flashing Failure</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Neoprene pipe boot collars harden and crack in Amarillo&rsquo;s UV intensity within 10&ndash;15 years. Replacement with EPDM or thermoplastic boots stops this leading Panhandle leak cause immediately.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#DC2626;font-size:17px;font-weight:700;margin:0 0 8px 0;">Storm-Cracked Ridge Vents</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Hail impacts crack ridge vent baffles at the highest-moisture exposure point. Same-day crews seal or replace damaged ridge vent sections and waterproof the ridge cap area.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#DC2626;font-size:17px;font-weight:700;margin:0 0 8px 0;">Valley Flashing Separation</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Open valleys accumulate Texas Panhandle hailstone debris that punctures W-metal flashing over time. Elastomeric membrane overlay or flashing replacement resolves this permanently.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#DC2626;font-size:17px;font-weight:700;margin:0 0 8px 0;">Chimney Counter-Flashing Gaps</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Mortar-set counter-flashing separates as brick chimneys expand and contract through Amarillo&rsquo;s 95&deg;F summer and sub-20&deg;F winter cycles. Step-flashing re-integration stops this channel leak.</p>
  </div>
</div>

<!-- BLOCK 08/09: ALTERNATING VISUAL + TEXT -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;margin-bottom:48px;">
  <div>
    <h2 style="color:#0B2545;font-size:clamp(19px,2.4vw,26px);font-weight:800;margin:0 0 14px 0;">How We Trace the Exact Source of Your Amarillo Roof Leak</h2>
    <div style="background:#FEF2F2;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;padding:14px 18px;margin-bottom:16px;">
      <p style="margin:0;font-size:15px;line-height:1.65;color:#1E293B;"><strong>BLUF:</strong> Roof leak intrusion points are typically 3&ndash;15 feet uphill from where water appears on the ceiling. Thermal moisture cameras detect OSB saturation temperature differentials, allowing crews to pinpoint the breach without destructive probing.</p>
    </div>
    <p style="color:#334155;font-size:15px;line-height:1.75;margin:0 0 12px 0;">Water travels along roof deck layers, rafters, and ceiling joists before appearing as a ceiling stain&mdash;often in a completely different room from the actual entry point. Standard visual inspection misses 40&ndash;60% of active leak sources in complex roof systems.</p>
    <p style="color:#334155;font-size:15px;line-height:1.75;margin:0;">FLIR thermal imaging detects moisture saturation by identifying temperature differentials in wet vs. dry OSB and insulation&mdash;typically a 2&ndash;4&deg;F contrast visible in thermal data. This non-destructive approach locates the breach before any cutting or probing disturbs your interior.</p>
  </div>
  <div style="background:#F8FAFC;border-radius:12px;padding:28px;border:1px solid #E2E8F0;">
    <h3 style="color:#0B2545;font-size:19px;font-weight:800;margin:0 0 16px 0;">Roof Leak Response: Time vs. Damage Cost</h3>
    <table style="width:100%;border-collapse:collapse;font-size:14px;">
      <thead><tr style="background:#0B2545;color:#FFFFFF;">
        <th style="padding:10px 12px;text-align:left;border-radius:8px 0 0 0;">Hours Since Leak</th>
        <th style="padding:10px 12px;text-align:left;">Damage Stage</th>
        <th style="padding:10px 12px;text-align:left;border-radius:0 8px 0 0;">Est. Added Cost</th>
      </tr></thead>
      <tbody>
        <tr style="background:#F8FAFC;"><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">0&ndash;4 hrs</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">OSB surface wetting</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Minimal</td></tr>
        <tr><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">4&ndash;24 hrs</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Insulation saturation</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">+$800&ndash;2,400</td></tr>
        <tr style="background:#F8FAFC;"><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">24&ndash;48 hrs</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Mold colonization begins</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;color:#DC2626;font-weight:700;">+$3,000&ndash;8,000</td></tr>
        <tr><td style="padding:10px 12px;font-weight:600;">&gt;72 hrs</td><td style="padding:10px 12px;">Structural drywall &amp; rafter damage</td><td style="padding:10px 12px;color:#991B1B;font-weight:700;">+$8,000&ndash;25,000+</td></tr>
      </tbody>
    </table>
  </div>
</div>

<!-- BLOCK 10: 4-STEP PROCESS -->
<div style="background:#0B2545;border-radius:14px;padding:40px 32px;margin-bottom:48px;">
  <h2 style="color:#FFFFFF;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 28px 0;text-align:center;">Our Same-Day Roof Leak Repair Process</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;">
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#DC2626;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">1</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Call (806) 699-8464</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">24/7 dispatcher collects damage location, visible water entry points, and ceiling stain position.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#DC2626;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">2</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Thermal Leak Detection</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">FLIR camera scans identify OSB moisture saturation and trace water path from true entry point to visible drip.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#DC2626;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">3</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Emergency Leak Stop</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Pipe boot replaced, membrane patch applied, interior containment installed. Water entry stops same day.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#DC2626;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">4</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Permanent Repair Scoped</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Written repair scope + insurance photo package delivered. Permanent restoration scheduled within 7&ndash;21 days.</div>
    </div>
  </div>
</div>

<!-- BLOCK 12: COST & INSURANCE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Does Texas Homeowners Insurance Cover Emergency Roof Leak Repair?</h2>
  <div style="background:#FEF2F2;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:18px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>BLUF Answer:</strong> Yes&mdash;when the leak originates from a sudden, accidental covered peril (storm, hail, wind), Texas HO-3 and HO-5 policies cover emergency repair and mitigation costs. Gradual deterioration leaks may fall under maintenance exclusions. An itemized invoice and timestamped photos support your HB 2102-compliant claim.</p>
  </div>
  <p style="color:#334155;font-size:15px;line-height:1.75;margin:0 0 14px 0;">Texas homeowners insurance distinguishes between sudden storm-caused leaks (covered) and gradual deterioration leaks (often excluded as maintenance failures). Documenting the weather event date&mdash;cross-referenced with NOAA storm reports for Potter or Randall County&mdash;strengthens your claim if the adjuster questions cause.</p>
  <p style="color:#334155;font-size:15px;line-height:1.75;margin:0;"><strong>HB 2102 Reminder:</strong> Under Texas Insurance Code Chapter 707, no roofing contractor may waive or rebate your deductible. Emergency repair fees are separate line-item mitigation costs.</p>
</div>

<!-- BLOCK 14: WHY CHOOSE OUR NETWORK -->
<div style="background:#F8FAFC;border-radius:14px;padding:36px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.4vw,26px);font-weight:800;margin:0 0 20px 0;">Why Amarillo Homeowners Call Our Emergency Leak Network</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px;">
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Same-Day Response, 365 Days</strong><br><span style="color:#475569;font-size:14px;">Emergency crews available every day including weekends and Texas holidays.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Thermal Imaging, Not Guesswork</strong><br><span style="color:#475569;font-size:14px;">FLIR cameras pinpoint the exact entry point without destructive probing.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Insurance-Ready Documentation</strong><br><span style="color:#475569;font-size:14px;">Timestamped photos + itemized invoice delivered at job completion.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#DC2626;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Interior Containment Included</strong><br><span style="color:#475569;font-size:14px;">Plastic sheeting protects your furniture, floors, and drywall during repair.</span></div>
    </div>
  </div>
</div>

<!-- BLOCK 19: FAQ ACCORDION -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Same-Day Roof Leak Repair Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How quickly can a same-day roof leak crew arrive in Amarillo?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Our emergency dispatch answers 24/7 at (806) 699-8464. Same-day response typically means arrival within 2&ndash;6 hours depending on call volume across Potter and Randall Counties. During major Panhandle storm events, triage prioritizes active interior water entry and structural risk. Your property is queued on first contact regardless of crew scheduling.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Why is my ceiling leaking when it&rsquo;s not raining in Amarillo?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Ceiling leaks during dry weather typically indicate stored moisture in saturated OSB decking or insulation from a previous rain event. Water slowly migrates through decking layers and saturated insulation, appearing indoors hours or days after the actual storm. HVAC condensate line failures and attic ventilation condensation are also common non-rain leak sources in Amarillo&rsquo;s hot summers.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can an emergency roof leak repair fix my problem permanently?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Emergency same-day repairs are designed to stop active water intrusion immediately using temporary waterproof patches, pipe boot replacements, and membrane sealing&mdash;but they are not guaranteed permanent repairs. After emergency leak-stop, a permanent repair scope is documented and scheduled within 7&ndash;21 days. Some pipe boot and flashing repairs same-day are permanent fixes; large-area shingle or deck damage requires a full restoration scope.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does same-day emergency roof leak repair cost in Amarillo?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Emergency leak repair costs in Amarillo typically range from $350&ndash;$850 for single-source repairs such as pipe boot replacement or flashing re-seal, and $1,200&ndash;$3,500 for multi-area or deck-level intrusion with interior containment. Insurance-covered storm leak repairs are typically reimbursed after adjuster approval minus your deductible. Itemized invoices for insurance are provided at job completion.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Does Texas HB 2102 affect my emergency roof leak repair claim?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes. Texas House Bill 2102 (Insurance Code Chapter 707) prohibits any roofing contractor from waiving, absorbing, or rebating your insurance deductible&mdash;including through "free" services or inflated scopes. Emergency leak repair is charged as a separate mitigation line item, independent of your deductible. This law protects both homeowners and insurance markets from fraudulent deductible-waiver arrangements.</div>
  </details>
</div>

<!-- BLOCK 20: REVERSE SILO + RELATED SERVICES -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Emergency &amp; Repair Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/emergency-roof-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#DC2626;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">24/7 Emergency Roofing Hub</div>
    </a>
    <a href="/emergency-roof-repair/roof-tarping/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED EMERGENCY</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Emergency Roof Tarping</div>
    </a>
    <a href="/roof-leak-repair-amarillo/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; SYMPTOM PAGE</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Roof Leak Repair Amarillo</div>
    </a>
    <a href="/chimney-skylight-flashing-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED REPAIR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Chimney &amp; Skylight Flashing</div>
    </a>
  </div>
</div>

<!-- MODE B DISCLAIMER -->
<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 3 (Pillar 2): /residential-roofing/metal-roofing/
# Primary KW: metal roofing Amarillo TX
# =========================================================================
function Get-MetalRoofPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<!-- BREADCRUMB -->
<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/residential-roofing/" style="color:#023E8A;text-decoration:none;">Residential Roofing</a> &rsaquo;
  <span style="color:#475569;">Metal Roofing</span>
</nav>

<!-- BLOCK 01: HERO -->
<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(71,85,105,0.3);border:1px solid rgba(148,163,184,0.5);color:#E2E8F0;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">40&ndash;70 YR LIFESPAN &bull; 140 MPH WIND RATED &bull; AMARILLO TX</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Metal Roofing in Amarillo, TX &mdash; Standing Seam &amp; R-Panel Systems</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">24-gauge Galvalume standing seam and 26-gauge R-panel metal roofs built for Panhandle 140 mph wind ratings and 2-inch hailstones. Free 21-point inspection included.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Metal roofing is the fastest-growing residential roofing choice in the Texas Panhandle for good reason: 40&ndash;70 year lifespans, Class 4 hail ratings on many profiles, and energy-reflective Galvalume coatings that lower attic temperatures by 40&ndash;60&deg;F in Amarillo&rsquo;s 100&deg;F+ summers. Our network installs the full spectrum from concealed-fastener standing seam to cost-effective exposed-fastener R-panel systems.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Inspection</a>
        <a href="#metal-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Free Metal Roof Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="24-gauge Galvalume standing seam metal roof on Amarillo TX residential home with Texas Panhandle sky" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- BLOCK 03: TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#F0FDF4;border:1px solid #BBF7D0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#16A34A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">40&ndash;70 Year Lifespan</div><div style="color:#475569;font-size:13px;">vs. 15&ndash;20 yr asphalt shingles</div></div>
  </div>
  <div style="background:#F0FDF4;border:1px solid #BBF7D0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#16A34A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">UL 2218 Class 4 Hail Rating</div><div style="color:#475569;font-size:13px;">Most standing seam profiles</div></div>
  </div>
  <div style="background:#F0FDF4;border:1px solid #BBF7D0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#16A34A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">140 MPH Wind Rating</div><div style="color:#475569;font-size:13px;">Concealed-clip concealed-fastener</div></div>
  </div>
  <div style="background:#F0FDF4;border:1px solid #BBF7D0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#16A34A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- BLOCK 04: AEO BLUF INTRO -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Metal Roofing System Holds Up Best in Amarillo, TX?</h2>
  <div style="background:#F0FDF4;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> For Amarillo residential homes, 24-gauge Galvalume concealed-fastener standing seam metal roofing offers the highest wind and hail performance: 140 mph uplift resistance, UL 2218 Class 4 hail rating, and 40&ndash;70 year corrosion-resistant lifespan at 3,600-foot Panhandle elevation. 26-gauge R-panel provides cost-effective Class 4 coverage for barns and agricultural structures.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Amarillo sits at the intersection of two extreme roofing challenges: frequent 2-inch+ hailstorms from NOAA&rsquo;s highest hail-frequency zone, and 60&ndash;80 mph straight-line dry-line winds that standard asphalt shingles can&rsquo;t reliably resist. Metal roofing eliminates both vulnerabilities at once&mdash;at a first-cost premium that pays back through eliminated 15-20 year re-roof cycles and insurance premium reductions.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Our network installs Galvalume AZ55 standing seam, Galvalume AZ50 R-panel, and stone-coated steel profiles with factory paint systems rated for 40+ year fade warranty. Free 21-point structural assessments confirm deck and rafter load capacity before installation.</p>
</div>

<!-- BLOCK 05: QUICK QUOTE BAR -->
<div id="metal-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Get Your Free Metal Roofing Quote in Amarillo</div>
    <div style="color:#CBD5E1;font-size:13px;">Residential &bull; Agricultural &bull; Commercial Light</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Amarillo ZIP or Neighborhood" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Metal Roofing Installation">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#16A34A;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Get Free Metal Roof Quote &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- BLOCK 06: GEO TECHNICAL SPEC TABLE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Metal Roof System Comparison for Amarillo, TX Conditions</h2>
  <div style="overflow-x:auto;">
  <table style="width:100%;border-collapse:collapse;font-size:14px;min-width:600px;">
    <thead><tr style="background:#0B2545;color:#FFFFFF;">
      <th style="padding:12px 14px;text-align:left;border-radius:8px 0 0 0;">Specification</th>
      <th style="padding:12px 14px;text-align:left;">24-Ga Standing Seam</th>
      <th style="padding:12px 14px;text-align:left;">26-Ga R-Panel</th>
      <th style="padding:12px 14px;text-align:left;border-radius:0 8px 0 0;">Stone-Coated Steel</th>
    </tr></thead>
    <tbody>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Gauge / Thickness</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">24 gauge (0.0239&rdquo;)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">26 gauge (0.0179&rdquo;)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">26 gauge + stone coat</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Wind Uplift Rating</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">140 mph (FM-approved)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">90&ndash;110 mph</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">120 mph</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Hail Rating (UL 2218)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Class 4</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Class 3&ndash;4</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Class 4</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Corrosion Protection</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Galvalume AZ55</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Galvalume AZ50</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">G-90 galvanized + acrylic</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Expected Lifespan</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">50&ndash;70 years</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">30&ndash;45 years</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">40&ndash;50 years</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">TDI-542 Credit Potential</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">15&ndash;30%</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">10&ndash;20%</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">15&ndash;25%</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;font-weight:600;">Best For</td><td style="padding:11px 14px;">Residential homes</td><td style="padding:11px 14px;">Ag / light commercial</td><td style="padding:11px 14px;">Residential aesthetics</td></tr>
    </tbody>
  </table>
  </div>
</div>

<!-- BLOCK 10: 4-STEP PROCESS -->
<div style="background:#0B2545;border-radius:14px;padding:40px 32px;margin-bottom:48px;">
  <h2 style="color:#FFFFFF;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 28px 0;text-align:center;">Our Metal Roof Installation Process in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;">
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#16A34A;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">1</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Free 21-Point Inspection</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Structural deck, rafter, and ventilation assessment to confirm metal roof compatibility and load rating.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#16A34A;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">2</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">System Selection &amp; Quote</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Standing seam vs. R-panel vs. stone-coated recommendation with itemized material and labor pricing.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#16A34A;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">3</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Tear-Off &amp; Deck Prep</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Old roof removed, decking inspected and repaired, synthetic underlayment installed before panel fabrication.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#16A34A;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">4</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Panel Install &amp; Inspection</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Factory-cut or on-site roll-formed panels installed, ridge cap sealed, final inspection with photo documentation.</div>
    </div>
  </div>
</div>

<!-- BLOCK 19: FAQ ACCORDION -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Metal Roofing Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How long does metal roofing last in Amarillo&rsquo;s climate?</span><span style="color:#16A34A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">24-gauge Galvalume standing seam metal roofs installed in Amarillo reliably last 50&ndash;70 years when properly fastened, ventilated, and maintained. The Galvalume AZ55 coating (55% aluminum, 43.4% zinc, 1.6% silicon) outperforms galvanized coatings in the high-UV, alkaline-soil environment of the Texas Panhandle. By comparison, standard 3-tab and architectural asphalt shingles last 15&ndash;20 years under Amarillo conditions.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Will metal roofing lower my Amarillo homeowners insurance premium?</span><span style="color:#16A34A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Most Texas insurers offer 15&ndash;30% premium discounts for Class 4 UL 2218-rated metal roofs via Texas Department of Insurance Form TDI-542 certification. Submit the product&rsquo;s UL 2218 Class 4 test certificate to your insurer to request the discount. Standing seam systems with published impact resistance test reports qualify automatically&mdash;confirm with your specific carrier.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Is metal roofing loud when it rains in Texas?</span><span style="color:#16A34A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Not when installed over solid decking. Metal roofing installed over OSB or plywood decking with rigid foam or fiberglass insulation produces sound levels similar to asphalt shingles&mdash;typically 46&ndash;52 dB during moderate rain. Open metal barns or metal installed over open purlins without insulation are noticeably louder. All residential installations in Amarillo use closed-deck solid sheathing systems.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does metal roofing cost in Amarillo, TX?</span><span style="color:#16A34A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">In Amarillo, residential metal roofing costs range from $7.50&ndash;$12.00 per square foot installed for exposed-fastener R-panel, $12&ndash;$18 per square foot for 24-gauge concealed-fastener standing seam, and $14&ndash;$22 per square foot for stone-coated steel. A typical 2,000 sq ft Amarillo home runs $15,000&ndash;$44,000 depending on system and pitch. The 50&ndash;70 year lifespan eliminates 2&ndash;3 asphalt re-roofing cycles over the same period.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #16A34A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can metal roofing be installed over my existing asphalt shingles in Amarillo?</span><span style="color:#16A34A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes, in most cases&mdash;Texas building codes allow one over-lay layer when the existing deck is structurally sound and the second layer doesn&rsquo;t violate local municipality weight limits. A structural assessment confirms deck integrity before installation. Standing seam over-lays use a batten system to create an air gap that eliminates trapped moisture between layers. Many Amarillo homeowners choose the over-lay approach to save $1,500&ndash;$3,500 in tear-off costs.</div>
  </details>
</div>

<!-- BLOCK 20: REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Residential Roofing Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/residential-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#16A34A;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Residential Roofing Hub</div>
    </a>
    <a href="/residential-roofing/class-4-impact-shingles/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED RESIDENTIAL</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Class 4 Impact Shingles</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; BEFORE INSTALL</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free 21-Point Hail Inspection</div>
    </a>
    <a href="/storm-damage-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; AFTER STORM</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Storm &amp; Hail Damage Restoration</div>
    </a>
  </div>
</div>

<!-- MODE B DISCLAIMER -->
<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 4 (Pillar 2): /residential-roofing/class-4-impact-shingles/
# Primary KW: Class 4 impact resistant shingles Amarillo TX
# =========================================================================
function Get-Class4ShinglesPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<!-- BREADCRUMB -->
<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/residential-roofing/" style="color:#023E8A;text-decoration:none;">Residential Roofing</a> &rsaquo;
  <span style="color:#475569;">Class 4 Impact-Resistant Shingles</span>
</nav>

<!-- BLOCK 01: HERO -->
<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(234,88,12,0.25);border:1px solid rgba(234,88,12,0.5);color:#FED7AA;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">UL 2218 CLASS 4 &bull; TDI FORM 542 &bull; 15&ndash;25% PREMIUM SAVINGS</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Class 4 Impact-Resistant Shingles in Amarillo, TX &mdash; UL 2218 Certified</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">UL 2218 Class 4 SBS-modified shingles earn 15&ndash;25% Texas TDI-542 insurance premium credits in Amarillo. Free 21-point inspection before installation.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">The Texas Panhandle averages 4&ndash;6 significant hail events per year, making Class 4 impact-resistant shingles the most cost-effective defense against repeat claim cycles. Styrene-butadiene-styrene (SBS) polymer-modified asphalt shingles pass the UL 2218 Class 4 two-inch steel ball drop test from 20 feet without cracking&mdash;the highest rating for asphalt shingles and the threshold for Texas TDI premium discounts.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Inspection</a>
        <a href="#shingle-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Class 4 Shingle Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="UL 2218 Class 4 impact-resistant SBS-modified shingles installed on Amarillo TX home" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- BLOCK 03: TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#FFF7ED;border:1px solid #FED7AA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">UL 2218 Class 4 Certified</div><div style="color:#475569;font-size:13px;">2&rdquo; steel ball drop from 20 ft</div></div>
  </div>
  <div style="background:#FFF7ED;border:1px solid #FED7AA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">15&ndash;25% TDI-542 Credit</div><div style="color:#475569;font-size:13px;">Texas insurance premium reduction</div></div>
  </div>
  <div style="background:#FFF7ED;border:1px solid #FED7AA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">SBS Modified Asphalt</div><div style="color:#475569;font-size:13px;">Flexible at &minus;30&deg;F, stable at 180&deg;F</div></div>
  </div>
  <div style="background:#FFF7ED;border:1px solid #FED7AA;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- BLOCK 04: AEO BLUF INTRO -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Are Class 4 Impact-Resistant Shingles and What Insurance Savings Do They Earn in Texas?</h2>
  <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Class 4 impact-resistant shingles earn 15&ndash;25% Texas TDI Form TDI-542 insurance premium credits in Amarillo because UL 2218 Class 4 certification proves resistance to 2-inch hailstones at impact velocities exceeding 90 mph. SBS-modified polymer asphalt matrix prevents fiberglass mat fracture that causes standard shingle granule loss and coverage voids.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Standard architectural asphalt shingles use a fiberglass mat saturated in straight-asphalt compound that becomes brittle in Amarillo&rsquo;s temperature extremes: rigid and prone to cracking below 20&deg;F in January, soft and subject to accelerated UV oxidation above 150&deg;F roof deck temperatures in July. SBS polymer modification adds a rubber-like elasticity that keeps the mat flexible across the full temperature range.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">The practical difference: when a 1.75&ndash;2.0 inch hailstone (quarter to golf-ball size) strikes a standard shingle at 60&ndash;90 mph, the fiberglass mat fractures, creating a zone of granule adhesion failure and eventual moisture intrusion. The same impact on a Class 4 SBS shingle deforms elastically without mat fracture, leaving no functional damage.</p>
</div>

<!-- BLOCK 05: QUICK QUOTE BAR -->
<div id="shingle-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Get Your Class 4 Shingle Quote + Free 21-Pt Inspection</div>
    <div style="color:#CBD5E1;font-size:13px;">Amarillo &bull; Canyon &bull; Bushland &bull; All Texas Panhandle</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Amarillo ZIP or Neighborhood" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Class 4 Impact-Resistant Shingles">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Get Class 4 Quote &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- GEO TECHNICAL SPEC TABLE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Class 4 SBS vs. Standard Architectural Shingles: Amarillo Performance Comparison</h2>
  <div style="overflow-x:auto;">
  <table style="width:100%;border-collapse:collapse;font-size:14px;min-width:580px;">
    <thead><tr style="background:#0B2545;color:#FFFFFF;">
      <th style="padding:12px 14px;text-align:left;border-radius:8px 0 0 0;">Specification</th>
      <th style="padding:12px 14px;text-align:left;">Class 4 SBS Modified</th>
      <th style="padding:12px 14px;text-align:left;border-radius:0 8px 0 0;">Standard Architectural</th>
    </tr></thead>
    <tbody>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Hail Rating (UL 2218)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Class 4 (2&rdquo; ball)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">Class 1&ndash;2 typical</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">TDI-542 Credit</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">15&ndash;25%</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#DC2626;font-weight:700;">None</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Wind Rating (ASTM D3161)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">Class F (110&ndash;130 mph)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">Class D (90 mph typical)</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Low-Temp Flexibility</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">&minus;30&deg;F (SBS elasticity)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">~0&deg;F (brittle below)</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Expected Lifespan (Panhandle)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">25&ndash;35 years</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">15&ndash;20 years</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Impact Cost Premium</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">+$0.80&ndash;$1.50/sq ft</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Baseline</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;font-weight:600;">Insurance Payback Period</td><td style="padding:11px 14px;color:#16A34A;font-weight:700;">2&ndash;5 years (savings)</td><td style="padding:11px 14px;color:#D97706;font-weight:700;">No credit</td></tr>
    </tbody>
  </table>
  </div>
</div>

<!-- FAQ ACCORDION -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Class 4 Impact Shingles Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How do I get the Texas TDI-542 insurance discount for Class 4 shingles?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">After installation, obtain the product&rsquo;s UL 2218 Class 4 test certificate from your contractor (or the manufacturer&rsquo;s website). Submit this certificate to your Texas homeowners insurance carrier along with Texas Department of Insurance Form TDI-542 to request the wind/hail-resistant roof discount. Most Texas insurers process the discount within one billing cycle, reducing your annual premium by 15&ndash;25%.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What is the difference between Class 3 and Class 4 impact shingles?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">UL 2218 Class 3 shingles pass a 1.75-inch steel ball drop test; Class 4 shingles pass a 2.0-inch ball drop from 20 feet, representing significantly higher kinetic energy on impact. For Amarillo&rsquo;s frequent quarter-to-golf-ball hailstorms, Class 4 is the threshold that qualifies for Texas TDI-542 premium discounts. Many Texas insurers only offer the full discount for Class 4-rated products.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Are Class 4 shingles worth it in Amarillo, TX?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes&mdash;the math strongly favors Class 4 shingles in Amarillo. The typical premium for Class 4 SBS shingles over standard architectural shingles is $0.80&ndash;$1.50 per square foot installed, or $1,600&ndash;$3,000 on a 2,000 sq ft home. At a 15&ndash;25% insurance premium reduction on a $2,400/year policy ($360&ndash;$600 annual savings), payback occurs in 3&ndash;8 years&mdash;before accounting for eliminated repeat claim cycles and re-roofing costs.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What SBS shingle brands are available for Amarillo homes?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Popular UL 2218 Class 4 SBS-modified shingles installed in the Amarillo market include Malarkey Vista (SBS), Malarkey Legacy (SBS), Atlas StormMaster Shake, Atlas StormMaster Slate, GAF Timberline HDZ (impact-rated versions), and IKO Dynasty. Product availability changes by distributor; request UL 2218 Class 4 test documentation from any product before installation to confirm TDI-542 eligibility.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can I install Class 4 shingles over my existing roof in Amarillo?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Texas building codes permit a maximum of two shingle layers. If you have one existing layer, Class 4 shingles can be installed as a second layer provided the deck is structurally sound and local municipality permits the overlay. However, most contractors recommend full tear-off for Class 4 installations to inspect the deck thoroughly&mdash;hidden damage from prior hail events often exists under the top shingle layer in Amarillo homes.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Residential Roofing Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/residential-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#EA580C;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Residential Roofing Hub</div>
    </a>
    <a href="/residential-roofing/metal-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED RESIDENTIAL</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Metal Roofing Amarillo</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; BEFORE INSTALL</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free 21-Point Hail Inspection</div>
    </a>
    <a href="/storm-damage-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; AFTER STORM</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Storm &amp; Hail Restoration</div>
    </a>
  </div>
</div>

<!-- MODE B DISCLAIMER -->
<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# EXECUTE PAGES 2-4
# =========================================================================
Write-Output "=== WAVE 1 Pages 2-4 Deployment ==="

# Fetch parent IDs
$parentIds = @{}
foreach ($slug in @("emergency-roof-repair","residential-roofing","storm-damage-roofing","commercial-roofing","gutter-installation")) {
    $pg = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$slug&status=any" -Headers $hdr
    if ($pg.Count -gt 0) { $parentIds[$slug] = $pg[0].id; Write-Output "  Parent '$slug' -> ID $($pg[0].id)" }
}

Write-Output "`n--- Page 2/10: /emergency-roof-repair/active-roof-leak-repair/ ---"
$p2Html = Get-ActiveLeakPageHtml "$imgW1/wave1_ceiling_leak_attic_inspection.jpg"
$p2Id = Deploy-WavePage "Same-Day Active Roof Leak Repair in Amarillo, TX" "active-roof-leak-repair" "emergency-roof-repair" $p2Html

Write-Output "`n--- Page 3/10: /residential-roofing/metal-roofing/ ---"
$p3Html = Get-MetalRoofPageHtml "$imgBase/standing-seam-metal-roof-panhandle.jpg"
$p3Id = Deploy-WavePage "Metal Roofing Amarillo TX | Standing Seam & R-Panel Systems" "metal-roofing" "residential-roofing" $p3Html

Write-Output "`n--- Page 4/10: /residential-roofing/class-4-impact-shingles/ ---"
$p4Html = Get-Class4ShinglesPageHtml "$imgBase/class-4-impact-shingles-amarillo.jpg"
$p4Id = Deploy-WavePage "Class 4 Impact-Resistant Shingles Amarillo TX | UL 2218 Certified" "class-4-impact-shingles" "residential-roofing" $p4Html

Write-Output "`nPages 2-4 done. IDs: P2=$p2Id, P3=$p3Id, P4=$p4Id"
