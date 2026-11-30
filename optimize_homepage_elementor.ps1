# optimize_homepage_elementor.ps1
# Transforms Homepage Elementor data into a high-authority, semantically optimized asset

$jsonRaw = Get-Content "e:\Documents\Downloads\Amarillo\homepage_elementor_data.json" -Raw -Encoding UTF8
$obj = $jsonRaw | ConvertFrom-Json

function Set-Setting($settings, $name, $val) {
    if ($settings.PSObject.Properties[$name]) {
        $settings.$name = $val
    } else {
        $settings | Add-Member -MemberType NoteProperty -Name $name -Value $val -Force
    }
}

# --- 1. SEC 0: HERO SECTION ---
# Update H1
$heroLeft = $obj[0].elements[0]
$h1Widget = $heroLeft.elements[0]
Set-Setting $h1Widget.settings "title" "Roofing Contractor in Amarillo, TX: Trusted Roof Repair & Replacement"
Set-Setting $h1Widget.settings "header_size" "h1"

# Update Hero Lead Text
$leadTextWidget = $heroLeft.elements[1]
$leadTextWidget.settings.editor = @'
<p style="color: #f1f5f9; font-size: 1.15rem; line-height: 1.7; margin-bottom: 20px;">Protecting High Plains homes and commercial facilities across Potter and Randall Counties. From emergency storm damage roof repairs along the I-40 corridor to complete UL 2218 Class 4 impact-resistant shingle replacements, our licensed Texas roofers provide dependable, insurance-compliant craftsmanship.</p>
<ul style="color: #FFFFFF; font-size: 1.05rem; line-height: 1.8; list-style: none; padding-left: 0; margin-bottom: 25px;">
  <li>✓ <strong>Free 21-Point Photographic Roof Inspection</strong> before contacting insurance</li>
  <li>✓ <strong>UL 2218 Class 4 Impact Shingles</strong> offering up to 15% to 25% annual insurance premium savings</li>
  <li>✓ <strong>100% Texas HB 2102 Compliant</strong> with certified line-item deductible invoicing</li>
  <li>✓ <strong>24/7 Emergency Storm Response</strong> across Amarillo, Canyon, Bushland, and Hereford</li>
</ul>
'@

# Update Hero Button
$heroBtn = $heroLeft.elements[2]
Set-Setting $heroBtn.settings "text" "Call (806) 699-8464"
Set-Setting $heroBtn.settings.link "url" "tel:8066998464"

# Fix Form Heading (Remove H2 tag to prevent heading pollution)
$heroRight = $obj[0].elements[1]
$formHeading = $heroRight.elements[0]
Set-Setting $formHeading.settings "header_size" "div"

# --- 2. SEC 3: UNDERSTANDING ROOFING IN TEXAS PANHANDLE (AEO & GEO BLOCK) ---
$sec3 = $obj[3]
$sec3H2 = $sec3.elements[0].elements[0]
Set-Setting $sec3H2.settings "header_size" "h2"
Set-Setting $sec3H2.settings "title" "Understanding Roofing in the Texas Panhandle"

$sec3Text = $sec3.elements[0].elements[1]
$sec3Text.settings.editor = @'
<p style="font-size: 1.1rem; line-height: 1.8; color: #334155;">Roofing on the High Plains requires specialized engineering. Situated on the Llano Estacado plateau at 3,600 feet elevation, Amarillo sits squarely in the Great Plains hail corridor. Homes and commercial buildings regularly face straight-line Panhandle winds exceeding 70 mph, intense ultraviolet radiation, and rapid convective supercells that produce dense, damaging hail. Building a storm-resistant roof in Amarillo demands certified impact-resistant materials, precise wind uplift fastening, and strict adherence to regional building codes.</p>

<div class="key-takeaways-box" style="background-color: #EFF6FF; border: 2px solid #023E8A; border-radius: 8px; padding: 22px 25px; margin: 30px 0;">
  <h3 style="color: #023E8A; margin-top: 0; font-size: 1.25rem;">Key Takeaways: Amarillo TX Roofing Standards</h3>
  <ul style="margin-bottom: 0; padding-left: 20px; line-height: 1.75; color: #1e293b;">
    <li><strong>Severe Climate Dynamics:</strong> Amarillo properties experience sudden 40-degree temperature drops, 70+ mph wind gusts, and frequent hailstorms that accelerate shingle bitumen degradation and micro-fracturing.</li>
    <li><strong>Class 4 Impact Protection:</strong> Installing UL 2218 Class 4 impact-resistant shingles qualifies Texas property owners for an annual 15% to 25% insurance premium discount via TDI Form TDI-542.</li>
    <li><strong>Pre-Claim Inspection Protocol:</strong> Always obtain an independent 21-point photographic roof inspection from a licensed <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair specialist</a> before opening an insurance claim to avoid zero-dollar claim records.</li>
    <li><strong>Texas HB 2102 Compliance:</strong> It is illegal in Texas for roofing contractors to pay, waive, rebate, or absorb insurance deductibles. Responsible roofers provide certified deductible documentation.</li>
    <li><strong>Statutory Deadlines:</strong> Texas policies generally provide 365 days from the verified storm date to initiate a hail claim, with prompt filing preventing contested water leak denials.</li>
  </ul>
</div>

<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Explore our dedicated authority guide on <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">how to handle roof hail damage in Amarillo, TX</a> for comprehensive claim workflows and engineering criteria.</p>
'@

# --- 3. SEC 4: WHY CHOOSE LOCAL EXPERTS ---
Set-Setting $obj[4].elements[0].settings "header_size" "h2"

# --- 4. SEC 6: CTA BANNER (REMOVE H2 TAG) ---
Set-Setting $obj[6].elements[0].settings "header_size" "div"

# --- 5. SEC 7: COMMON ROOFING PROBLEMS ---
Set-Setting $obj[7].elements[0].settings "header_size" "h2"
$obj[7].elements[1].settings.editor = @'
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Panhandle weather tests every component of your roof. Early detection of subtle failure modes prevents extensive ceiling rot and interior structural decay across Amarillo homes and commercial buildings:</p>
'@

# --- 6. SEC 8 TO 13: CORE SERVICES (HIERARCHY FIX: H2 PARENT -> H3 CHILDREN) ---
Set-Setting $obj[8].elements[0].settings "header_size" "h2"
Set-Setting $obj[8].elements[0].settings "title" "Our Roofing Services for Amarillo Properties"

# Service 1: Residential (Index 9)
$s1H = $obj[9].elements[0].elements[0].elements[0]
Set-Setting $s1H.settings "header_size" "h3"
Set-Setting $s1H.settings "title" "Residential Roofing Services in Amarillo, TX"
$s1T = $obj[9].elements[0].elements[0].elements[1]
$s1T.settings.editor = @'
<p>Protect your home with certified architectural shingles, standing seam metal roofing, and comprehensive <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roof replacement in Amarillo</a>. We install high-performance roofing systems designed to withstand 130 mph Texas Panhandle winds and severe hail impacts.</p>
'@
$s1B = $obj[9].elements[0].elements[0].elements[2]
Set-Setting $s1B.settings "text" "Explore Amarillo Residential Roofing"

# Service 2: Commercial (Index 10)
$s2H = $obj[10].elements[0].elements[0].elements[0]
Set-Setting $s2H.settings "header_size" "h3"
Set-Setting $s2H.settings "title" "Commercial Roofing Solutions & Flat Roof Repair"
$s2T = $obj[10].elements[0].elements[0].elements[1]
$s2T.settings.editor = @'
<p>Maintain industrial integrity with specialized single-ply TPO, PVC, EPDM, and elastomeric protective coatings. Explore complete <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing solutions in Amarillo</a> tailored for retail centers, warehouses, and low-slope facilities.</p>
'@
$s2B = $obj[10].elements[0].elements[0].elements[2]
Set-Setting $s2B.settings "text" "Explore Commercial Roofing Solutions"

# Service 3: Storm Damage (Index 11)
$s3H = $obj[11].elements[0].elements[0].elements[0]
Set-Setting $s3H.settings "header_size" "h3"
Set-Setting $s3H.settings "title" "Hail & Wind Storm Damage Roof Restoration"
$s3T = $obj[11].elements[0].elements[0].elements[1]
$s3T.settings.editor = @'
<p>Rapid emergency response, waterproof tarping, and 21-point photographic insurance documentation. Our licensed team provides dedicated <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair in Amarillo</a> in strict compliance with Texas House Bill 2102.</p>
'@
$s3B = $obj[11].elements[0].elements[0].elements[2]
Set-Setting $s3B.settings "text" "Explore Storm Damage Restoration"

# Service 4: Gutters (Index 12)
$s4H = $obj[12].elements[0].elements[0].elements[0]
Set-Setting $s4H.settings "header_size" "h3"
Set-Setting $s4H.settings "title" "Seamless Gutter Installation & Downspout Drainage"
$s4T = $obj[12].elements[0].elements[0].elements[1]
$s4T.settings.editor = @'
<p>Prevent foundation soil shifting and perimeter basement erosion with custom 5-inch and 6-inch seamless aluminum systems. Learn about our precision <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter installation in Amarillo</a> built for high-volume storm runoff.</p>
'@
$s4B = $obj[12].elements[0].elements[0].elements[2]
Set-Setting $s4B.settings "text" "Explore Seamless Gutter Systems"

# Service 5: Siding (Index 13)
$s5H = $obj[13].elements[0].elements[0].elements[0]
Set-Setting $s5H.settings "header_size" "h3"
Set-Setting $s5H.settings "title" "Exterior Siding Installation & Replacement"
$s5T = $obj[13].elements[0].elements[0].elements[1]
$s5T.settings.editor = @'
<p>Shield your building envelope against driving rain and windblown debris. We install premium James Hardie fiber cement, vinyl, and metal <a href="https://amarilloroofingcontractor.com/siding/">exterior siding installation in Amarillo</a> with superior thermal insulation and curb appeal.</p>
'@
$s5B = $obj[13].elements[0].elements[0].elements[2]
Set-Setting $s5B.settings "text" "Explore Exterior Siding Services"

# --- 7. SEC 14: SERVICE AREAS (HIGH PLAINS COMMUNITIES & NEIGHBORHOODS) ---
$sec14H2 = $obj[14].elements[0]
Set-Setting $sec14H2.settings "header_size" "h2"
Set-Setting $sec14H2.settings "title" "Serving Amarillo, Canyon, Hereford, Bushland & Surrounding Communities"

$sec14Text = $obj[14].elements[1].elements[0].elements[0]
$sec14Text.settings.editor = @'
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Amarillo Roofing Contractor provides on-site inspections, emergency repairs, and full replacements across the greater Texas Panhandle region:</p>
<ul style="font-size: 1.05rem; line-height: 1.8; color: #334155;">
  <li><strong>Amarillo Metro (Potter &amp; Randall Counties):</strong> Comprehensive service across Wolflin, Puckett, Olsen Park, Sleepy Hollow, The Colonies, City Lake, Downtown Amarillo, and the Loop 335 / I-40 corridors.</li>
  <li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/"><strong>Canyon, TX Roofing Services:</strong></a> University corridors, custom rural properties, and suburban homes across Randall County.</li>
  <li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/"><strong>Bushland, TX Roofing Services:</strong></a> Large acreage homes, ranches, and equestrian workshops along historic Route 66 and I-40 West.</li>
  <li><a href="https://amarilloroofingcontractor.com/hereford-tx/"><strong>Hereford, TX Roofing Services:</strong></a> Residential and agricultural roofing systems across Deaf Smith County.</li>
  <li><a href="https://amarilloroofingcontractor.com/borger-tx-roofing/"><strong>Borger, TX Roofing Services:</strong></a> Industrial, commercial, and residential roofing across Hutchinson County.</li>
</ul>
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Being truly local means our repair crews mobilize quickly after severe weather strikes, providing rapid tarping and dependable project execution.</p>
'@

$sec14Btn = $obj[14].elements[1].elements[0].elements[1]
Set-Setting $sec14Btn.settings "text" "Explore Texas Panhandle Service Areas"

# --- 8. SEC 15 & 16: MATERIALS SECTION & CLIMATE PERFORMANCE MATRIX (GEO) ---
Set-Setting $obj[15].elements[0].settings "header_size" "h2"
Set-Setting $obj[15].elements[0].settings "title" "Roofing Materials Built for Amarillo Weather"

$materialsMatrixHtml = @'
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Choosing the right roofing material in the Texas Panhandle requires balancing wind uplift thresholds, hail impact defense, thermal expansion resilience, and long-term insurance credits. We install certified materials engineered to endure Llano Estacado conditions:</p>

<div style="overflow-x: auto; margin: 25px 0; border: 1px solid #cbd5e1; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,0.05);">
  <table style="width: 100%; border-collapse: collapse; font-size: 0.95rem; text-align: left;">
    <thead>
      <tr style="background-color: #023E8A; color: #FFFFFF;">
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Roofing System</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Wind Rating</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Hail Impact Class</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Expected Lifespan</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Insurance &amp; Energy Advantage</th>
      </tr>
    </thead>
    <tbody>
      <tr style="background-color: #F8FAFC; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">UL 2218 Class 4 Shingles</td>
        <td style="padding: 14px 18px; color: #334155;">Up to 130 mph</td>
        <td style="padding: 14px 18px; color: #334155;">Class 4 (2.0" steel ball)</td>
        <td style="padding: 14px 18px; color: #334155;">25 to 30 Years</td>
        <td style="padding: 14px 18px; color: #334155;">15% to 25% annual premium discount (TDI Form TDI-542)</td>
      </tr>
      <tr style="background-color: #FFFFFF; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Standing Seam Metal</td>
        <td style="padding: 14px 18px; color: #334155;">140+ mph</td>
        <td style="padding: 14px 18px; color: #334155;">High puncture defense</td>
        <td style="padding: 14px 18px; color: #334155;">50+ Years</td>
        <td style="padding: 14px 18px; color: #334155;">Maximum storm durability; cool roof heat reflectivity</td>
      </tr>
      <tr style="background-color: #F8FAFC; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Commercial TPO Membrane</td>
        <td style="padding: 14px 18px; color: #334155;">120 mph</td>
        <td style="padding: 14px 18px; color: #334155;">ASTM D7158 Class H</td>
        <td style="padding: 14px 18px; color: #334155;">20 to 25 Years</td>
        <td style="padding: 14px 18px; color: #334155;">Heat-welded waterproof seams; Energy Star certified</td>
      </tr>
      <tr style="background-color: #FFFFFF;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Architectural Asphalt</td>
        <td style="padding: 14px 18px; color: #334155;">110 mph</td>
        <td style="padding: 14px 18px; color: #334155;">Class 1 to 3</td>
        <td style="padding: 14px 18px; color: #334155;">15 to 20 Years</td>
        <td style="padding: 14px 18px; color: #334155;">Cost-effective reroofing with multi-dimensional curb appeal</td>
      </tr>
    </tbody>
  </table>
</div>
'@

$obj[15].elements[1].settings.editor = $materialsMatrixHtml

# Update image-boxes in Sec 16 with enriched entity descriptions
$imgBoxes = $obj[16].elements
$imgBoxes[0].settings.description_text = "Heat-welded single-ply TPO, PVC, and EPDM commercial systems engineered for flat roofs and industrial facilities with superior UV resistance."
$imgBoxes[1].settings.description_text = "Multi-dimensional fiberglass shingles including standard architectural and impact-resistant grades tailored for Panhandle residences."
$imgBoxes[2].settings.description_text = "Concealed fastener 24-gauge standing seam metal roofing providing 140+ mph wind uplift ratings and a 50+ year operational lifespan."
$imgBoxes[3].settings.description_text = "Heavyweight Spanish tile and natural slate roofing offering distinctive curb appeal and exceptional thermal insulation for custom properties."

# --- 9. SEC 17: PROACTIVE MAINTENANCE TIPS (FIX INVERTED HEADING ORDER) ---
# In Sec 17, make sure icon boxes have title_size: "h3" and parent heading is H2
$sec17ParentHeading = $obj[17].elements[2].elements[0]
Set-Setting $sec17ParentHeading.settings "header_size" "h2"
Set-Setting $sec17ParentHeading.settings "title" "Proactive Maintenance Tips from Local Experts"

# Update all icon-boxes to title_size: "h3"
foreach ($c in $obj[17].elements) {
    if ($c.elements) {
        foreach ($sub in $c.elements) {
            if ($sub.widgetType -eq "icon-box") {
                Set-Setting $sub.settings "title_size" "h3"
            }
        }
    }
}

# --- 10. SEC 19: FAQS (AEO BLUF DIRECT ANSWERS - 40 TO 60 WORDS) ---
$faqSec = $obj[19].elements[0]
$faqHeading = $faqSec.elements[0]
Set-Setting $faqHeading.settings "header_size" "h2"
Set-Setting $faqHeading.settings "title" "Frequently Asked Questions About Amarillo Roofing"

# FAQ 1
$faq1 = $faqSec.elements[1]
Set-Setting $faq1.settings.items[0] "item_title" "How do I know if I need a roof repair or a full roof replacement in Amarillo?"
$faq1.elements[0].elements[0].settings.editor = @'
<p>In Amarillo, roof replacement is warranted when an inspection reveals 8 to 10 verified hail strikes per 100-square-foot test square, widespread shingle mat fractures, or when shingles exceed 15 to 20 years of age and fail brittleness tests. Isolated leaks, localized wind blow-offs, or damaged flashing under 8 years old typically require targeted repair.</p>
'@

# FAQ 2
$faq2 = $faqSec.elements[2]
Set-Setting $faq2.settings.items[0] "item_title" "Do Texas Panhandle hailstorms always cause visible roof damage?"
$faq2.elements[0].elements[0].settings.editor = @'
<p>No. Over 80% of severe hail damage in Amarillo is invisible from the ground. High-density hailstones crush protective ceramic granules and fracture the underlying asphalt fiberglass matting without dislodging shingles. Over time, Panhandle UV exposure and thermal shock degrade the exposed bitumen, creating hidden leaks that penetrate attic decking.</p>
'@

# FAQ 3
$faq3 = $faqSec.elements[3]
Set-Setting $faq3.settings.items[0] "item_title" "How often should homeowners in Amarillo schedule professional roof inspections?"
$faq3.elements[0].elements[0].settings.editor = @'
<p>Amarillo homeowners should schedule comprehensive roof inspections at least twice annually, ideally in late spring following peak convective severe weather and in late fall before winter freeze-thaw cycles. Additionally, schedule an immediate 21-point photo inspection after any certified thunderstorm with winds exceeding 60 mph or quarter-sized (1.0 inch) hail.</p>
'@

# FAQ 4
$faq4 = $faqSec.elements[4]
Set-Setting $faq4.settings.items[0] "item_title" "How does upgrading to Class 4 impact-resistant roofing improve property efficiency and savings in Texas?"
$faq4.elements[0].elements[0].settings.editor = @'
<p>UL 2218 Class 4 impact-resistant shingles withstand 2-inch steel ball impacts and straight-line Panhandle winds up to 130 mph. Under Texas Insurance Code guidelines, installing Class 4 shingles qualifies homeowners for a 15% to 25% annual reduction on property insurance premiums while advanced reflective granules lower summer attic heat gain.</p>
'@

# FAQ 5
$faq5 = $faqSec.elements[5]
Set-Setting $faq5.settings.items[0] "item_title" "Do you provide free roof inspections and insurance claim documentation in Amarillo?"
$faq5.elements[0].elements[0].settings.editor = @'
<p>Yes. Amarillo Roofing Contractor provides 100% free, obligation-free on-site photographic roof and attic inspections. We deliver comprehensive photo reports, line-item scope assessments, and direct adjuster representation in full compliance with Texas House Bill 2102, ensuring property owners receive fair insurance claim coverage without illegal deductible rebates.</p>
'@

# --- SAVE OUTPUT WITHOUT BOM ---
$outputJson = $obj | ConvertTo-Json -Depth 15
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\homepage_elementor_ready.json", $outputJson, $utf8NoBom)
Write-Output "Successfully saved homepage_elementor_ready.json! Size: $($outputJson.Length) chars."
