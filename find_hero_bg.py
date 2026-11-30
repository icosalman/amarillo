import json, re

with open("homepage_elementor_data.json", "r", encoding="utf-8") as f:
    data = json.load(f)

# Find the container that contains H1 (id: 76c69f3)
hero_container = None
def find_hero(elements, parent=None):
    for el in elements:
        if el.get("id") == "76c69f3":
            return parent or el
        if "elements" in el:
            res = find_hero(el["elements"], el)
            if res: return res
    return None

parent_hero = find_hero(data)
if parent_hero:
    print("Hero Parent ID:", parent_hero.get("id"))
    print("Hero Parent Settings:\n", json.dumps(parent_hero.get("settings", {}), indent=2))
else:
    print("Hero parent not found directly")

# Let's search all elements in data for background images
def find_all_bgs(elements):
    for el in elements:
        s = el.get("settings", {})
        bg = s.get("background_image", {})
        bg_mobile = s.get("background_image_mobile", {})
        if bg:
            print(f"Element {el.get('id')} BG: {bg.get('url')}")
        if bg_mobile:
            print(f"Element {el.get('id')} BG Mobile: {bg_mobile.get('url')}")
        if "elements" in el:
            find_all_bgs(el["elements"])

find_all_bgs(data)
