import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]

auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}",
    "Content-Type": "application/json"
}

# Test updating Snippet #5 with the perfected schema, robots.txt, 404 redirect, security headers, phone field fix, and CTA buttons!
# First let's read snippet #5 code as backup
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5", headers=headers)
with urllib.request.urlopen(req) as resp:
    old_s5 = json.loads(resp.read().decode())
    with open("snippet_5_backup.json", "w") as f:
        json.dump(old_s5, f, indent=2)
    print("Backed up snippet #5 successfully.")

# Prepare new code for Snippet #5
new_code = r'''
// 1. Google Verification Meta Tag
add_action('wp_head', function () {
    ?>
    <meta name="google-site-verification" content="4hWpHwzT4OPyWQ1vNY6xAZSyREP8xLq8QxBd9po97pg" />
    <?php
}, 1);

// 2. Comprehensive RoofingContractor & FAQPage JSON-LD Schema
add_action('wp_head', function () {
    if (is_front_page()) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/#roofingcontractor",
              "name": "Amarillo Roofing Contractor",
              "alternateName": "Amarillo Roofing & Exterior Services",
              "url": "https://amarilloroofingcontractor.com/",
              "logo": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Logo.png",
              "image": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Flat-Roof.jpg",
              "telephone": "(806) 699-8464",
              "email": "info@amarilloroofingcontractor.com",
              "priceRange": "$$",
              "address": {
                "@type": "PostalAddress",
                "addressLocality": "Amarillo",
                "addressRegion": "TX",
                "postalCode": "79101",
                "addressCountry": "US"
              },
              "geo": {
                "@type": "GeoCoordinates",
                "latitude": 35.221997,
                "longitude": -101.831297
              },
              "openingHoursSpecification": [
                {
                  "@type": "OpeningHoursSpecification",
                  "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"],
                  "opens": "08:00",
                  "closes": "19:00"
                }
              ],
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Borger"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Roofing and Exterior Services",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Residential Roofing"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Commercial Roofing"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Storm Damage Roof Repair"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Gutter & Downspout Installation"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Siding Installation"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How do I know if I need a repair or replacement?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "It depends on damage and age. Small issues require simple repair, while large or repeated damage typically requires full roof replacement."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do storms always cause visible damage?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "No. Many issues like shingle bruising and micro-fractures are hidden from ground view. A professional roof inspection is always recommended."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How often should I inspect my roof?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "At least twice a year (in spring and fall), and also immediately after major hail or wind storms."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can roofing improve energy efficiency?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Proper attic insulation and reflective materials like TPO or metal reduce heat transfer and lower cooling bills."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you offer free roof inspections in Amarillo?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. We offer complete, obligation-free roof inspections to identify problems early and prevent costly structural damage."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }
}, 5);

// 3. Fix Robots.txt: Correct Sitemap URL
add_filter('robots_txt', function($output) {
    $robots = "User-agent: *\n";
    $robots .= "Disallow: /wp-admin/\n";
    $robots .= "Allow: /wp-admin/admin-ajax.php\n\n";
    $robots .= "Sitemap: " . home_url('/sitemap_index.xml') . "\n";
    return $robots;
}, 9999);

// 4. Fix 404 Dead Link: 301 Redirect /gutter-downspout/ -> /gutter-installation/
add_action('template_redirect', function() {
    $request_uri = trim($_SERVER['REQUEST_URI'], '/');
    if ($request_uri === 'gutter-downspout' || strpos($request_uri, 'gutter-downspout') !== false) {
        wp_safe_redirect(home_url('/gutter-installation/'), 301);
        exit;
    }
});

// 5. Exclude Attachment Pages from Sitemap and Redirect them to Home
add_filter('wpseo_sitemap_exclude_post_type', function($exclude, $post_type) {
    if ($post_type === 'attachment') return true;
    return $exclude;
}, 10, 2);

add_action('template_redirect', function() {
    if (is_attachment()) {
        wp_safe_redirect(home_url('/'), 301);
        exit;
    }
});

// 6. Security Headers
add_action('send_headers', function() {
    if (!headers_sent()) {
        header('X-Content-Type-Options: nosniff');
        header('X-Frame-Options: SAMEORIGIN');
        header('Referrer-Policy: strict-origin-when-cross-origin');
    }
});

// 7. Fix Phone Inputs and Dead CTA Buttons (# Links) via Frontend JS
add_action('wp_footer', function() {
    if (is_front_page()) {
        ?>
        <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Fix phone number input type in Elementor Forms
            document.querySelectorAll('input[type="number"][name*="b8d9f47"], input[id*="field_b8d9f47"]').forEach(function(inp) {
                inp.setAttribute('type', 'tel');
                inp.setAttribute('autocomplete', 'tel');
                inp.setAttribute('placeholder', '(806) 699-8464');
                inp.removeAttribute('step');
            });

            // Fix dead CTA buttons
            document.querySelectorAll('a[href="#"]').forEach(function(btn) {
                const txt = btn.textContent.trim().toLowerCase();
                if (txt.includes('contact') || txt.includes('book') || txt.includes('inspection')) {
                    btn.addEventListener('click', function(e) {
                        e.preventDefault();
                        const form = document.querySelector('.elementor-form') || document.querySelector('form');
                        if (form) {
                            form.scrollIntoView({ behavior: 'smooth', block: 'center' });
                            const firstInput = form.querySelector('input[type="text"], input[type="tel"]');
                            if (firstInput) firstInput.focus();
                        } else {
                            window.location.href = '/contact/';
                        }
                    });
                } else if (txt.includes('more about us')) {
                    btn.setAttribute('href', '/about-us/');
                } else if (txt.includes('locations')) {
                    btn.addEventListener('click', function(e) {
                        e.preventDefault();
                        const locHeading = Array.from(document.querySelectorAll('h2, h3')).find(h => h.textContent.includes('Serving Amarillo'));
                        if (locHeading) {
                            locHeading.scrollIntoView({ behavior: 'smooth', block: 'start' });
                        }
                    });
                }
            });

            // Fix footer dead link immediately on DOM
            document.querySelectorAll('a[href*="gutter-downspout"]').forEach(function(link) {
                link.setAttribute('href', 'https://amarilloroofingcontractor.com/gutter-installation/');
            });
        });
        </script>
        <?php
    }
}, 9999);

// Preserve existing style hide
add_action('wp_head', function() {
    ?>
    <style>body:not(.single) .page-header, body:not(.single) .entry-title-header { display: none !important; }</style>
    <?php
}, 99);
'''

# Try PUT request to update snippet #5
update_data = {
    "name": "Google Verification & Complete Local SEO Schema + Technical Fixes",
    "code": new_code.strip(),
    "active": True,
    "scope": "global" # Ensure it runs everywhere so robots_txt filter and redirects work!
}

req_put = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps(update_data).encode("utf-8"),
    headers=headers,
    method="PUT"
)

try:
    with urllib.request.urlopen(req_put) as resp:
        result = json.loads(resp.read().decode())
        print("PUT SUCCESS! Updated snippet #5.")
        print(f"Snippet ID: {result.get('id')}, Active: {result.get('active')}, Scope: {result.get('scope')}")
except Exception as e:
    print("PUT error:", e)
    # try POST if PUT fails
    print("Trying POST method...")
    req_post = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
        data=json.dumps(update_data).encode("utf-8"),
        headers=headers,
        method="POST"
    )
    try:
        with urllib.request.urlopen(req_post) as resp:
            result = json.loads(resp.read().decode())
            print("POST SUCCESS! Updated snippet #5.")
    except Exception as e2:
        print("POST error:", e2)
