function New-ElId {
    return [System.Guid]::NewGuid().ToString('N').Substring(0, 7)
}

function New-HeadingWidget($title, $size = "h2", $align = "left", $color = "#023E8A") {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "heading"
        settings = @{
            title = $title
            header_size = $size
            align = $align
            title_color = $color
            typography_typography = "custom"
            typography_font_family = "Open Sans"
            typography_font_weight = "700"
        }
        elements = @()
    }
}

function New-TextWidget($editorHtml, $align = "left") {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "text-editor"
        settings = @{
            editor = $editorHtml
            align = $align
        }
        elements = @()
    }
}

function New-ImageWidget($url, $id, $caption = "") {
    $settings = @{
        image = @{
            url = $url
            id = $id
        }
        image_size = "full"
        align = "center"
    }
    if ($caption -ne "") {
        $settings.caption_source = "custom"
        $settings.caption = $caption
    }
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "image"
        settings = $settings
        elements = @()
    }
}

function New-ButtonWidget($text, $url, $bgColor = "#EC7505", $textColor = "#FFFFFF", $align = "center") {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "button"
        settings = @{
            text = $text
            link = @{
                url = $url
                is_external = ""
                nofollow = ""
                custom_attributes = ""
            }
            align = $align
            button_background_color = $bgColor
            button_text_color = $textColor
            typography_typography = "custom"
            typography_font_weight = "700"
        }
        elements = @()
    }
}

# --- 1. INTRO & KEY TAKEAWAYS CONTAINER ---
$takeawaysBox = @{
    id = New-ElId
    elType = "container"
    isInner = $true
    settings = @{
        flex_direction = "column"
        background_background = "classic"
        background_color = "#EFF6FF"
        border_border = "solid"
        border_width = @{ unit = "px"; top = "2"; right = "2"; bottom = "2"; left = "2"; isLinked = $true }
        border_color = "#023E8A"
        border_radius = @{ unit = "px"; top = "8"; right = "8"; bottom = "8"; left = "8"; isLinked = $true }
        padding = @{ unit = "px"; top = "24"; right = "28"; bottom = "24"; left = "28"; isLinked = $false }
        margin = @{ unit = "px"; top = "25"; right = "0"; bottom = "35"; left = "0"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Key Takeaways: Amarillo Hail Damage Protocol" "h3" "left" "#023E8A"),
        (New-TextWidget '<ul style="margin-bottom: 0; padding-left: 20px; line-height: 1.75; color: #1e293b;">
<li><strong>Critical Hail Size:</strong> Hailstones measuring 1.0 inch (quarter-sized) or larger reliably fracture asphalt fiberglass matting, creating invisible micro-leaks that lead to moisture infiltration.</li>
<li><strong>Pre-Claim Inspection:</strong> Always secure an independent, photographic 21-point roof assessment from a local specialist in <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair</a> before filing a formal insurance claim.</li>
<li><strong>Texas HB 2102 Compliance:</strong> Under Texas law, it is illegal for roofing contractors to pay, waive, rebate, or absorb your homeowner insurance deductible.</li>
<li><strong>Class 4 Premium Reductions:</strong> Upgrading to UL 2218 Class 4 impact-resistant shingles qualifies Texas homeowners for up to a 15% to 25% annual reduction on property insurance premiums.</li>
<li><strong>Statutory Filing Window:</strong> Most Texas property insurance policies require hail claims to be initiated within one year (365 days) of the certified storm date.</li>
</ul>')
    )
}

$c1_Intro = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "30"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-TextWidget '<p class="lead" style="font-size: 1.15rem; line-height: 1.8; color: #334155; margin-bottom: 20px;">Living in the Texas Panhandle means contending with some of the most volatile weather patterns in North America. Situated in the heart of the southern Great Plains "Hail Alley," properties across Amarillo, Canyon, and surrounding Potter and Randall Counties endure frequent convective supercells that unleash damaging hail, straight-line winds exceeding 70 mph, and sudden barometric pressure swings. When a severe thunderstorm sweeps across the High Plains, your roofing system absorbs extreme kinetic energy. At <a href="https://amarilloroofingcontractor.com/">Amarillo Roofing Contractor</a>, we believe every property owner deserves transparent guidance. Knowing how to identify subtle hail bruising, navigate complex Texas insurance restoration laws, and choose between localized repairs and a full <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roof replacement</a> is essential for preserving your property''s value and structural integrity.</p>'),
        $takeawaysBox
    )
}

# --- 2. CLIMATE REALITY CONTAINER ---
$c2_Climate = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Amarillo Climate Reality: Understanding Panhandle Hailstorms" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Amarillo''s geographic position on the Llano Estacado plateau at 3,600 feet elevation creates an active atmospheric collision zone. Warm, moisture-laden air moving northward from the Gulf of Mexico collides with cool, dry air descending from the Rocky Mountains. This dryline dynamic triggers rapid convective updrafts capable of suspending raindrops in sub-freezing atmospheric layers multiple times, producing dense, hard hailstones ranging from marble to baseball dimensions.</p>
<p style="line-height: 1.75; color: #334155;">The destructive potential of hail depends on diameter, density, and concurrent wind velocity. When straight-line Panhandle winds propel hailstones horizontally, the kinetic impact angle targets roof rakes, eaves, side laps, and vertical architectural elements:</p>
<ul style="line-height: 1.75; color: #334155; padding-left: 20px;">
<li><strong>0.75 Inch (Penny Size):</strong> Causes minor granule displacement and cosmetic abrasions on aged 3-tab shingles, but rarely punctures sound fiberglass mats.</li>
<li><strong>1.00 Inch (Quarter Size):</strong> Represents the recognized threshold for insurance-carrier storm damage. Impacts rupture the asphalt binder, crush protective granules, and dent aluminum soft metals.</li>
<li><strong>1.75 Inch (Golf Ball Size):</strong> Generates sufficient impact force to crack underlying wooden decking, fracture slate, shatter ceramic tile, and completely tear shingle reinforcement layers.</li>
<li><strong>2.50+ Inches (Tennis to Baseball Size):</strong> Causes catastrophic structural failure, puncturing roof decking, dislodging exhaust vents, and permitting immediate interior water inundation.</li>
</ul>'),
        (New-ImageWidget "https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/storm-damage-roofing-and-emergency-roof-repair.jpg" 4006 "Professional roof hail inspection in Amarillo, TX verifying crushed fiberglass matting and granule displacement.")
    )
}

# --- 3. HIDDEN VS VISIBLE DAMAGE CONTAINER ---
$c3_DamageTypes = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Hidden vs. Visible Hail Damage: What Homeowners Often Miss" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">A common mistake among Panhandle homeowners is assuming their roof is undamaged because no shingles blew off and no water stains appeared on the ceiling immediately following a storm. In reality, over 80% of severe hail damage remains completely invisible from the ground level.</p>'),
        
        (New-HeadingWidget "1. Subtle Shingle Bruising and Fiberglass Mat Fracture" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">When high-density hail strikes an asphalt shingle, the impact crushes the granules inward and fractures the underlying fiberglass matrix. While the surface may appear intact, the structural bond is permanently severed. Over subsequent weeks, Texas High Plains ultraviolet radiation and thermal expansion cycles degrade the exposed bitumen, creating pinpoint water intrusion channels down into the plywood sheathing. If left unattended, localized shingle rot necessitates prompt <a href="https://amarilloroofingcontractor.com/residential-roofing/">roof leak repair in Amarillo</a> before structural rafters decay.</p>'),
        
        (New-HeadingWidget "2. Progressive Mineral Granule Stripping" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Protective ceramic granules shield the asphalt shingle core from harmful solar UV rays. Hail impacts dislodge these granules, creating dark circular depressions. Once washed away through your downspouts, the unprotected asphalt rapidly hardens, curls, and cracks, drastically shortening the roof''s operational lifespan by 5 to 10 years.</p>'),
        
        (New-HeadingWidget "3. Dented Soft Metals and Collateral Evidence" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Insurance adjusters rely heavily on collateral damage indicators when determining whether to approve a total roof replacement claim. Homeowners should inspect these ground-accessible components:</p>
<ul style="line-height: 1.75; color: #334155; padding-left: 20px;">
<li><strong>Roof Vents and Turbines:</strong> Dents on turtle vents, power fans, and ridge caps.</li>
<li><strong>Gutters and Downspouts:</strong> Dimpled aluminum gutters and crushed downspout elbows. If your drainage system is damaged, consider upgrading to heavy-gauge <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter installation in Amarillo</a> to protect your foundation from pooling stormwater.</li>
<li><strong>HVAC Condenser Fins:</strong> Flattened aluminum cooling fins on outdoor air conditioning units.</li>
<li><strong>Metal Flashing, Siding and Drip Edges:</strong> Dents on chimney flashing, valley tin, and perimeter drip metal, as well as impact dents on <a href="https://amarilloroofingcontractor.com/siding/">exterior siding installation</a> panels.</li>
</ul>')
    )
}

# --- 4. DECISION MATRIX CONTAINER ---
$tableHtml = @'
<div style="overflow-x: auto; margin: 25px 0; border: 1px solid #cbd5e1; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,0.05);">
  <table style="width: 100%; border-collapse: collapse; font-size: 0.95rem; text-align: left;">
    <thead>
      <tr style="background-color: #023E8A; color: #FFFFFF;">
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Evaluation Criteria</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Localized Shingle Repair</th>
        <th style="padding: 14px 18px; border-bottom: 2px solid #002855;">Complete Roof Replacement</th>
      </tr>
    </thead>
    <tbody>
      <tr style="background-color: #F8FAFC; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Hail Strike Density</td>
        <td style="padding: 14px 18px; color: #334155;">Fewer than 4 to 6 strikes per 100 sq. ft. test square</td>
        <td style="padding: 14px 18px; color: #334155;">8 to 10+ validated impacts per test square on multiple slopes</td>
      </tr>
      <tr style="background-color: #FFFFFF; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Shingle Age &amp; Brittleness</td>
        <td style="padding: 14px 18px; color: #334155;">Under 8 years old; passes standard shingle brittleness bend test</td>
        <td style="padding: 14px 18px; color: #334155;">Over 12 to 15 years old; shingles crack upon lifting for repairs</td>
      </tr>
      <tr style="background-color: #F8FAFC; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Collateral Damage</td>
        <td style="padding: 14px 18px; color: #334155;">Isolated to single soft metal vent or single pipe boot</td>
        <td style="padding: 14px 18px; color: #334155;">Gutters, vents, valley metals, and skylights heavily dented</td>
      </tr>
      <tr style="background-color: #FFFFFF; border-bottom: 1px solid #e2e8f0;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Insurance Coverage Scope</td>
        <td style="padding: 14px 18px; color: #334155;">Estimated repair cost falls below policy deductible threshold</td>
        <td style="padding: 14px 18px; color: #334155;">Damage estimate exceeds deductible; full RCV replacement approved</td>
      </tr>
      <tr style="background-color: #F8FAFC;">
        <td style="padding: 14px 18px; font-weight: 600; color: #1e293b;">Building Code Compatibility</td>
        <td style="padding: 14px 18px; color: #334155;">Shingles of identical size and color remain commercially available</td>
        <td style="padding: 14px 18px; color: #334155;">Discontinued shingles prevent code-compliant uniform repairs</td>
      </tr>
    </tbody>
  </table>
</div>
'@

$c4_DecisionMatrix = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Hail Damage Repair vs. Full Roof Replacement: Decision Matrix" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Determining whether a storm-impacted roof requires localized repair or complete removal involves objective engineering thresholds. In Texas insurance adjusting, the standardized metric is the <strong>Test Square</strong>: a 10-foot by 10-foot (100 square feet) section evaluated across each directional roof plane (North, South, East, West).</p>
<p style="line-height: 1.75; color: #334155;">For commercial properties and flat roofs across the Panhandle, hail impacts often tear seams and puncture single-ply membranes. Learn more about our specialized <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing and flat roof repair</a> solutions.</p>'),
        (New-TextWidget $tableHtml)
    )
}

# --- 5. INSURANCE CLAIM GUIDE CONTAINER ---
$c5_Insurance = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Step-by-Step Guide to Filing a Texas Roof Insurance Claim" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Filing a property insurance claim in the Texas Panhandle requires precise adherence to state statutes, policy provisions, and documentation protocols. Following these disciplined steps maximizes your approved scope and eliminates out-of-pocket billing surprises:</p>
<ol style="line-height: 1.8; color: #334155; padding-left: 20px;">
<li style="margin-bottom: 12px;"><strong>Conduct an Independent Professional Inspection:</strong> Before calling your insurance company, have a licensed local contractor perform a complete 21-point physical and drone roof assessment. You can <a href="https://amarilloroofingcontractor.com/contact/">schedule a free roof inspection</a> to verify valid damage first. Filing a claim without verifiable damage creates a zero-dollar claim entry on your Comprehensive Loss Underwriting Exchange (C.L.U.E.) report, which can negatively affect your insurance score.</li>
<li style="margin-bottom: 12px;"><strong>File the Claim Within Statutory Deadlines:</strong> Contact your insurance claims hotline promptly. Provide the exact date and estimated time of the hailstorm event. While most Texas policies allow up to 365 days to initiate a claim, prompt filing ensures timely adjuster scheduling before seasonal rainstorms cause secondary attic leaks.</li>
<li style="margin-bottom: 12px;"><strong>Coordinate the On-Roof Adjuster Meeting:</strong> Ensure your roofing contractor is physically present during the insurance adjuster''s inspection. A knowledgeable local roofer ensures the adjuster records all roof slopes, collateral metal damage, pipe flashings, and mandatory municipal building code upgrade line items (such as ice and water shield and drip edge flashing). Review our full <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage restoration process</a> for details.</li>
<li style="margin-bottom: 12px;"><strong>Review the Insurance Scope of Work (Summary of Loss):</strong> Your adjuster will deliver an estimate detailing line-item pricing (typically generated via Xactimate software). Verify whether your policy provides <strong>Replacement Cost Value (RCV)</strong> or <strong>Actual Cash Value (ACV)</strong>. RCV policies pay the full current cost of replacement minus your deductible, releasing the depreciation holdback upon completion proof.</li>
<li style="margin-bottom: 12px;"><strong>Submit Necessary Contractor Supplements:</strong> If the initial insurance estimate misses required components, such as rotted decking replacement, permit fees, or starter strip courses, your contractor submits a detailed supplement packet with photo documentation directly to the desk adjuster for approval.</li>
<li style="margin-bottom: 12px;"><strong>Comply Strictly with Texas House Bill 2102:</strong> Effective September 1, 2019, Texas law strictly prohibits contractors from waiving, paying, rebating, or absorbing any portion of an insured''s property deductible. Insurers routinely require certified proof of payment (such as a canceled check or credit transaction) before disbursing the final recoverable depreciation payment.</li>
</ol>'),
        (New-ImageWidget "https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/insurance-claims-assistance-and-stress-free-roofing-process.jpeg" 3987 "Our licensed team meets your insurance adjuster on-site in Amarillo to ensure complete hail damage line-item coverage.")
    )
}

# --- 6. CLASS 4 SHINGLES CONTAINER ---
$c6_Class4 = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Upgrading to Class 4 Impact-Resistant Shingles in Amarillo" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">For Amarillo homeowners replacing a storm-damaged roof, upgrading to <strong>UL 2218 Class 4 Impact-Resistant Shingles</strong> is one of the highest-ROI structural improvements available. Standard architectural shingles carry a Class 1 or Class 3 rating, which easily fractures when struck by 1.25-inch to 1.50-inch hailstones.</p>
<p style="line-height: 1.75; color: #334155;">This protection is especially vital for homes and acreage ranches across open Panhandle corridors, such as <a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland TX</a> and <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon TX</a>, where unobstructed wind accelerates hail velocity.</p>'),
        
        (New-HeadingWidget "What Is the UL 2218 Class 4 Test?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">The Underwriters Laboratories (UL) 2218 test is the recognized national benchmark for roof impact defense. In a controlled laboratory setting, technicians drop a 2.0-inch polished steel sphere weighing over one pound from a height of 20 feet twice onto the exact same spot on the shingle surface. To achieve a Class 4 rating, the shingle backing, fiberglass mat, and asphalt coating must exhibit zero cracking, tearing, or splitting under 32 foot-pounds of direct kinetic energy.</p>'),
        
        (New-HeadingWidget "Financial and Practical Benefits in Potter and Randall Counties:" "h3" "left" "#023E8A"),
        (New-TextWidget '<ul style="line-height: 1.75; color: #334155; padding-left: 20px;">
<li><strong>15% to 25% Annual Insurance Premium Discounts:</strong> Major Texas carriers (including State Farm, Texas Farm Bureau, Allstate, Travelers, and USAA) offer substantial annual property insurance premium discounts when a certified TDI Form TDI-542 proof-of-installation is submitted. Over a 5 to 7 year span, these premium savings frequently offset the entire incremental upgrade cost.</li>
<li><strong>Enhanced Wind Resistance:</strong> Class 4 shingles feature advanced polymer-modified SBS (styrene-butadiene-styrene) asphalt, allowing the material to flex rather than crack during severe 110 to 130 mph straight-line Panhandle gusts.</li>
<li><strong>Superior Resale Appeal:</strong> Prospective homebuyers in the Texas Panhandle understand local weather realities. A verified Class 4 roofing system provides tangible buyer confidence, boosting property valuation and appraisal appeal.</li>
</ul>')
    )
}

# --- 7. REPLACEMENT COSTS CONTAINER ---
$c7_Costs = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Understanding Amarillo Roof Replacement Costs" "h2" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Roofing projects are calculated based on <strong>Roofing Squares</strong>, where one square equals 100 square feet of finished roof surface. In Amarillo, average roof sizes range from 22 to 35 squares for residential ranch homes, and up to 45 to 60 squares for custom suburban properties in neighboring communities like <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> and <a href="https://amarilloroofingcontractor.com/borger-tx-roofing/">Borger TX</a>.</p>
<p style="line-height: 1.75; color: #334155;">Total project costs depend on several transparent engineering factors:</p>
<ul style="line-height: 1.75; color: #334155; padding-left: 20px;">
<li><strong>Roof Pitch and Incline:</strong> Steep-slope roofs (such as 8/12 or 10/12 pitches) require specialized safety harnesses, scaffolding, and staging, which increases labor time.</li>
<li><strong>Existing Tear-Off Layers:</strong> Texas residential building codes limit the number of shingle layers a roof can structurally bear. Removing two or more layers of old roofing increases disposal, dumpster, and labor fees.</li>
<li><strong>Substrate Decking Integrity:</strong> Water intrusion from past storms can compromise OSB or plywood decking. Damaged boards must be replaced to provide a secure fastening substrate for new nails.</li>
<li><strong>Underlayment and Ventilation Upgrades:</strong> Upgrading from traditional 15-lb felt to synthetic breathable underlayment, ridge vent exhaust systems, and self-adhering ice and water shield in valleys enhances long-term moisture defense.</li>
</ul>')
    )
}

# --- 8. CTA CALLOUT CONTAINER ---
$ctaInnerBox = @{
    id = New-ElId
    elType = "container"
    isInner = $true
    settings = @{
        flex_direction = "column"
        background_background = "classic"
        background_color = "#023E8A"
        border_radius = @{ unit = "px"; top = "10"; right = "10"; bottom = "10"; left = "10"; isLinked = $true }
        padding = @{ unit = "px"; top = "45"; right = "30"; bottom = "45"; left = "30"; isLinked = $false }
        align_items = "center"
    }
    elements = @(
        (New-HeadingWidget "Suspect Hail Damage on Your Panhandle Roof?" "h2" "center" "#FFFFFF"),
        (New-TextWidget '<p style="text-align: center; color: #f1f5f9; font-size: 1.15rem; max-width: 800px; margin: 10px auto 25px auto; line-height: 1.7;">Schedule a 100% free, no-obligation roof assessment with Amarillo''s trusted storm restoration specialists. We provide detailed photo documentation and complete adjuster representation.</p>' "center"),
        
        # Button Container
        @{
            id = New-ElId
            elType = "container"
            isInner = $true
            settings = @{
                flex_direction = "row"
                flex_wrap = "wrap"
                justify_content = "center"
                align_items = "center"
                margin = @{ unit = "px"; top = "0"; right = "0"; bottom = "25"; left = "0"; isLinked = $false }
            }
            elements = @(
                (New-ButtonWidget "Call (806) 699-8464" "tel:8066998464" "#EC7505" "#FFFFFF" "center"),
                (New-ButtonWidget "Book Online Inspection" "https://amarilloroofingcontractor.com/contact/" "#0077B6" "#FFFFFF" "center")
            )
        },
        
        (New-TextWidget '<p style="text-align: center; font-size: 0.95rem; color: #cbd5e1; margin-bottom: 0;">Explore our core <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/" style="color: #FFFFFF; text-decoration: underline;">Storm Damage Roofing</a> services, <a href="https://amarilloroofingcontractor.com/residential-roofing/" style="color: #FFFFFF; text-decoration: underline;">Residential Roofing</a> solutions, and <a href="https://amarilloroofingcontractor.com/gutter-installation/" style="color: #FFFFFF; text-decoration: underline;">Seamless Gutter Installations</a> across <a href="https://amarilloroofingcontractor.com/" style="color: #FFFFFF; text-decoration: underline;">Amarillo</a>, <a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/" style="color: #FFFFFF; text-decoration: underline;">Bushland TX</a>, and <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/" style="color: #FFFFFF; text-decoration: underline;">Canyon TX</a>.</p>' "center")
    )
}

$c8_CTA = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "20"; left = "24"; isLinked = $false }
    }
    elements = @($ctaInnerBox)
}

# --- 9. FAQS CONTAINER ---
$c9_FAQs = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 960 }
        padding = @{ unit = "px"; top = "20"; right = "24"; bottom = "50"; left = "24"; isLinked = $false }
    }
    elements = @(
        (New-HeadingWidget "Frequently Asked Questions: Amarillo Hail Damage & Repairs" "h2" "left" "#023E8A"),
        
        # FAQ 1
        (New-HeadingWidget "Who should I call first after a hailstorm in Amarillo: the roofer or the insurance company?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Call a licensed, local roofing contractor first for a free photographic inspection. An experienced roofer verifies whether your roof sustained legitimate functional damage before you contact your insurer. If no damage exists, you avoid opening an unnecessary claim on your permanent insurance history.</p>'),
        
        # FAQ 2
        (New-HeadingWidget "How long do I have to file a hail damage roof claim in Texas?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Most standard Texas homeowners insurance policies provide up to one year (365 days) from the certified storm date to file a claim. However, you should initiate your claim within 30 to 60 days to prevent secondary weather leaks that insurance carriers may classify as unmitigated maintenance neglect.</p>'),
        
        # FAQ 3
        (New-HeadingWidget "Can an insurance company drop me or raise my rates for filing a hail claim in Texas?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">No. Under Texas Department of Insurance (TDI) regulations, weather-related storm damage is classified as an "Act of God." Insurance companies cannot cancel your policy, refuse renewal, or raise your individual premiums solely because you filed a legitimate weather claim.</p>'),
        
        # FAQ 4
        (New-HeadingWidget "How much hail damage warrants a full roof replacement?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">Insurance adjusters typically require 8 to 10 verified hail strikes within a 10-foot by 10-foot (100 square feet) test square across at least two directional roof slopes. If hail strikes are widespread, soft metals are dented, and shingles fail the brittleness test, a full replacement is approved.</p>'),
        
        # FAQ 5
        (New-HeadingWidget "Can a roofing contractor pay or waive my insurance deductible in Texas?" "h3" "left" "#023E8A"),
        (New-TextWidget '<p style="line-height: 1.75; color: #334155;">No. Under Texas House Bill 2102 (effective September 1, 2019), it is a state violation and Class B misdemeanor for a contractor to pay, waive, rebate, or absorb an insured''s deductible. Responsible Amarillo roofers operate in strict legal compliance, providing verified invoices to your carrier.</p>')
    )
}

$elementorArray = @(
    $c1_Intro,
    $c2_Climate,
    $c3_DamageTypes,
    $c4_DecisionMatrix,
    $c5_Insurance,
    $c6_Class4,
    $c7_Costs,
    $c8_CTA,
    $c9_FAQs
)

$jsonOutput = $elementorArray | ConvertTo-Json -Depth 12
Set-Content -Path "e:\Documents\Downloads\Amarillo\hail_guide_modular_elementor.json" -Value $jsonOutput -Encoding UTF8
Write-Output "Successfully generated hail_guide_modular_elementor.json! Size: $($jsonOutput.Length) chars."

