# v2_elementor_lib.ps1
# Shared Elementor Flexbox Container & Premium UI Component Library for Amarillo V2 Rebuild
# 100% Free-Elementor compatible, Ultra-Lightweight DOM, Zero CLS, Mode B Compliant

function New-ElId {
    return [System.Guid]::NewGuid().ToString('N').Substring(0, 7)
}

function New-Container($elements, $bgColor = "", $padTop = "56", $padBottom = "56", $boxed = $true, $direction = "column", $gap = "16") {
    $settings = @{
        flex_direction = $direction
        flex_gap = @{ unit = "px"; size = [int]$gap; column = "$gap"; row = "$gap" }
        padding = @{ unit = "px"; top = "$padTop"; right = "24"; bottom = "$padBottom"; left = "24"; isLinked = $false }
        padding_mobile = @{ unit = "px"; top = "36"; right = "16"; bottom = "36"; left = "16"; isLinked = $false }
    }
    if ($boxed) {
        $settings.content_width = "boxed"
        $settings.boxed_width = @{ unit = "px"; size = 1180 }
    } else {
        $settings.content_width = "full"
    }
    if ($bgColor -ne "") {
        $settings.background_background = "classic"
        $settings.background_color = $bgColor
    }
    return @{
        id = New-ElId
        elType = "container"
        isInner = $false
        settings = $settings
        elements = @($elements)
    }
}

function New-InnerContainer($elements, $widthPct = 100, $direction = "column", $bgColor = "", $radius = "12", $pad = "24") {
    $settings = @{
        flex_direction = $direction
        width = @{ unit = "%"; size = $widthPct }
        width_mobile = @{ unit = "%"; size = 100 }
        padding = @{ unit = "px"; top = "$pad"; right = "$pad"; bottom = "$pad"; left = "$pad"; isLinked = $true }
    }
    if ($bgColor -ne "") {
        $settings.background_background = "classic"
        $settings.background_color = $bgColor
    }
    if ($radius -ne "0") {
        $settings.border_radius = @{ unit = "px"; top = "$radius"; right = "$radius"; bottom = "$radius"; left = "$radius"; isLinked = $true }
    }
    return @{
        id = New-ElId
        elType = "container"
        isInner = $true
        settings = $settings
        elements = @($elements)
    }
}

function New-Heading($title, $tag = "h2", $color = "#0B2545", $align = "left", $sizePx = 32, $mobileSizePx = 24) {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "heading"
        settings = @{
            title = $title
            header_size = $tag
            align = $align
            title_color = $color
            typography_typography = "custom"
            typography_font_family = "Inter"
            typography_font_size = @{ unit = "px"; size = $sizePx }
            typography_font_size_mobile = @{ unit = "px"; size = $mobileSizePx }
            typography_font_weight = "800"
            typography_line_height = @{ unit = "em"; size = 1.25 }
        }
        elements = @()
    }
}

function New-Html($html) {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "html"
        settings = @{
            html = $html
        }
        elements = @()
    }
}

function New-Text($editorHtml) {
    return @{
        id = New-ElId
        elType = "widget"
        widgetType = "text-editor"
        settings = @{
            editor = $editorHtml
        }
        elements = @()
    }
}

function New-TrustStripHtml($items) {
    # Expects array of @{ title="..."; sub="..." }
    $cards = ""
    foreach ($it in $items) {
        $cards += @"
<div style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:16px 14px;display:flex;align-items:flex-start;gap:10px;box-shadow:0 2px 8px rgba(11,37,69,0.04);">
  <span style="display:inline-flex;align-items:center;justify-content:center;min-width:24px;height:24px;border-radius:50%;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:13px;margin-top:2px;">&#10003;</span>
  <div>
    <div style="font-weight:700;color:#0B2545;font-size:14px;line-height:1.3;margin-bottom:3px;">$($it.title)</div>
    <div style="color:#475569;font-size:13px;line-height:1.4;">$($it.sub)</div>
  </div>
</div>
"@
    }
    $cols = $items.Count
    return @"
<div class="arc-trust-grid" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:14px;width:100%;max-width:1180px;margin:0 auto;">
$cards
</div>
"@
}

function New-QuickQuoteBarHtml($headingText, $subtext, $areaPlaceholder = "Neighborhood or ZIP (e.g. 79106)") {
    return @"
<div id="quick-quote" style="background:#0F2D52;border:1px solid #1E4976;border-radius:14px;padding:22px 24px;box-shadow:0 10px 30px rgba(11,37,69,0.18);max-width:1180px;margin:0 auto;">
  <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-bottom:14px;">
    <div style="color:#FFFFFF;font-size:18px;font-weight:700;">$headingText</div>
    <div style="color:#CBD5E1;font-size:13px;">$subtext</div>
  </div>
  <form class="arc-lead-form" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;align-items:center;">
    <input type="text" name="lead_name" placeholder="Your Name*" required style="padding:12px 14px;border-radius:8px;border:1px solid #334155;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="tel" name="lead_phone" placeholder="Phone Number*" required style="padding:12px 14px;border-radius:8px;border:1px solid #334155;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <input type="text" name="lead_area" placeholder="$areaPlaceholder" required style="padding:12px 14px;border-radius:8px;border:1px solid #334155;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
    <select name="lead_service" style="padding:12px 14px;border-radius:8px;border:1px solid #334155;background:#FFFFFF;color:#0F172A;font-size:14px;width:100%;box-sizing:border-box;">
      <option value="24/7 Emergency Leak / Tarp">24/7 Emergency Leak / Tarp</option>
      <option value="Hail / Storm Inspection">Free 21-Point Hail Inspection</option>
      <option value="Residential Roof Replacement">Residential Roof Replacement</option>
      <option value="Commercial / Flat Roof">Commercial / TPO Roof</option>
      <option value="Seamless Gutters / Siding">Seamless Gutters / Siding</option>
    </select>
    <button type="submit" style="padding:13px 18px;border-radius:8px;border:none;background:#EA580C;color:#FFFFFF;font-weight:700;font-size:15px;cursor:pointer;width:100%;transition:background 0.2s;">Call Me Back &rarr;</button>
  </form>
  <div class="arc-form-status" style="display:none;margin-top:12px;padding:10px 14px;border-radius:8px;font-size:14px;font-weight:600;"></div>
</div>
"@
}

function New-FaqAccordionHtml($faqs) {
    # Expects array of @{ q="..."; a="..." }
    $itemsHtml = ""
    foreach ($f in $faqs) {
        $itemsHtml += @"
<details style="background:#FFFFFF;border:1px solid #E2E8F0;border-left:4px solid #023E8A;border-radius:10px;margin-bottom:12px;padding:16px 20px;box-shadow:0 2px 6px rgba(11,37,69,0.03);">
  <summary style="font-weight:700;font-size:16px;color:#0B2545;cursor:pointer;list-style:none;display:flex;justify-content:space-between;align-items:center;gap:12px;">
    <span>$($f.q)</span>
    <span style="color:#EA580C;font-size:20px;font-weight:700;line-height:1;">+</span>
  </summary>
  <div style="margin-top:12px;padding-top:12px;border-top:1px solid #F1F5F9;color:#334155;font-size:15px;line-height:1.7;">$($f.a)</div>
</details>
"@
    }
    return "<div style='max-width:1180px;margin:0 auto;'>$itemsHtml</div>"
}

function New-DisclaimerHtml($cityLabel = "Amarillo and the Texas Panhandle") {
    return @"
<p style="text-align:center;color:#94A3B8;font-size:13px;max-width:920px;margin:24px auto 0 auto;line-height:1.6;">
Disclaimer: Amarillo Roofing Contractor is an independent local referral and information platform connecting residential and commercial property owners with qualified, licensed, and insured roofing professionals serving $cityLabel. All inspections, written estimates, contracts, and roofing warranties are provided directly by independent local contractor partners.
</p>
"@
}
