# build_wave1_pages.ps1
# Wave 1: 10 High-ROI Money Pages across 7 Pillars
# Mode B, Class 46, AEO BLUF, GEO EAV, Reverse Silo, Connected @graph Schema
# Requires: v2_elementor_lib.ps1 loaded first

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\v2_elementor_lib.ps1" -Raw | Invoke-Expression

if (-not $WpUser) { $WpUser = if ($env:WP_USER) { $env:WP_USER } else { "admin" } }
if (-not $WpAppPass) { $WpAppPass = $env:WP_APP_PASS }
if (-not $WpAppPass) { Write-Error "Set `$WpAppPass or `$env:WP_APP_PASS before running."; return }
$baseUrl  = "https://amarilloroofingcontractor.com"
$auth     = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$hdr      = @{ Authorization = "Basic $auth" }
$jsonHdr  = @{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }
$imgBase  = "$baseUrl/wp-content/uploads/2026/11"
$imgW1    = "$baseUrl/wp-content/uploads/2026/11"  # Wave 1 uploads go here

# =========================================================================
# HELPER: Deploy one page as WP hierarchical child + Elementor JSON
# =========================================================================
function Deploy-Page($title, $slug, $parentSlug, $htmlContent, $isRoot = $false) {
    # Find or create WP page
    $parentId = 0
    if (-not $isRoot -and $parentSlug) {
        $parentPages = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$parentSlug&status=any" -Headers $hdr
        if ($parentPages.Count -gt 0) { $parentId = $parentPages[0].id }
    }
    $existing = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$slug&status=any" -Headers $hdr
    $body = @{ title = $title; slug = $slug; status = "publish"; content = $htmlContent; template = "elementor_header_footer" }
    if ($parentId -gt 0) { $body.parent = $parentId }
    $bodyJson = $body | ConvertTo-Json
    if ($existing.Count -gt 0) {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$($existing[0].id)" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Updated: $slug (ID: $($page.id), parent: $parentId)"
    } else {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Created: $slug (ID: $($page.id), parent: $parentId)"
    }
    return $page.id
}

# =========================================================================
# PAGE CONTENT BUILDER FUNCTIONS (1 per page, Class 46 20-Block structure)
# =========================================================================

function Get-TarpingPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<!-- BREADCRUMB -->
<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/emergency-roof-repair/" style="color:#023E8A;text-decoration:none;">24/7 Emergency Roofing</a> &rsaquo;
  <span style="color:#475569;">Emergency Roof Tarping</span>
</nav>

<!-- BLOCK 01: HERO -->
<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(234,88,12,0.25);border:1px solid rgba(234,88,12,0.5);color:#FED7AA;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">24/7 STORM RESPONSE &bull; AMARILLO TX</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Emergency Roof Tarping &amp; Storm Cover in Amarillo, TX</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Active storm damage? Heavy-duty waterproof tarping in Amarillo within 2&ndash;4 hours. Call now for 24/7 emergency dispatch.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">When a Texas Panhandle dry-line storm tears shingles or punctures your roof deck, every minute without protection risks structural saturation. Our network dispatches crews with 6-mil reinforced polyethylene tarps and 1x3 furring-strip battening systems so you stop water intrusion fast&mdash;tonight.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; Call (806) 699-8464 NOW</a>
        <a href="#tarp-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Request Emergency Dispatch &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Emergency waterproof tarp installation on storm-damaged roof in Amarillo TX at night" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- BLOCK 03: TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">2&ndash;4 Hr Emergency Dispatch</div><div style="color:#475569;font-size:13px;">Potter &amp; Randall County coverage</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">6-Mil Reinforced Poly Tarps</div><div style="color:#475569;font-size:13px;">Battened with 1x3 furring strips</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Insurance-Reimbursable</div><div style="color:#475569;font-size:13px;">Itemized tarp invoice provided</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- BLOCK 04: AEO BLUF INTRO -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Is Emergency Roof Tarping in Amarillo, TX?</h2>
  <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Emergency roof tarping is a temporary waterproofing service deployed immediately after a storm blows off shingles or punctures your roof deck in Amarillo. Crews secure heavy-duty 6-mil reinforced polyethylene tarps with 1x3 furring-strip battens and cap nails, stopping active water intrusion until permanent repairs can be completed within 15&ndash;45 days.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Amarillo sits in NOAA&rsquo;s highest hail-frequency zone and experiences 60&ndash;80 mph straight-line winds from Plains dry-line thunderstorms. When storms strike, exposed OSB sheathing absorbs moisture within hours, triggering <strong>structural saturation, mold colonization within 24&ndash;48 hours, and drywall collapse</strong>. Emergency tarping is your first line of legal mitigation and insurance documentation.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Most Texas homeowners&rsquo; policies require that policyholders take <em>reasonable steps to mitigate further damage</em> after a storm event. Installing a properly battened waterproof tarp meets this mitigation standard and qualifies for reimbursement as a covered emergency expense with an itemized invoice&mdash;independent of your deductible under <strong>Texas HB 2102</strong>.</p>
</div>

<!-- BLOCK 05: QUICK QUOTE BAR -->
<div id="tarp-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#9889; Request 24/7 Emergency Tarping Now</div>
    <div style="color:#CBD5E1;font-size:13px;">Amarillo &bull; Canyon &bull; Bushland &bull; Borger &bull; All Texas Panhandle</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Your Amarillo Neighborhood or ZIP" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="24/7 Emergency Roof Tarping">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Dispatch Tarp Crew &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- BLOCK 06: WHAT IS INCLUDED -->
<div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;padding:22px 24px;margin-bottom:36px;">
  <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 14px 0;">What Emergency Roof Tarping Includes</h2>
  <ul style="list-style:none;padding:0;margin:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:8px 24px;color:#1E293B;font-size:15px;line-height:1.65;">
    <li><strong>&#10003;</strong> On-site safety triage &amp; roof breach assessment</li>
    <li><strong>&#10003;</strong> 6-mil reinforced polyethylene waterproof tarp installation</li>
    <li><strong>&#10003;</strong> 1x3 furring-strip battening with galvanized cap nails</li>
    <li><strong>&#10003;</strong> Ridge-line and eave anchorage for 60+ mph Panhandle winds</li>
    <li><strong>&#10003;</strong> Timestamped photo documentation for insurance</li>
    <li><strong>&#10003;</strong> Itemized mitigation invoice (HB 2102 compliant)</li>
    <li><strong>&#10003;</strong> Verbal 15&ndash;45 day temporary protection guidance</li>
    <li><strong>&#10003;</strong> Referral to permanent repair scheduling</li>
  </ul>
</div>

<!-- BLOCK 07: SERVICE TYPES / TARP SCENARIOS -->
<h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Emergency Tarping Scenarios We Cover in Amarillo</h2>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;margin-bottom:48px;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#023E8A;font-size:17px;font-weight:700;margin:0 0 8px 0;">Hail &amp; Storm Blow-Off</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Quarter-sized or larger hailstones crack shingles and fracture fiberglass mats. Straight-line dry-line winds over 60 mph lift tabs and starter strips, leaving exposed OSB to immediate rain intrusion.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#023E8A;font-size:17px;font-weight:700;margin:0 0 8px 0;">Tree Limb Impact Punctures</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Fallen cottonwood or hackberry limbs create localized deck punctures. Beyond tarping, structural triage determines if rafters or trusses need temporary shoring before permanent boarding.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#023E8A;font-size:17px;font-weight:700;margin:0 0 8px 0;">Fire or Hail-Cracked Skylights</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Broken skylight glazing or curb damage allows rain entry immediately. Temporary poly boarding or cap-and-seal tarping stops intrusion until skylight curb and flashing replacement.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:12px;padding:20px;">
    <h3 style="color:#023E8A;font-size:17px;font-weight:700;margin:0 0 8px 0;">Missing Ridge Cap Sections</h3>
    <p style="color:#475569;font-size:14.5px;line-height:1.65;margin:0;">Ridge cap loss on steep-pitch homes in Wolflin and Sleepy Hollow exposes the highest-moisture-vulnerable section. Ridge-line tarp battening seals this critical ventilation/termination zone.</p>
  </div>
</div>

<!-- BLOCK 08/09: ALTERNATING VISUAL + TEXT -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;margin-bottom:48px;">
  <div>
    <h2 style="color:#0B2545;font-size:clamp(19px,2.4vw,26px);font-weight:800;margin:0 0 14px 0;">How Long Can an Emergency Tarp Stay on My Amarillo Roof?</h2>
    <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:14px 18px;margin-bottom:16px;">
      <p style="margin:0;font-size:15px;line-height:1.65;color:#1E293B;"><strong>BLUF:</strong> A properly installed battened emergency tarp is designed for temporary protection of 15 to 45 days&mdash;enough time for your insurance adjuster to inspect the damage and for permanent materials to be ordered and scheduled.</p>
    </div>
    <p style="color:#334155;font-size:15px;line-height:1.75;margin:0 0 12px 0;">Panhandle UV intensity at 3,600 ft elevation degrades standard poly tarps faster than coastal regions. At sustained 60&ndash;70 mph gusts, improperly anchored tarps can become projectiles, compounding damage. Proper installation with 1x3 furring-strip battening on 24-inch centers resists wind uplift through the typical 2&ndash;6 week insurance inspection window.</p>
    <p style="color:#334155;font-size:15px;line-height:1.75;margin:0;">After 45 days, UV breakdown and thermal expansion cycling weaken poly coverage. At that point, permanent shingle or decking repair should be scheduled immediately&mdash;our referral network fast-tracks post-tarp permanent restoration.</p>
  </div>
  <div style="background:#F8FAFC;border-radius:12px;padding:28px;border:1px solid #E2E8F0;">
    <h3 style="color:#0B2545;font-size:19px;font-weight:800;margin:0 0 16px 0;">Emergency Tarping vs. Permanent Repair: When You Need Each</h3>
    <table style="width:100%;border-collapse:collapse;font-size:14px;">
      <thead><tr style="background:#0B2545;color:#FFFFFF;">
        <th style="padding:10px 12px;text-align:left;border-radius:8px 0 0 0;">Situation</th>
        <th style="padding:10px 12px;text-align:left;">Action</th>
        <th style="padding:10px 12px;text-align:left;border-radius:0 8px 0 0;">Timeline</th>
      </tr></thead>
      <tbody>
        <tr style="background:#F8FAFC;"><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">Active storm tonight</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;color:#DC2626;font-weight:700;">Call (806) 699-8464 NOW</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">2&ndash;4 hrs</td></tr>
        <tr><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">Adjuster not yet visited</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Emergency tarp + photo doc</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Days 1&ndash;21</td></tr>
        <tr style="background:#F8FAFC;"><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;font-weight:600;">Claim approved, materials ordered</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Permanent shingle/deck replacement</td><td style="padding:10px 12px;border-bottom:1px solid #E2E8F0;">Days 15&ndash;45</td></tr>
        <tr><td style="padding:10px 12px;font-weight:600;">Tarp UV-degraded (&gt;45 days)</td><td style="padding:10px 12px;">Immediate permanent repair required</td><td style="padding:10px 12px;">ASAP</td></tr>
      </tbody>
    </table>
  </div>
</div>

<!-- BLOCK 10: 4-STEP PROCESS -->
<div style="background:#0B2545;border-radius:14px;padding:40px 32px;margin-bottom:48px;">
  <h2 style="color:#FFFFFF;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 28px 0;text-align:center;">How Our Emergency Tarping Process Works</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;">
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#EA580C;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">1</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Call (806) 699-8464</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">24/7 emergency dispatcher answers. Describe damage location and visible breach area.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#EA580C;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">2</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Crew Dispatched</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Local Amarillo crew mobilizes within 2&ndash;4 hours with 6-mil tarps, battens, and safety harnesses.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#EA580C;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">3</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Tarp Installed &amp; Documented</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">Battened installation with timestamped photos. Itemized HB 2102-compliant invoice issued on-site.</div>
    </div>
    <div style="text-align:center;">
      <div style="width:48px;height:48px;background:#EA580C;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:800;color:#FFFFFF;margin:0 auto 12px auto;">4</div>
      <div style="color:#F1F5F9;font-weight:700;font-size:15px;margin-bottom:6px;">Permanent Repair Scheduled</div>
      <div style="color:#CBD5E1;font-size:13.5px;line-height:1.6;">We fast-track permanent shingle or deck restoration scheduling so your tarp stays protected until full repair.</div>
    </div>
  </div>
</div>

<!-- BLOCK 12: COST & INSURANCE GUIDE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Does Homeowners Insurance Cover Emergency Roof Tarping in Texas?</h2>
  <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:18px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>BLUF Answer:</strong> Yes. Most Texas homeowners policies require policyholders to mitigate further damage after a covered storm event and reimburse reasonable emergency tarping expenses when supported by an itemized invoice and timestamped photos&mdash;separate from your deductible under Texas HB 2102 provisions.</p>
  </div>
  <p style="color:#334155;font-size:15px;line-height:1.75;margin:0 0 14px 0;">Texas Insurance Code and standard HO-3 policy language creates a duty-to-mitigate obligation. Failing to protect an open roof breach can give your insurer grounds to dispute secondary water damage claims. Emergency tarping satisfies this obligation and creates a defensible paper trail.</p>
  <p style="color:#334155;font-size:15px;line-height:1.75;margin:0;"><strong>Important:</strong> Under <strong>Texas House Bill 2102</strong>, no roofing contractor may waive, absorb, or rebate any portion of your insurance deductible. Emergency tarping fees are a separate line-item mitigation cost and do not interact with your deductible.</p>
</div>

<!-- BLOCK 14: WHY CHOOSE OUR NETWORK -->
<div style="background:#F8FAFC;border-radius:14px;padding:36px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.4vw,26px);font-weight:800;margin:0 0 20px 0;">Why Amarillo Homeowners Call Our Emergency Tarping Network</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px;">
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">24/7 Panhandle-Wide Dispatch</strong><br><span style="color:#475569;font-size:14px;">Coverage across Potter, Randall, Moore, Gray, and Hutchinson Counties, day or night.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Battened Installation (Not Stapled)</strong><br><span style="color:#475569;font-size:14px;">1x3 furring-strip battening resists 60+ mph uplift; staple-only tarps tear away in Panhandle storms.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Insurance-Ready Documentation</strong><br><span style="color:#475569;font-size:14px;">Timestamped photo report and itemized invoice ready at job completion for your adjuster.</span></div>
    </div>
    <div style="display:flex;gap:12px;align-items:flex-start;">
      <span style="background:#EA580C;color:#FFF;border-radius:50%;min-width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;margin-top:2px;">&#10003;</span>
      <div><strong style="color:#0B2545;">Fast-Track Permanent Restoration</strong><br><span style="color:#475569;font-size:14px;">Emergency crews coordinate with permanent roofing crews to prevent tarp-decay gaps.</span></div>
    </div>
  </div>
</div>

<!-- BLOCK 19: FAQ ACCORDION -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Emergency Roof Tarping Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;">
      <span>How fast can emergency roof tarping be deployed in Amarillo?</span><span style="color:#EA580C;font-size:20px;">+</span>
    </summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Calling (806) 699-8464 connects you to our 24/7 Amarillo emergency dispatcher immediately. Depending on storm volume across Potter and Randall Counties, local tarp crews typically mobilize within 2 to 4 hours. After major Panhandle dry-line events affecting multiple properties, response may extend to 4 to 6 hours&mdash;but your property is queued immediately upon first contact.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;">
      <span>Will my Texas homeowners insurance reimburse emergency tarping costs?</span><span style="color:#EA580C;font-size:20px;">+</span>
    </summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes. Most Texas HO-3 and HO-5 policies include a duty-to-mitigate clause and reimburse reasonable emergency tarping costs when you provide an itemized mitigation invoice and timestamped before-and-after photographs. Tarping expenses are treated as a separate covered mitigation cost&mdash;not counted against your deductible under standard Texas insurance code provisions.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;">
      <span>How long can a roof tarp safely remain on my Amarillo home?</span><span style="color:#EA580C;font-size:20px;">+</span>
    </summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">A properly battened 6-mil reinforced polyethylene tarp is designed for temporary protection of 15 to 45 days&mdash;sufficient time for your insurance adjuster to inspect and approve a repair scope. At Amarillo&rsquo;s 3,600-foot elevation and intense UV index, standard tarps begin degrading after 45&ndash;60 days. If insurance delays extend beyond 45 days, request a tarp inspection and replacement before deterioration.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;">
      <span>Can a roofer legally waive my insurance deductible in Texas for tarping?</span><span style="color:#EA580C;font-size:20px;">+</span>
    </summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">No. Under Texas House Bill 2102 (Insurance Code Chapter 707), waiving, absorbing, or rebating any portion of a property insurance deductible is illegal and carries criminal and civil penalties for both the contractor and homeowner. Emergency tarping is a separate mitigation service charged independently&mdash;it does not waive or offset your deductible.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;">
      <span>What type of tarp is used for Panhandle wind-uplift conditions?</span><span style="color:#EA580C;font-size:20px;">+</span>
    </summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Emergency crews use 6-mil (minimum) reinforced polyethylene tarps with woven scrim cores, anchored with 1x3 furring-strip battens and 1.5-inch galvanized cap nails on 24-inch centers. This battening system resists wind uplift at Amarillo&rsquo;s common 60&ndash;80 mph straight-line storm gusts. Simple staple-and-nail tarps without battens regularly fail in Panhandle conditions.</div>
  </details>
</div>

<!-- BLOCK 20: REVERSE SILO + RELATED SERVICES -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Emergency &amp; Repair Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/emergency-roof-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#EA580C;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">24/7 Emergency Roofing Hub</div>
    </a>
    <a href="/emergency-roof-repair/active-roof-leak-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED EMERGENCY</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Same-Day Active Leak Repair</div>
    </a>
    <a href="/storm-damage-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; AFTER TARPING</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Storm &amp; Hail Damage Restoration</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; NEXT STEP</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free 21-Point Hail Inspection</div>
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
# EXECUTE: Get parent page IDs for Pillars 1-5
# =========================================================================
Write-Output "=== WAVE 1: 10 High-ROI Money Pages Deployment ==="

$parentIds = @{}
foreach ($slug in @("emergency-roof-repair","residential-roofing","storm-damage-roofing","commercial-roofing","gutter-installation")) {
    $pg = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$slug&status=any" -Headers $hdr
    if ($pg.Count -gt 0) {
        $parentIds[$slug] = $pg[0].id
        Write-Output "  Parent '$slug' -> ID $($pg[0].id)"
    }
}

# =========================================================================
# PAGE 1 (Pillar 1): /emergency-roof-repair/roof-tarping/
# =========================================================================
Write-Output "`n--- Page 1/10: /emergency-roof-repair/roof-tarping/ ---"
$w1img = "$imgW1/wave1_emergency_tarping_night.jpg"
$page1Html = Get-TarpingPageHtml $w1img
$existing1 = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=roof-tarping&status=any" -Headers $hdr
$body1 = @{ title = "Emergency Roof Tarping & Storm Cover in Amarillo, TX"; slug = "roof-tarping"; status = "publish"; content = $page1Html; template = "elementor_header_footer"; parent = $parentIds["emergency-roof-repair"] } | ConvertTo-Json
if ($existing1.Count -gt 0) {
    $p1 = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$($existing1[0].id)" -Method Post -Headers $jsonHdr -Body $body1
} else {
    $p1 = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages" -Method Post -Headers $jsonHdr -Body $body1
}
Write-Output "  Deployed Page 1 (ID: $($p1.id)) -> $($p1.link)"
