with open("snippet_8.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

# 1. Update the CSS in snippet 8 to add mobile hero gradient & disable video wrap on mobile
css_target = ".elementor-element-eef2e01 {\n        position: relative !important;\n        overflow: hidden !important;\n        background-color: #0b1320 !important;\n    }"
css_replacement = """.elementor-element-eef2e01 {
        position: relative !important;
        overflow: hidden !important;
        background: radial-gradient(circle at 50% 25%, #182e4e 0%, #0b1320 85%) !important;
    }
    @media (max-width: 768px) {
        .hero-drone-video-wrap {
            display: none !important;
        }
        .elementor-element-eef2e01 {
            background: radial-gradient(circle at 50% 25%, #182e4e 0%, #0b1320 85%) !important;
            background-image: none !important;
        }
        /* Mobile Instant LCP Text Paint */
        .elementor-element-eef2e01 h1.elementor-heading-title,
        .elementor-element-76c69f3 .elementor-heading-title {
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif !important;
            text-rendering: optimizeSpeed !important;
            font-display: swap !important;
        }
    }"""

if css_target in s8:
    print("Found css_target in snippet 8!")
    s8 = s8.replace(css_target, css_replacement)
else:
    print("css_target NOT found in snippet 8, searching loosely...")
    # try replacing line by line
    import re
    s8 = re.sub(
        r'\.elementor-element-eef2e01\s*\{\s*position:\s*relative\s*!important;\s*overflow:\s*hidden\s*!important;\s*background-color:\s*#0b1320\s*!important;\s*\}',
        css_replacement,
        s8
    )

# 2. Update the JS injection in snippet 8 to only inject on Desktop
js_target = """// 5. Inject High-Performance Drone Video into Homepage Hero Section
        var isHomePage = document.body.classList.contains('home') || window.location.pathname === '/' || window.location.pathname === '';
        if (isHomePage) {
            var hero = document.querySelector('.elementor-element-eef2e01');
            if (hero && !document.querySelector('.hero-drone-video-wrap')) {
                var videoWrap = document.createElement('div');
                videoWrap.className = 'hero-drone-video-wrap';
                videoWrap.innerHTML = `
                    <video playsinline autoplay muted loop preload="auto" poster="https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/professional-roofing-contractor-in-amarillo-tx-built-for-texas-weather.jpg" class="hero-drone-video-player">
                        <source src="https://amarilloroofingcontractor.com/wp-content/uploads/2026/09/amarillo-residential-roofing-drone-view.mp4" type="video/mp4">
                    </video>
                    <div class="hero-drone-video-overlay"></div>
                `;
                hero.insertBefore(videoWrap, hero.firstChild);

                var vidEl = videoWrap.querySelector('video');
                if (vidEl) {
                    vidEl.muted = true;
                    var p = vidEl.play();
                    if (p !== undefined) {
                        p.catch(function() {
                            // Poster fallback stays active if autoplay is restricted by device
                        });
                    }
                }
            }
        }"""

js_replacement = """// 5. Inject High-Performance Drone Video into Homepage Hero Section (DESKTOP ONLY for < 1s Mobile LCP)
        var isHomePage = document.body.classList.contains('home') || window.location.pathname === '/' || window.location.pathname === '';
        var isDesktop = window.innerWidth > 768 && !(/Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent));
        if (isHomePage && isDesktop) {
            var hero = document.querySelector('.elementor-element-eef2e01');
            if (hero && !document.querySelector('.hero-drone-video-wrap')) {
                var videoWrap = document.createElement('div');
                videoWrap.className = 'hero-drone-video-wrap';
                videoWrap.innerHTML = `
                    <video playsinline autoplay muted loop preload="metadata" poster="https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/professional-roofing-contractor-in-amarillo-tx-built-for-texas-weather.jpg" class="hero-drone-video-player">
                        <source src="https://amarilloroofingcontractor.com/wp-content/uploads/2026/09/amarillo-residential-roofing-drone-view.mp4" type="video/mp4">
                    </video>
                    <div class="hero-drone-video-overlay"></div>
                `;
                hero.insertBefore(videoWrap, hero.firstChild);

                var vidEl = videoWrap.querySelector('video');
                if (vidEl) {
                    vidEl.muted = true;
                    var p = vidEl.play();
                    if (p !== undefined) {
                        p.catch(function() {
                            // Poster fallback stays active if autoplay is restricted by device
                        });
                    }
                }
            }
        }"""

if js_target in s8:
    print("Found js_target in snippet 8!")
    s8 = s8.replace(js_target, js_replacement)
else:
    print("js_target exact match not found, inspecting around line 785...")
    # loosen whitespace match
    import re
    s8 = re.sub(
        r'// 5\. Inject High-Performance Drone Video into Homepage Hero Section.*?if\s*\(isHomePage\)\s*\{.*?hero\.insertBefore\(videoWrap, hero\.firstChild\);.*?\}\s*\}',
        js_replacement,
        s8,
        flags=re.S
    )

with open("snippet_8_optimized.txt", "w", encoding="utf-8") as out:
    out.write(s8)

print("Saved snippet_8_optimized.txt successfully!")
