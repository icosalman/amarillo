const fs = require('fs');

const dumpHtml = fs.readFileSync('scratch/contact_page_dump.html', 'utf8');

const transformedPage = `<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Transformed Elementor Test</title>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600;700;800&family=Poppins:wght@600;700;800&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Open Sans', sans-serif;
            margin: 0;
            background-color: #f1f5f9;
        }

        /* ==========================================================================
           DYNAMIC CONTACT PAGE TRANSFORMATION FOR ELEMENTOR (PAGE 152)
           ========================================================================== */

        /* 1. HIDE THE ACCIDENTAL PLACEHOLDER HEADING */
        .elementor-152 .elementor-element-f8b8810,
        .elementor-152 .elementor-element-6023d09 {
            display: none !important;
        }

        /* 2. PAGE CONTAINER & MODERN BACKGROUND */
        .elementor-152 {
            background: linear-gradient(180deg, #f8fafc 0%, #edf2f7 100%) !important;
            padding: 50px 20px 80px 20px !important;
        }

        .elementor-152 .elementor-element-fbf9302 {
            max-width: 1180px !important;
            margin: 0 auto !important;
        }

        .elementor-152 .elementor-element-fbf9302 > .e-con-inner {
            display: flex !important;
            flex-direction: row !important;
            gap: 32px !important;
            align-items: stretch !important;
        }

        @media (max-width: 991px) {
            .elementor-152 .elementor-element-fbf9302 > .e-con-inner {
                flex-direction: column !important;
                gap: 28px !important;
            }
        }

        /* 3. LEFT COLUMN: LUXURY MODERN FORM CARD */
        .elementor-152 .elementor-element-0348eff {
            flex: 1.4 !important;
            background: #ffffff !important;
            border-radius: 20px !important;
            padding: 40px 36px !important;
            box-shadow: 0 10px 30px rgba(2, 62, 138, 0.08) !important;
            border: 1px solid #e2e8f0 !important;
            box-sizing: border-box !important;
            transition: transform 0.25s ease, box-shadow 0.25s ease !important;
        }

        .elementor-152 .elementor-element-0348eff:hover {
            box-shadow: 0 16px 40px rgba(2, 62, 138, 0.12) !important;
        }

        /* Form Heading */
        .elementor-152 .elementor-element-a69e811 h2.elementor-heading-title {
            font-family: 'Poppins', sans-serif !important;
            font-size: 1.85rem !important;
            font-weight: 800 !important;
            color: #023E8A !important;
            line-height: 1.25 !important;
            margin-bottom: 6px !important;
        }

        /* Subtitle */
        .elementor-152 .elementor-element-809bf90 .description {
            font-size: 15px !important;
            color: #64748b !important;
            margin-bottom: 24px !important;
            line-height: 1.5 !important;
        }

        /* Form Fields Wrapper */
        .elementor-152 .elementor-form-fields-wrapper {
            display: flex !important;
            flex-wrap: wrap !important;
            gap: 16px !important;
        }

        .elementor-152 .elementor-field-group {
            margin-bottom: 0 !important;
            padding: 0 !important;
        }

        /* Modern Inputs Styling */
        .elementor-152 .elementor-field-textual {
            background-color: #f8fafc !important;
            border: 1.5px solid #cbd5e1 !important;
            border-radius: 10px !important;
            padding: 13px 16px !important;
            font-size: 14.5px !important;
            font-family: 'Open Sans', sans-serif !important;
            color: #1e293b !important;
            transition: all 0.2s ease !important;
            outline: none !important;
            width: 100% !important;
            box-sizing: border-box !important;
        }

        .elementor-152 .elementor-field-textual:focus {
            background-color: #ffffff !important;
            border-color: #EC7505 !important;
            box-shadow: 0 0 0 3.5px rgba(236, 117, 5, 0.18) !important;
        }

        .elementor-152 .elementor-select-wrapper select {
            background-color: #f8fafc !important;
            border: 1.5px solid #cbd5e1 !important;
            border-radius: 10px !important;
            padding: 13px 16px !important;
            font-size: 14.5px !important;
            color: #1e293b !important;
            font-weight: 600 !important;
            width: 100% !important;
            cursor: pointer !important;
            outline: none !important;
        }

        .elementor-152 .elementor-select-wrapper select:focus {
            border-color: #EC7505 !important;
            box-shadow: 0 0 0 3.5px rgba(236, 117, 5, 0.18) !important;
        }

        /* Submit Button */
        .elementor-152 .elementor-field-type-submit {
            width: 100% !important;
            margin-top: 10px !important;
        }

        .elementor-152 .elementor-button {
            width: 100% !important;
            background: linear-gradient(135deg, #EC7505 0%, #ff8c1a 100%) !important;
            color: #ffffff !important;
            font-family: 'Open Sans', sans-serif !important;
            font-size: 16.5px !important;
            font-weight: 800 !important;
            letter-spacing: 0.5px !important;
            padding: 16px 28px !important;
            border-radius: 10px !important;
            border: none !important;
            cursor: pointer !important;
            box-shadow: 0 6px 18px rgba(236, 117, 5, 0.35) !important;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
            display: flex !important;
            justify-content: center !important;
            align-items: center !important;
        }

        .elementor-152 .elementor-button:hover {
            transform: translateY(-2px) !important;
            box-shadow: 0 10px 25px rgba(236, 117, 5, 0.45) !important;
            background: linear-gradient(135deg, #df6b00 0%, #ff8002 100%) !important;
        }

        /* 4. RIGHT COLUMN: DYNAMIC CONTACT HUBS */
        .elementor-152 .elementor-element-8e5b0ee {
            flex: 1 !important;
            background: linear-gradient(145deg, #023E8A 0%, #0b2545 100%) !important;
            border-radius: 20px !important;
            padding: 36px 30px !important;
            color: #ffffff !important;
            box-shadow: 0 10px 30px rgba(2, 62, 138, 0.15) !important;
            display: flex !important;
            flex-direction: column !important;
            justify-content: space-between !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            position: relative !important;
            overflow: hidden !important;
        }

        .elementor-152 .elementor-element-8e5b0ee::after {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 160px;
            height: 160px;
            background: radial-gradient(circle, rgba(236, 117, 5, 0.35) 0%, transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        /* Main Heading in Right Card */
        .elementor-152 .elementor-element-eff5e8c h2.elementor-heading-title {
            font-family: 'Poppins', sans-serif !important;
            font-size: 1.6rem !important;
            font-weight: 800 !important;
            color: #ffffff !important;
            border-bottom: 2px solid rgba(255, 255, 255, 0.15) !important;
            padding-bottom: 12px !important;
            margin-bottom: 18px !important;
        }

        .elementor-152 .elementor-element-4b1a3e6 h2.elementor-heading-title {
            font-size: 13.5px !important;
            text-transform: uppercase !important;
            letter-spacing: 1px !important;
            color: #93c5fd !important;
            font-weight: 700 !important;
            margin-bottom: 4px !important;
        }

        /* Big Clickable Phone Call Block */
        .elementor-152 .elementor-element-4b3283c {
            background: #ffffff !important;
            border-radius: 12px !important;
            padding: 16px 20px !important;
            margin: 8px 0 20px 0 !important;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.18) !important;
            transition: transform 0.2s ease !important;
        }

        .elementor-152 .elementor-element-4b3283c:hover {
            transform: scale(1.02) !important;
        }

        .elementor-152 .elementor-element-4b3283c h2.elementor-heading-title {
            font-family: 'Poppins', sans-serif !important;
            font-size: 1.35rem !important;
            font-weight: 800 !important;
            color: #023E8A !important;
            margin: 0 !important;
            line-height: 1.3 !important;
        }

        .elementor-152 .elementor-element-4b3283c span {
            color: #EC7505 !important;
            display: block !important;
            font-size: 1.45rem !important;
            letter-spacing: 0.5px !important;
        }

        /* 24/7 Emergency Badge */
        .elementor-152 .elementor-element-8036fb4 h2.elementor-heading-title {
            background: rgba(236, 117, 5, 0.2) !important;
            border: 1px solid rgba(236, 117, 5, 0.4) !important;
            color: #ffb066 !important;
            padding: 8px 14px !important;
            border-radius: 8px !important;
            font-size: 13.5px !important;
            font-weight: 800 !important;
            letter-spacing: 0.5px !important;
            display: inline-block !important;
            margin-bottom: 20px !important;
        }

        /* Office Hours */
        .elementor-152 .elementor-element-c1c74ad h2.elementor-heading-title {
            font-size: 12.5px !important;
            text-transform: uppercase !important;
            letter-spacing: 0.8px !important;
            color: #93c5fd !important;
            font-weight: 700 !important;
            margin-bottom: 2px !important;
        }

        .elementor-152 .elementor-element-4672f22 h2.elementor-heading-title {
            font-size: 15px !important;
            font-weight: 700 !important;
            color: #ffffff !important;
            margin-bottom: 20px !important;
        }

        /* Email */
        .elementor-152 .elementor-element-add7e0a {
            background: rgba(255, 255, 255, 0.1) !important;
            border-radius: 10px !important;
            padding: 12px 16px !important;
            border: 1px solid rgba(255, 255, 255, 0.15) !important;
        }

        .elementor-152 .elementor-element-add7e0a h2.elementor-heading-title {
            font-size: 14px !important;
            font-weight: 700 !important;
            margin: 0 !important;
            word-break: break-all !important;
        }

        .elementor-152 .elementor-element-add7e0a font {
            color: #ffbc7d !important;
        }
    </style>
</head>
<body>
    <div style="background: #023E8A; color: #fff; text-align: center; padding: 40px 20px;">
        <h1 style="font-family: 'Poppins', sans-serif; font-size: 2.2rem; margin-bottom: 8px;">Contact Amarillo Roofing Contractor</h1>
        <p style="color: #cbd5e1; font-size: 16px;">Fast, Reliable & Free 21-Point Roof Estimates</p>
    </div>

    ${dumpHtml}
</body>
</html>`;

fs.writeFileSync('scratch/transformed_elementor_test.html', transformedPage);
console.log("Transformed Elementor test written to scratch/transformed_elementor_test.html");
