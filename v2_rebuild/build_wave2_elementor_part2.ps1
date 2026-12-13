# build_wave2_elementor_part2.ps1 - Builds Wave 2 Pages 6-10 in Class 46 Elementor Flexbox JSON
. "e:\Documents\Downloads\Amarillo\v2_rebuild\build_wave2_elementor.ps1"

# =========================================================
# P6: /commercial-roofing/commercial-roof-coatings/
# =========================================================
$p6 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/commercial-roofing/" style="color:#93C5FD;text-decoration:none;">Commercial Roofing</a> &rsaquo; Commercial Roof Coatings' `
    -BadgeText 'RESTORATION OVER TEAR-OFF &bull; AMARILLO TX' `
    -H1Text 'Commercial Roof Coatings in Amarillo, TX: Silicone &amp; Elastomeric' `
    -HeroSub 'Extend your commercial flat or metal roof 10 to 20 years with high-solids 100% silicone coatings—saving 40%-60% vs. full tear-off.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_commercial_roof_coating.jpg' `
    -HeroAlt 'Bright white high-solids silicone commercial roof coating in Amarillo TX' `
    -BlufHeading 'When Can a Commercial Roof Coating Replace a Full Tear-Off?' `
    -BlufBody 'A commercial roof coating can restore a flat TPO, EPDM, modified bitumen, or metal roof without tear-off when an infrared moisture scan confirms less than 25% wet insulation. High-solids 100% silicone resists ponding water, cuts summer HVAC cooling loads, and creates a seamless waterproof barrier.' `
    -TableHeading 'Silicone vs. Acrylic Commercial Roof Coatings' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Coating Spec</th><th style="padding:12px;">100% High-Solids Silicone</th><th style="padding:12px;">Elastomeric Acrylic</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Ponding Water Resistance</td><td style="padding:12px;">Excellent (non-sacrificial)</td><td style="padding:12px;">Moderate (avoid standing water)</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Amarillo UV Reflectivity</td><td style="padding:12px;">High white solar reflectance</td><td style="padding:12px;">High white solar reflectance</td></tr><tr><td style="padding:12px;font-weight:700;">Best Substrate</td><td style="padding:12px;">Flat TPO, EPDM, Mod-Bit</td><td style="padding:12px;">Sloped metal R-panel roofs</td></tr></tbody></table>' `
    -BodyHeading 'Zero Business Disruption During Application' `
    -BodyHtml '<p>Full commercial tear-offs create noise, debris, and operational downtime. Silicone restoration systems are power-washed, primed, seam-reinforced with polyester fabric, and rolled or sprayed cleanly—often qualifying as a maintenance expense rather than a capital tear-off.</p>' `
    -Faqs @(
        @{ q="How much does a commercial roof coating save compared to replacement?"; a="Property owners typically save 40% to 60% compared to a full tear-off and insulation replacement when the existing deck is structurally dry." },
        @{ q="Does silicone coating hold up to Amarillo ponding water?"; a="Yes, 100% high-solids silicone is moisture-cured and does not soften or re-emulsify under standing water." },
        @{ q="How do I know if my roof qualifies for coating?"; a="A free commercial inspection and moisture check determines whether existing insulation is dry enough for restoration." }
    ) `
    -SiloLinksHtml '<a href="/commercial-roofing/" style="color:#EA580C;font-weight:700;">Commercial Roofing Hub</a> &bull; <a href="/commercial-roofing/tpo-flat-roofing/" style="color:#0B2545;">TPO Flat Roofing</a> &bull; <a href="/commercial-roofing/epdm-rubber-roofing/" style="color:#0B2545;">EPDM Rubber Roofing</a>' `
    -ServiceSelectDefault 'Commercial Roof Coatings'

[System.IO.File]::WriteAllText("$outDir\wave2_p6.json", $p6, [System.Text.Encoding]::UTF8)

# =========================================================
# P7: /commercial-roofing/commercial-metal-roofing/
# =========================================================
$p7 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/commercial-roofing/" style="color:#93C5FD;text-decoration:none;">Commercial Roofing</a> &rsaquo; Commercial Metal Roofing' `
    -BadgeText 'WAREHOUSES, SHOPS &amp; AG &bull; AMARILLO TX' `
    -H1Text 'Commercial Metal Roof Repair &amp; Retrofits in Amarillo, TX' `
    -HeroSub 'Fix backed-out R-panel fasteners, rusted panel laps, and skylight leaks—or install flute-fill TPO retrofits over aging Amarillo steel buildings.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/standing-seam-metal-roof-panhandle.jpg' `
    -HeroAlt 'Commercial metal roof system in Amarillo Texas Panhandle' `
    -BlufHeading 'What Causes Leaks on Commercial Metal Buildings in Amarillo?' `
    -BlufBody 'Commercial PBR and R-panel metal roofs in Amarillo leak primarily from neoprene screw washers drying out under 3,600-foot UV exposure, thermal expansion backing fasteners out of purlins, and deteriorated butyl lap tape. Replacing fasteners with oversized #14 screws or installing a flute-fill TPO retrofit stops leaks permanently.' `
    -TableHeading 'Commercial Metal Restoration Options' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">System</th><th style="padding:12px;">Best Fit</th><th style="padding:12px;">Key Advantage</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Fastener &amp; Seam Overhaul</td><td style="padding:12px;">Sound 24/26-ga steel panels</td><td style="padding:12px;">Oversized #14 long-life screws + butyl tape</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Flute-Fill EPS + TPO Retrofit</td><td style="padding:12px;">Chronic leaks + poor insulation</td><td style="padding:12px;">Adds R-value &amp; heat-welded membrane</td></tr><tr><td style="padding:12px;font-weight:700;">New 24-Ga PBR / Standing Seam</td><td style="padding:12px;">Hail-crushed or rusted-through roofs</td><td style="padding:12px;">40+ year structural steel lifespan</td></tr></tbody></table>' `
    -BodyHeading 'Built for Panhandle Warehouses, Shops &amp; Ag Barns' `
    -BodyHtml '<p>From industrial shops along I-40 to agricultural steel barns across Randall and Potter Counties, our referred commercial metal crews handle rust-inhibiting zinc primers, ridge cap closures, and full flute-fill TPO retrofits without shutting down your bay operations.</p>' `
    -Faqs @(
        @{ q="Can you put a TPO roof over an existing commercial metal roof?"; a="Yes. Custom-cut EPS flute-fill insulation boards sit between the metal ribs, creating a flat substrate for a mechanically attached 60-mil TPO membrane." },
        @{ q="Why do metal roof screws back out in Amarillo?"; a="Daily 30-to-40 degree Panhandle temperature swings expand and contract steel panels, slowly loosening standard screws." },
        @{ q="Do you service commercial shops outside Amarillo?"; a="Yes, including Canyon, Dumas, Pampa, Hereford, and Borger." }
    ) `
    -SiloLinksHtml '<a href="/commercial-roofing/" style="color:#EA580C;font-weight:700;">Commercial Roofing Hub</a> &bull; <a href="/commercial-roofing/tpo-flat-roofing/" style="color:#0B2545;">TPO Flat Roofing</a> &bull; <a href="/commercial-roofing/commercial-roof-coatings/" style="color:#0B2545;">Commercial Roof Coatings</a>' `
    -ServiceSelectDefault 'Commercial Metal Roofing'

[System.IO.File]::WriteAllText("$outDir\wave2_p7.json", $p7, [System.Text.Encoding]::UTF8)

# =========================================================
# P8: /pipe-boot-roof-vent-repair/
# =========================================================
$p8 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/roof-leak-repair-amarillo/" style="color:#93C5FD;text-decoration:none;">Roof Leak Repair</a> &rsaquo; Pipe Boot &amp; Vent Repair' `
    -BadgeText 'TOP #1 CEILING LEAK SOURCE &bull; AMARILLO TX' `
    -H1Text 'Pipe Boot &amp; Roof Vent Leak Repair in Amarillo, TX' `
    -HeroSub 'Replace UV-cracked neoprene plumbing boots and loose box vents before hidden attic drips stain your bathroom or hallway ceiling.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/wave1_pipe_boot_leak_repair.jpg' `
    -HeroAlt 'Replacing a cracked neoprene pipe boot flashing on an Amarillo TX shingle roof' `
    -BlufHeading 'Why Do Rubber Pipe Boots Crack So Fast in Amarillo?' `
    -BlufBody 'Standard neoprene rubber pipe boots crack within 8 to 10 years in Amarillo due to intense 3,600-foot UV exposure and dry Panhandle heat. When the collar splits around your plumbing vent stack, rain runs straight down the pipe into your attic and ceiling drywall.' `
    -TableHeading 'Pipe Boot Replacement Options for Amarillo Homes' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Boot Type</th><th style="padding:12px;">Expected UV Life</th><th style="padding:12px;">Best Practice</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Standard Neoprene Collar</td><td style="padding:12px;">7-10 yrs</td><td style="padding:12px;">Prone to dry-rot cracking</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Lifetime Silicone / Perma-Boot Sleeve</td><td style="padding:12px;">25+ yrs</td><td style="padding:12px;">UV-resistant upgrade over metal base</td></tr><tr><td style="padding:12px;font-weight:700;">Lead Flashing Boot</td><td style="padding:12px;">30+ yrs</td><td style="padding:12px;">Check top lip for squirrel chewing</td></tr></tbody></table>' `
    -BodyHeading 'Targeted Small Repairs Without Upsell Pressure' `
    -BodyHtml '<p>A split pipe boot or lifted box vent does not mean you need a whole new roof. Our referred Amarillo repair techs inspect every plumbing stack, furnace B-vent, and attic turbine on your roof and replace cracked boots cleanly with lifetime UV-resistant collars.</p>' `
    -Faqs @(
        @{ q="Why does my bathroom ceiling only leak during heavy rain?"; a="Rainwater runs down the outside of your plumbing vent pipe through a split rubber boot collar directly onto the bathroom ceiling framing." },
        @{ q="Can I just put caulk over a cracked pipe boot?"; a="Caulk dries out and peels within one Amarillo summer. Replacing the boot or installing a silicone retrofit collar is the lasting fix." },
        @{ q="Do you inspect all roof vents during a pipe boot call?"; a="Yes—every inspection checks all plumbing stacks, box vents, and nearby flashing." }
    ) `
    -SiloLinksHtml '<a href="/roof-leak-repair-amarillo/" style="color:#EA580C;font-weight:700;">Roof Leak Repair Hub</a> &bull; <a href="/chimney-skylight-flashing-repair/" style="color:#0B2545;">Chimney &amp; Skylight Flashing</a> &bull; <a href="/emergency-roof-repair/active-roof-leak-repair/" style="color:#0B2545;">Same-Day Active Leak Repair</a>' `
    -ServiceSelectDefault 'Pipe Boot & Vent Repair'

[System.IO.File]::WriteAllText("$outDir\wave2_p8.json", $p8, [System.Text.Encoding]::UTF8)

# =========================================================
# P9: /dumas-tx-roofing/
# =========================================================
$p9 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/about-us/" style="color:#93C5FD;text-decoration:none;">Service Areas</a> &rsaquo; Dumas, TX (79029)' `
    -BadgeText 'MOORE COUNTY &bull; ZIP 79029' `
    -H1Text 'Roofing Contractor in Dumas, TX (79029): Storm, Metal &amp; TPO' `
    -HeroSub 'Connect with local Panhandle roofers serving Dumas and Moore County (79029) along US-287/US-87 for Class 4 shingles, 24-ga steel roofs, and commercial TPO.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_dumas_metal_roof.jpg' `
    -HeroAlt 'Commercial steel shop and residential ranch roof in Dumas Texas 79029' `
    -BlufHeading 'What Roofing Systems Perform Best in Dumas, TX (79029)?' `
    -BlufBody 'Homes and commercial buildings in Dumas and Moore County (79029) face severe northern Panhandle wind shear and hailstorms. UL 2218 Class 4 SBS-modified shingles (eligible for TDI-542 insurance credits), 24-gauge standing seam/R-panel metal, and 60/80-mil TPO flat systems provide the strongest long-term protection.' `
    -TableHeading 'Dumas, TX (79029) Residential &amp; Commercial Roofing Guide' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Property Type in Dumas</th><th style="padding:12px;">Recommended System</th><th style="padding:12px;">Key Moore County Advantage</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Residential Homes (79029)</td><td style="padding:12px;">UL 2218 Class 4 SBS Shingles</td><td style="padding:12px;">130 mph wind rating + 15%-25% TDI-542 credit</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Ranch &amp; Ag Shops</td><td style="padding:12px;">24/26-Ga PBR Metal</td><td style="padding:12px;">Resists open-plains wind uplift &amp; hail</td></tr><tr><td style="padding:12px;font-weight:700;">US-287 Commercial Buildings</td><td style="padding:12px;">60/80-Mil TPO or Silicone</td><td style="padding:12px;">Heat-welded seams + UV cooling</td></tr></tbody></table>' `
    -BodyHeading 'Fast Dispatch Up US-287 to Moore County' `
    -BodyHtml '<p>Just 45 minutes north of Amarillo up US-287, Dumas properties experience intense open-plains hail and straight-line winds. Whether you need emergency tarping after a Moore County storm, a free 21-point pre-claim photo audit, or a commercial warehouse roof inspection, local crews respond fast.</p>' `
    -Faqs @(
        @{ q="Do you offer free hail inspections in Dumas, TX 79029?"; a="Yes, free 21-point photographic roof inspections are available across Dumas and Moore County before you contact your insurance carrier." },
        @{ q="Can Dumas homeowners get TDI-542 discounts on Class 4 shingles?"; a="Yes, Texas Department of Insurance Form TDI-542 applies statewide across Moore County when upgrading to certified UL 2218 Class 4 impact shingles." },
        @{ q="Do crews handle commercial flat and metal roofs in Dumas?"; a="Yes, including 60/80-mil TPO membranes, silicone coatings, and 24/26-gauge metal buildings." }
    ) `
    -SiloLinksHtml '<a href="/residential-roofing/class-4-impact-shingles/" style="color:#EA580C;font-weight:700;">Class 4 Shingles</a> &bull; <a href="/residential-roofing/metal-roofing/" style="color:#0B2545;">Metal Roofing</a> &bull; <a href="/commercial-roofing/tpo-flat-roofing/" style="color:#0B2545;">Commercial TPO</a> &bull; <a href="/pampa-tx-roofing/" style="color:#0B2545;">Pampa TX Roofing</a>' `
    -ServiceSelectDefault 'Dumas TX Roofing'

[System.IO.File]::WriteAllText("$outDir\wave2_p9.json", $p9, [System.Text.Encoding]::UTF8)

# =========================================================
# P10: /southwest-amarillo-roofing/
# =========================================================
$p10 = New-Wave2PageLayout `
    -BreadcrumbHtml '<a href="/" style="color:#93C5FD;text-decoration:none;">Home</a> &rsaquo; <a href="/about-us/" style="color:#93C5FD;text-decoration:none;">Service Areas</a> &rsaquo; Southwest Amarillo' `
    -BadgeText 'WOLFLIN &bull; SLEEPY HOLLOW &bull; THE COLONIES &bull; PUCKETT' `
    -H1Text 'Roofing Contractor in Southwest Amarillo, TX (79109, 79119, 79121)' `
    -HeroSub 'Tailored Class 4 designer shingles, steep-pitch flashing repairs, and free 21-point hail audits for Wolflin, Sleepy Hollow, Puckett, and The Colonies.' `
    -HeroImg 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_southwest_amarillo_roof_v2.jpg' `
    -HeroAlt 'New dark charcoal architectural shingle roof on a Southwest Amarillo TX brick home' `
    -BlufHeading 'Why Do Southwest Amarillo Neighborhoods Require Specialized Roofing?' `
    -BlufBody 'Southwest Amarillo neighborhoods (79106, 79109, 79119, 79121) sit directly in the Soncy/Bell hail corridor and feature steep-pitch hip roofs, brick chimney saddles, and HOA-approved Class 4 designer shingles. Proper step flashing and TDI-542 Class 4 upgrades protect home value and lower premiums.' `
    -TableHeading 'Southwest Amarillo Neighborhood Roofing Specs' `
    -TableHtml '<table style="width:100%;border-collapse:collapse;font-size:14.5px;text-align:left;"><thead><tr style="background:#0B2545;color:#FFFFFF;"><th style="padding:12px;">Neighborhood / ZIP</th><th style="padding:12px;">Common Roof Needs</th><th style="padding:12px;">Recommended Upgrade</th></tr></thead><tbody><tr style="border-bottom:1px solid #E2E8F0;"><td style="padding:12px;font-weight:700;">Wolflin &amp; Bivins (79106, 79109)</td><td style="padding:12px;">Steep pitches, brick chimneys, valleys</td><td style="padding:12px;">26-ga step flashing + Class 4 designer shingles</td></tr><tr style="border-bottom:1px solid #E2E8F0;background:#F8FAFC;"><td style="padding:12px;font-weight:700;">Sleepy Hollow &amp; Puckett (79109, 79121)</td><td style="padding:12px;">Hail bruising &amp; ridge vent heat wear</td><td style="padding:12px;">UL 2218 Class 4 SBS + balanced ridge exhaust</td></tr><tr><td style="padding:12px;font-weight:700;">The Colonies &amp; Heritage Hills (79119)</td><td style="padding:12px;">HOA color specs &amp; 6&quot; gutter runoff</td><td style="padding:12px;">Class 4 architectural + 6&quot; 0.032-ga gutters</td></tr></tbody></table>' `
    -BodyHeading 'Local Hail-Corridor Protection Without High-Pressure Sales' `
    -BodyHtml '<p>After spring storms sweep across Soncy Road and Bell Street, out-of-town storm chasers flood Southwest Amarillo. Our local referral network connects you with established Panhandle crews who respect HOA guidelines, follow Texas HB 2102 deductible laws, and deliver clean 21-point photo reports.</p>' `
    -Faqs @(
        @{ q="Do you match HOA shingle color requirements in The Colonies?"; a="Yes, UL 2218 Class 4 architectural shingles are available in all standard HOA-approved charcoal, weathered wood, and slate tones." },
        @{ q="Are 6-inch gutters worth it on Southwest Amarillo brick homes?"; a="Yes—upgrading to 6-inch 0.032-gauge seamless gutters with 3x4 downspouts prevents roof runoff from pooling against expansive Panhandle clay slabs." },
        @{ q="How fast can an inspector check my home in 79109 or 79119?"; a="Same-day or next-day 21-point inspections are available across all Southwest Amarillo ZIP codes." }
    ) `
    -SiloLinksHtml '<a href="/residential-roofing/class-4-impact-shingles/" style="color:#EA580C;font-weight:700;">Class 4 Shingles</a> &bull; <a href="/chimney-skylight-flashing-repair/" style="color:#0B2545;">Chimney Flashing Repair</a> &bull; <a href="/gutter-installation/6-inch-seamless-gutters/" style="color:#0B2545;">6-Inch Seamless Gutters</a> &bull; <a href="/bushland-tx-roofing/" style="color:#0B2545;">Bushland TX</a>' `
    -ServiceSelectDefault 'Southwest Amarillo Roofing'

[System.IO.File]::WriteAllText("$outDir\wave2_p10.json", $p10, [System.Text.Encoding]::UTF8)

Write-Output "BUILT WAVE 2 PAGES 6-10"
