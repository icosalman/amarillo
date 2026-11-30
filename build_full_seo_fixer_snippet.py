import json

php_code = '''<?php
/**
 * Master Technical SEO, Schema, Redirects, Security Headers & UX Fixer
 * Managed by Antigravity SEO Specialist
 */

if (!defined('ABSPATH')) {
    exit;
}

// 1. FIX ROBOTS.TXT: Correct Sitemap URL
add_filter('robots_txt', function($output) {
    $robots = "User-agent: *\\n";
    $robots .= "Disallow: /wp-admin/\\n";
    $robots .= "Allow: /wp-admin/admin-ajax.php\\n\\n";
    $robots .= "Sitemap: " . home_url('/sitemap_index.xml') . "\\n";
    return $robots;
}, 9999);

// 2. FIX 404 DEAD LINK: 301 Permanent Redirect
add_action('template_redirect', function() {
    $request_uri = trim($_SERVER['REQUEST_URI'], '/');
    if ($request_uri === 'gutter-downspout' || strpos($request_uri, 'gutter-downspout') !== false) {
        wp_safe_redirect(home_url('/gutter-installation/'), 301);
        exit;
    }
});

// 3. DISABLE ATTACHMENT PAGES & ATTACHMENT SITEMAP
add_filter('wpseo_sitemap_exclude_post_type', function($exclude, $post_type) {
    if ($post_type === 'attachment') {
        return true;
    }
    return $exclude;
}, 10, 2);

add_action('template_redirect', function() {
    if (is_attachment()) {
        global $post;
        if (!empty($post->post_parent)) {
            wp_safe_redirect(get_permalink($post->post_parent), 301);
        } else {
            wp_safe_redirect(home_url('/'), 301);
        }
        exit;
    }
});

// 4. FIX SECURITY HEADERS
add_action('send_headers', function() {
    if (!headers_sent()) {
        header('X-Content-Type-Options: nosniff');
        header('X-Frame-Options: SAMEORIGIN');
        header('Referrer-Policy: strict-origin-when-cross-origin');
    }
});

// 5. INJECT COMPREHENSIVE SCHEMA MARKUP (Homepage, Storm Damage, Residential, Commercial, Gutters)
add_action('wp_head', function() {
    ?>
    <!-- Google Search Console Verification -->
    <meta name="google-site-verification" content="4hWpHwzT4OPyWQ1vNY6xAZSyREP8xLq8QxBd9po97pg" />
    <style>body:not(.single) .page-header, body:not(.single) .entry-title-header { display: none !important; }</style>
    <?php

    // A. HOMEPAGE SCHEMA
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
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ]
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

    // B. STORM DAMAGE ROOFING SCHEMA
    if (is_page('storm-damage-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "Service",
              "@id": "https://amarilloroofingcontractor.com/storm-damage-roofing/#service",
              "name": "Storm Damage Roof Repair & Hail Restoration in Amarillo TX",
              "serviceType": "Storm Damage Roofing",
              "description": "Emergency storm damage roof repair, hail damage inspections, missing shingle replacement, and insurance claim documentation in Amarillo, TX and the Texas Panhandle.",
              "provider": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              },
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Storm Damage Restoration Services",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Emergency Roof Tarping & Leak Protection"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Hail Damage Roof Inspection & Photo Documentation"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Wind-Damaged Shingle Replacement"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Insurance Claim Assessment & Adjuster Support"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/storm-damage-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How do I know if my roof has storm damage?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Some damage is visible. Some is not. Missing shingles, dents, and leaks are common signs. A professional inspection confirms the full condition."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Should repairs be done right away?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Delays allow water damage to spread. Early repairs reduce long-term costs."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can a storm lead to full roof replacement?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "In some cases, yes. If damage is widespread, replacement may be more effective than repeated repairs."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Is hail damage always visible?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "No. Some damage weakens the roof without visible cracks. Inspection is the only reliable way to detect it."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How long does repair take?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "It depends on damage severity. Minor repairs are quick. Larger projects take more time."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // C. RESIDENTIAL ROOFING SCHEMA
    if (is_page('residential-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "Service",
              "@id": "https://amarilloroofingcontractor.com/residential-roofing/#service",
              "name": "Residential Roofing Services in Amarillo TX",
              "serviceType": "Residential Roofing",
              "description": "Comprehensive residential roofing services in Amarillo, Canyon, Bushland, and Hereford TX. Specializing in Class 4 impact-resistant shingles, leak repairs, full roof replacements, and storm restoration.",
              "provider": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              },
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Residential Roofing Services",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Class 4 Impact-Resistant Shingle Installation"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Residential Roof Replacement & Re-Roofing"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Precision Leak Detection & Roof Repair"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Free 25-Point Residential Roof Evaluation"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/residential-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "Does homeowners insurance cover roof damage from hail or wind in Amarillo?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "In many cases, homeowners insurance may cover hail or wind damage. Coverage depends on your policy terms, roof age, deductible, and type of damage. Every policy is different. Review your documents carefully or speak directly with your insurance provider to confirm what is included."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Should I get a roof inspection before contacting my insurance company?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. A professional roof inspection helps identify whether real damage exists before filing a claim. That way, you avoid claims that might not meet your deductible or policy requirements."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you help with roof damage documentation for insurance purposes?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. We provide detailed roof inspections, clear photos, and written estimates explaining the condition of your roof. This documentation helps support your insurance claim process with clear evidence."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Is hail damage always visible on a residential roof?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Not always. Some hail damage cannot be seen from the ground. Bruised shingles, hairline cracks, or damaged underlayment may only appear during a close-up roof inspection."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Will filing an insurance claim affect my roofing options?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Your roofing options depend on your policy terms and claim approval. In many cases, homeowners can choose upgraded materials—like impact-resistant shingles—by paying the price difference."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you offer free roof inspections after storms in Amarillo?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes, we offer free residential roof inspections across Amarillo, Canyon, Bushland, and Hereford to check for storm and hail damage."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // D. COMMERCIAL ROOFING SCHEMA
    if (is_page('commercial-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "Service",
              "@id": "https://amarilloroofingcontractor.com/commercial-roofing/#service",
              "name": "Commercial Roofing Services in Amarillo TX",
              "serviceType": "Commercial Roofing",
              "description": "Comprehensive commercial roofing in Amarillo TX and the Texas Panhandle. Specializing in TPO flat roofs, PVC, EPDM, commercial standing seam metal, roof coatings, leak repairs, and full replacements.",
              "provider": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              },
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Commercial Roofing Solutions",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "TPO Flat Roof Installation & Heat-Welded Seams"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Commercial Roof Leak Repair & Maintenance"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Silicone & Elastomeric Commercial Roof Coatings"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Standing Seam Metal Roofing for Businesses"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/commercial-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "What is the best commercial roofing system for Amarillo's climate?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "For energy efficiency and wind resistance, TPO is generally the best all-around choice. However, for longevity and chemical resistance, PVC or Metal may be superior depending on your building's specific needs."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How often should I schedule a professional inspection?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Commercial properties should be evaluated at least twice a year—once in the spring before storm season and once in the fall."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can a roof coating really delay a replacement?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. A professionally applied silicone coating can add 10 to 20 years to a roof's life, provided the insulation beneath the membrane is dry and the structure is sound."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // E. GUTTER & DOWNSPOUT INSTALLATION SCHEMA
    if (is_page('gutter-installation')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "Service",
              "@id": "https://amarilloroofingcontractor.com/gutter-installation/#service",
              "name": "Seamless Gutter & Downspout Installation in Amarillo TX",
              "serviceType": "Gutter Installation",
              "description": "Professional seamless gutter installation, downspout placement, clog-free gutter guards, and storm restoration in Amarillo, Canyon, Bushland, and Hereford TX.",
              "provider": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              },
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Gutter & Water Drainage Services",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Custom On-Site Seamless Gutter Fabrication"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "High-Flow Downspout Sizing & Placement"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Clog-Free Gutter Guard Installation"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Storm Damage Gutter Repair & Replacement"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/gutter-installation/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How much does gutter installation cost?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Costs vary based on size and material. Most homes fall within a moderate price range."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do gutters really protect foundations?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. According to housing studies, controlled drainage reduces soil expansion and foundation stress."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can hail damage gutters without visible leaks?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Dents can affect water flow even if leaks are not visible."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How often should gutters be checked?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "At least twice a year and after major storms."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Are seamless gutters worth it?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "In most cases, yes. They reduce leaks and require less maintenance."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can you install gutters on a metal roof?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Installing gutters on a metal roof requires specialized heavy-duty hangers and precise pitching because water sheds much faster off metal. We are experts in custom systems for both shingle and metal roofing in Amarillo."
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

// 6. UX & JAVASCRIPT FIXES: Phone inputs, CTA buttons & smooth scrolling
add_action('wp_footer', function() {
    ?>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Fix phone number inputs across all Elementor Forms
        document.querySelectorAll('input[type="number"][name*="b8d9f47"], input[id*="field_b8d9f47"], input[placeholder*="Phone"]').forEach(function(inp) {
            inp.setAttribute('type', 'tel');
            inp.setAttribute('autocomplete', 'tel');
            inp.setAttribute('placeholder', '(806) 699-8464');
            inp.removeAttribute('step');
        });

        // Ensure all phone call buttons have direct tel: link
        document.querySelectorAll('a').forEach(function(link) {
            const txt = link.textContent.trim().toLowerCase();
            if (txt.includes('call now') || txt.includes('(806) 699-8464')) {
                link.setAttribute('href', 'tel:8066998464');
            }
        });

        // Smooth scroll for #lead-form
        document.querySelectorAll('a[href="#lead-form"]').forEach(function(btn) {
            btn.addEventListener('click', function(e) {
                e.preventDefault();
                const form = document.getElementById('lead-form') || document.querySelector('.elementor-form') || document.querySelector('form');
                if (form) {
                    form.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    const firstInput = form.querySelector('input[type="text"], input[type="tel"]');
                    if (firstInput) firstInput.focus();
                } else {
                    window.location.href = '/contact/';
                }
            });
        });

        // Smooth scroll for #service-areas
        document.querySelectorAll('a[href="#service-areas"]').forEach(function(btn) {
            btn.addEventListener('click', function(e) {
                e.preventDefault();
                const sec = document.getElementById('service-areas') || Array.from(document.querySelectorAll('h2, h3')).find(h => h.textContent.includes('Serving Amarillo'));
                if (sec) {
                    sec.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            });
        });

        // Catch any remaining dead '#' links
        document.querySelectorAll('a[href="#"]').forEach(function(btn) {
            const txt = btn.textContent.trim().toLowerCase();
            if (txt.includes('contact') || txt.includes('book') || txt.includes('inspection') || txt.includes('quote')) {
                btn.addEventListener('click', function(e) {
                    e.preventDefault();
                    const form = document.getElementById('lead-form') || document.querySelector('.elementor-form') || document.querySelector('form');
                    if (form) {
                        form.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        const firstInput = form.querySelector('input[type="text"], input[type="tel"]');
                        if (firstInput) firstInput.focus();
                    } else {
                        window.location.href = '/contact/';
                    }
                });
            } else if (txt.includes('locations')) {
                btn.addEventListener('click', function(e) {
                    e.preventDefault();
                    const sec = document.getElementById('service-areas') || Array.from(document.querySelectorAll('h2, h3')).find(h => h.textContent.includes('Serving Amarillo'));
                    if (sec) {
                        sec.scrollIntoView({ behavior: 'smooth', block: 'start' });
                    }
                });
            }
        });

        // Fix footer 404 dead link immediately on DOM
        document.querySelectorAll('a[href*="gutter-downspout"]').forEach(function(link) {
            link.setAttribute('href', 'https://amarilloroofingcontractor.com/gutter-installation/');
        });
    });
    </script>
    <?php
}, 9999);
'''

with open('amarillo-seo-fixer.php', 'w', encoding='utf-8') as f:
    f.write(php_code)

print("Master amarillo-seo-fixer.php updated successfully. Length:", len(php_code))
