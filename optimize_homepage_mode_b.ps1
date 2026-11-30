# optimize_homepage_mode_b.ps1
# Loads home_elementor_data_live.json, applies Mode B / Rank & Rent compliance,
# removes unverified claims, converts fake testimonials into Service Standards pillars,
# cleans up corrupted characters, adds the disclaimer, and saves to home_elementor_data_optimized.json.

$jsonPath = "e:\Documents\Downloads\Amarillo\home_elementor_data_live.json"
$outPath = "e:\Documents\Downloads\Amarillo\home_elementor_data_optimized.json"

$json = Get-Content $jsonPath -Raw | ConvertFrom-Json

function Set-Prop($obj, $prop, $val) {
    if ($obj.PSObject.Properties[$prop]) {
        $obj.$prop = $val
    } else {
        $obj | Add-Member -MemberType NoteProperty -Name $prop -Value $val -Force
    }
}

function Walk-And-Update($node) {
    if ($node.id) {
        switch ($node.id) {
            # --- 1. HERO SECTION (Under H1) ---
            "47e1aa5" {
                $heroHtml = @'
<p style="color: #f1f5f9; font-size: 1.05rem; line-height: 1.7; margin-bottom: 18px;">Looking for dependable roofing services in Amarillo, TX? We connect residential and commercial property owners with trusted, experienced local roofing professionals throughout Potter and Randall Counties. From emergency hail damage repairs along I-40 to complete Class 4 impact-resistant roof replacements, get quality craftsmanship engineered for Texas High Plains weather.</p>
<div style="display: flex; flex-direction: column; gap: 8px; margin: 15px 0 25px 0; font-size: 0.95rem; color: #ffffff;">
<div>&#10003; <strong>Local Panhandle Network:</strong> Serving Amarillo, Canyon, Bushland &amp; surrounding communities</div>
<div>&#10003; <strong>High-Performance Systems:</strong> Owens Corning, GAF &amp; Standing Seam Metal options</div>
<div>&#10003; <strong>Texas HB 2102 Compliant:</strong> Legal &amp; transparent claim guidance with zero deductible rebates</div>
<div>&#10003; <strong>100% Free Assessments:</strong> Comprehensive 21-point photographic roof inspections</div>
</div>
'@
                Set-Prop $node.settings "editor" $heroHtml
                Write-Output "[UPDATE] Hero Text widget (47e1aa5) updated with trust badges."
            }

            # --- 2. SECTION 1 (Standards Overview) ---
            "0e0b7fb" {
                Set-Prop $node.settings "title" "OUR CORE STANDARDS"
                Write-Output "[UPDATE] Subheading (0e0b7fb) -> OUR CORE STANDARDS"
            }
            "9ebfcfe" {
                Set-Prop $node.settings "title" "Why Amarillo Property Owners Trust Our Network"
                Write-Output "[UPDATE] Main Heading (9ebfcfe) -> Why Amarillo Property Owners Trust Our Network"
            }
            "922d88b" {
                $sec1Html = '<p>We connect homeowners and commercial property managers across Amarillo and the Texas Panhandle with vetted, insured, and experienced local roofing contractors for honest assessments, quality roof replacements, and prompt storm restoration.</p>'
                Set-Prop $node.settings "editor" $sec1Html
                Write-Output "[UPDATE] Sec 1 Text (922d88b) updated."
            }

            # --- 3. SECTION 2 (Three Service Standards Pillars) ---
            # Pillar 1
            "c2079b8" {
                Set-Prop $node.settings "title" '“Prompt Emergency Storm Response: When high Panhandle winds or heavy hail strike, rapid leak triage and waterproof tarping prevent costly interior drywall and attic structural damage.”'
                Write-Output "[UPDATE] Pillar 1 Description (c2079b8) updated."
            }
            "ef626f4" {
                Set-Prop $node.settings "title" "Rapid Emergency Dispatch"
                Write-Output "[UPDATE] Pillar 1 Title (ef626f4) -> Rapid Emergency Dispatch"
            }
            "f77122a" {
                Set-Prop $node.settings "editor" "<p>Potter &amp; Randall Counties &bull; Priority Storm Triage</p>"
                Write-Output "[UPDATE] Pillar 1 Subtext (f77122a) updated."
            }

            # Pillar 2
            "a34cabd" {
                Set-Prop $node.settings "title" '“Texas HB 2102 Legal Compliance: Transparent, itemized repair estimates and proper deductible documentation directly to your insurance carrier with zero deceptive deductible waivers.”'
                Write-Output "[UPDATE] Pillar 2 Description (a34cabd) updated."
            }
            "e56ad14" {
                Set-Prop $node.settings "title" "Statutory &amp; Ethical Integrity"
                Write-Output "[UPDATE] Pillar 2 Title (e56ad14) -> Statutory & Ethical Integrity"
            }
            "765a4da" {
                Set-Prop $node.settings "editor" "<p>Texas State Compliance &bull; Deductible Transparency</p>"
                Write-Output "[UPDATE] Pillar 2 Subtext (765a4da) updated."
            }

            # Pillar 3
            "5607d58" {
                Set-Prop $node.settings "title" '“High-Performance Engineering: Vetted installations using UL 2218 Class 4 impact-resistant shingles and heavy-gauge standing seam metal engineered for 130+ mph winds.”'
                Write-Output "[UPDATE] Pillar 3 Description (5607d58) updated."
            }
            "a922a9f" {
                Set-Prop $node.settings "title" "Storm-Resistant Roofing Systems"
                Write-Output "[UPDATE] Pillar 3 Title (a922a9f) -> Storm-Resistant Roofing Systems"
            }
            "76481a7" {
                Set-Prop $node.settings "editor" "<p>UL 2218 Class 4 Tested &bull; High-Wind Uplift Ratings</p>"
                Write-Output "[UPDATE] Pillar 3 Subtext (76481a7) updated."
            }

            # --- 4. SECTION 4 (About text) ---
            "9d9610a" {
                $sec4Html = '<p>When you hire a qualified local contractor, you get more than labor.</p><p>You get proven regional experience built for Texas High Plains weather. Learn <a href="https://amarilloroofingcontractor.com/about-us/">more about our Amarillo roofing referral network</a> and dedicated service standards.</p><p>In the Texas Panhandle, local experience matters.</p>'
                Set-Prop $node.settings "editor" $sec4Html
                Write-Output "[UPDATE] Sec 4 Text (9d9610a) updated."
            }

            # --- 5. SECTION 5 (Process Steps) ---
            "150a9cd" {
                Set-Prop $node.settings "title_text" "Step 1: On-Site Assessment"
                Set-Prop $node.settings "description_text" "We coordinate full system assessments.<br><br>Assessments cover:<br>&bull; Visible hail &amp; wind damage<br>&bull; Hidden shingle mat fractures<br>&bull; Flashing &amp; structural integrity"
                Write-Output "[UPDATE] Step 1 (150a9cd) updated."
            }
            "dce8a1f" {
                Set-Prop $node.settings "title_text" "Step 2: Clear Plan &amp; Scope"
                Set-Prop $node.settings "description_text" "You receive an itemized written estimate.<br><br>Local specialists explain:<br>&bull; Exact scope of required repairs<br>&bull; Material options &amp; insurance guidance"
                Write-Output "[UPDATE] Step 2 (dce8a1f) updated."
            }
            "931b3f4" {
                Set-Prop $node.settings "title_text" "Step 3: Quality Installation"
                Set-Prop $node.settings "description_text" "Contractor crews complete the project using:<br>&bull; High-wind rated materials<br>&bull; Manufacturer-approved fastening techniques"
                Write-Output "[UPDATE] Step 3 (931b3f4) updated."
            }
            "006a064" {
                Set-Prop $node.settings "title_text" "Step 4: Final Walkthrough"
                Set-Prop $node.settings "description_text" "Experienced managers inspect the completed roof.<br>&bull; Thorough magnetic clean-up on site<br>&bull; Your property is left fully secure."
                Write-Output "[UPDATE] Step 4 (006a064) updated."
            }

            # --- 6. SECTION 7 (Common Problems) ---
            "f1f0405" {
                Set-Prop $node.settings "description_text" "Incorrect installation leads to premature failure.<br><br>Common contractor errors include:<br>&bull; Incorrect nail placement &amp; high-nailing<br>&bull; Inadequate thermal seal strip bonding<br>&bull; Improper valley &amp; step flashing"
                Write-Output "[UPDATE] Poor Installation (f1f0405) updated."
            }
            "a2d600d" {
                Set-Prop $node.settings "description_text" "Water intrusion introduces trapped moisture beneath your roof.<br><br>It compromises:<br>&bull; Attic thermal insulation efficiency<br>&bull; Rafters, decking &amp; structural wood framing<br>&bull; Interior drywall, promoting toxic mold growth."
                Write-Output "[UPDATE] Water Intrusion (a2d600d) updated."
            }

            # --- 7. SECTION 9, 11, 12, 13 (Services) ---
            "b269b65" {
                $resHtml = '<p>Protect your home with premium architectural shingles, standing seam metal roofing, and comprehensive <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roof replacement in Amarillo</a>. Connect with experienced local crews installing high-performance roofing systems engineered to withstand 130 mph Texas Panhandle winds and severe hail impacts.</p>'
                Set-Prop $node.settings "editor" $resHtml
                Write-Output "[UPDATE] Residential Text (b269b65) updated."
            }
            "eaaf5b4" {
                $stormHtml = '<p>Rapid emergency response, waterproof tarping, and 21-point photographic insurance documentation. Our local network connects you with vetted specialists providing dedicated <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair in Amarillo</a> in strict compliance with Texas House Bill 2102.</p>'
                Set-Prop $node.settings "editor" $stormHtml
                Write-Output "[UPDATE] Storm Damage Text (eaaf5b4) updated."
            }
            "2b288bc" {
                $gutterHtml = '<p>Prevent foundation soil shifting and perimeter basement erosion with custom 5-inch and 6-inch seamless aluminum systems. Explore precision <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter installation in Amarillo</a> built for high-volume storm runoff.</p>'
                Set-Prop $node.settings "editor" $gutterHtml
                Write-Output "[UPDATE] Gutter Text (2b288bc) updated."
            }
            "8c404e8" {
                $sidingHtml = '<p>Shield your building envelope against driving rain and windblown debris. Access premium James Hardie fiber cement, vinyl, and metal <a href="https://amarilloroofingcontractor.com/siding/">exterior siding installation in Amarillo</a> with superior thermal insulation and curb appeal.</p>'
                Set-Prop $node.settings "editor" $sidingHtml
                Write-Output "[UPDATE] Siding Text (8c404e8) updated."
            }

            # --- 8. SECTION 14 (Areas Served) ---
            "c847849" {
                $areasHtml = @'
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Amarillo Roofing Contractor connects property owners with on-site inspections, emergency repairs, and full replacements across the greater Texas Panhandle region:</p>
<ul style="font-size: 1.05rem; line-height: 1.8; color: #334155;">
  <li><strong>Amarillo Metro (Potter &amp; Randall Counties):</strong> Comprehensive service across Wolflin, Puckett, Olsen Park, Sleepy Hollow, The Colonies, City Lake, Downtown Amarillo, and the Loop 335 / I-40 corridors.</li>
  <li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/"><strong>Canyon, TX Roofing Services:</strong></a> University corridors, custom rural properties, and suburban homes across Randall County.</li>
  <li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/"><strong>Bushland, TX Roofing Services:</strong></a> Large acreage homes, ranches, and equestrian workshops along historic Route 66 and I-40 West.</li>
  <li><a href="https://amarilloroofingcontractor.com/hereford-tx/"><strong>Hereford, TX Roofing Services:</strong></a> Residential and agricultural roofing systems across Deaf Smith County.</li>
  <li><a href="https://amarilloroofingcontractor.com/borger-tx-roofing/"><strong>Borger, TX Roofing Services:</strong></a> Industrial, commercial, and residential roofing across Hutchinson County.</li>
</ul>
<p style="font-size: 1.05rem; line-height: 1.8; color: #334155;">Local presence ensures dispatched repair crews mobilize quickly after severe weather strikes, providing rapid emergency tarping and dependable project execution.</p>
'@
                Set-Prop $node.settings "editor" $areasHtml
                Write-Output "[UPDATE] Areas Served Text (c847849) updated."
            }

            # --- 9. SECTION 19 (FAQ 5) ---
            "ad68f7e" {
                $faq5Html = '<p>Yes. Amarillo Roofing Contractor connects property owners with 100% free, obligation-free on-site photographic roof and attic inspections. Dispatched local professionals deliver comprehensive photo reports, line-item scope assessments, and adjuster walk-through support in strict compliance with Texas House Bill 2102, ensuring property owners receive fair insurance claim coverage without illegal deductible rebates.</p>'
                Set-Prop $node.settings "editor" $faq5Html
                Write-Output "[UPDATE] FAQ 5 Text (ad68f7e) updated."
            }
        }
    }

    # Add Disclaimer to Section 19's inner container
    if ($node.id -eq "401c638") {
        # Check if disclaimer already appended
        $alreadyAdded = $false
        foreach ($sub in $node.elements) {
            if ($sub.id -eq "home-leadgen-disclaimer") {
                $alreadyAdded = $true
            }
        }
        if (-not $alreadyAdded) {
            $disclaimerWidget = @{
                id = "home-leadgen-disclaimer"
                elType = "widget"
                widgetType = "text-editor"
                settings = @{
                    editor = '<p style="text-align: center; color: #64748b; font-size: 0.85rem; max-width: 900px; margin: 40px auto 0 auto; line-height: 1.6; border-top: 1px solid #cbd5e1; padding-top: 25px;">Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing contractors in Amarillo and the surrounding Texas Panhandle. All roofing inspections, estimates, contracts, and services are performed independently by local contractor partners.</p>'
                    align = "center"
                }
                elements = @()
            }
            $node.elements = @($node.elements) + @($disclaimerWidget)
            Write-Output "[UPDATE] Appended Disclaimer widget to Container 401c638."
        }
    }

    if ($node.elements) {
        foreach ($child in $node.elements) {
            Walk-And-Update $child
        }
    }
}

foreach ($sec in $json) {
    Walk-And-Update $sec
}

$jsonStr = $json | ConvertTo-Json -Depth 12

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($outPath, $jsonStr, $utf8NoBom)
Write-Output "Successfully saved optimized JSON to $outPath (Size: $($jsonStr.Length) chars)"
