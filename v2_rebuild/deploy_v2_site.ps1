# deploy_v2_site.ps1
# Complete Automated Deployment Script for Amarillo V2 Rebuild on Hostinger WordPress

if (-not $WpUser) { $WpUser = "admin" }
if (-not $WpAppPass) {
    Write-Error "Please set `$WpUser and `$WpAppPass before running."
    return
}

$baseUrl = "https://amarilloroofingcontractor.com"
$auth = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$headers = @{ Authorization = "Basic $auth" }
$v2Dir = "e:\Documents\Downloads\Amarillo\v2_rebuild"

# 1. Verify Auth & Clean Up Default Hello World / Sample Page
Write-Output "=== 1. Verifying WordPress Auth & Cleaning Starter Posts ==="
$me = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/users/me" -Headers $headers
Write-Output "Authenticated as: $($me.name) (ID: $($me.id))"

try {
    $hello = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/posts?slug=hello-world&status=any" -Headers $headers
    if ($hello.Count -gt 0) {
        Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/posts/$($hello[0].id)?force=true" -Method Delete -Headers $headers | Out-Null
        Write-Output "  Deleted default Hello World post."
    }
} catch {}
try {
    $sample = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=sample-page&status=any" -Headers $headers
    if ($sample.Count -gt 0) {
        Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$($sample[0].id)?force=true" -Method Delete -Headers $headers | Out-Null
        Write-Output "  Deleted default Sample Page."
    }
} catch {}

# 2. Upload 8 Optimized Images (reuse if already uploaded by filename)
Write-Output "`n=== 2. Uploading Optimized Images to WP Media Library ==="
$existingMedia = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/media?per_page=50" -Headers $headers
$imgFiles = @(
    @{ key = "{{IMG_HERO}}"; file = "amarillo-roofing-hero.jpg"; alt = "New Class 4 dark charcoal architectural shingle roof on a brick ranch home in Amarillo, Texas at sunset" }
    @{ key = "{{IMG_EMERGENCY}}"; file = "emergency-roof-tarping-amarillo.jpg"; alt = "Emergency blue waterproof storm tarp protecting a residential roof in Amarillo TX" }
    @{ key = "{{IMG_HAIL}}"; file = "hail-damage-roof-inspection-amarillo.jpg"; alt = "Roofing inspector documenting hail damage test square on asphalt shingles in Amarillo TX" }
    @{ key = "{{IMG_TPO}}"; file = "commercial-tpo-flat-roofing-amarillo.jpg"; alt = "White heat-welded commercial TPO flat roof on a warehouse in Amarillo TX" }
    @{ key = "{{IMG_SHINGLES}}"; file = "class-4-impact-shingles-amarillo.jpg"; alt = "UL 2218 Class 4 impact-resistant architectural shingles in Amarillo TX" }
    @{ key = "{{IMG_GUTTERS}}"; file = "seamless-gutters-siding-amarillo.jpg"; alt = "Custom 6-inch seamless aluminum gutters and fiber-cement siding on an Amarillo home" }
    @{ key = "{{IMG_METAL}}"; file = "standing-seam-metal-roof-panhandle.jpg"; alt = "24-gauge charcoal standing seam metal roof on a West Texas Panhandle ranch home" }
    @{ key = "{{IMG_CRAFT}}"; file = "amarillo-roof-underlayment-craftsmanship.jpg"; alt = "Roofers installing breathable synthetic underlayment and metal drip edge in Amarillo TX" }
)

$imgUrls = @{}
foreach ($img in $imgFiles) {
    $slugMatch = $img.file -replace '\.jpg$', ''
    $foundMedia = $existingMedia | Where-Object { $_.slug -eq $slugMatch -or $_.source_url -like "*$slugMatch*" } | Select-Object -First 1
    if ($foundMedia) {
        $imgUrls[$img.key] = $foundMedia.source_url
        Write-Output "  Reusing existing $($img.file) -> $($foundMedia.source_url)"
        continue
    }
    $path = Join-Path "$v2Dir\images_optimized" $img.file
    $bytes = [System.IO.File]::ReadAllBytes($path)
    $upHeaders = @{
        Authorization = "Basic $auth"
        "Content-Disposition" = "attachment; filename=$($img.file)"
        "Content-Type" = "image/jpeg"
    }
    $media = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/media" -Method Post -Headers $upHeaders -Body $bytes
    $altBody = @{ alt_text = $img.alt } | ConvertTo-Json
    Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/media/$($media.id)" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $altBody | Out-Null
    $imgUrls[$img.key] = $media.source_url
    Write-Output "  Uploaded $($img.file) -> $($media.source_url) (ID: $($media.id))"
}

# 3. Install or Update Master Snippet & Temp Deploy Receiver
Write-Output "`n=== 3. Registering V2 Master Snippet & Deploy Receiver ==="
$masterPhp = Get-Content "$v2Dir\v2_master_snippets.php" -Raw
$masterPhp = $masterPhp -replace '^<\?php\s*', ''
$existingSnips = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets" -Headers $headers
$masterName = "Amarillo V2 Master Engine (Header, Footer, Schema, Meta, CRO)"
$foundMaster = $existingSnips | Where-Object { $_.name -eq $masterName } | Select-Object -First 1
$snipBody = @{ name = $masterName; code = $masterPhp; active = $true } | ConvertTo-Json
if ($foundMaster) {
    $masterSnip = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/$($foundMaster.id)" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $snipBody
    Write-Output "  Updated Master Snippet (ID: $($masterSnip.id))"
} else {
    $masterSnip = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $snipBody
    Write-Output "  Created Master Snippet (ID: $($masterSnip.id))"
}

$receiverCode = @'
add_action('init', function() {
    if (isset($_GET['arc_v2_chunk'])) {
        $post_id = intval($_GET['post_id'] ?? 0);
        if (!$post_id) wp_send_json_error('Missing post_id');
        $f = WP_CONTENT_DIR . "/arc_v2_{$post_id}.json";
        if (isset($_GET['reset']) && file_exists($f)) unlink($f);
        file_put_contents($f, file_get_contents('php://input'), FILE_APPEND);
        wp_send_json_success(['size' => filesize($f)]);
        exit;
    }
    if (isset($_GET['arc_v2_apply'])) {
        $post_id = intval($_GET['post_id'] ?? 0);
        $is_home = intval($_GET['is_home'] ?? 0);
        $f = WP_CONTENT_DIR . "/arc_v2_{$post_id}.json";
        if (!file_exists($f)) wp_send_json_error('Chunk file missing');
        $raw = preg_replace('/^\xEF\xBB\xBF/', '', file_get_contents($f));
        $decoded = json_decode($raw, true);
        if (!$decoded) wp_send_json_error('JSON error: ' . json_last_error_msg());

        update_post_meta($post_id, '_elementor_data', wp_slash(wp_json_encode($decoded)));
        update_post_meta($post_id, '_elementor_edit_mode', 'builder');
        update_post_meta($post_id, '_elementor_template_type', 'wp-page');
        update_post_meta($post_id, '_wp_page_template', 'elementor_header_footer');
        if (defined('ELEMENTOR_VERSION')) update_post_meta($post_id, '_elementor_version', ELEMENTOR_VERSION);

        global $wpdb;
        $wpdb->query($wpdb->prepare("DELETE FROM {$wpdb->posts} WHERE post_parent = %d AND post_type = 'revision'", $post_id));
        delete_post_meta($post_id, '_elementor_element_cache');

        if ($is_home) {
            update_option('show_on_front', 'page');
            update_option('page_on_front', $post_id);
            update_option('permalink_structure', '/%year%/%monthnum%/%day%/%postname%/');
            flush_rewrite_rules();
        }
        if (class_exists('\Elementor\Plugin')) {
            \Elementor\Plugin::$instance->files_manager->clear_cache();
            $css = \Elementor\Core\Files\CSS\Post::create($post_id);
            if ($css) $css->update();
        }
        if (defined('LSCWP_V')) do_action('litespeed_purge_all');
        @unlink($f);
        wp_send_json_success(['post_id' => $post_id, 'sections' => count($decoded)]);
        exit;
    }
});
'@
$recBody = @{ name = "ARC V2 Chunk Deployer (Temp)"; code = $receiverCode; active = $true } | ConvertTo-Json
$recSnip = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $recBody
Write-Output "  Temp Deployer Snippet active (ID: $($recSnip.id))"

# 4. Create & Deploy All 14 Pages & Flagship Blog Post
$deployMap = @(
    @{ file = "home_v2_template.json"; type = "pages"; slug = "home"; title = "Roofing Contractor in Amarillo, TX: Trusted Roof Repair & Replacement"; isHome = 1 }
    @{ file = "service_emergency.json"; type = "pages"; slug = "emergency-roof-repair"; title = "24/7 Emergency Roof Repair & Tarping in Amarillo, TX"; isHome = 0 }
    @{ file = "service_residential.json"; type = "pages"; slug = "residential-roofing"; title = "Residential Roofing & Roof Replacement in Amarillo, TX"; isHome = 0 }
    @{ file = "service_storm.json"; type = "pages"; slug = "storm-damage-roofing"; title = "Storm, Hail & Wind Damage Roof Repair in Amarillo, TX"; isHome = 0 }
    @{ file = "service_commercial.json"; type = "pages"; slug = "commercial-roofing"; title = "Commercial Roofing & Flat Roof Repair in Amarillo, TX"; isHome = 0 }
    @{ file = "service_gutters.json"; type = "pages"; slug = "gutter-installation"; title = "Seamless Gutter Installation & Repair in Amarillo, TX"; isHome = 0 }
    @{ file = "service_siding.json"; type = "pages"; slug = "siding"; title = "Exterior Siding Installation & Replacement in Amarillo, TX"; isHome = 0 }
    @{ file = "loc_bushland.json"; type = "pages"; slug = "bushland-tx-roofing"; title = "Roofing Contractor in Bushland, TX: Roof Repair & Replacement"; isHome = 0 }
    @{ file = "loc_canyon.json"; type = "pages"; slug = "canyon-tx-roofing"; title = "Roofing Contractor in Canyon, TX: Roof Repair & Hail Restoration"; isHome = 0 }
    @{ file = "loc_hereford.json"; type = "pages"; slug = "hereford-tx"; title = "Roofing Contractor in Hereford, TX: Residential & Commercial Roofs"; isHome = 0 }
    @{ file = "loc_borger.json"; type = "pages"; slug = "borger-tx-roofing"; title = "Roofing Contractor in Borger, TX: Residential & Commercial Services"; isHome = 0 }
    @{ file = "page_about.json"; type = "pages"; slug = "about-us"; title = "About Amarillo Roofing Contractor"; isHome = 0 }
    @{ file = "page_contact.json"; type = "pages"; slug = "contact"; title = "Request Your Free 21-Point Roof Inspection in Amarillo, TX"; isHome = 0 }
    @{ file = "post_hail_guide.json"; type = "posts"; slug = "hail-damage-roof-repair-amarillo-guide"; title = "Hail Damage Roof Repair in Amarillo, TX: Complete Homeowner & Claim Guide"; date = "2026-09-27T10:00:00"; isHome = 0 }
)

Write-Output "`n=== 4. Creating & Deploying All 14 V2 Pages ==="
foreach ($item in $deployMap) {
    # Check if slug already exists
    $existing = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/$($item.type)?slug=$($item.slug)&status=any" -Headers $headers
    $payload = @{ title = $item.title; slug = $item.slug; status = "publish" }
    if ($item.date) { $payload.date = $item.date }
    $jsonPayload = $payload | ConvertTo-Json

    if ($existing.Count -gt 0) {
        $postId = $existing[0].id
        Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/$($item.type)/$postId" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $jsonPayload | Out-Null
    } else {
        $created = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/$($item.type)" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body $jsonPayload
        $postId = $created.id
    }

    # Load JSON template and inject live uploaded image URLs
    $elJson = Get-Content (Join-Path $v2Dir $item.file) -Raw
    foreach ($k in $imgUrls.Keys) {
        $elJson = $elJson.Replace($k, $imgUrls[$k])
    }
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($elJson)
    $chunkSize = 40000
    $offset = 0; $idx = 0
    while ($offset -lt $bytes.Length) {
        $len = [Math]::Min($chunkSize, $bytes.Length - $offset)
        $slice = New-Object byte[] $len
        [System.Buffer]::BlockCopy($bytes, $offset, $slice, 0, $len)
        $rst = if ($idx -eq 0) { "&reset=1" } else { "" }
        Invoke-RestMethod -Uri "$baseUrl/?arc_v2_chunk=1&post_id=$postId$rst" -Method Post -Body $slice -ContentType "application/octet-stream" | Out-Null
        $offset += $len; $idx++
    }
    $apply = Invoke-RestMethod -Uri "$baseUrl/?arc_v2_apply=1&post_id=$postId&is_home=$($item.isHome)"
    Write-Output "  Deployed /$($item.slug)/ (ID: $postId, Sections: $($apply.data.sections))"
}

# 5. Deactivate Temp Deployer Snippet
Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/$($recSnip.id)" -Method Post -Headers (@{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }) -Body (@{ active = $false } | ConvertTo-Json) | Out-Null
Write-Output "`n=== ALL 14 V2 PAGES, IMAGES, HEADER/FOOTER, SCHEMA & META DEPLOYED SUCCESSFULLY ==="
