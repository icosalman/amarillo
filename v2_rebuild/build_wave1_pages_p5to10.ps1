# build_wave1_pages_p5to10.ps1
# Wave 1 Pages 5-10: HTML Content Functions + Deployment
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

function Deploy-WavePage($title, $slug, $parentSlug, $htmlContent, $isRoot = $false) {
    $parentId = 0
    if (-not $isRoot -and $parentSlug) {
        $pp = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$parentSlug&status=any" -Headers $hdr
        if ($pp.Count -gt 0) { $parentId = $pp[0].id }
    }
    $existing = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$slug&status=any" -Headers $hdr
    $body = @{ title = $title; slug = $slug; status = "publish"; content = $htmlContent; template = "elementor_header_footer" }
    if ($parentId -gt 0) { $body.parent = $parentId }
    $bodyJson = $body | ConvertTo-Json -Depth 5
    if ($existing.Count -gt 0) {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$($existing[0].id)" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Updated: $slug (ID: $($page.id)) -> $($page.link)"
    } else {
        $page = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages" -Method Post -Headers $jsonHdr -Body $bodyJson
        Write-Output "  Created: $slug (ID: $($page.id)) -> $($page.link)"
    }
    return $page.id
}

# =========================================================================
# PAGE 5 (Pillar 3): /storm-damage-roofing/free-hail-roof-inspection/
# Primary KW: free hail damage roof inspection Amarillo TX
# =========================================================================
function Get-HailInspectionPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/storm-damage-roofing/" style="color:#023E8A;text-decoration:none;">Storm &amp; Hail Damage Roofing</a> &rsaquo;
  <span style="color:#475569;">Free Hail Roof Inspection</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(234,88,12,0.25);border:1px solid rgba(234,88,12,0.5);color:#FED7AA;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">FREE &bull; 21-POINT PHOTOGRAPHIC AUDIT &bull; AMARILLO TX</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Free Hail Damage Roof Inspection in Amarillo, TX &mdash; 21-Point Photo Audit</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Free 21-point photographic roof audit documents hail strike density before you file your Amarillo insurance claim. HB 2102 compliant. Book online or call now.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Filing a hail damage insurance claim without documented strike evidence risks denial or low-ball adjuster settlements. Our 21-point photographic inspection protocol documents bruise density, granule displacement, dent patterns, and structural integrity across all roof planes&mdash;providing the evidence package your Texas adjuster needs to approve a full replacement scope.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Book Free Inspection</a>
        <a href="#inspection-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Schedule Free Inspection &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Free 21-point hail damage roof inspection in Amarillo TX with photographic documentation" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">100% Free Inspection</div><div style="color:#475569;font-size:13px;">No obligation, no cost</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">21-Point Photo Protocol</div><div style="color:#475569;font-size:13px;">8&ndash;10 strike threshold/test sq.</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Adjuster-Ready Report</div><div style="color:#475569;font-size:13px;">Timestamped photos + written scope</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Does a Free 21-Point Hail Roof Inspection Find in Amarillo?</h2>
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> A free 21-point photographic roof audit documents 8&ndash;10 hail strikes per test square across all roof planes&mdash;the HAAG Engineering threshold for functional damage&mdash;measuring bruise depth, granule displacement density, dent diameter, and fiberglass mat exposure in an adjuster-ready photo report with NOAA storm date cross-reference for Amarillo, TX claims.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Texas adjusters use industry standards from HAAG Engineering and RMS (Risk Management Solutions) to evaluate hail damage claims. The critical threshold is typically 8 or more hail bruises per 100 square foot test area (one &ldquo;square&rdquo;) with measurable granule displacement&mdash;evidence that the shingle&rsquo;s weathering surface has been compromised in a pattern sufficient to accelerate moisture penetration.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Our free inspection maps strike density across all roof planes separately, identifies directional impact angles (confirming storm vs. mechanical damage), documents dent diameter measurements, and cross-references findings with NOAA storm event data for Potter and Randall County on the alleged storm date&mdash;building an airtight case for adjuster approval.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="inspection-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Schedule Your Free 21-Point Hail Inspection</div>
    <div style="color:#CBD5E1;font-size:13px;">Amarillo &bull; Canyon &bull; Bushland &bull; Hereford &bull; Borger</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Your Amarillo ZIP Code" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Free Hail Damage Roof Inspection">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#023E8A;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Book Free Inspection &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- 21-POINT CHECKLIST -->
<div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;padding:22px 24px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:22px;font-weight:800;margin:0 0 14px 0;">What Our 21-Point Hail Inspection Covers</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:8px 24px;color:#1E293B;font-size:14.5px;line-height:1.65;">
    <div><strong>&#10003;</strong> Strike count per test square (all planes)</div>
    <div><strong>&#10003;</strong> Dent diameter measurement (ruler-documented)</div>
    <div><strong>&#10003;</strong> Granule displacement density assessment</div>
    <div><strong>&#10003;</strong> Fiberglass mat exposure identification</div>
    <div><strong>&#10003;</strong> Ridge cap and starter strip impact damage</div>
    <div><strong>&#10003;</strong> Valley flashing dent and seal inspection</div>
    <div><strong>&#10003;</strong> Pipe boot and vent cap impact documentation</div>
    <div><strong>&#10003;</strong> Gutters &amp; downspout dent evidence (confirms storm)</div>
    <div><strong>&#10003;</strong> Fascia, soffit, and window screen damage</div>
    <div><strong>&#10003;</strong> HVAC condenser fin strike documentation</div>
    <div><strong>&#10003;</strong> Skylights &amp; sun tunnel cracks</div>
    <div><strong>&#10003;</strong> Impact directionality (storm vs. mechanical pattern)</div>
    <div><strong>&#10003;</strong> NOAA storm event cross-reference (date + location)</div>
    <div><strong>&#10003;</strong> Structural deck and attic interior spot-check</div>
    <div><strong>&#10003;</strong> Timestamped photo documentation (all 21 points)</div>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Hail Roof Inspection Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How soon after a hailstorm should I get a roof inspection in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Schedule a free inspection within 7&ndash;14 days of the storm event. Texas homeowners insurance policies typically require timely notice of a claim, and most carriers impose 1&ndash;2 year filing deadlines from the date of loss. Waiting allows UV oxidation to obscure fresh granule displacement evidence, potentially weakening your claim documentation. The earlier you call, the cleaner the evidence.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Is a free roof inspection truly free&mdash;no hidden costs in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes. Our free 21-point inspection carries zero cost and zero obligation. Under Texas HB 2102, contractors cannot condition a free inspection on signing a repair contract or assignment of benefits document. You receive the full photo report and inspection findings at no charge, and you decide independently whether to file a claim or proceed with any repair work.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How many hail strikes per square foot does it take to file a claim in Texas?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Industry standard from HAAG Engineering requires a minimum of 8 functional hail strikes per 100 sq ft test square (one &ldquo;square&rdquo;) to establish a pattern of meaningful damage for insurance purposes. &ldquo;Functional damage&rdquo; means the hail impact compromised the shingle&rsquo;s ability to shed water over its remaining service life&mdash;not just cosmetic surface marks. Our inspection documents strike counts and size per square on all planes.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can I trust a free contractor inspection, or should I hire a public adjuster?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Our free inspection provides independent documentation of physical evidence&mdash;a valuable starting point for any claim process. If your insurer disputes findings, a licensed Texas public adjuster (PA) can represent you in the claims process for a contingency fee (typically 10&ndash;15% of claim settlement). Our inspection report and photos can be shared directly with a public adjuster or your carrier&rsquo;s adjuster to support your claim.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What happens after my free hail inspection in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">After your free inspection, you receive a written summary of findings, the full timestamped photo report, and a repair scope estimate. If significant damage is found, our network can walk you through the insurance claim filing process, attend the adjuster visit, and provide a supplemental damage estimate if the initial settlement is insufficient. All next steps are your decision&mdash;no pressure, no obligation.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Storm &amp; Hail Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/storm-damage-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#023E8A;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Storm &amp; Hail Damage Hub</div>
    </a>
    <a href="/emergency-roof-repair/roof-tarping/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; AFTER STORM</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Emergency Roof Tarping</div>
    </a>
    <a href="/residential-roofing/class-4-impact-shingles/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; PREVENTION</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Class 4 Impact Shingles</div>
    </a>
    <a href="/residential-roofing/metal-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; UPGRADE</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Metal Roofing Amarillo</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 6 (Pillar 4): /commercial-roofing/tpo-flat-roofing/
# Primary KW: TPO roofing contractor Amarillo TX
# =========================================================================
function Get-TPORoofPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/commercial-roofing/" style="color:#023E8A;text-decoration:none;">Commercial Roofing</a> &rsaquo;
  <span style="color:#475569;">TPO Flat Roofing</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(71,85,105,0.3);border:1px solid rgba(148,163,184,0.5);color:#E2E8F0;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">60-MIL &amp; 80-MIL &bull; FM I-90 WIND &bull; R-30 POLYISO &bull; AMARILLO TX</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">TPO Flat Roofing in Amarillo, TX &mdash; Commercial 60 &amp; 80-Mil Systems</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Heat-welded 60-mil and 80-mil TPO flat roofing for Amarillo commercial buildings. FM I-90 wind uplift rated. R-30 polyiso insulation. Free commercial roof assessment.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">TPO (thermoplastic polyolefin) membrane roofing is the dominant commercial flat roof system in the Texas Panhandle for its heat-weld seam strength, UV reflectivity (reducing rooftop temperatures 40&ndash;60&deg;F), and cost-effective installation over R-30 polyiso insulation boards on Amarillo warehouse and retail structures.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Assessment</a>
        <a href="#tpo-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get TPO Roof Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Heat-welded 60-mil TPO flat roof installation on commercial warehouse in Amarillo TX" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#0B2545;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">60-Mil &amp; 80-Mil TPO</div><div style="color:#475569;font-size:13px;">Heat-weld seam bond strength</div></div>
  </div>
  <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#0B2545;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">FM I-90 Wind Uplift Rated</div><div style="color:#475569;font-size:13px;">Commercial uplift certification</div></div>
  </div>
  <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#0B2545;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">R-30 Polyiso Insulation</div><div style="color:#475569;font-size:13px;">Energy code compliant</div></div>
  </div>
  <div style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#0B2545;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Is TPO Flat Roofing and Why Do Amarillo Commercial Buildings Use It?</h2>
  <div style="background:#F8FAFC;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> 60-mil heat-welded TPO reflects 80% UV radiation, lowering Amarillo commercial rooftop temperatures by 40&ndash;60&deg;F in summer, reducing HVAC load by 15&ndash;20%. Factory-welded seams achieve 2x the tensile strength of EPDM adhesive bonds. R-30 polyiso insulation brings systems into Texas commercial energy code compliance for buildings over 5,000 sq ft.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Commercial flat roofing in Amarillo faces a unique performance matrix: summer rooftop surface temperatures of 150&ndash;180&deg;F under direct sun, 60&ndash;80 mph wind uplift from dry-line events, and thermal cycling of 100&deg;F+ daily temperature differentials across the year. TPO&rsquo;s thermoplastic properties allow it to expand and contract with this thermal cycling without seam separation&mdash;the primary failure mode of older EPDM and BUR systems.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="tpo-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127970; Free Commercial TPO Roof Assessment in Amarillo</div>
    <div style="color:#CBD5E1;font-size:13px;">Warehouses &bull; Retail &bull; Office &bull; Industrial &bull; Churches</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Contact Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Building Address or ZIP" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Commercial TPO Flat Roofing">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Get TPO Assessment &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- GEO TECHNICAL SPEC TABLE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Commercial Flat Roof System Comparison: Amarillo TX Specifications</h2>
  <div style="overflow-x:auto;">
  <table style="width:100%;border-collapse:collapse;font-size:14px;min-width:620px;">
    <thead><tr style="background:#0B2545;color:#FFFFFF;">
      <th style="padding:12px 14px;text-align:left;border-radius:8px 0 0 0;">Specification</th>
      <th style="padding:12px 14px;text-align:left;">60-Mil TPO</th>
      <th style="padding:12px 14px;text-align:left;">80-Mil TPO</th>
      <th style="padding:12px 14px;text-align:left;border-radius:0 8px 0 0;">Silicone Recover</th>
    </tr></thead>
    <tbody>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Membrane Thickness</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">60 mil (1.52mm)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">80 mil (2.03mm)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">30&ndash;60 mil coat</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">FM Wind Uplift</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">FM I-90</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">FM I-90</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">Varies</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Insulation R-Value</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">R-20 to R-30 polyiso</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">R-20 to R-30 polyiso</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Existing insulation</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Solar Reflectance</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">~80% (white)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">~80% (white)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">~85%</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Seam Weld Width</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">1.5&ndash;2 inch hot-weld</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">2 inch hot-weld</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">N/A (liquid coat)</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Expected Lifespan</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">15&ndash;25 years</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">20&ndash;30 years</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">10&ndash;20 years</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;font-weight:600;">Best For</td><td style="padding:11px 14px;">New commercial builds</td><td style="padding:11px 14px;">High-traffic roofs</td><td style="padding:11px 14px;">Recover over existing</td></tr>
    </tbody>
  </table>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">TPO Commercial Roofing Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How long does TPO roofing last on an Amarillo commercial building?</span><span style="color:#0B2545;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">60-mil TPO installed on a properly prepared and insulated commercial roof deck in Amarillo typically provides 15&ndash;25 years of service life. 80-mil systems, with their greater membrane thickness and wider weld seam, often achieve 20&ndash;30 years. Performance depends on drain installation quality, penetration detailing, and inspection/maintenance cycles. Regular semi-annual inspections extend life significantly.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What is FM I-90 wind uplift rating and why does it matter in Amarillo?</span><span style="color:#0B2545;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">FM I-90 is Factory Mutual&rsquo;s wind uplift test standard, certifying that a roofing system assembly can withstand 90 pounds per square foot of negative wind pressure&mdash;equivalent to approximately 150+ mph uplift-generating conditions at roof edges. For Amarillo commercial buildings in ASCE 7 Wind Zone IV (90&ndash;100 mph design wind speed), FM I-90-rated TPO assemblies meet and exceed the structural wind uplift requirements of Texas building code.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does TPO roofing cost per square foot in Amarillo, TX?</span><span style="color:#0B2545;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Commercial TPO roofing in Amarillo typically costs $5.00&ndash;$8.50 per square foot installed for 60-mil systems over R-20 polyiso insulation, and $7.00&ndash;$12.00 per square foot for 80-mil systems with R-30 insulation and enhanced perimeter edge detailing. Silicone recover systems over existing membranes run $2.50&ndash;$5.00 per square foot. Roof size, membrane thickness, insulation R-value, drain count, and penetration complexity drive final pricing.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can TPO be installed in Amarillo&rsquo;s winter temperatures?</span><span style="color:#0B2545;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">TPO membrane can be installed in temperatures as low as 40&deg;F with proper equipment heating, though heat-weld quality and membrane flexibility are optimized above 50&deg;F. Amarillo&rsquo;s January average high of 50&deg;F allows most winter months to have installable windows. Adhesive-set TPO systems have tighter temperature minimums (above 40&deg;F) and require pre-conditioning of membrane rolls before installation in winter.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #0B2545;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Is TPO better than EPDM for Amarillo commercial roofing?</span><span style="color:#0B2545;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">For Amarillo&rsquo;s climate, TPO generally outperforms EPDM on two critical factors: UV reflectivity and seam strength. White TPO reflects 80% of solar radiation vs. black EPDM absorbing 95%&mdash;a critical summer energy factor when Amarillo rooftops reach 180&deg;F. TPO hot-welded seams are mechanically bonded (2&times; stronger than EPDM adhesive seams), which resists the thermal cycling and wind uplift that cause EPDM seam separation in Panhandle conditions.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Commercial Roofing Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/commercial-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#0B2545;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Commercial Roofing Hub</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; BEFORE INSTALL</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free Hail Roof Inspection</div>
    </a>
    <a href="/emergency-roof-repair/active-roof-leak-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; EMERGENCY</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Same-Day Active Leak Repair</div>
    </a>
    <a href="/roof-leak-repair-amarillo/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; REPAIR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Roof Leak Repair Amarillo</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 7 (Pillar 5): /gutter-installation/6-inch-seamless-gutters/
# Primary KW: 6 inch seamless gutters Amarillo TX
# =========================================================================
function Get-GuttersPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <a href="/gutter-installation/" style="color:#023E8A;text-decoration:none;">Gutter Installation</a> &rsaquo;
  <span style="color:#475569;">6-Inch Seamless Gutters</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(2,62,138,0.3);border:1px solid rgba(147,197,253,0.4);color:#BFDBFE;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">6-INCH 0.032-GA &bull; 3x4 DOWNSPOUTS &bull; +40% RUNOFF CAPACITY</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">6-Inch Seamless Gutters in Amarillo, TX &mdash; 0.032-Gauge Aluminum</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">6-inch 0.032-gauge seamless aluminum gutters with 3x4 oversized downspouts handle 40% more Panhandle storm runoff and protect Amarillo clay-soil foundations. Free estimate included.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Amarillo&rsquo;s clay-heavy soil expands when saturated and contracts when dry, creating constant foundation movement when gutters direct runoff improperly. Our 6-inch seamless aluminum K-style gutters, roll-formed on-site for zero seam leaks, with 3x4 rectangular downspouts and proper pitch, divert Panhandle storm bursts away from your foundation effectively.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#023E8A;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Estimate</a>
        <a href="#gutter-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Free Gutter Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="6-inch seamless 0.032-gauge aluminum K-style gutters with 3x4 downspout installed on Amarillo TX brick home" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">6&rdquo; K-Style Profile</div><div style="color:#475569;font-size:13px;">+40% capacity vs. 5&rdquo; gutters</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">0.032-Gauge Aluminum</div><div style="color:#475569;font-size:13px;">vs. builder-grade 0.027-ga</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">3x4 Oversized Downspouts</div><div style="color:#475569;font-size:13px;">vs. standard 2x3 downspouts</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">Why Do Amarillo Homes Need 6-Inch Gutters Instead of Standard 5-Inch?</h2>
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> 6-inch 0.032-gauge seamless aluminum gutters with 3x4 downspouts handle 40% more water volume than standard 5-inch gutter + 2x3 downspout systems&mdash;critical in Amarillo where short-burst summer thunderstorms deliver 1&ndash;2 inches of rain per hour on clay-heavy soil that cannot absorb runoff quickly, risking foundation saturation and erosion.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Amarillo sits at the transition zone between semi-arid steppe and sub-humid continental climate. While annual rainfall averages only 19 inches, it arrives in concentrated summer thunderstorm bursts&mdash;Doppler-measured at 1.5&ndash;3 inches per hour in intense convective events. Standard 5-inch gutters with 2x3 downspouts can handle roughly 1,200 sq ft of roof area per downspout in heavy rain; 6-inch gutters with 3x4 downspouts extend this to 1,800+ sq ft&mdash;eliminating overflow that damages fascia, foundation, and landscaping.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="gutter-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Free 6-Inch Gutter Estimate in Amarillo</div>
    <div style="color:#CBD5E1;font-size:13px;">Residential &bull; Commercial &bull; Downspout Extensions &bull; Gutter Guards</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Amarillo ZIP or Neighborhood" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="6-Inch Seamless Gutter Installation">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#023E8A;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Get Free Gutter Quote &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- GEO TECHNICAL SPEC TABLE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Gutter System Comparison: 6-Inch vs. Standard 5-Inch for Amarillo TX</h2>
  <div style="overflow-x:auto;">
  <table style="width:100%;border-collapse:collapse;font-size:14px;min-width:560px;">
    <thead><tr style="background:#0B2545;color:#FFFFFF;">
      <th style="padding:12px 14px;text-align:left;border-radius:8px 0 0 0;">Specification</th>
      <th style="padding:12px 14px;text-align:left;">6&rdquo; / 0.032-Ga + 3x4 DS</th>
      <th style="padding:12px 14px;text-align:left;border-radius:0 8px 0 0;">Standard 5&rdquo; / 0.027-Ga + 2x3 DS</th>
    </tr></thead>
    <tbody>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Gutter Profile Width</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">6 inches</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">5 inches</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Aluminum Gauge</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">0.032&rdquo; (heavier)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">0.027&rdquo; (builder grade)</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Downspout Size</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">3&rdquo;&times;4&rdquo; rectangular</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">2&rdquo;&times;3&rdquo; rectangular</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Water Flow Capacity</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">~40% more than 5&rdquo;</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Baseline</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Roof Area Per Downspout</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">1,800+ sq ft</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#D97706;font-weight:700;">~1,200 sq ft</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Hanger Spacing</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">24-inch hidden hangers</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">30&ndash;36-inch spacing</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;font-weight:600;">Foundation Protection (Clay Soil)</td><td style="padding:11px 14px;color:#16A34A;font-weight:700;">Excellent</td><td style="padding:11px 14px;color:#D97706;font-weight:700;">Adequate (smaller events)</td></tr>
    </tbody>
  </table>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">6-Inch Gutter Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Are 6-inch gutters worth it for a residential home in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes, particularly for Amarillo homes with steep roof pitches, wide eave spans, or clay-soil foundations. The upgrade from 5-inch to 6-inch gutters with 0.032-gauge aluminum and 3x4 downspouts typically adds $1.50&ndash;$2.50 per linear foot installed&mdash;on a 150-linear-foot system, that&rsquo;s $225&ndash;$375 extra. The protection against foundation erosion on Amarillo&rsquo;s expansive clay soils makes this upgrade cost-effective for most residential properties.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does seamless gutter installation cost in Amarillo, TX?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">In Amarillo, seamless aluminum gutter installation costs typically range from $6&ndash;$9 per linear foot for standard 5-inch 0.027-gauge systems, and $8&ndash;$12 per linear foot for 6-inch 0.032-gauge with 3x4 downspouts. A typical 1,800 sq ft Amarillo home with 150 linear feet of gutter runs $1,200&ndash;$1,800 for standard gutters or $1,500&ndash;$2,200 for 6-inch premium systems. Downspout extensions and gutter guards are priced separately.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can I get gutters under a hail insurance claim in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes. Dented gutters and downspouts from hailstorms are covered under standard Texas HO-3 and HO-5 policies when properly documented. During our free hail inspection, we photograph dent patterns on gutters and downspouts as corroborating evidence for your roofing claim. Gutter replacement and new 6-inch upgrades can often be included in the same insurance scope as the roof replacement&mdash;subject to adjuster approval and your deductible.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What is the proper gutter pitch for Amarillo TX homes?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Industry standard gutter pitch is 1/4 inch of drop per 10 linear feet of run toward the downspout. In Amarillo, where freeze-thaw cycles can cause standing water to damage gutters in January, maintaining proper pitch is especially important&mdash;standing water freezes and expands, stressing hangers and seams. Our installers set pitch with a digital level and laser sight to ensure proper drainage throughout all weather cycles.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What colors of seamless gutters are available in Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Our 6-inch seamless aluminum gutters are available in 20+ standard Kynar or PVDF factory-paint colors including white, almond, beige, clay, musket brown, charcoal, and bronze&mdash;as well as custom color matching for Amarillo&rsquo;s common brick and stucco exterior palettes. The 0.032-gauge coil stock is locally roll-formed at the job site for custom lengths, eliminating the mid-run seams that standard sectional gutters develop and leak at.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Gutter &amp; Exterior Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/gutter-installation/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#023E8A;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; PARENT PILLAR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Gutter Installation Hub</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; HAIL DAMAGE</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free Hail Roof Inspection</div>
    </a>
    <a href="/residential-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; ROOFING</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Residential Roofing Hub</div>
    </a>
    <a href="/siding/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; EXTERIOR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Siding Installation Amarillo</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 8 (Pillar 6 Symptom): /roof-leak-repair-amarillo/ (ROOT PAGE)
# Primary KW: roof leak repair Amarillo TX
# =========================================================================
function Get-RoofLeakRepairPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <span style="color:#475569;">Roof Leak Repair Amarillo TX</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(220,38,38,0.2);border:1px solid rgba(220,38,38,0.4);color:#FCA5A5;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">&#128269; THERMAL DETECTION &bull; TARGETED REPAIR &bull; AMARILLO TX</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Roof Leak Repair in Amarillo, TX &mdash; Ceiling &amp; Attic Water Intrusion</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Ceiling water stain or attic drip in Amarillo? Expert leak detection traces chimney, pipe boot, and valley failure sources for targeted repair. Call (806) 699-8464.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Roof leak repair in Amarillo starts with identifying the actual water entry point&mdash;which is rarely where the ceiling stain appears. Our thermal moisture detection process pinpoints pipe boot failures, flashing separations, and valley leaks without destructive probing, then delivers targeted repair scoped to the actual damage source.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#DC2626;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Trace My Leak</a>
        <a href="#leak-repair-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Leak Repair Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Roof leak repair service in Amarillo TX - thermal moisture detection and targeted ceiling water damage fix" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Does Roof Leak Repair in Amarillo Involve?</h2>
  <div style="background:#FEF2F2;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Roof leak repair in Amarillo starts with thermal moisture detection to trace water intrusion from the entry point (chimney flashing, pipe boot, valley seam) to the visible ceiling stain&mdash;often 3&ndash;15 feet apart. Targeted repair addresses the confirmed source: flashing re-sealing, pipe boot replacement, or membrane patching&mdash;documented with photos for Texas HB 2102-compliant insurance filing.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Amarillo&rsquo;s roofing environment creates three primary leak mechanisms: (1) pipe boot neoprene collar UV cracking at the Texas Panhandle&rsquo;s 3,600-foot elevation UV intensity, (2) chimney step-flashing mortar-joint separation from the extreme 100&deg;F+ thermal cycling, and (3) valley open-flashing hailstone punctures in NOAA&rsquo;s highest-frequency hail zone. All three require identification before repair&mdash;guesswork repairs waste money and miss the source.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="leak-repair-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#128269; Get Your Roof Leak Diagnosis in Amarillo</div>
    <div style="color:#CBD5E1;font-size:13px;">Residential &bull; Commercial &bull; All Texas Panhandle</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Your Amarillo ZIP or Address" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Roof Leak Repair Amarillo TX">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#DC2626;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Trace My Roof Leak &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- COMMON SOURCES -->
<h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Most Common Roof Leak Sources in Amarillo, TX Homes</h2>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;margin-bottom:48px;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#DC2626;font-size:16px;font-weight:700;margin:0 0 8px 0;">1. Pipe Boot Flashing Failure</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Accounts for 35&ndash;40% of Amarillo roof leaks. Neoprene collar cracks within 10&ndash;15 years of UV exposure at 3,600 ft elevation. Replacement with EPDM or TPE boot stops this leak permanently within hours.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#DC2626;font-size:16px;font-weight:700;margin:0 0 8px 0;">2. Chimney Counter-Flashing Gaps</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Mortar-set counter-flashing separates from brick during extreme thermal cycling. Step-flashing re-integration with elastomeric counter-flashing provides a permanent expansion-joint-compatible seal.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#DC2626;font-size:16px;font-weight:700;margin:0 0 8px 0;">3. Valley Flashing Failure</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Open W-metal valley flashings accumulate hailstone debris that punctures and separates flashing over time. Elastomeric membrane overlay or flashing replacement resolves this mid-slope leak source.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#DC2626;font-size:16px;font-weight:700;margin:0 0 8px 0;">4. Hail-Cracked Shingle Fields</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Widespread shingle granule loss from hail impacts creates moisture-permeable zones across entire roof planes. This requires a comprehensive inspection and insurance claim scope rather than spot repair.</p>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Roof Leak Repair Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Why does my Amarillo ceiling leak when it&rsquo;s sunny outside?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Ceiling leaks during dry weather typically indicate stored moisture that accumulated in your OSB deck or insulation during a recent rain event and is slowly migrating through building materials. This &ldquo;delayed leak&rdquo; pattern is common in Amarillo homes with saturated batt insulation in the attic. HVAC condensate line failures (clogged primary drain) are also a frequent non-weather cause of ceiling water damage in Texas summers.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does roof leak repair cost in Amarillo, TX?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Single-source roof leak repair in Amarillo&mdash;such as pipe boot replacement, valley flashing re-seal, or chimney counter-flashing repair&mdash;typically costs $250&ndash;$650 for the targeted repair. If the leak involves multiple failure points or requires interior drywall repair from water damage, total project costs can range $1,500&ndash;$6,000. Insurance-covered storm leak repairs are reimbursed after adjuster approval minus your deductible.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can a roofer patch my Amarillo roof without a full replacement?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Yes, in many cases. If the leak originates from a localized source (pipe boot, flashing, isolated storm damage in one area), targeted repair extends your roof&rsquo;s service life at a fraction of full replacement cost. If hail damage has affected widespread shingle granule adhesion across multiple planes, targeted repair may be insufficient and a full scope under insurance is more economical long-term. Our inspection determines which approach is appropriate.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What is the most common cause of roof leaks in new Amarillo homes?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">In homes under 10 years old in Amarillo, the most common leak cause is pipe boot neoprene collar failure&mdash;standard black neoprene boots UV-degrade faster at Amarillo&rsquo;s 3,600-foot elevation. The second most common is improper attic ventilation causing condensate formation on cold roof deck surfaces in winter. Neither is covered by builder warranties after the standard 1&ndash;2 year workmanship period expires.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #DC2626;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How do I stop a roof leak temporarily before repairs in Amarillo?</span><span style="color:#DC2626;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">If you cannot get a repair crew same-day, interior containment reduces property damage: place a bucket under the drip, lay plastic sheeting over affected ceiling areas and furniture, and puncture the lowest point of a ceiling water bubble (not the edges) to allow controlled drainage rather than drywall collapse. For the roof exterior, avoid climbing yourself&mdash;wet roofs at storm conditions are extremely dangerous. Call (806) 699-8464 for professional emergency leak-stop dispatch.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Roof Repair Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#DC2626;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; HOME</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Amarillo Roofing Contractor</div>
    </a>
    <a href="/emergency-roof-repair/active-roof-leak-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; EMERGENCY</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Same-Day Active Leak Repair</div>
    </a>
    <a href="/chimney-skylight-flashing-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; SOURCE</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Chimney &amp; Flashing Repair</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; INSPECTION</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free Hail Roof Inspection</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 9 (Pillar 6 Symptom): /chimney-skylight-flashing-repair/ (ROOT PAGE)
# Primary KW: chimney flashing roof repair Amarillo TX
# =========================================================================
function Get-ChimneyFlashingPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <span style="color:#475569;">Chimney &amp; Skylight Flashing Repair Amarillo TX</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(234,88,12,0.25);border:1px solid rgba(234,88,12,0.5);color:#FED7AA;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">26-GA STEP FLASHING &bull; CRICKET SADDLE &bull; SKYLIGHT CURB SEAL</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Chimney &amp; Skylight Flashing Repair in Amarillo, TX</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">26-gauge galvanized step flashing, chimney cricket saddle installation, and skylight curb sealing fix the most common Amarillo roof leak sources. Free inspection: (806) 699-8464.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Chimney flashing fails in Amarillo when 26-gauge galvanized counter-flashing mortar joints crack and separate during the extreme 115&deg;F temperature differential between January nights and July days. Skylight curb seals fail when EPDM compression gaskets UV-harden. Both are localized repairs that stop significant water intrusion at a fraction of full replacement cost.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Inspection</a>
        <a href="#flash-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Flashing Repair Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="26-gauge step flashing installation at chimney base with cricket saddle on Amarillo TX roof" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">Why Does Chimney Flashing Fail in Amarillo, TX?</h2>
  <div style="background:#FFF7ED;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Chimney step flashing fails in Amarillo when 26-gauge galvanized counter-flashing mortar joints crack during the 115&deg;F annual temperature differential between December lows and July highs. The mortar loses bond, counter-flashing lifts, and rainfall channels directly into the wall-to-roof joint. Step-flashing re-integration with elastomeric counter-flashing stops this without full chimney rebuild.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Amarillo&rsquo;s extreme thermal cycling&mdash;sub-20&deg;F winter lows and 100&deg;F+ summer highs&mdash;causes masonry chimneys and their flashing systems to expand and contract by 1/4 to 3/8 inch seasonally. Standard mortar-set counter-flashing doesn&rsquo;t accommodate this movement. After 10&ndash;15 years, the mortar joint cracks, counter-flashing lifts off the brick face, and water has a direct channel into your attic and ceiling.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">The fix is re-integrating base and step flashings with new 26-gauge galvanized or lead-coated copper material, installing a mechanically-fastened counter-flashing with an elastomeric expansion-joint seal (not mortar), and&mdash;for chimneys wider than 30 inches&mdash;installing a cricket saddle behind the chimney to divert runoff around the chimney rather than pooling against its back wall.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="flash-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Free Chimney &amp; Skylight Flashing Inspection in Amarillo</div>
    <div style="color:#CBD5E1;font-size:13px;">Chimney &bull; Skylights &bull; Pipe Boots &bull; Valley Flashing</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Amarillo ZIP or Neighborhood" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Chimney & Skylight Flashing Repair">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Get Free Flashing Inspection &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- SERVICES GRID -->
<h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Chimney, Skylight &amp; Flashing Repair Services in Amarillo</h2>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(270px,1fr));gap:18px;margin-bottom:48px;">
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#EA580C;font-size:16px;font-weight:700;margin:0 0 8px 0;">Chimney Step Flashing Re-Integration</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">26-gauge galvanized L-shaped step flashings alternated with shingle courses up the chimney face, counter-flashing mechanically fastened with elastomeric sealant joint. Addresses the most common chimney leak pattern in Amarillo masonry construction.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#EA580C;font-size:16px;font-weight:700;margin:0 0 8px 0;">Cricket Saddle Installation</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">For chimneys wider than 30 inches, a cricket (saddle) diverts runoff away from the high-risk chimney backside pooling zone. Cricket installation reduces standing water pressure on the rear flashing and dramatically extends chimney flashing lifespan in Panhandle rainfall events.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#EA580C;font-size:16px;font-weight:700;margin:0 0 8px 0;">Skylight Curb &amp; Gasket Seal</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Skylight EPDM compression gaskets UV-harden in Amarillo&rsquo;s intense sun within 15&ndash;20 years, allowing water ingress at the curb-to-frame joint. Gasket replacement or curb-mount flashing re-seal stops this leak without skylight replacement in most cases.</p>
  </div>
  <div style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 12px 12px 0;padding:20px;">
    <h3 style="color:#EA580C;font-size:16px;font-weight:700;margin:0 0 8px 0;">Valley &amp; Pipe Boot Flashing</h3>
    <p style="color:#475569;font-size:14px;line-height:1.65;margin:0;">Open-valley W-metal flashing replacement and EPDM pipe boot collar installation are the two highest-frequency targeted leak repairs in Amarillo. Both can be completed in a single service visit with minimal interior disruption.</p>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Chimney &amp; Flashing Repair Questions &mdash; Amarillo, TX</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How much does chimney flashing repair cost in Amarillo, TX?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Chimney step flashing re-integration in Amarillo typically costs $450&ndash;$1,200 depending on chimney size, number of sides requiring flashing, and counter-flashing condition. Cricket saddle installation adds $600&ndash;$1,800 depending on chimney width and pitch. Skylight curb re-sealing runs $200&ndash;$450 for most standard skylights. These targeted repairs avoid much higher costs from water damage allowed to persist without repair.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How do I know if my chimney flashing is failing in Amarillo?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Key signs of chimney flashing failure in Amarillo homes: water staining on interior walls near the chimney (especially after rain), brown ceiling stains on adjacent rooms, visible rust streaks on brick face from corroded flashing, visible gap or lifted edge between counter-flashing and brick, and daylight visible through the flashing joint from inside the attic. Any one of these warrants immediate inspection.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Is chimney flashing repair covered by Texas homeowners insurance?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Chimney flashing damage caused by hail or wind is typically covered by Texas homeowners insurance. Flashing deterioration from age and normal weathering is considered a maintenance issue and usually excluded. During a hail damage inspection, our crew documents flashing dent patterns from hailstone impacts (visible as pitting on galvanized metal) which supports including flashing replacement in an insurance claim scope.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Can caulk fix my chimney flashing leak in Amarillo?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Caulk applied to separated chimney counter-flashing is a temporary patch that fails within 1&ndash;3 Texas Panhandle thermal cycles. Elastomeric sealant without mechanical re-fastening cannot bridge a joint that expands and contracts by 1/4 inch seasonally. Proper flashing repair requires mechanical re-integration of the counter-flashing to the brick face with masonry anchors plus an elastomeric joint that flexes with thermal movement&mdash;not just surface caulking.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #EA580C;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How long does chimney flashing repair last in Amarillo, TX?</span><span style="color:#EA580C;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Properly installed 26-gauge galvanized step flashing with mechanically-anchored counter-flashing and elastomeric sealant typically lasts 20&ndash;35 years in Amarillo conditions. Lead-coated copper flashing lasts 50+ years but costs 3&ndash;4&times; more. By comparison, mortar-only or caulk-only repairs typically fail within 2&ndash;5 years in the Texas Panhandle&rsquo;s extreme thermal environment. Inspection every 3&ndash;5 years maintains maximum service life.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Roof Repair Services in Amarillo</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#EA580C;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; HOME</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Amarillo Roofing Contractor</div>
    </a>
    <a href="/roof-leak-repair-amarillo/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; RELATED REPAIR</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Roof Leak Repair Amarillo</div>
    </a>
    <a href="/emergency-roof-repair/active-roof-leak-repair/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; EMERGENCY</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Same-Day Active Leak Repair</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; INSPECTION</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free Hail Roof Inspection</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# PAGE 10 (Pillar 7 Geo): /pampa-tx-roofing/ (ROOT PAGE)
# Primary KW: roofing contractor Pampa TX
# =========================================================================
function Get-PampaTXPageHtml($heroImg) { return @"
<div style="max-width:1180px;margin:0 auto;padding:0 20px;">

<nav style="font-size:13px;color:#64748B;padding:14px 0 6px 0;">
  <a href="/" style="color:#023E8A;text-decoration:none;">Home</a> &rsaquo;
  <span style="color:#475569;">Roofing Contractor Pampa TX</span>
</nav>

<div style="background:#0B2545;border-radius:16px;padding:48px 32px;margin:0 0 40px 0;">
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:36px;align-items:center;">
    <div>
      <div style="display:inline-block;background:rgba(234,88,12,0.25);border:1px solid rgba(234,88,12,0.5);color:#FED7AA;font-size:12px;font-weight:700;padding:5px 14px;border-radius:999px;margin-bottom:14px;">PAMPA TX 79065 &bull; GRAY COUNTY &bull; STORM &amp; HAIL ROOFING</div>
      <h1 style="color:#FFFFFF;font-size:clamp(26px,3.5vw,42px);font-weight:800;line-height:1.15;margin:0 0 14px 0;">Roofing Contractor in Pampa, TX (79065) &mdash; Storm, Metal &amp; Residential</h1>
      <p style="color:#F1F5F9;font-size:17px;font-weight:600;line-height:1.5;margin:0 0 12px 0;">Connect with Gray County roofing professionals in Pampa, TX (79065) for Class 4 shingles, metal barn roofs, storm repair, and commercial TPO. Call (806) 699-8464.</p>
      <p style="color:#CBD5E1;font-size:15px;line-height:1.65;margin:0 0 24px 0;">Pampa, TX sits in Gray County at 3,235 feet elevation in the eastern Texas Panhandle, 54 miles northeast of Amarillo. The city&rsquo;s location in NOAA Hail Alley and exposure to Rolling Plains dry-line thunderstorms creates the same high-frequency hail and wind roofing challenges as Amarillo&mdash;requiring Class 4 impact shingles, 24-gauge metal roofing, and insurance-compliant inspection protocols.</p>
      <div style="display:flex;flex-wrap:wrap;gap:12px;">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;padding:15px 24px;border-radius:10px;font-weight:800;text-decoration:none;font-size:16px;">&#9742; (806) 699-8464 Free Inspection</a>
        <a href="#pampa-quote" style="background:#FFFFFF;color:#0B2545;padding:15px 24px;border-radius:10px;font-weight:700;text-decoration:none;font-size:15px;">Get Pampa TX Quote &rarr;</a>
      </div>
    </div>
    <div>
      <img src="$heroImg" alt="Standing seam metal roofing on Pampa TX Gray County residential and agricultural home" width="640" height="427" fetchpriority="high" loading="eager" decoding="sync" style="width:100%;height:auto;border-radius:12px;box-shadow:0 16px 40px rgba(0,0,0,0.4);display:block;">
    </div>
  </div>
</div>

<!-- TRUST STRIP -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:12px;margin-bottom:48px;">
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Pampa TX 79065 Service Area</div><div style="color:#475569;font-size:13px;">Gray County, TX coverage</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Class 4 Hail &amp; Metal Roofing</div><div style="color:#475569;font-size:13px;">UL 2218 rated, TDI-542 eligible</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Free 21-Point Inspection</div><div style="color:#475569;font-size:13px;">Storm &amp; hail documentation</div></div>
  </div>
  <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:10px;padding:14px 16px;display:flex;gap:10px;align-items:flex-start;">
    <span style="background:#023E8A;color:#FFF;border-radius:50%;min-width:22px;height:22px;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:800;margin-top:1px;">&#10003;</span>
    <div><div style="font-weight:700;color:#0B2545;font-size:14px;">Texas HB 2102 Compliant</div><div style="color:#475569;font-size:13px;">Legal deductible handling only</div></div>
  </div>
</div>

<!-- AEO BLUF -->
<div style="margin-bottom:40px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.6vw,28px);font-weight:800;margin:0 0 14px 0;">What Roofing Services Are Available in Pampa, TX (79065)?</h2>
  <div style="background:#EFF6FF;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;padding:16px 20px;margin-bottom:20px;">
    <p style="margin:0;color:#1E293B;font-size:15.5px;line-height:1.7;"><strong>Quick Answer (40&ndash;60 words):</strong> Roofing contractor services in Pampa, TX (79065) include Class 4 UL 2218 impact-resistant shingle installation, 24-gauge Galvalume standing seam metal roofing for residential and agricultural structures, storm and hail damage repair with free 21-point photographic inspections, commercial TPO flat roofing, and emergency leak repair&mdash;all HB 2102 compliant for Gray County insurance claims.</p>
  </div>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Pampa (ZIP 79065) is Gray County&rsquo;s seat and home to approximately 17,000 residents. The city&rsquo;s economy includes petrochemical refining (Celanese facility), agricultural operations, and retail serving surrounding rural communities. Roofing needs in Pampa span residential homes in established neighborhoods like Hoover Heights and Coronado Heights, agricultural metal barn and shop structures on surrounding ranches, and commercial buildings along the US-60 and State Highway 152 corridors.</p>
  <p style="color:#334155;font-size:15.5px;line-height:1.75;margin:0 0 16px 0;">Gray County recorded significant hail events in 2023 and 2024 that generated hundreds of insurance claims across Pampa. Our referral network connects Pampa property owners with licensed, insured contractors who perform HAAG-compliant inspections and document damage to the standard that Texas adjusters require for full replacement approval.</p>
</div>

<!-- QUICK QUOTE BAR -->
<div id="pampa-quote" style="background:#0F2D52;border-radius:14px;padding:22px 24px;margin-bottom:48px;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">&#127968; Free Roofing Inspection in Pampa TX (79065)</div>
    <div style="color:#CBD5E1;font-size:13px;">Pampa &bull; McLean &bull; Lefors &bull; Kelton &bull; Gray County</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="Pampa TX Address or ZIP 79065" required style="padding:12px 14px;border-radius:8px;border:none;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="hidden" name="lead_service" value="Roofing Contractor Pampa TX 79065">
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#023E8A;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;">Book Free Pampa Inspection &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>

<!-- LOCAL DATA TABLE -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 16px 0;">Pampa TX (Gray County) Roofing Climate &amp; Insurance Data</h2>
  <div style="overflow-x:auto;">
  <table style="width:100%;border-collapse:collapse;font-size:14px;min-width:520px;">
    <thead><tr style="background:#0B2545;color:#FFFFFF;">
      <th style="padding:12px 14px;text-align:left;border-radius:8px 0 0 0;">Metric</th>
      <th style="padding:12px 14px;text-align:left;border-radius:0 8px 0 0;">Pampa TX 79065 Data</th>
    </tr></thead>
    <tbody>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">County</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">Gray County, Texas</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">ZIP Code</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">79065</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Elevation</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">3,235 feet (985 m)</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Avg Annual Hail Events</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#DC2626;font-weight:700;">4&ndash;7 per year (NOAA data)</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Design Wind Speed (ASCE 7)</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">90&ndash;100 mph (3-sec gust)</td></tr>
      <tr><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Recommended Shingle Rating</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;color:#16A34A;font-weight:700;">UL 2218 Class 4 (TDI-542 eligible)</td></tr>
      <tr style="background:#F8FAFC;"><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;font-weight:600;">Avg July High / Jan Low</td><td style="padding:11px 14px;border-bottom:1px solid #E2E8F0;">95&deg;F / 22&deg;F</td></tr>
      <tr><td style="padding:11px 14px;font-weight:600;">Distance from Amarillo</td><td style="padding:11px 14px;">54 miles northeast via US-60</td></tr>
    </tbody>
  </table>
  </div>
</div>

<!-- FAQ -->
<div style="margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:clamp(20px,2.5vw,28px);font-weight:800;margin:0 0 20px 0;">Roofing Questions &mdash; Pampa, TX (79065)</h2>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How do I file a hail damage insurance claim in Pampa TX (Gray County)?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Start by scheduling a free 21-point photographic roof inspection (call (806) 699-8464) before filing your claim. The inspection provides a timestamped photo report documenting hail strike density and damage pattern. Then contact your Texas homeowners insurance carrier to report the storm event date, provide the inspection documentation, and schedule their adjuster visit. Our network can attend the adjuster visit to ensure the full scope of damage is documented under Texas HB 2102 provisions.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What roofing material is best for Pampa TX agricultural structures and barns?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">For Gray County agricultural barns, shops, and equipment storage, 26-gauge Galvalume AZ50 R-panel exposed-fastener metal roofing is the standard choice for its combination of cost-effectiveness, 30&ndash;45 year corrosion resistance, Class 3&ndash;4 hail rating, and ease of repair after hailstorm panel punctures. For premium agricultural buildings, 24-gauge standing seam provides Class 4 ratings and eliminates exposed fastener leaks at a higher first cost.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>Do you serve Pampa TX 79065 or only Amarillo?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Our referral network serves the broader Texas Panhandle region including Pampa (ZIP 79065), Gray County, and surrounding communities including McLean, Lefors, and Kelton. Many of our partner contractors are based in or regularly serve the Pampa market. Call (806) 699-8464 or submit the form above to connect with a Pampa-area roofing professional for your project.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>What is the average cost of roof replacement in Pampa TX?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Residential roof replacement in Pampa TX ranges from $8,000&ndash;$18,000 for a typical 1,500&ndash;2,500 sq ft home with standard architectural shingles, and $12,000&ndash;$28,000 for Class 4 SBS-modified shingles or metal roofing. Insurance-covered hail replacements use ACV (actual cash value) or RCV (replacement cost value) depending on your policy&mdash;RCV policies cover full replacement cost minus deductible, making net out-of-pocket typically equal to just your deductible.</div>
  </details>
  <details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:0 10px 10px 0;margin-bottom:12px;padding:16px 20px;">
    <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;"><span>How do Pampa TX roofing contractors handle insurance claims under HB 2102?</span><span style="color:#023E8A;font-size:20px;">+</span></summary>
    <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.75;">Under Texas House Bill 2102 (Insurance Code Chapter 707), roofing contractors in Gray County cannot legally waive, absorb, or rebate any portion of your homeowners insurance deductible. This means you are always responsible for your deductible amount. Contractors who advertise &ldquo;we pay your deductible&rdquo; or &ldquo;no cost to you&rdquo; are violating Texas law and can expose you to insurance fraud liability. All legitimate Pampa TX roofing professionals we refer to operate in full HB 2102 compliance.</div>
  </details>
</div>

<!-- REVERSE SILO -->
<div style="background:#F1F5F9;border-radius:14px;padding:32px 28px;margin-bottom:48px;">
  <h2 style="color:#0B2545;font-size:20px;font-weight:800;margin:0 0 16px 0;">Related Texas Panhandle Roofing Services</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">
    <a href="/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#023E8A;font-size:12px;font-weight:700;margin-bottom:4px;">&#8593; HOME</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Amarillo Roofing Contractor</div>
    </a>
    <a href="/storm-damage-roofing/free-hail-roof-inspection/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; INSPECTION</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Free 21-Point Hail Inspection</div>
    </a>
    <a href="/residential-roofing/class-4-impact-shingles/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; SHINGLES</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Class 4 Impact Shingles</div>
    </a>
    <a href="/residential-roofing/metal-roofing/" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">
      <div style="color:#64748B;font-size:12px;font-weight:700;margin-bottom:4px;">&#8594; METAL ROOF</div>
      <div style="color:#0B2545;font-weight:700;font-size:15px;">Metal Roofing Amarillo TX</div>
    </a>
  </div>
</div>

<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:0 auto 40px auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving Amarillo and the Texas Panhandle including Pampa TX (Gray County). All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners. Texas HB 2102 compliant.
</p>

</div>
"@
}

# =========================================================================
# EXECUTE PAGES 5-10
# =========================================================================
Write-Output "=== WAVE 1 Pages 5-10 Deployment ==="

Write-Output "`n--- Page 5/10: /storm-damage-roofing/free-hail-roof-inspection/ ---"
$p5Html = Get-HailInspectionPageHtml "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
$p5Id = Deploy-WavePage "Free Hail Damage Roof Inspection in Amarillo, TX | 21-Point Audit" "free-hail-roof-inspection" "storm-damage-roofing" $p5Html

Write-Output "`n--- Page 6/10: /commercial-roofing/tpo-flat-roofing/ ---"
$p6Html = Get-TPORoofPageHtml "$imgBase/commercial-tpo-flat-roofing-amarillo.jpg"
$p6Id = Deploy-WavePage "TPO Flat Roofing Amarillo TX | 60 & 80-Mil Commercial Systems" "tpo-flat-roofing" "commercial-roofing" $p6Html

Write-Output "`n--- Page 7/10: /gutter-installation/6-inch-seamless-gutters/ ---"
$p7Html = Get-GuttersPageHtml "$imgW1/wave1_6inch_seamless_gutters_install.jpg"
$p7Id = Deploy-WavePage "6-Inch Seamless Gutters Amarillo TX | 0.032-Gauge Aluminum" "6-inch-seamless-gutters" "gutter-installation" $p7Html

Write-Output "`n--- Page 8/10: /roof-leak-repair-amarillo/ (ROOT) ---"
$p8Html = Get-RoofLeakRepairPageHtml "$imgW1/wave1_pipe_boot_leak_repair.jpg"
$p8Id = Deploy-WavePage "Roof Leak Repair Amarillo TX | Ceiling & Attic Water Intrusion Fix" "roof-leak-repair-amarillo" "" $p8Html $true

Write-Output "`n--- Page 9/10: /chimney-skylight-flashing-repair/ (ROOT) ---"
$p9Html = Get-ChimneyFlashingPageHtml "$imgW1/wave1_chimney_step_flashing_repair.jpg"
$p9Id = Deploy-WavePage "Chimney & Skylight Flashing Repair Amarillo TX" "chimney-skylight-flashing-repair" "" $p9Html $true

Write-Output "`n--- Page 10/10: /pampa-tx-roofing/ (ROOT) ---"
$p10Html = Get-PampaTXPageHtml "$imgBase/standing-seam-metal-roof-panhandle.jpg"
$p10Id = Deploy-WavePage "Roofing Contractor Pampa TX (79065) | Storm, Metal & Residential" "pampa-tx-roofing" "" $p10Html $true

Write-Output "`nPages 5-10 done. IDs: P5=$p5Id, P6=$p6Id, P7=$p7Id, P8=$p8Id, P9=$p9Id, P10=$p10Id"
Write-Output "`n=== ALL 10 WAVE 1 PAGES DEPLOYED SUCCESSFULLY ==="
