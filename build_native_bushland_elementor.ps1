function New-ElId {
    return [System.Guid]::NewGuid().ToString('N').Substring(0, 7)
}

function New-HeadingWidget($title, $size, $align = "left", $color = "#023E8A", $linkUrl = "") {
    $settings = @{
        title = $title
        header_size = $size
        align = $align
        title_color = $color
        typography_typography = "custom"
        typography_font_family = "Open Sans"
        typography_font_weight = "700"
    }
    if ($linkUrl -ne "") {
        $settings.link = @{
            url = $linkUrl
            is_external = ""
            nofollow = ""
            custom_attributes = ""
        }
    }
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "heading"
        settings = $settings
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

function New-ButtonWidget($text, $url, $bgColor = "#EC7505", $textColor = "#FFFFFF", $align = "center") {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "button"
        settings = @{
            text = $text
            link = @{ url = $url; is_external = ""; nofollow = ""; custom_attributes = "" }
            align = $align
            button_background_color = $bgColor
            button_text_color = $textColor
            typography_typography = "custom"
            typography_font_weight = "700"
        }
        elements = @()
    }
}

# --- 1. HERO CONTAINER ---
$hero = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "60"; right = "30"; bottom = "60"; left = "30"; isLinked = $false }
        background_background = "classic"
        background_color = "#023E8A"
        align_items = "center"
    }
    elements = @(
        (New-HeadingWidget "Roofing Contractor in Bushland TX: Roof Repair and Replacement" "h1" "center" "#FFFFFF"),
        (New-TextWidget '<p style="text-align: center; color: #f1f5f9; font-size: 1.15rem; max-width: 900px; margin: 15px auto;">Amarillo Roofing Contractor connects property owners with trusted residential, ranch, and commercial roofing professionals throughout Bushland, Texas (ZIP code 79012). From emergency storm damage repairs along the Interstate 40 corridor to complete Class 4 impact-resistant shingle installations, experienced local crews protect High Plains properties with precision craftsmanship.</p>' "center"),
        (New-ButtonWidget "Call (806) 699-8464" "tel:8066998464" "#EC7505" "#FFFFFF" "center")
    )
}

# --- 2. TRUST BAR CONTAINER (Mode B / Rank & Rent Compliant) ---
$trustBar = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "25"; right = "20"; bottom = "25"; left = "20"; isLinked = $false }
        background_background = "classic"
        background_color = "#F1F5F9"
    }
    elements = @(
        (New-TextWidget '<div style="display: flex; flex-wrap: wrap; justify-content: space-around; max-width: 1140px; margin: 0 auto; gap: 15px; font-size: 0.95rem; color: #1e293b;">
<div>&#10003; <strong>Local Panhandle Network:</strong> Serving Potter &amp; Randall Counties</div>
<div>&#10003; <strong>High-Performance Systems:</strong> Owens Corning, GAF &amp; Standing Seam Metal</div>
<div>&#10003; <strong>Texas HB 2102 Compliant:</strong> Legal &amp; Transparent Claim Guidance</div>
<div>&#10003; <strong>100% Free Inspections:</strong> Comprehensive 21-Point Photographic Assessments</div>
</div>')
    )
}

# --- 3. LOCATION INTRO & KEY TAKEAWAYS CONTAINER ---
$introTakeaways = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "50"; right = "24"; bottom = "40"; left = "24"; isLinked = $false }
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 1140 }
    }
    elements = @(
        (New-HeadingWidget "Reliable Roofing Services for Bushland Acreage Homes and Ranches" "h2" "left" "#023E8A"),
        (New-TextWidget '<p>Bushland is an unincorporated community situated ten miles west of Amarillo along Interstate 40 and Farm to Market Road 2381. Known for expansive multi-acre residential parcels, equestrian ranches, and properties within the Bushland Independent School District, homes here operate in an open plains environment without natural topographic windbreaks.</p>
<p>Properties in Bushland face extreme High Plains weather conditions (Köppen climate classification BSk). These include frequent straight-line convective winds reaching 60 to 80 mph, severe dry-line hailstorms producing golf-ball-sized hail (1.75 inch diameter or larger), rapid 40-degree temperature drops causing intense thermal expansion stress, and blowing Panhandle dust. Standard three-tab shingles degrade prematurely under these stresses, making local structural engineering and specialized fastening methods essential for long-term roof integrity.</p>'),
        (New-HeadingWidget "Key Takeaways: Bushland TX Roofing Solutions" "h3" "left" "#023E8A"),
        (New-TextWidget '<div style="background-color: #EFF6FF; border-left: 4px solid #023E8A; padding: 15px 20px; border-radius: 4px; margin-bottom: 20px;">
<ul style="margin-bottom: 0; padding-left: 20px; line-height: 1.8; color: #1e293b;">
<li><strong>Local Weather Defense:</strong> Bushland roofs require high-wind-rated shingles (up to 130 mph) and UL 2218 Class 4 impact resistance to survive annual Panhandle hailstorms.</li>
<li><strong>Turnaround Time:</strong> Standard residential shingle replacements take 1 to 2 business days. Emergency tarping for active roof leaks is available within 2 to 4 hours.</li>
<li><strong>Insurance Savings:</strong> Installing a qualifying Class 4 impact-resistant roof qualifies Texas homeowners for up to a 15% to 25% annual premium discount with major insurers.</li>
<li><strong>Safety and Compliance:</strong> Inspections utilize comprehensive photographic assessments and ladder safety protocols to evaluate steep-slope ranch properties without risk of structural damage.</li>
</ul>
</div>')
    )
}

# --- 4. SERVICES CONTAINER (WITH NATIVE H3 WIDGETS FOR EVERY SERVICE) ---
$services = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "40"; right = "24"; bottom = "40"; left = "24"; isLinked = $false }
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 1140 }
    }
    elements = @(
        (New-HeadingWidget "Our Bushland Roofing and Exterior Capabilities" "h2" "left" "#023E8A"),
        (New-TextWidget "<p>We connect property owners with specialized exterior solutions tailored to the unique architectural profiles of Bushland acreage properties, horse barns, and local commercial buildings. For full technical specifications, explore our primary service hubs below:</p>"),
        
        # Service 1
        (New-HeadingWidget "Hail and Wind Damage Roof Repair in Bushland TX" "h3" "left" "#023E8A" "https://amarilloroofingcontractor.com/storm-damage-roofing/"),
        (New-TextWidget '<p>Local specialists conduct multi-point physical inspections following severe weather events to identify bruised shingle mats, cracked fiberglass layers, and soft metal dents. Experienced crews assist property owners through every stage of the Texas insurance restoration process. Learn more about comprehensive <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair protocols</a>.</p>'),
        
        # Service 2
        (New-HeadingWidget "Bushland Residential Roof Replacement & Leak Repair" "h3" "left" "#023E8A" "https://amarilloroofingcontractor.com/residential-roofing/"),
        (New-TextWidget '<p>From prompt roof leak repair in Bushland TX around chimney flashings and vent pipes to full tear-offs, skilled roofers install high-performance architectural shingles and heavy-gauge standing seam metal roofs. Learn more about complete <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing systems</a>.</p>'),
        
        # Service 3
        (New-HeadingWidget "Commercial Roofing Solutions & Flat Roof Repair in Bushland" "h3" "left" "#023E8A" "https://amarilloroofingcontractor.com/commercial-roofing/"),
        (New-TextWidget '<p>Engineered installations include energy-efficient TPO single-ply heat-welded membranes, EPDM systems, and silicone elastomeric roof coatings for commercial facilities, workshops, and agricultural storage buildings along I-40. Discover specialized <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing solutions</a>.</p>'),
        
        # Service 4
        (New-HeadingWidget "Seamless Gutter Installation & Downspout Drainage" "h3" "left" "#023E8A" "https://amarilloroofingcontractor.com/gutter-installation/"),
        (New-TextWidget '<p>Custom on-site fabrication of 5-inch and 6-inch seamless aluminum gutters designed to route torrential Texas Panhandle rainwater away from your foundation and soil perimeter. Review the full range of <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter installation services</a>.</p>'),
        
        # Service 5
        (New-HeadingWidget "Exterior Siding Installation & Replacement" "h3" "left" "#023E8A" "https://amarilloroofingcontractor.com/siding/"),
        (New-TextWidget '<p>Shield your property against wind-driven grit and driving rain with heavy-duty vinyl, steel, and fiber-cement exterior siding engineered for the High Plains. View available <a href="https://amarilloroofingcontractor.com/siding/">exterior siding installation options</a>.</p>')
    )
}

# --- 5. LOCAL PAIN POINTS & CLASS 4 CONTAINER ---
$painPointsClass4 = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "50"; right = "24"; bottom = "50"; left = "24"; isLinked = $false }
        background_background = "classic"
        background_color = "#F8FAFC"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 1140 }
    }
    elements = @(
        (New-HeadingWidget "Why Bushland Properties Suffer Disproportionate Storm Damage" "h2" "left" "#023E8A"),
        (New-TextWidget '<p>Bushland homes experience specific structural vulnerabilities caused by open-terrain wind dynamics and regional construction styles:</p>
<ul>
<li><strong>Unobstructed Wind Shear:</strong> Positioned in wide-open prairie land west of Amarillo, Bushland homes lack hills or dense tree lines to buffer straight-line winds. Wind gusts catch shingle overhangs, break adhesive seal strips, and cause shingle creasing.</li>
<li><strong>Large Acreage Outbuildings and Shops:</strong> Many Bushland properties feature detached workshops, metal barns, and RV garages. These broad, low-slope roofs are particularly prone to fastener pull-out, metal seam leaks, and pooling water during heavy downpours.</li>
<li><strong>Dry-Line Convective Storm Corridor:</strong> The spring and summer dry line frequently establishes directly across western Potter County, triggering violent supercells with large hail that fractures roof underlayment before storms reach Amarillo city limits.</li>
<li><strong>Foundation Soil Movement:</strong> Expansive clay soils throughout Potter County shift during droughts and heavy rains. Proper seamless guttering and water redirection are essential to prevent foundation settlement and associated roof frame deflection.</li>
</ul>'),
        (New-HeadingWidget "Class 4 Impact-Resistant Roofing for Bushland Homeowners" "h2" "left" "#023E8A"),
        (New-TextWidget '<p>Because Bushland sits directly in the center of the Texas Hail Belt, standard builder-grade 3-tab shingles frequently fail after just one or two major storm cycles. Installing <strong>UL 2218 Class 4 Impact-Resistant Shingles</strong> is the smartest investment a Bushland property owner can make.</p>
<ul>
<li><strong>Maximum Hail Defense:</strong> Tested with a 2-inch steel ball dropped from 20 feet without cracking the backing, Class 4 shingles withstand heavy hail strikes that shatter ordinary shingles.</li>
<li><strong>Significant Homeowners Insurance Discounts:</strong> Most major Texas insurance carriers (such as State Farm, Allstate, USAA, and Texas Farm Bureau) offer <strong>up to 15% to 25% annual premium discounts</strong> for homes with verified Class 4 roofing installations.</li>
<li><strong>Enhanced Resale Value & Peace of Mind:</strong> A Class 4 roof provides a transferable warranty and unmatched appeal to future buyers looking for storm-ready Panhandle properties.</li>
</ul>')
    )
}

# --- 6. AREAS SERVED CONTAINER ---
$areasServed = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "50"; right = "24"; bottom = "40"; left = "24"; isLinked = $false }
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 1140 }
    }
    elements = @(
        (New-HeadingWidget "Bushland TX Neighborhoods and Surrounding Panhandle Communities" "h2" "left" "#023E8A"),
        (New-TextWidget '<p>Our network provides on-site inspections, emergency repairs, and full installations throughout Bushland (ZIP 79012) and adjacent Panhandle regions:</p>
<ul>
<li><strong>Bushland Subdivisions:</strong> Bushland Springs, Quail Springs, Coyote Run, Highland Park, and custom home developments along FM 2381 and Bushland Road.</li>
<li><strong>School District & Community Corridors:</strong> Properties surrounding Bushland High School, Bushland Middle School, and the Bushland Elementary campus.</li>
<li><strong>Major Transportation Routes:</strong> Homes, ranches, and commercial facilities along Interstate 40 West, Historic Route 66, and US Highway 60.</li>
<li><strong>Neighboring Communities Served:</strong> <a href="https://amarilloroofingcontractor.com/">Amarillo</a> (East), <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon TX</a> (Southeast via Soncy Road/FM 2590), Wildorado (West), and <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> (Southwest).</li>
</ul>')
    )
}

# --- 7. FAQS CONTAINER (WITH NATIVE H3 WIDGETS FOR EVERY QUESTION) ---
$faqsCost = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "50"; right = "24"; bottom = "50"; left = "24"; isLinked = $false }
        background_background = "classic"
        background_color = "#F8FAFC"
        content_width = "boxed"
        boxed_width = @{ unit = "px"; size = 1140 }
    }
    elements = @(
        (New-HeadingWidget "Frequently Asked Questions About Bushland Roofing" "h2" "left" "#023E8A"),
        
        # FAQ 1
        (New-HeadingWidget "Who should I call for storm damage roof repair in Bushland, TX?" "h3" "left" "#023E8A"),
        (New-TextWidget "<p>You should contact a reputable local roofing provider through <strong>Amarillo Roofing Contractor at (806) 699-8464</strong>. Our local contractor network connects Bushland homeowners with qualified, insured professionals providing rapid emergency tarping, free comprehensive photographic inspections, and clear claim documentation.</p>"),
        
        # FAQ 2
        (New-HeadingWidget "What are the benefits of Class 4 impact-resistant shingles in Bushland?" "h3" "left" "#023E8A"),
        (New-TextWidget "<p>UL 2218 Class 4 shingles undergo laboratory testing to withstand the impact of a 2-inch steel ball dropped from 20 feet without cracking. In Bushland, Class 4 shingles prevent hail ruptures, maintain roof waterproofing, and qualify homeowners for a 15% to 25% annual discount on their homeowner property insurance premiums.</p>"),
        
        # FAQ 3
        (New-HeadingWidget "How quickly can emergency roof leak repair be completed in Bushland?" "h3" "left" "#023E8A"),
        (New-TextWidget "<p>Emergency response crews typically deploy within 2 to 4 hours in the Bushland area to install heavy-duty waterproof tarps and seal exposed flashings. Permanent roof repairs or full shingle replacements are scheduled promptly once weather conditions stabilize and insurance assessments are finalized.</p>"),
        
        # FAQ 4
        (New-HeadingWidget "Is metal roofing suitable for Bushland acreage homes and workshops?" "h3" "left" "#023E8A"),
        (New-TextWidget "<p>Yes. 24-gauge or 26-gauge standing seam metal roofing is one of the most durable solutions for Bushland ranches and outbuildings. Metal roofs offer superior resistance to 140+ mph winds, do not absorb moisture, carry a Class A fire rating, and frequently last over 50 years with minimal maintenance.</p>"),
        
        # FAQ 5
        (New-HeadingWidget "Can roofers legally waive insurance deductibles in Texas?" "h3" "left" "#023E8A"),
        (New-TextWidget "<p>No. Under Texas House Bill 2102 (effective September 1, 2019), it is a state violation for roofing contractors to pay, waive, rebate, or absorb a property owner's insurance deductible. Amarillo Roofing Contractor strictly complies with Texas law, connecting homeowners only with ethical contractors who provide verified invoices and legal deductible documentation.</p>"),

        # Cost Guide
        (New-HeadingWidget "Understanding Bushland Roof Replacement and Repair Costs" "h2" "left" "#023E8A"),
        (New-TextWidget '<p>Roofing costs in Bushland depend on several clear structural and material factors rather than flat rates. Key variables include:</p>
<ul>
<li><strong>Roof Area and Complexity:</strong> Total square footage (measured in roofing squares of 100 sq. ft.) combined with architectural pitch, multi-gable rooflines, dormers, and valleys.</li>
<li><strong>Material Grade:</strong> Upgrading from traditional architectural shingles to UL 2218 Class 4 impact-resistant shingles or standing seam metal systems changes initial investment while delivering long-term insurance credits.</li>
<li><strong>Existing Tear-Off Layers:</strong> Texas building codes govern how many existing shingle layers must be removed down to the structural decking before installing synthetic underlayment.</li>
<li><strong>Decking and Flashing Replacement:</strong> Repairing rotted plywood sheathing, chimney counter-flashings, and drip edges damaged by past undetected water leaks.</li>
<li><strong>Insurance Deductible vs. Out-of-Pocket:</strong> In storm restoration claims, homeowners are responsible only for their policy deductible, while covered storm restoration costs are paid by the carrier.</li>
</ul>
<p>We provide transparent, line-item written estimates with no hidden fees following our comprehensive on-site assessment.</p>')
    )
}

# --- 8. CTA CLOSE CONTAINER ---
$ctaClose = @{
    id = New-ElId
    elType = "container"
    isInner = $false
    settings = @{
        flex_direction = "column"
        padding = @{ unit = "px"; top = "50"; right = "24"; bottom = "50"; left = "24"; isLinked = $false }
        background_background = "classic"
        background_color = "#023E8A"
        align_items = "center"
    }
    elements = @(
        (New-HeadingWidget "Schedule Your Free Bushland Roof Inspection Today" "h2" "center" "#FFFFFF"),
        (New-TextWidget '<p style="text-align: center; color: #f1f5f9; font-size: 1.1rem; max-width: 800px; margin: 0 auto 15px auto;">Protect your home, ranch, or commercial building with proven craftsmanship from trusted Panhandle roofing professionals.</p>
<p style="text-align: center; color: #FFFFFF; font-size: 1.15rem;"><strong>Direct Phone: <a href="tel:8066998464" style="color: #EC7505; text-decoration: underline;">(806) 699-8464</a></strong><br>
<strong>Also Serving: <a href="https://amarilloroofingcontractor.com/" style="color: #FFFFFF; text-decoration: underline;">Amarillo</a> | <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/" style="color: #FFFFFF; text-decoration: underline;">Canyon TX</a> | <a href="https://amarilloroofingcontractor.com/hereford-tx/" style="color: #FFFFFF; text-decoration: underline;">Hereford TX</a> | <a href="https://amarilloroofingcontractor.com/borger-tx-roofing/" style="color: #FFFFFF; text-decoration: underline;">Borger TX</a></strong></p>' "center"),
        (New-ButtonWidget "Request Free Written Estimate Online" "https://amarilloroofingcontractor.com/contact/" "#EC7505" "#FFFFFF" "center"),
        (New-TextWidget '<p style="text-align: center; color: #94a3b8; font-size: 0.8rem; max-width: 850px; margin: 25px auto 0 auto; line-height: 1.5;">Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing contractors in Bushland, Amarillo, and the surrounding Texas Panhandle. All roofing services, estimates, contracts, and warranties are executed directly and independently by local contractor partners.</p>' "center")
    )
}

$elementorArray = @($hero, $trustBar, $introTakeaways, $services, $painPointsClass4, $areasServed, $faqsCost, $ctaClose)
$jsonOutput = $elementorArray | ConvertTo-Json -Depth 10

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText("e:\Documents\Downloads\Amarillo\bushland_modular_elementor.json", $jsonOutput, $utf8NoBom)
Write-Output "Successfully generated bushland_modular_elementor.json! Size: $($jsonOutput.Length) chars."
