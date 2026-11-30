import json

with open("homepage_elementor_data.json", "r", encoding="utf-8") as f:
    data = json.load(f)

text_widgets = []
def find_widgets(elements):
    for el in elements:
        widget_type = el.get("widgetType")
        settings = el.get("settings", {})
        if widget_type in ["text-editor", "heading", "icon-box", "image-box"]:
            editor_content = settings.get("editor", "")
            title_content = settings.get("title", "")
            text_widgets.append({
                "id": el.get("id"),
                "type": widget_type,
                "title": title_content,
                "editor": editor_content
            })
        if "elements" in el:
            find_widgets(el["elements"])

find_widgets(data)

with open("text_widgets_extracted.txt", "w", encoding="utf-8") as out:
    for idx, tw in enumerate(text_widgets):
        out.write(f"--- Widget #{idx+1} [ID: {tw['id']}, Type: {tw['type']}] ---\n")
        if tw["title"]: out.write(f"Title: {tw['title']}\n")
        if tw["editor"]: out.write(f"Editor:\n{tw['editor']}\n")
        out.write("\n")

print(f"Extracted {len(text_widgets)} widgets to text_widgets_extracted.txt")
