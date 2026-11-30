with open("snippet_8_optimized.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

idx = s8.find("add_action( 'wp_footer'")
if idx == -1:
    idx = s8.find("add_action('wp_footer'")

if idx != -1:
    print(f"Found wp_footer at index {idx}, length of block:")
    footer_block = s8[idx:]
    print("Length of footer block:", len(footer_block))
    # print lines
    for line in footer_block.split('\n')[:50]:
        try:
            print(" ", line[:120])
        except Exception:
            pass
else:
    print("wp_footer not found")
