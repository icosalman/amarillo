# deploy_wave1_elementor.ps1
if (-not $WpUser) { $WpUser = if ($env:WP_USER) { $env:WP_USER } else { "admin" } }
if (-not $WpAppPass) { $WpAppPass = $env:WP_APP_PASS }
if (-not $WpAppPass) { Write-Error "Set `$WpAppPass or `$env:WP_APP_PASS before running."; return }
$baseUrl = "https://amarilloroofingcontractor.com"
$auth = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$headers = @{ Authorization = "Basic $auth" }
$jsonHdr = @{ Authorization = "Basic $auth"; "Content-Type" = "application/json" }
$v2Dir = "e:\Documents\Downloads\Amarillo\v2_rebuild"

Write-Output "=== 1. Deploying Updated Master Snippet ID 6 (Header Pillar Dropdowns) ==="
$masterPhp = Get-Content "$v2Dir\v2_master_snippets.php" -Raw
$masterPhp = $masterPhp -replace '^<\?php\s*', ''
$snipBody = @{ name = "Amarillo V2 Master Engine (Header, Footer, Schema, Meta, CRO)"; code = $masterPhp; active = $true } | ConvertTo-Json
$s6 = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/6" -Method Post -Headers $jsonHdr -Body $snipBody
Write-Output "  Snippet 6 active: $($s6.active)"

Write-Output "`n=== 2. Activating Temp Elementor Chunk Deployer (Snippet ID 7) ==="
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
Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/7" -Method Post -Headers $jsonHdr -Body (@{ code = $receiverCode; active = $true } | ConvertTo-Json) | Out-Null

$deployMap = @(
    @{ id = 39; file = "wave1_p1.json"; slug = "roof-tarping" }
    @{ id = 40; file = "wave1_p2.json"; slug = "active-roof-leak-repair" }
    @{ id = 41; file = "wave1_p3.json"; slug = "metal-roofing" }
    @{ id = 42; file = "wave1_p4.json"; slug = "class-4-impact-shingles" }
    @{ id = 43; file = "wave1_p5.json"; slug = "free-hail-roof-inspection" }
    @{ id = 44; file = "wave1_p6.json"; slug = "tpo-flat-roofing" }
    @{ id = 45; file = "wave1_p7.json"; slug = "6-inch-seamless-gutters" }
    @{ id = 46; file = "wave1_p8.json"; slug = "roof-leak-repair-amarillo" }
    @{ id = 47; file = "wave1_p9.json"; slug = "chimney-skylight-flashing-repair" }
    @{ id = 48; file = "wave1_p10.json"; slug = "pampa-tx-roofing" }
)

Write-Output "`n=== 3. Deploying 10 Elementor Wave-1 Pages ==="
foreach ($item in $deployMap) {
    $postId = $item.id
    # Clear raw HTML fallback in post_content so Elementor builder owns rendering cleanly
    Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/pages/$postId" -Method Post -Headers $jsonHdr -Body (@{ content = ""; template = "elementor_header_footer" } | ConvertTo-Json) | Out-Null

    $elJson = Get-Content (Join-Path $v2Dir $item.file) -Raw
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($elJson)
    $chunkSize = 38000
    $offset = 0; $idx = 0
    while ($offset -lt $bytes.Length) {
        $len = [Math]::Min($chunkSize, $bytes.Length - $offset)
        $slice = New-Object byte[] $len
        [System.Buffer]::BlockCopy($bytes, $offset, $slice, 0, $len)
        $rst = if ($idx -eq 0) { "&reset=1" } else { "" }
        Invoke-RestMethod -Uri "$baseUrl/?arc_v2_chunk=1&post_id=$postId$rst" -Method Post -Body $slice -ContentType "application/octet-stream" | Out-Null
        $offset += $len; $idx++
    }
    $apply = Invoke-RestMethod -Uri "$baseUrl/?arc_v2_apply=1&post_id=$postId"
    Write-Output "  Deployed $($item.slug) (ID: $postId) -> Sections: $($apply.data.sections) | Success: $($apply.success)"
}

Write-Output "`n=== 4. Deactivating Temp Deployer & Purging Cache ==="
Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/7" -Method Post -Headers $jsonHdr -Body (@{ active = $false } | ConvertTo-Json) | Out-Null
Write-Output "=== ALL 10 WAVE-1 PAGES REBUILT IN ELEMENTOR & DEPLOYED ==="
