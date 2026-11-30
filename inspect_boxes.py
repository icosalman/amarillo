import json

with open("homepage_elementor_data.json", "r", encoding="utf-8") as f:
    data = json.load(f)

box_widgets = []
def find_boxes(elements):
    for el in elements:
        w_type = el.get("widgetType")
        s = el.get("settings", {})
        if w_type in ["icon-box", "image-box"]:
            box_widgets.append({
                "id": el.get("id"),
                "type": w_type,
                "title": s.get("title_text", s.get("title", "")),
                "link": s.get("link", {}),
                "desc": s.get("description_text", s.get("description", ""))[:80]
            })
        if "elements" in el:
            find_boxes(el["elements"])

find_boxes(data)

print(f"Total Icon/Image boxes: {len(box_widgets)}")
for b in box_widgets:
    print(f"  [{b['type']}] ID={b['id']} | Title='{b['title']}' | Link={b['link']} | Desc='{b['desc']}'")
