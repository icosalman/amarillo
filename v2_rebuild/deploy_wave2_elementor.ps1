# deploy_wave2_elementor.ps1
if (-not $WpUser) { $WpUser = if ($env:WP_USER) { $env:WP_USER } else { "admin" } }
if (-not $WpAppPass) { $WpAppPass = $env:WP_APP_PASS }
if (-not $WpAppPass) { Write-Error "Set `$WpAppPass or `$env:WP_APP_PASS before running."; return }
$baseUrl = "https://amarilloroofingcontractor.com"
$auth = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$jsonHdr = @{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }
$v2Dir = "e:\Documents\Downloads\Amarillo\v2_rebuild"

Write-Output "=== 1. Deploying Updated Master Snippet ID 6 (Wave 2 SEO Routes) ==="
$masterPhp = [System.IO.File]::ReadAllText("$v2Dir\v2_master_snippets.php", [System.Text.Encoding]::UTF8)
$masterPhp = $masterPhp -replace '^\s*<\?php\s*', ''
$snipBody = @{ name = "Amarillo V2 Master Engine (Header, Footer, Schema, Meta, CRO)"; code = $masterPhp; active = $true } | ConvertTo-Json
$s6 = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/6" -Method Post -Headers $jsonHdr -Body ([System.Text.Encoding]::UTF8.GetBytes($snipBody))
Write-Output "  Snippet 6 active: $($s6.active)"

Write-Output "`n=== 2. Activating Temp Elementor Chunk Deployer (Snippet ID 7) ==="
$receiverCode = @'
add_action('init', function() {
    if (isset($_GET['arc_v2_chunk'])) {
        $post_id = intval($_GET['post_id'] ?? 0);
        if (!$post_id) wp_send_json_error('Missing post_id');
        $f = WP_CONTENT_DIR . "/arc_v2_{$post_id}.json";
        if (isset($_GET['reset']) && file_exists($f)) unlink($f);
        $raw = file_get_contents('php://input');
        file_put_contents($f, $raw, FILE_APPEND);
        wp_send_json_success(['len' => strlen($raw)]);
    }
    if (isset($_GET['arc_v2_apply'])) {
        $post_id = intval($_GET['post_id'] ?? 0);
        $f = WP_CONTENT_DIR . "/arc_v2_{$post_id}.json";
        if (!file_exists($f)) wp_send_json_error('No chunk file');
        $json = file_get_contents($f);
        update_post_meta($post_id, '_elementor_data', wp_slash($json));
        update_post_meta($post_id, '_elementor_edit_mode', 'builder');
        update_post_meta($post_id, '_elementor_template_type', 'wp-page');
        update_post_meta($post_id, '_wp_page_template', 'elementor_header_footer');
        delete_post_meta($post_id, '_elementor_css');
        unlink($f);
        wp_send_json_success(['applied' => $post_id]);
    }
});
'@
Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/7" -Method Post -Headers $jsonHdr -Body (@{ code = $receiverCode; active = $true } | ConvertTo-Json) | Out-Null

# Lookup parent IDs dynamically
$allPages = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?per_page=100&status=publish" -Headers $jsonHdr
$idBySlug = @{}
foreach ($pg in $allPages) { $idBySlug[$pg.slug] = $pg.id }

$wave2Map = @(
    @{ file="wave2_p1.json"; slug="roof-replacement"; parentSlug="residential-roofing"; title="Roof Replacement in Amarillo, TX: Full Tear-Off Systems" },
    @{ file="wave2_p2.json"; slug="hail-damage-roof-repair"; parentSlug="storm-damage-roofing"; title="Hail Damage Roof Repair in Amarillo, TX" },
    @{ file="wave2_p3.json"; slug="wind-damage-roof-repair"; parentSlug="storm-damage-roofing"; title="Wind Damage Roof Repair in Amarillo, TX" },
    @{ file="wave2_p4.json"; slug="roof-insurance-claim-documentation"; parentSlug="storm-damage-roofing"; title="Roof Insurance Claim Documentation in Amarillo, TX" },
    @{ file="wave2_p5.json"; slug="epdm-rubber-roofing"; parentSlug="commercial-roofing"; title="EPDM Rubber Roof Repair & Replacement in Amarillo, TX" },
    @{ file="wave2_p6.json"; slug="commercial-roof-coatings"; parentSlug="commercial-roofing"; title="Commercial Roof Coatings in Amarillo, TX" },
    @{ file="wave2_p7.json"; slug="commercial-metal-roofing"; parentSlug="commercial-roofing"; title="Commercial Metal Roof Repair in Amarillo, TX" },
    @{ file="wave2_p8.json"; slug="pipe-boot-roof-vent-repair"; parentSlug=""; title="Pipe Boot & Roof Vent Leak Repair in Amarillo, TX" },
    @{ file="wave2_p9.json"; slug="dumas-tx-roofing"; parentSlug=""; title="Roofing Contractor in Dumas, TX (79029)" },
    @{ file="wave2_p10.json"; slug="southwest-amarillo-roofing"; parentSlug=""; title="Roofing Contractor in Southwest Amarillo, TX" }
)

Write-Output "`n=== 3. Deploying All 10 Wave 2 Pages ==="
foreach ($item in $wave2Map) {
    $parentId = if ($item.parentSlug -and $idBySlug.ContainsKey($item.parentSlug)) { $idBySlug[$item.parentSlug] } else { 0 }
    $existing = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages?slug=$($item.slug)&status=any" -Headers $jsonHdr
    $payload = @{ title = $item.title; slug = $item.slug; status = "publish"; parent = $parentId } | ConvertTo-Json
    if ($existing.Count -gt 0) {
        $postId = $existing[0].id
        Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$postId" -Method Post -Headers $jsonHdr -Body $payload | Out-Null
    } else {
        $created = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages" -Method Post -Headers $jsonHdr -Body $payload
        $postId = $created.id
    }
    $bytes = [System.IO.File]::ReadAllBytes("$v2Dir\$($item.file)")
    $chunkSize = 40000; $offset = 0; $idx = 0
    while ($offset -lt $bytes.Length) {
        $len = [Math]::Min($chunkSize, $bytes.Length - $offset)
        $slice = New-Object byte[] $len
        [System.Buffer]::BlockCopy($bytes, $offset, $slice, 0, $len)
        $rst = if ($idx -eq 0) { "&reset=1" } else { "" }
        Invoke-RestMethod -Uri "$baseUrl/?arc_v2_chunk=1&post_id=$postId$rst" -Method Post -Body $slice -ContentType "application/octet-stream" | Out-Null
        $offset += $len; $idx++
    }
    Invoke-RestMethod -Uri "$baseUrl/?arc_v2_apply=1&post_id=$postId" | Out-Null
    Write-Output "  Deployed /$($item.slug)/ (ID: $postId, Parent: $parentId)"
}

Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/7" -Method Post -Headers $jsonHdr -Body (@{ active = $false } | ConvertTo-Json) | Out-Null
Write-Output "`n=== WAVE 2 DEPLOYMENT COMPLETE ==="
