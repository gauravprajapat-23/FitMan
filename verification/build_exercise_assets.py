"""Build original equipment illustrations and deterministic catalog manifest.

Illustrations identify equipment only; they do not teach exercise technique.
Run with Python 3 + Pillow when deliberately updating the draft catalog.
"""
import hashlib
import json
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
CAT = ROOT / "assets/catalog"
OUT = CAT / "illustrations"
COLORS = {"bg": "#E9EFE3", "ink": "#233929", "accent": "#7C9C32", "steel": "#667A73"}


def draw_equipment(kind):
    im = Image.new("RGB", (640, 360), COLORS["bg"])
    d = ImageDraw.Draw(im)
    ink, accent, steel = (COLORS[k] for k in ("ink", "accent", "steel"))
    d.ellipse((78, 290, 562, 326), fill="#CAD6C1")
    def line(points, fill=ink, width=12):
        d.line(points, fill=fill, width=width, joint="curve")
    def box(rect, fill=ink, radius=10):
        d.rounded_rectangle(rect, radius=radius, fill=fill)
    if kind == "bodyweight":
        d.polygon([(110, 235), (470, 170), (554, 255), (195, 318)], fill=accent)
        d.polygon([(110, 225), (470, 160), (554, 245), (195, 308)], fill=ink)
        d.line([(130, 230), (470, 170), (535, 242), (195, 298), (130, 230)], fill=accent, width=5)
    elif kind == "barbell":
        line([(65, 183), (575, 183)], steel, 15)
        for x in (115, 145, 175, 465, 495, 525):
            box((x-15, 104, x+15, 262), ink if x in (115,525) else accent, 9)
        box((285, 173, 355, 193), ink, 6)
    elif kind == "dumbbell":
        for x, y in [(218, 138), (423, 230)]:
            line([(x-90, y), (x+90, y)], steel, 19)
            for end in (x-76, x+76):
                d.polygon([(end-30,y-37),(end+30,y-37),(end+47,y),(end+30,y+37),(end-30,y+37),(end-47,y)], fill=ink)
                d.ellipse((end-14,y-14,end+14,y+14), fill=accent)
    elif kind == "machine":
        line([(170, 290),(170,70),(450,70),(450,290)], steel, 18)
        line([(150,290),(480,290)], ink, 14)
        box((190,125,248,270), ink)
        for y in range(139,263,20): line([(195,y),(243,y)], accent, 4)
        box((306,205,405,226), ink)
        box((330,128,350,213), accent)
        line([(350,226),(350,290)], steel, 14)
        line([(260,100),(399,100),(399,171)], ink, 10)
    elif kind == "cable":
        for x in (150,490):
            line([(x,290),(x,55)], steel, 18)
            box((x-35,115,x+35,265), ink)
            for y in range(130,257,20): line([(x-29,y),(x+29,y)], accent, 4)
            d.ellipse((x-13,55,x+13,81), fill=accent)
        line([(150,61),(490,61)], steel, 14)
        line([(150,70),(250,165)], ink, 6)
        line([(490,70),(390,165)], ink, 6)
        box((233,158,274,173), ink)
        box((367,158,408,173), ink)
    else:
        raise ValueError(kind)
    im.save(OUT / f"{kind}.png", optimize=True)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def build():
    OUT.mkdir(parents=True, exist_ok=True)
    kinds = ["bodyweight", "barbell", "dumbbell", "machine", "cable"]
    for kind in kinds:
        draw_equipment(kind)
    alts = {
        "bodyweight": "Exercise mat for bodyweight training",
        "barbell": "Barbell with weight plates",
        "dumbbell": "Pair of dumbbells",
        "machine": "Generic selectorized exercise machine",
        "cable": "Dual pulley cable station",
    }
    exercises = []
    for part in ("upper", "lower", "core"):
        for row in json.loads((CAT / f"exercises_{part}.json").read_text()):
            kind = row["equipment"].removeprefix("equipment_")
            row["asset_path"] = f"assets/catalog/illustrations/{kind}.png"
            row["asset_alt"] = alts[kind] + " (equipment illustration, not exercise technique)"
            row["source_ref"] = "FitMan original draft; independent review pending"
            exercises.append(row)
    exercises.sort(key=lambda row: row["id"])
    manifest = {"version": 1, "review_status": "draft_pending_independent_review",
                "provenance": "Original FitMan draft text and equipment illustrations",
                "illustrations": [{"path": f"assets/catalog/illustrations/{kind}.png",
                                   "sha256": sha(OUT / f"{kind}.png"),
                                   "bytes": (OUT / f"{kind}.png").stat().st_size}
                                  for kind in kinds],
                "exercises": exercises}
    (CAT / "exercise_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    build()
