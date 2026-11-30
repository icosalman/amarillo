# build_wave1_elementor_part2.ps1
# Generates Class 46 20-Block Elementor JSON templates for Wave 1 Pages 6-10
# Zero wpautop breakage, AEO BLUF 40-60w callout boxes, GEO EAV comparison tables, Reverse Silo links

Get-Content "e:\Documents\Downloads\Amarillo\v2_rebuild\build_wave1_elementor.ps1" -Raw | Invoke-Expression

$imgBase = "https://amarilloroofingcontractor.com/wp-content/uploads/2026/11"

$wave1ConfigsP6to10 = @(
    # PAGE 6: /commercial-roofing/tpo-flat-roofing/
    @{
        file = "wave1_p6.json"; slug = "tpo-flat-roofing"; parentSlug = "commercial-roofing"; parentName = "Commercial Roofing"
        title = "TPO Flat Roofing in Amarillo, TX &mdash; 60 & 80-Mil Commercial"
        badge = "60-MIL &amp; 80-MIL TPO &bull; FM I-90 WIND RATED &bull; R-30 POLYISO"
        h1 = "TPO Flat Roofing in Amarillo, TX &mdash; Commercial 60 &amp; 80-Mil Systems"
        subhead = "Heat-welded 60-mil and 80-mil TPO membranes with R-30 polyiso insulation and FM I-90 perimeter wind uplift anchoring for Amarillo warehouses and retail centers."
        heroIntro = "Amarillo commercial roofs bake at 170&deg;F+ in July and endure 80 mph dry-line uplift winds. White reflective TPO reflects 80% of UV radiation while hot-air welded seams lock out ponding rainwater across flat roofs, warehouses, churches, and office buildings."
        heroImg = "$imgBase/commercial-tpo-flat-roofing-amarillo.jpg"
        heroAlt = "Heat-welded 60-mil white commercial TPO flat roof installation on Amarillo TX warehouse"
        trustItems = @(
            @{ title = "60-Mil &amp; 80-Mil TPO"; sub = "Hot-air welded seam strength" }
            @{ title = "FM I-90 Uplift Rated"; sub = "Engineered for 90 psf gusts" }
            @{ title = "R-30 Polyiso Thermal"; sub = "Lower summer HVAC bills" }
            @{ title = "Texas HB 2102 Safe"; sub = "Itemized commercial scopes" }
        )
        introHeading = "What Is TPO Flat Roofing &amp; Why Do Amarillo Commercial Buildings Use It?"
        blufAnswer = "Heat-welded 60-mil and 80-mil TPO (thermoplastic polyolefin) flat roofing reflects 80% of solar UV energy, dropping Amarillo summer rooftop temperatures by 40&ndash;60&deg;F and reducing commercial HVAC demand by 15&ndash;20%. Hot-air welded seams achieve 2x the peel strength of EPDM glue seams under Panhandle thermal cycling."
        introBody = "<p>Older EPDM rubber adhesives and built-up tar roofs split rapidly under Amarillo&rsquo;s 100&deg;F+ annual thermal cycles and UV exposure. Mechanically attached or fully adhered TPO systems over tapered polyiso insulation solve both heat load and ponding drainage along I-40 and Soncy commercial corridors.</p><p>Not sure if your commercial roof requires full membrane replacement or a coating recover? Schedule a core moisture scan via our <a href='/commercial-roofing/' style='color:#023E8A;font-weight:700;'>commercial roofing hub</a> or book a <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point commercial hail audit</a>.</p>"
        quoteTitle = "Request a Free Commercial TPO Roof Assessment in Amarillo"
        serviceName = "Commercial TPO Flat Roofing Amarillo"
        shortName = "TPO Flat Roofing"
        included = @(
            "Infrared moisture &amp; core-cut evaluation of existing insulation saturation",
            "Tapered polyisocyanurate (R-20 to R-30) board installation for positive drainage",
            "60-mil or heavy-duty 80-mil reinforced white/tan TPO membrane sheet",
            "Robotic automatic 1.5&rdquo;&ndash;2&rdquo; hot-air seam welding + probe seam testing",
            "FM I-90 perimeter wind bar fastening, scupper boxes &amp; parapet flashing",
            "Manufacturer NDL (No Dollar Limit) 15-to-30 year system warranty eligibility"
        )
        typesHeading = "Commercial TPO Flat Roof Assemblies Installed in Amarillo"
        types = @(
            @{ name = "60-Mil Mechanically Attached TPO"; desc = "High-efficiency commercial standard anchored through high-density coverboard and R-25/R-30 polyiso into steel or wood decks for retail &amp; warehouses." }
            @{ name = "80-Mil Heavy-Duty Hail TPO"; desc = "Extra membrane thickness resists 1.75&rdquo;&ndash;2&rdquo; Panhandle hail impacts and heavy HVAC technician foot traffic around rooftop units." }
            @{ name = "Flute-Fill TPO Metal Retrofits"; desc = "Custom-cut EPS/polyiso flute filler boards turn leaky corrugated metal warehouse roofs into watertight white TPO assemblies without tear-off." }
            @{ name = "TPO Edge, Curb &amp; Drain Repair"; desc = "Hot-air welded patch membranes, prefabricated pipe boots, and scupper drain relining stop leaks around HVAC curbs without replacing sound roof fields." }
        )
        alt1Img = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        alt1Alt = "Commercial inspector checking roof membrane seams and hail punctures across Amarillo building"
        alt1Title = "Should You Choose 60-Mil vs. 80-Mil TPO or Silicone Recover?"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Choose 80-mil TPO if your building has multiple rooftop HVAC units or faces frequent Amarillo hail; choose 60-mil TPO for standard warehouses, and silicone restoration coating only when wet insulation covers under 25% of roof area.</div><p>Texas building codes strictly forbid covering saturated roof insulation&mdash;core moisture testing verifies whether recover or tear-off is required.</p>"
        alt2Img = "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg"
        alt2Alt = "Crews fastening commercial perimeter termination bars and waterproof membranes"
        alt2Title = "FM I-90 Wind Uplift Compliance in Wind Zone IV"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> FM I-90 rating proves a TPO assembly withstands 90 pounds per square foot of negative uplift pressure, preventing roof peel-back during 80+ mph Panhandle thunderstorms.</div><p>Enhanced fastener spacing along corners and parapet perimeters prevents ballooning uplift where commercial flat roofs fail first.</p>"
        steps = @(
            @{ title = "Infrared Core Audit"; desc = "Map wet vs. dry polyiso zones, drain slope ponding, and HVAC curb flashings." }
            @{ title = "System &amp; R-Value Spec"; desc = "Compare 60-mil vs. 80-mil TPO with tapered R-30 insulation &amp; wind bars." }
            @{ title = "Tapered Polyiso Prep"; desc = "Remove wet sections, install coverboard, and weld TPO seams robotically." }
            @{ title = "Probe Check &amp; NDL"; desc = "100% seam probe test and manufacturer warranty sign-off inspection." }
        )
        symptoms = @(
            "Standing ponding water lingering more than 48 hours after Amarillo rainstorms",
            "Split rubber EPDM adhesive seams curling up along parapet wall corners",
            "Ceiling tile water stains beneath rooftop HVAC ductwork or vent curbs",
            "Blistering tar bubbles or UV alligator cracking across modified bitumen",
            "Hail punctures cracking exposed single-ply membranes above warehouse stock"
        )
        bookingTrigger = "Business Continuity Note: Hot-air TPO installations generate zero open flames or heavy asphalt kettle odors, allowing retail &amp; offices to stay open."
        costHeading = "Commercial TPO Pricing Drivers in Amarillo, TX"
        costDrivers = @(
            "60-mil TPO over polyiso ($5.00&ndash;$8.50/sq ft) vs. 80-mil ($7.00&ndash;$12.00/sq ft)",
            "Silicone liquid coating over dry intact substrates ($2.50&ndash;$5.00/sq ft)",
            "Tapered insulation depth required to eliminate flat ponding zones",
            "Number of HVAC RTU curbs, exhaust fans &amp; parapet coping metal feet",
            "Tear-off disposal vs. code-compliant second-layer recover eligibility"
        )
        costNote = "Itemized per-square-foot commercial proposals protect capital budgets and insurance claim scopes under Texas standards."
        whyBullets = @(
            "Specialized commercial flat-roof crews using automatic robotic seam welders",
            "FM I-90 perimeter wind uplift attachment engineered for Panhandle gusts",
            "White 80% UV-reflective Cool Roof membranes cut commercial cooling bills",
            "Infrared moisture scanning prevents trapping wet insulation beneath recovers",
            "Seamless tie-in to <a href='/roof-leak-repair-amarillo/' style='color:#023E8A;'>thermal leak tracing</a> &amp; <a href='/emergency-roof-repair/active-roof-leak-repair/' style='color:#023E8A;'>urgent repairs</a>"
        )
        localPain = "<p>Warehouses along I-40, E. Amarillo Blvd, and Lakeside face intense crosswind uplift across wide flat spans. Proper perimeter nailers and close-spaced coverboard fasteners stop peel-offs that destroy commercial inventory.</p>"
        compHeading = "Commercial Flat Roof System Comparison: 60-Mil TPO vs. 80-Mil TPO vs. Silicone"
        compHeaders = @("Commercial Spec", "60-Mil TPO System", "80-Mil TPO System", "Silicone Recover Coating")
        compRows = @(
            @("Thickness", "60 mil (1.52mm) welded", "80 mil (2.03mm) welded", "30&ndash;60 mil liquid coat"),
            @("Wind Uplift", "FM I-90 rated assembly", "FM I-90 / severe hail", "Depends on existing deck"),
            @("Seam Strength", "2x stronger than EPDM glue", "Wide 2&rdquo; robotic hot-weld", "Monolithic seamless surface"),
            @("Service Life", "15&ndash;25 years", "20&ndash;30 years", "10&ndash;20 years (dry roofs only)")
        )
        midCtaHeading = "Protect Your Commercial Inventory &amp; Cut HVAC Load with TPO."
        faqs = @(
            @{ q = "How long does TPO roofing last on an Amarillo commercial building?"; a = "60-mil TPO typically lasts 15 to 25 years and 80-mil TPO lasts 20 to 30 years in Amarillo when installed over polyiso insulation with semi-annual drain maintenance." }
            @{ q = "What is FM I-90 wind uplift rating and why does it matter in Amarillo?"; a = "FM I-90 certifies a commercial roof assembly withstands 90 psf negative wind uplift pressure, exceeding Amarillo ASCE 7 wind zone requirements." }
            @{ q = "How much does TPO roofing cost per square foot in Amarillo, TX?"; a = "Commercial 60-mil TPO in Amarillo averages $5.00-$8.50/sq ft and 80-mil TPO over R-30 polyiso averages $7.00-$12.00/sq ft installed." }
            @{ q = "Can TPO be installed in Amarillo winter temperatures?"; a = "Heat-welded TPO can be installed down to 40 degrees Fahrenheit with proper welding calibration, taking advantage of Amarillo mild 50-degree winter daytime highs." }
            @{ q = "Is TPO better than EPDM for Amarillo commercial roofing?"; a = "Yes for most Panhandle buildings: white TPO reflects 80% of solar UV heat and uses hot-air welded seams that offer twice the tensile strength of EPDM adhesive seams." }
        )
        related = @(
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free Hail Roof Inspection" }
            @{ url = "/emergency-roof-repair/active-roof-leak-repair/"; label = "Same-Day Commercial Leak Repair" }
            @{ url = "/roof-leak-repair-amarillo/"; label = "Thermal Leak Tracing" }
        )
    },

    # PAGE 7: /gutter-installation/6-inch-seamless-gutters/
    @{
        file = "wave1_p7.json"; slug = "6-inch-seamless-gutters"; parentSlug = "gutter-installation"; parentName = "Gutter Installation"
        title = "6-Inch Seamless Gutters Amarillo TX | 0.032-Ga Aluminum"
        badge = "6-INCH 0.032-GA &bull; 3x4 DOWNSPOUTS &bull; +40% RUNOFF"
        h1 = "6-Inch Seamless Gutters in Amarillo, TX &mdash; 0.032-Gauge Aluminum"
        subhead = "Heavy-duty 6-inch seamless gutters roll-formed on-site with 3x4 oversized downspouts carry 40% more Panhandle storm runoff to shield Amarillo clay-soil foundations."
        heroIntro = "Amarillo&rsquo;s expansive clay soil swells when rainwater cascades off overflowing builder gutters, triggering slab cracks and settling. Upgrade to heavy 0.032-gauge 6-inch K-style seamless aluminum anchored with internal hidden hangers every 24 inches."
        heroImg = "$imgBase/wave1_6inch_seamless_gutters_install.jpg"
        heroAlt = "Freshly installed 6-inch seamless white 0.032-gauge aluminum gutter with 3x4 downspout on Amarillo TX brick home"
        trustItems = @(
            @{ title = "+40% Water Capacity"; sub = "6&rdquo; trough vs. standard 5&rdquo;" }
            @{ title = "0.032-Ga Heavy Coil"; sub = "Resists hail dents &amp; ladders" }
            @{ title = "3x4 Oversized Spouts"; sub = "Clears shingle grit easily" }
            @{ title = "Clay Soil Protection"; sub = "Diverts cloudburst runoff" }
        )
        introHeading = "Why Do Amarillo Homes Need 6-Inch Gutters Instead of Standard 5-Inch?"
        blufAnswer = "6-inch 0.032-gauge seamless aluminum gutters paired with 3x4 downspouts carry roughly 40% more storm water than builder-grade 5-inch gutters and 2x3 downspouts. In Amarillo, sudden cloudbursts deliver 1.5&ndash;3 inches per hour onto slow-draining clay soil, where small gutters overshoot and saturate home foundations."
        introBody = "<p>Standard builder 0.027-gauge 5-inch gutters buckle quickly under Amarillo hailstones, sag along 36-inch nail spikes, and choke at narrow 2x3 downspout elbows when shingle granules wash down. Custom-extruded 6-inch seamless aluminum eliminates mid-run leaking joints while drainage capacity jumps from 1,200 to 1,800+ sq ft per downspout.</p><p>Upgrading your roof at the same time? Metal roofs and <a href='/residential-roofing/class-4-impact-shingles/' style='color:#023E8A;font-weight:700;'>Class 4 impact shingles</a> shed storm bursts faster, making 6-inch gutters essential. Check hail-dent coverage via our <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point hail inspection</a>.</p>"
        quoteTitle = "Get a Free 6-Inch Seamless Gutter Estimate in Amarillo"
        serviceName = "6-Inch Seamless Gutter Installation Amarillo"
        shortName = "6-Inch Seamless Gutters"
        included = @(
            "Laser-leveled fascia evaluation &amp; rotten fascia board check",
            "On-site continuous extrusion from heavy 0.032-gauge PVDF-coated aluminum",
            "Internal screw-in hidden hangers spaced strictly every 24 inches",
            "Exact 1/4&rdquo; per 10-ft drainage pitch eliminating winter ice pooling",
            "3x4 rectangular oversized downspouts + aluminum kick-out diverters",
            "Hand-sealed mitered corners with industrial geocel gutter sealant"
        )
        typesHeading = "6-Inch Gutter Upgrades &amp; Foundation Drainage Options"
        types = @(
            @{ name = "6&rdquo; K-Style Seamless Aluminum"; desc = "Heavy 0.032-gauge troughs roll-formed to exact eave lengths in 20+ Kynar exterior colors matching Amarillo brick and Hardie siding." }
            @{ name = "3x4 Oversized Downspouts"; desc = "Double the cross-sectional opening of 2x3 spouts, flushing cottonwood leaves and storm shingle grit without elbow clogs." }
            @{ name = "Micro-Mesh Gutter Guards"; desc = "Stainless steel micro-mesh screens block Panhandle windblown leaves, cottonwood fluff, and grit while letting heavy rain pass." }
            @{ name = "Foundation Splash &amp; Buried Drains"; desc = "Hinged flip-up extensions or underground drainage ties route water 6&ndash;10 feet clear of expansive clay perimeter footings." }
        )
        alt1Img = "$imgBase/seamless-gutters-siding-amarillo.jpg"
        alt1Alt = "Custom 6-inch seamless gutters and clean exterior trim on Amarillo residence"
        alt1Title = "Can Hail Insurance Pay to Replace Dented Amarillo Gutters?"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Yes. Hailstone dents on aluminum troughs and 2x3 downspouts qualify as covered collateral storm damage on most Texas HO-3/HO-5 claims, letting homeowners apply insurance proceeds and pay only the small differential to upgrade to 6-inch gutters.</div><p>Our inspectors always document gutter &amp; downspout dents alongside roof test squares.</p>"
        alt2Img = "$imgBase/standing-seam-metal-roof-panhandle.jpg"
        alt2Alt = "Standing seam metal roof shedding rainwater into oversized aluminum gutter system"
        alt2Title = "Why 0.032-Gauge &amp; Metal Roofs Require 6-Inch Gutters"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Standing seam metal panels discharge water up to 2x faster than textured shingles. Paired with heavy 0.032-gauge 6-inch walls and 24-inch hidden screw hangers, gutters handle surging runoff without overflowing behind your fascia board.</div><p>Explore our <a href='/residential-roofing/metal-roofing/' style='color:#023E8A;font-weight:700;'>Amarillo metal roofing systems</a> or parent <a href='/gutter-installation/' style='color:#023E8A;font-weight:700;'>gutter hub</a>.</p>"
        steps = @(
            @{ title = "Eave &amp; Slope Audit"; desc = "Measure linear footage, roof catchment valleys, and fascia wood condition." }
            @{ title = "Gauge &amp; Color Pick"; desc = "Select 6-inch 0.032-ga coil color, 3x4 downspouts, and optional leaf guards." }
            @{ title = "On-Site Roll Forming"; desc = "Seamless lengths extruded in your driveway for zero leaky mid-run joints." }
            @{ title = "24&rdquo; Hanger Lock"; desc = "Laser-pitched at 1/4&rdquo; per 10 ft with hidden screw hangers and corner seals." }
        )
        symptoms = @(
            "Stormwater sheeting straight over gutter lips onto Amarillo sidewalks or beds",
            "Pulling spike-and-ferrule nails leaving sagging gaps along roof fascia",
            "Dark foundation hairline cracks or sticking interior doors from clay soil heave",
            "Peeling fascia paint, rotted soffit corners, or splashing soil stains on brick",
            "Visible hail dimples battering thin 0.027-gauge troughs after recent storms"
        )
        bookingTrigger = "Foundation Alert: A 2,000 sq ft roof sheds over 1,200 gallons of water during a single 1-inch Amarillo downpour&mdash;don&rsquo;t dump it beside your slab."
        costHeading = "6-Inch Seamless Gutter Pricing Factors in Amarillo"
        costDrivers = @(
            "5-inch 0.027-ga standard ($6&ndash;$9/lf) vs. 6-inch 0.032-ga heavy ($8&ndash;$12/lf)",
            "Average 150 linear ft home total: $1,500&ndash;$2,200 for complete 6&rdquo; + 3x4 upgrade",
            "Two-story height, steep valley miters &amp; custom chimney/porch returns",
            "Rotted wooden fascia trim replacement prior to hanging new troughs",
            "Stainless micro-mesh leaf guards &amp; buried foundation downspout extensions"
        )
        costNote = "Adding just $1.50&ndash;$2.50/linear ft ($225&ndash;$375 on an average home) jumps drainage capacity 40% while preventing foundation shifting."
        whyBullets = @(
            "True 0.032-gauge heavy aluminum coil (18% thicker than builder 0.027-ga)",
            "Continuous on-site seamless roll forming eliminates leaking section splices",
            "Hidden screw-in hangers every 24 inches instead of loose 36-inch nail spikes",
            "3x4 rectangular downspouts prevent shingle-granule clog overflows",
            "20+ PVDF colors matching brick, stucco, and <a href='/siding/' style='color:#023E8A;'>exterior siding</a>"
        )
        localPain = "<p>Randall and Potter County soils contain expansive caliche clay that shifts violently between dry droughts and torrential summer bursts. Keeping roof runoff 6+ feet away from perimeter slabs is one of the cheapest structural protections a homeowner can buy.</p>"
        compHeading = "Gutter System Specs: 6-Inch 0.032-Ga + 3x4 Spouts vs. Builder 5-Inch"
        compHeaders = @("Specification", "6&rdquo; 0.032-Ga + 3x4 Downspout", "Standard 5&rdquo; 0.027-Ga + 2x3 Spout")
        compRows = @(
            @("Trough Capacity", "+40% storm volume flow", "Baseline (overflows in steep valleys)"),
            @("Metal Thickness", "0.032&rdquo; heavy architectural", "0.027&rdquo; builder grade (dents easier)"),
            @("Downspout Flow", "3&rdquo;&times;4&rdquo; oversized rectangular", "2&rdquo;&times;3&rdquo; narrow (clogs with grit)"),
            @("Catchment / Spout", "1,800+ sq ft roof per spout", "~1,200 sq ft roof per spout"),
            @("Hanger Strength", "24&rdquo; hidden structural screws", "30&ndash;36&rdquo; smooth nail spikes")
        )
        midCtaHeading = "Protect Your Amarillo Foundation with 6-Inch Seamless Gutters."
        faqs = @(
            @{ q = "Are 6-inch gutters worth it for a residential home in Amarillo?"; a = "Yes. 6-inch 0.032-gauge aluminum gutters with 3x4 downspouts add only $1.50-$2.50 per linear foot while handling 40% more storm runoff to protect Amarillo clay-soil foundations." }
            @{ q = "How much does seamless gutter installation cost in Amarillo, TX?"; a = "Seamless gutters in Amarillo cost $6-$9/ft for 5-inch systems and $8-$12/ft for heavy-duty 6-inch 0.032-gauge aluminum with 3x4 downspouts." }
            @{ q = "Can I get gutters under a hail insurance claim in Amarillo?"; a = "Yes. Hail-dented aluminum gutters and downspouts documented during a 21-point inspection are frequently covered as collateral storm damage under Texas policies." }
            @{ q = "What is the proper gutter pitch for Amarillo TX homes?"; a = "Standard gutter pitch is 1/4 inch drop per 10 linear feet toward each downspout to prevent standing water and winter freeze-thaw stress." }
            @{ q = "What colors of seamless gutters are available in Amarillo?"; a = "6-inch seamless 0.032-gauge aluminum coils are roll-formed on-site in 20+ PVDF colors including white, almond, clay, brown, bronze, and charcoal." }
        )
        related = @(
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Collateral Gutter Hail Audit" }
            @{ url = "/residential-roofing/"; label = "Residential Roofing Hub" }
            @{ url = "/siding/"; label = "Exterior Siding Amarillo" }
        )
    },

    # PAGE 8: /roof-leak-repair-amarillo/ (ROOT SYMPTOM PAGE)
    @{
        file = "wave1_p8.json"; slug = "roof-leak-repair-amarillo"; parentSlug = ""; parentName = ""
        title = "Roof Leak Repair Amarillo TX | Ceiling & Attic Water Fix"
        badge = "THERMAL LEAK TRACING &bull; TARGETED ROOF REPAIR"
        h1 = "Roof Leak Repair in Amarillo, TX &mdash; Ceiling &amp; Attic Water Intrusion"
        subhead = "Ceiling water ring or unexplained attic dampness? Thermal moisture tracing pinpoints pipe boot, valley, and flashing leaks for lasting targeted repair."
        heroIntro = "Not every Amarillo leak demands a $15,000 replacement. When water intrusion traces back to a UV-split plumbing boot, corroded W-valley seam, or chimney step flashing gap, precision diagnostic repair restores dry protection quickly and economically."
        heroImg = "$imgBase/wave1_pipe_boot_leak_repair.jpg"
        heroAlt = "Roofer illuminating split pipe boot flashing and water-stained OSB decking inside Amarillo TX attic"
        trustItems = @(
            @{ title = "Thermal Leak Diagnosis"; sub = "Traces entry 3&ndash;15 ft uphill" }
            @{ title = "Targeted Repair First"; sub = "Never upsold full roofs needlessly" }
            @{ title = "Attic Moisture Audit"; sub = "Checks OSB &amp; insulation depth" }
            @{ title = "Texas HB 2102 Compliant"; sub = "Transparent itemized pricing" }
        )
        introHeading = "What Does Roof Leak Repair in Amarillo Involve?"
        blufAnswer = "Roof leak repair in Amarillo starts with infrared thermal moisture detection to trace water travel uphill from your interior ceiling stain to the exact entry point&mdash;typically a cracked pipe boot, separated chimney flashing, or valley breach 3&ndash;15 feet away. Targeted repair replaces the failed component cleanly with photo documentation."
        introBody = "<p>Across Potter and Randall Counties, three micro-failures drive the majority of non-catastrophic leaks: neoprene plumbing pipe boots splitting under 3,600-foot High Plains UV intensity, brick chimney counter-flashing separating from thermal expansion, and open metal valleys trapping hailstone debris.</p><p>Need urgent containment during an active rainstorm tonight? Switch to <a href='/emergency-roof-repair/active-roof-leak-repair/' style='color:#023E8A;font-weight:700;'>same-day active roof leak dispatch</a>, or explore dedicated <a href='/chimney-skylight-flashing-repair/' style='color:#023E8A;font-weight:700;'>chimney &amp; skylight flashing repair</a>.</p>"
        quoteTitle = "Spot a Ceiling Stain? Book Thermal Leak Diagnosis in Amarillo"
        serviceName = "Roof Leak Repair Amarillo TX"
        shortName = "Roof Leak Repair"
        included = @(
            "Interior ceiling &amp; attic rafter visual + thermal moisture tracing",
            "Pinpoint identification of uphill breach vs. interior water exit",
            "Split plumbing vent boot upgrades to UV-resistant EPDM/silicone",
            "Valley flashing sealing, nail-pop re-securing &amp; shingle course weave-in",
            "Spot OSB plywood sheathing replacement where localized rot formed",
            "Complete before-and-after photo verification &amp; written scope"
        )
        typesHeading = "Top 4 Amarillo Roof Leak Sources We Diagnose &amp; Fix"
        types = @(
            @{ name = "1. UV-Cracked Pipe Boots"; desc = "Responsible for 35&ndash;40% of residential leaks under 15 years old; swapping cracked black rubber for high-temp silicone/EPDM stops bathroom &amp; kitchen drips." }
            @{ name = "2. Chimney &amp; Wall Flashing"; desc = "Mortar joints crack under 115&deg;F seasonal cycling; re-integrating 26-gauge step flashing with elastomeric counter-flashing stops fireplace leaks." }
            @{ name = "3. Hail-Dented Open Valleys"; desc = "W-metal valley channels collect hailstones and windblown grit that pit protective zinc coats; valley metal replacement seals heavy drainage paths." }
            @{ name = "4. Popped Fasteners &amp; Condensation"; desc = "Back-out nails lifting shingle tabs or unbalanced attic intake/exhaust vents dripping winter frost melt onto hallway sheetrock." }
        )
        alt1Img = "$imgBase/wave1_ceiling_leak_attic_inspection.jpg"
        alt1Alt = "Attic inspection identifying water drip around roof deck penetration in Amarillo"
        alt1Title = "Why Does My Amarillo Ceiling Leak When It&rsquo;s Sunny Outside?"
        alt1Body = "<div style='background:#FEF2F2;border-left:4px solid #DC2626;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Dry-weather ceiling stains typically occur when trapped storm moisture slowly migrates through saturated attic fiberglass insulation and OSB, or when a clogged air-conditioner condensate drain pan overflows into attic framing.</div><p>Attic moisture scanning distinguishes roofing breaches from HVAC or attic winter condensation within minutes.</p>"
        alt2Img = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        alt2Alt = "Inspector evaluating hail-damaged shingle slope to determine repair vs replacement"
        alt2Title = "Targeted Leak Patch vs. Full Roof Replacement: Honest Thresholds"
        alt2Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Localized leaks from pipe boots, step flashing, or isolated wind blow-offs on roofs under 12 years old warrant targeted repair ($250&ndash;$850). Widespread hail bruising (8+ hits per square) or brittle 18-year shingles make full replacement more economical.</div><p>We verify with chalked test squares and a <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point inspection</a>.</p>"
        steps = @(
            @{ title = "Book Leak Trace"; desc = "Call (806) 699-8464 or share your Amarillo ZIP and visible interior stain room." }
            @{ title = "Thermal + Attic Scan"; desc = "Trace moisture uphill across decking and check HVAC drains vs. roof penetrations." }
            @{ title = "Targeted Precision Fix"; desc = "Replace failed pipe boots, seal valleys, or weave matching replacement shingles." }
            @{ title = "Waterproof Verification"; desc = "Review completed repair photos and written scope for lingering claim eligibility." }
        )
        symptoms = @(
            "Tea-colored rings spreading slowly on bedroom, hallway, or bathroom ceilings",
            "Peeling paint blisters along exterior soffit eaves or fireplace drywall seams",
            "Musty damp insulation odor inside upstairs closets or attic hatches",
            "Rusted roofing nail tips protruding with water droplets inside dark attic spaces",
            "Sudden ceiling dampness immediately following wind-driven storms"
        )
        bookingTrigger = "Prevent Escalation: Waiting through one more Panhandle storm can turn a $350 pipe boot repair into a $4,000 sheetrock and mold restoration."
        costHeading = "Amarillo Roof Leak Repair Cost Guide"
        costDrivers = @(
            "Single-source pipe boot or flashing seal: $250&ndash;$650 typical Amarillo range",
            "Valley W-metal replacement or multi-course shingle weave: $650&ndash;$1,500",
            "Complex multi-point intrusion with OSB &amp; interior drywall fix: $1,500&ndash;$6,000",
            "Roof pitch accessibility &amp; shingle color/age brittleness matching",
            "Covered storm-peril vs. age-wear maintenance insurance classification"
        )
        costNote = "Honest diagnostics always come first&mdash;if a localized repair solves your problem safely, you receive an itemized repair scope without replacement pressure."
        whyBullets = @(
            "Thermal moisture tracing prevents destructive guessing on interior ceilings",
            "Honest Repair-vs-Replace matrix grounded in shingle brittleness &amp; hit density",
            "Upgrades brittle rubber collars to UV-rated silicone/EPDM Panhandle boots",
            "Checks for wider <a href='/storm-damage-roofing/' style='color:#023E8A;'>storm &amp; hail damage</a> before you pay out-of-pocket",
            "100% Texas HB 2102 compliant &mdash; written quotes before any tools touch the roof"
        )
        localPain = "<p>Builders routinely use inexpensive $8 black neoprene vent boots on new subdivisions across West Amarillo. At 3,600 ft elevation UV intensity, those collars dry-rot in 8&ndash;10 years&mdash;right after builder workmanship warranties expire.</p>"
        compHeading = "Amarillo Roof Leak Repair vs. Full Roof Replacement Decision Matrix"
        compHeaders = @("Diagnostic Factor", "Targeted Roof Leak Repair", "Full Roof Replacement Needed")
        compRows = @(
            @("Roof Age &amp; Flexibility", "Under 12&ndash;14 yrs; passes bend test", "16+ yrs; brittle, shedding granules"),
            @("Damage Scope", "1&ndash;2 localized boots, valleys or chimneys", "8&ndash;10+ hail hits/sq across multiple planes"),
            @("Typical Cost Range", "$250&ndash;$1,500 targeted fix", "$8,500&ndash;$22,000+ (or claim RCV - ded.)"),
            @("Timeline", "Single half-day visit", "1&ndash;2 days full tear-off &amp; install")
        )
        midCtaHeading = "Stop Guessing Above Your Ceiling &mdash; Get Precision Leak Tracing."
        faqs = @(
            @{ q = "Why does my Amarillo ceiling leak when it is sunny outside?"; a = "Dry-weather ceiling leaks usually occur when trapped rain water saturates attic OSB decking or insulation and slowly migrates downward, or from clogged HVAC condensate drains." }
            @{ q = "How much does roof leak repair cost in Amarillo, TX?"; a = "Targeted single-source repairs such as pipe boot or flashing replacement cost $250-$650, while multi-area repairs with interior drywall restoration range $1,500-$6,000." }
            @{ q = "Can a roofer patch my Amarillo roof without a full replacement?"; a = "Yes, if damage is localized to pipe boots, chimney flashing, or one valley; widespread hail bruising across planes generally warrants full replacement." }
            @{ q = "What is the most common cause of roof leaks in new Amarillo homes?"; a = "UV-cracked neoprene pipe boot collars and inadequate attic ventilation causing winter condensation are the top two leak causes in Amarillo homes under 10 years old." }
            @{ q = "How do I stop a roof leak temporarily before repairs in Amarillo?"; a = "Use interior buckets and plastic containment and call (806) 699-8464 for professional emergency leak-stop rather than climbing onto a wet or steep roof." }
        )
        related = @(
            @{ url = "/emergency-roof-repair/active-roof-leak-repair/"; label = "Same-Day Active Leak Repair" }
            @{ url = "/chimney-skylight-flashing-repair/"; label = "Chimney &amp; Skylight Flashing" }
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free 21-Point Hail Audit" }
        )
    },

    # PAGE 9: /chimney-skylight-flashing-repair/ (ROOT SYMPTOM PAGE)
    @{
        file = "wave1_p9.json"; slug = "chimney-skylight-flashing-repair"; parentSlug = ""; parentName = ""
        title = "Chimney & Skylight Flashing Repair Amarillo TX | Step Flash"
        badge = "26-GA STEP FLASHING &bull; CRICKET SADDLES &bull; SKYLIGHT CURBS"
        h1 = "Chimney &amp; Skylight Flashing Repair in Amarillo, TX"
        subhead = "Stop fireplace wall drips and skylight leaks with 26-gauge galvanized step flashing, rear chimney crickets, and UV-grade EPDM curb seals built for 115&deg;F thermal cycling."
        heroIntro = "Roof cement and surface caulk crack off Amarillo brick chimneys in a single summer-to-winter cycle. Lasting leak defense requires mechanically anchored 26-gauge step and counter-flashing&mdash;plus code-required cricket saddles behind wide chimneys."
        heroImg = "$imgBase/wave1_chimney_step_flashing_repair.jpg"
        heroAlt = "Technicians fastening 26-gauge galvanized metal flashing and waterproof underlayment in Amarillo TX"
        trustItems = @(
            @{ title = "26-Ga Step Flashing"; sub = "Alternated under every course" }
            @{ title = "Cricket Saddles Built"; sub = "Prevents rear chimney damming" }
            @{ title = "Skylight Curb Reseal"; sub = "High-temp butyl ice/water lock" }
            @{ title = "20&ndash;35 Yr Lifespan"; sub = "No quick-fail caulk patches" }
        )
        introHeading = "Why Does Chimney Step Flashing Fail in Amarillo, TX?"
        blufAnswer = "Chimney step flashing fails in Amarillo when rigid mortar-set counter-flashing cracks across the 115&deg;F seasonal temperature differential between January freezes and July rooftop heat. Once mortar bond breaks, rain channels straight down brick wall joints into living room ceilings. Mechanical reglet counter-flashing + 26-gauge step tins stop it permanently."
        introBody = "<p>Brick masonry chimneys expand and contract up to 1/4 inch differently than wooden roof framing throughout a Texas Panhandle year. Contractors who smear black roof tar or silicone caulk over old mortar joints offer at best a 6-month bandage before UV rays peel it loose.</p><p>Proper restoration integrates individual L-shaped 26-gauge step flashings between each shingle course, installs an elastomeric expansion reglet counter-flashing, and ties into broader <a href='/roof-leak-repair-amarillo/' style='color:#023E8A;font-weight:700;'>roof leak repair</a> or <a href='/residential-roofing/' style='color:#023E8A;font-weight:700;'>residential re-roofing</a>.</p>"
        quoteTitle = "Leaky Chimney or Skylight? Request a Free Flashing Inspection"
        serviceName = "Chimney & Skylight Flashing Repair Amarillo"
        shortName = "Chimney & Skylight Flashing"
        included = @(
            "Complete teardown of cracked mortar-joint counter-flashing &amp; old caulk smears",
            "26-gauge G-90 galvanized steel L-step flashing woven per shingle course",
            "Mechanically fastened masonry reglet counter-flashing with flexible polyurethane bead",
            "Code-compliant rear chimney cricket saddle fabrication (for chimneys &gt;30&rdquo; wide)",
            "Skylight curb framing wrap in high-temp ice/water membrane + new step flashing",
            "Inspect surrounding OSB decking &amp; rafters for hidden fireplace wall rot"
        )
        typesHeading = "Specialized Flashing &amp; Penetration Repairs in Amarillo"
        types = @(
            @{ name = "Chimney Step &amp; Counter-Flashing"; desc = "Individual 26-ga step tins tucked beneath every shingle course with reglet-cut brick counter-flashing engineered for thermal expansion." }
            @{ name = "Chimney Cricket Saddles"; desc = "Pitched metal-and-shingle diverter built behind chimneys wider than 30 inches to split rushing storm water around rather than damming behind masonry." }
            @{ name = "Skylight Curb &amp; Gasket Repair"; desc = "Re-flashing skylight wood curbs with self-sealing ice/water shield and replacing sun-hardened glazing gaskets before swapping full glass units." }
            @{ name = "W-Valley &amp; Dead-Valley Metal"; desc = "Replacing hail-dented open valley flashing and re-sealing low-slope dead-valley tie-ins with welded TPO/modified-bitumen boot pans." }
        )
        alt1Img = "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg"
        alt1Alt = "Roofer fastening metal edge flashing and synthetic waterproof underlayment"
        alt1Title = "Why Caulk Never Solves Chimney Flashing Leaks Permanently"
        alt1Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Surface caulk tears within 1&ndash;3 Amarillo seasons because masonry bricks expand horizontally against roof rafters, pulling sealant apart and leaving hairline cracks that funnel driving rain downward.</div><p>Cutting a shallow horizontal reglet groove into mortar and folding in 26-gauge counter-flashing shields the step flashing underneath mechanically&mdash;letting sealant serve only as a backup weather barrier.</p>"
        alt2Img = "$imgBase/wave1_pipe_boot_leak_repair.jpg"
        alt2Alt = "Inspection of failed roof penetration flashing showing water stain inside attic"
        alt2Title = "Does Texas Insurance Cover Flashing &amp; Skylight Hail Leaks?"
        alt2Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Yes&mdash;when hail fractures skylight domes or visibly pits galvanized flashing pans during a documented storm. Normal age-related mortar crumbling falls under homeowner maintenance unless tied to a covered storm replacement scope.</div><p>Schedule a <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point hail inspection</a> to verify metal pitting before paying out-of-pocket.</p>"
        steps = @(
            @{ title = "Chimney &amp; Curb Audit"; desc = "Inspect brick mortar joints, rear water-pooling tracks, and skylight curb seals." }
            @{ title = "Strip Old Tar/Mortar"; desc = "Remove failed black mastic and deteriorated tin without damaging sound surrounding planes." }
            @{ title = "Weave 26-Ga Flashing"; desc = "Install step tins, ice/water curb membrane, cricket saddle, and reglet counter-flashing." }
            @{ title = "Flood &amp; Photo Test"; desc = "Seal joints with elastomeric polyurethane and verify dry protection with photo proof." }
        )
        symptoms = @(
            "Damp ceiling spots or bubbling drywall directly beside your living room fireplace",
            "Rust streaks staining red brick chimneys right above the roofline",
            "Skylight frame dripping onto carpet or hallway wood floors during heavy rain",
            "Visible black roof tar smeared sloppily along chimney sides by past handymen",
            "Leaves, pine needles, or hail slush piling up behind a wide chimney back wall"
        )
        bookingTrigger = "Code Check: Building codes require a pitched cricket saddle behind any chimney wider than 30 inches&mdash;missing crickets cause 70% of rear fireplace leaks."
        costHeading = "Chimney &amp; Skylight Flashing Repair Costs in Amarillo"
        costDrivers = @(
            "Full 26-ga chimney step + reglet counter-flashing rebuild: $450&ndash;$1,200 typical",
            "Custom pitched rear chimney cricket saddle fabrication: +$600&ndash;$1,800",
            "Skylight curb ice/water re-flashing &amp; gasket re-seal: $200&ndash;$450 (no glass swap)",
            "Two-story steep chimney scaffold/harness rigging &amp; brick reglet grinding",
            "Replacing rotted chimney-side OSB sheathing from long-term slow leaks"
        )
        costNote = "Fixing flashing correctly extends roof life 20&ndash;35 years and protects brick hearths from interior chimney mold."
        whyBullets = @(
            "True course-by-course 26-gauge step flashing (never lazy 1-piece apron bends)",
            "Reglet-cut mechanical counter-flashing built for 115&deg;F Amarillo thermal cycling",
            "Builds proper IRC-compliant cricket saddles behind chimneys &gt;30&rdquo; wide",
            "Zero reliance on sloppy black roof cement bandages",
            "Pairs directly with <a href='/emergency-roof-repair/active-roof-leak-repair/' style='color:#023E8A;'>same-day leak-stop</a> if fireplace drywall is wet now"
        )
        localPain = "<p>Older Wolflin, Bivins, and Ridgecrest ranch homes feature classic wide masonry chimneys without rear saddles&mdash;turning snowmelt and spring downpours into standing dams right against back counter-flashing.</p>"
        compHeading = "Flashing Fix Comparison: Surface Caulk Patch vs. 26-Ga Step &amp; Cricket Rebuild"
        compHeaders = @("Protection Factor", "26-Ga Step + Reglet Rebuild", "Roof Tar / Caulk Bandage")
        compRows = @(
            @("Thermal Expansion", "Flexible independent step tins", "Cracks within 1&ndash;3 Panhandle seasons"),
            @("Rear Ponding Fix", "Diverted via pitched cricket saddle", "Water dams behind chimney back wall"),
            @("Expected Lifespan", "20&ndash;35 years", "6&ndash;24 months"),
            @("Brick Appearance", "Clean metal line; zero tar smears", "Messy black/gray caulk residue")
        )
        midCtaHeading = "End Chimney &amp; Skylight Drips Permanently &mdash; Book a Free Check."
        faqs = @(
            @{ q = "How much does chimney flashing repair cost in Amarillo, TX?"; a = "Chimney step-flashing re-integration averages $450-$1,200, cricket saddle installation adds $600-$1,800, and skylight curb re-sealing runs $200-$450 in Amarillo." }
            @{ q = "How do I know if my chimney flashing is failing in Amarillo?"; a = "Warning signs include interior wall stains near the fireplace, attic daylight around the chimney perimeter, rust streaks, or separated counter-flashing mortar joints." }
            @{ q = "Is chimney flashing repair covered by Texas homeowners insurance?"; a = "Hail-dented or wind-lifted metal flashing is typically covered under storm claims, whereas age-related mortar cracking is classified as homeowner maintenance." }
            @{ q = "Can caulk fix my chimney flashing leak in Amarillo?"; a = "Surface caulk fails within 1 to 3 Panhandle seasonal cycles; lasting repair requires mechanically anchored 26-gauge counter-flashing with an elastomeric expansion joint." }
            @{ q = "How long does chimney flashing repair last in Amarillo, TX?"; a = "Properly installed 26-gauge galvanized step flashing and mechanically anchored counter-flashing last 20 to 35 years in Amarillo thermal cycling conditions." }
        )
        related = @(
            @{ url = "/roof-leak-repair-amarillo/"; label = "Roof Leak Repair Amarillo" }
            @{ url = "/emergency-roof-repair/active-roof-leak-repair/"; label = "Same-Day Active Leak Repair" }
            @{ url = "/residential-roofing/"; label = "Residential Roofing Hub" }
        )
    },

    # PAGE 10: /pampa-tx-roofing/ (ROOT GEO PAGE — Class 46 + Class 44)
    @{
        file = "wave1_p10.json"; slug = "pampa-tx-roofing"; parentSlug = ""; parentName = ""
        title = "Roofing Contractor Pampa TX (79065) | Storm, Metal & Home"
        badge = "PAMPA TX (79065) &bull; GRAY COUNTY ROOFING"
        h1 = "Roofing Contractor in Pampa, TX (79065) &mdash; Storm, Metal &amp; Residential"
        subhead = "Connect with insured Gray County roofing specialists serving Pampa, McLean, and Lefors for UL 2218 Class 4 shingles, 24-ga metal roofs, ranch barns, and 24/7 storm response."
        heroIntro = "Located 54 miles northeast of Amarillo along US-60 in Gray County, Pampa sits right inside Eastern Panhandle Hail Alley at 3,235 ft elevation. Get fast local dispatch for storm tarping, free 21-point hail claim audits, Class 4 residential upgrades, and agricultural R-panel steel."
        heroImg = "$imgBase/standing-seam-metal-roof-panhandle.jpg"
        heroAlt = "Standing seam metal roofing protecting residential and ranch property in Pampa TX 79065"
        trustItems = @(
            @{ title = "Pampa TX (79065) Hub"; sub = "Serving Gray County &amp; SH-152" }
            @{ title = "Class 4 &amp; Metal Pros"; sub = "Home, ranch &amp; ag barn roofs" }
            @{ title = "Free 21-Point Audits"; sub = "Adjuster-ready storm photos" }
            @{ title = "Texas HB 2102 Safe"; sub = "No illegal deductible waivers" }
        )
        introHeading = "What Roofing Services Are Available in Pampa, TX (79065)?"
        blufAnswer = "Roofing contractor services in Pampa, TX (79065) include UL 2218 Class 4 impact shingle replacement, 24-gauge Galvalume standing seam and 26-gauge R-panel agricultural metal roofing, commercial TPO flat roofs, and free 21-point hail inspections&mdash;all Texas HB 2102 compliant across Gray County, McLean, and Lefors."
        introBody = "<p>Pampa&rsquo;s 17,000+ residents face severe spring hailtracks sweeping from Amarillo across US-60 and SH-152 toward the Oklahoma line. From brick homes in Hoover Heights and Coronado Heights to industrial facilities near the Celanese plant and metal ranch barns across Gray County, local roofs must withstand 90&ndash;100 mph ASCE 7 wind zones.</p><p>Schedule a <a href='/storm-damage-roofing/free-hail-roof-inspection/' style='color:#023E8A;font-weight:700;'>free 21-point hail inspection</a> before contacting your carrier, or compare <a href='/residential-roofing/metal-roofing/' style='color:#023E8A;font-weight:700;'>Panhandle metal systems</a> vs. <a href='/residential-roofing/class-4-impact-shingles/' style='color:#023E8A;font-weight:700;'>Class 4 SBS impact shingles</a>.</p>"
        quoteTitle = "Book Your Free Roof Inspection in Pampa, TX (79065)"
        serviceName = "Roofing Contractor Pampa TX 79065"
        shortName = "Pampa TX Roofing"
        included = @(
            "Free 21-point photographic storm &amp; hail audit across Pampa &amp; Gray County",
            "24/7 emergency battened roof tarping after Gray County wind blow-offs",
            "UL 2218 Class 4 SBS shingle installation + Form TDI-542 discount docs",
            "24-ga Galvalume standing seam &amp; 26-ga R-panel agricultural steel roofs",
            "Commercial 60-mil/80-mil TPO flat roofing along N. Hobart &amp; US-60",
            "6-inch 0.032-gauge seamless aluminum gutters &amp; collateral hail claims"
        )
        typesHeading = "Pampa TX &amp; Gray County Roofing Solutions"
        types = @(
            @{ name = "Pampa Residential Class 4 Roofs"; desc = "Impact-resistant SBS architectural shingles built for Hoover Heights &amp; Coronado Heights neighborhoods, earning 15&ndash;25% TDI-542 insurance savings." }
            @{ name = "Gray County Ranch &amp; Barn Steel"; desc = "26-gauge Galvalume AZ50 R-panel and 24-gauge standing seam metal built for Panhandle ranch outbuildings, horse barns, and shop bays." }
            @{ name = "Hail &amp; Wind Insurance Claims"; desc = "HAAG-standard 10x10 test-square photo documentation matched to NOAA Gray County storm radar logs for fair adjuster claim settlements." }
            @{ name = "Pampa Commercial TPO &amp; Metal"; desc = "Heat-welded white TPO membranes and elastomeric metal roof coatings serving US-60 retail storefronts, offices, and industrial shops." }
        )
        alt1Img = "$imgBase/hail-damage-roof-inspection-amarillo.jpg"
        alt1Alt = "Inspector measuring hail hits on residential shingles in Gray County TX"
        alt1Title = "2023&ndash;2024 Gray County Hail Events &amp; Claim Documentation"
        alt1Body = "<div style='background:#EFF6FF;border-left:4px solid #023E8A;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Pampa properties experience 4&ndash;7 significant hail events yearly. Documenting 8+ functional hits per test square plus gutter/vent dents with NOAA storm dates prevents adjuster underpayments under Texas claims law.</div><p>Never sign contingency agreements with transient out-of-state storm chasers promising free deductibles in violation of Texas HB 2102.</p>"
        alt2Img = "$imgBase/class-4-impact-shingles-amarillo.jpg"
        alt2Alt = "Class 4 impact-resistant roofing shingles installed on Pampa TX home"
        alt2Title = "Choosing Between Class 4 Shingles &amp; R-Panel Metal in Pampa"
        alt2Body = "<div style='background:#FFF7ED;border-left:4px solid #EA580C;padding:12px 16px;border-radius:0 8px 8px 0;margin-bottom:14px;'><strong>BLUF:</strong> Residential homeowners in Pampa subdivisions typically favor UL 2218 Class 4 SBS shingles ($12,000&ndash;$22,000) for HOA curb appeal and TDI-542 credits, whereas rural Gray County acreage &amp; barns choose 24-ga standing seam or 26-ga R-panel metal.</div><p>Both qualify for wind and hail premium savings depending on your Texas carrier.</p>"
        steps = @(
            @{ title = "Call (806) 699-8464"; desc = "Share your Pampa (79065) or Gray County address and storm date or roof type." }
            @{ title = "Free Pampa Roof Audit"; desc = "Local crew inspects all shingle planes, metal fasteners, flashing, and gutters." }
            @{ title = "Itemized Clear Scope"; desc = "Review photo evidence, material options, and HB 2102-compliant written quote." }
            @{ title = "Quality Build &amp; Sign-Off"; desc = "Fast installation, magnetic yard nail sweep, and TDI-542 discount packet." }
        )
        symptoms = @(
            "Pampa hailstorms cracking 3-tab shingles or dimpling aluminum turbine vents",
            "Missing ridge cap shingles along exposed east/west streets near Pampa High",
            "Leaking neoprene screw washers on Gray County metal shop &amp; barn roofs",
            "Rising property insurance premiums eligible for TDI-542 Class 4 discount",
            "Granule sand piling at bottom of brick-home downspouts after spring storms"
        )
        bookingTrigger = "HB 2102 Gray County Protection: Legitimate Pampa contractors never waive deductibles; avoid anyone offering to pay your deductible or cut corners on permits."
        costHeading = "Pampa TX (79065) Roof Replacement Cost Ranges"
        costDrivers = @(
            "Standard architectural shingle replacement (1,500&ndash;2,500 sq ft): $8,000&ndash;$18,000",
            "Class 4 SBS shingles or residential metal upgrade: $12,000&ndash;$28,000",
            "26-ga agricultural R-panel barn/shop re-roofing &amp; screw re-washering",
            "OSB decking sheet repairs &amp; Gray County ice/water valley code upgrades",
            "RCV (Replacement Cost Value) storm claim coverage minus policy deductible"
        )
        costNote = "Coverage spans all of Gray County: Pampa (79065), McLean (79057), Lefors (79054), Skellytown, and White Deer."
        whyBullets = @(
            "Dedicated Gray County service without extra long-distance travel surcharges",
            "Deep familiarity with Pampa wind patterns (90&ndash;100 mph ASCE 7 design)",
            "Both Class 4 residential asphalt &amp; rural agricultural steel expertise",
            "Free 21-point pre-claim inspections backed by NOAA radar logs",
            "Strictly 100% Texas HB 2102 compliant &mdash; written contracts &amp; honest invoicing"
        )
        localPain = "<p>Sitting on the edge of the Rolling Plains and High Plains caprock, Pampa takes relentless southwesterly spring gusts and sudden supercell hailstorms. Thin builder shingles rarely survive 15 years without Class 4 impact upgrades.</p>"
        compHeading = "Pampa TX (Gray County 79065) Roofing Climate &amp; Spec Reference"
        compHeaders = @("Local Parameter", "Pampa TX (79065) Spec", "Recommended Roof Action")
        compRows = @(
            @("Elevation &amp; UV", "3,235 ft Gray County Plains", "SBS-modified or PVDF Kynar paint"),
            @("Annual Hail Frequency", "4&ndash;7 events/yr (NOAA data)", "UL 2218 Class 4 (TDI-542 credit)"),
            @("Design Wind Speed", "90&ndash;100 mph ASCE 7 gust zone", "6-nail shingles or concealed standing seam"),
            @("Thermal Swings", "95&deg;F July high / 22&deg;F Jan low", "26-ga reglet flashing + ridge vents")
        )
        midCtaHeading = "Need a Trusted Roofer in Pampa TX (79065)? Book Free Audit."
        faqs = @(
            @{ q = "How do I file a hail damage insurance claim in Pampa TX (Gray County)?"; a = "Schedule a free 21-point photographic audit at (806) 699-8464 first to document strike density, then report the storm date to your carrier for an adjuster visit." }
            @{ q = "What roofing material is best for Pampa TX agricultural structures and barns?"; a = "26-gauge Galvalume AZ50 R-panel metal roofing provides 30-45 year durability for Gray County barns and shops, while 24-gauge standing seam offers concealed-fastener Class 4 protection." }
            @{ q = "Do you serve Pampa TX 79065 or only Amarillo?"; a = "Our Texas Panhandle referral network serves Pampa (79065), McLean, Lefors, Kelton, and all of Gray County alongside Amarillo and Canyon." }
            @{ q = "What is the average cost of roof replacement in Pampa TX?"; a = "Residential roof replacement in Pampa runs $8,000-$18,000 for architectural shingles and $12,000-$28,000 for Class 4 SBS shingles or metal roofing." }
            @{ q = "How do Pampa TX roofing contractors handle insurance claims under HB 2102?"; a = "Under Texas HB 2102, Gray County homeowners must pay their full policy deductible; contractors cannot legally waive, absorb, or rebate any portion of it." }
        )
        related = @(
            @{ url = "/storm-damage-roofing/free-hail-roof-inspection/"; label = "Free 21-Point Hail Inspection" }
            @{ url = "/residential-roofing/class-4-impact-shingles/"; label = "Class 4 Impact Shingles" }
            @{ url = "/residential-roofing/metal-roofing/"; label = "Metal Roofing Amarillo &amp; Panhandle" }
        )
    }
)

$outDir = "e:\Documents\Downloads\Amarillo\v2_rebuild"
foreach ($cfg in $wave1ConfigsP6to10) {
    $sections = New-Wave1ServicePageLayout $cfg
    $json = ConvertTo-Json -InputObject $sections -Depth 16 -Compress
    $outPath = Join-Path $outDir $cfg.file
    [System.IO.File]::WriteAllText($outPath, $json, (New-Object System.Text.UTF8Encoding($false)))
    Write-Output "Generated $($cfg.file) ($($sections.Count) Elementor sections, $($json.Length) bytes)"
}
