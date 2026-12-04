"""Generate README visuals for Useless Boxbot straight from the GameMaker project.

Usage (from the repository root):

    uv run --with pillow tools/make_previews.py

Reads the GameMaker Studio 2 (2.2.x, "mvc 1.0") project files:
  * sprites/<name>/<name>.yy  -> frame order ("frames"[].id) and origin
  * sprites/<name>/<frame-id>.png -> composite frame images
  * rooms/<name>/<name>.yy    -> background, tile and instance layers
  * tilesets/*/*.yy           -> tile size / source sprite

and writes PNG/GIF previews to docs/. Pixel art is upscaled with NEAREST.
Nothing in the project itself is modified.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / "docs"
DOCS.mkdir(exist_ok=True)

BG = (32, 22, 34, 255)  # dark purple close to the game's transition colour
LABEL = (226, 230, 151, 255)  # the game's "activated light" yellow

# Mechanism colours, copied from obj_game/Other_4.gml (green, light blue, red, dark blue)
MECH_COLORS = [(82, 130, 55), (145, 218, 180), (150, 83, 60), (69, 88, 102)]


# --------------------------------------------------------------------------- data
def load_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8-sig"))


class Sprite:
    def __init__(self, name: str):
        folder = ROOT / "sprites" / name
        meta = load_json(folder / f"{name}.yy")
        self.name = name
        self.id = meta["id"]
        self.w, self.h = meta["width"], meta["height"]
        self.xorig, self.yorig = meta["xorig"], meta["yorig"]
        self.fps = meta.get("playbackSpeed", 15) or 15
        self.frames = [
            Image.open(folder / f"{fr['id']}.png").convert("RGBA") for fr in meta["frames"]
        ]

    def frame(self, i: int) -> Image.Image:
        return self.frames[int(i) % len(self.frames)]

    def bbox(self, indices=None) -> tuple[int, int, int, int]:
        """Union of the non-transparent area of the given frames."""
        indices = range(len(self.frames)) if indices is None else indices
        boxes = [self.frames[i].getbbox() for i in indices]
        boxes = [b for b in boxes if b]
        if not boxes:
            return (0, 0, self.w, self.h)
        return (
            min(b[0] for b in boxes),
            min(b[1] for b in boxes),
            max(b[2] for b in boxes),
            max(b[3] for b in boxes),
        )


SPRITES: dict[str, Sprite] = {}
for d in sorted((ROOT / "sprites").iterdir()):
    if (d / f"{d.name}.yy").exists():
        SPRITES[d.name] = Sprite(d.name)
SPRITE_BY_ID = {s.id: s for s in SPRITES.values()}

OBJECTS: dict[str, dict] = {}  # object id -> {"name", "sprite"}
for d in sorted((ROOT / "objects").iterdir()):
    meta = load_json(d / f"{d.name}.yy")
    OBJECTS[meta["id"]] = {"name": meta["name"], "sprite": SPRITE_BY_ID.get(meta.get("spriteId"))}

TILESETS: dict[str, dict] = {}
for d in sorted((ROOT / "tilesets").iterdir()):
    yy = d / f"{d.name}.yy"
    if yy.exists():
        meta = load_json(yy)
        TILESETS[meta["id"]] = meta


def font(size: int) -> ImageFont.ImageFont:
    for candidate in (
        "/usr/share/fonts/TTF/DejaVuSans-Bold.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
    ):
        if Path(candidate).exists():
            return ImageFont.truetype(candidate, size)
    return ImageFont.load_default()


def scale(img: Image.Image, k: int) -> Image.Image:
    return img.resize((img.width * k, img.height * k), Image.NEAREST)


# --------------------------------------------------------------------------- GIFs
def save_gif(frames: list[Image.Image], path: Path, fps: float, k: int, bg=BG) -> None:
    out = []
    for f in frames:
        canvas = Image.new("RGBA", f.size, bg)
        canvas.alpha_composite(f)
        out.append(scale(canvas, k).convert("RGB"))
    out[0].save(
        path,
        save_all=True,
        append_images=out[1:],
        duration=int(1000 / fps),
        loop=0,
        optimize=False,
        disposal=2,
    )


def anim(name: str, indices, overlay: str | None = None, pad: int = 2) -> list[Image.Image]:
    spr = SPRITES[name]
    indices = list(indices)
    box = spr.bbox(indices)
    if overlay:
        ob = SPRITES[overlay].bbox(indices)
        box = (min(box[0], ob[0]), min(box[1], ob[1]), max(box[2], ob[2]), max(box[3], ob[3]))
    box = (box[0] - pad, box[1] - pad, box[2] + pad, box[3] + pad)
    frames = []
    for i in indices:
        f = spr.frame(i).copy()
        if overlay:
            f.alpha_composite(SPRITES[overlay].frame(i))
        frames.append(f.crop(box))
    return frames


def make_gifs() -> list[str]:
    made = []
    # obj_boxbot: frames 0-7 walk (right), 8-15 walk (left), 16-20 / 21-25 spin, 26-27 dead
    walk = anim("spr_boxbot", range(0, 8))
    save_gif(walk, DOCS / "boxbot_walk.gif", 12, 6)
    spin = anim("spr_boxbot", list(range(0, 8)) + list(range(16, 21)) + list(range(8, 16)) + list(range(21, 26)))
    save_gif(spin, DOCS / "boxbot_turn.gif", 12, 6)
    guns = anim("spr_boxbot", range(0, 8), overlay="spr_boxbot_gun")
    save_gif(guns, DOCS / "boxbot_guns.gif", 12, 6)
    made += ["boxbot_walk.gif", "boxbot_turn.gif", "boxbot_guns.gif"]

    # Enemy line-up: one GIF with every enemy animating side by side
    cast = [
        ("spr_wanderer_bot", range(0, 5)),
        ("spr_turret_bot", range(0, 8)),
        ("spr_flying_bot", range(0, 8)),
        ("spr_explosion", range(0, 8)),
    ]
    strips = [anim(n, idx, pad=4) for n, idx in cast]
    n = 40  # loop length in ticks
    w = sum(s[0].width for s in strips) + 8 * (len(strips) - 1)
    h = max(s[0].height for s in strips)
    frames = []
    for t in range(n):
        canvas = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        x = 0
        for s in strips:
            f = s[t % len(s)]
            canvas.alpha_composite(f, (x, h - f.height))
            x += f.width + 8
        frames.append(canvas)
    save_gif(frames, DOCS / "enemies.gif", 12, 4)
    made.append("enemies.gif")
    return made


# --------------------------------------------------------------------------- contact sheet
def make_contact_sheet() -> str:
    cells = [
        ("spr_boxbot", 0, "Boxbot"),
        ("spr_boxbot_gun", 0, "Gun upgrade"),
        ("spr_steam_item", 0, "Steam maker"),
        ("spr_guns_item", 0, "Guns item"),
        ("spr_box", 0, "Box"),
        ("spr_mirror_box", 0, "Mirror box"),
        ("spr_lever", 0, "Lever"),
        ("spr_sensor", 1, "Sensor"),
        ("spr_pressure_sensor", 0, "Pressure sensor"),
        ("spr_door_gears", 0, "Door gears"),
        ("spr_door", 0, "Door"),
        ("spr_elevator", 0, "Elevator"),
        ("spr_elevator_platform", 0, "Platform"),
        ("spr_laser_maker", 0, "Laser maker"),
        ("spr_laser_receptor", 0, "Laser receptor"),
        ("spr_wanderer_bot", 0, "Wanderer bot"),
        ("spr_turret_bot", 0, "Turret bot"),
        ("spr_flying_bot", 0, "Flying bot"),
        ("spr_medium_steam", 1, "Steam puff"),
        ("spr_explosion", 3, "Explosion"),
    ]
    k = 4
    cell_w, cell_h, label_h, cols = 200, 180, 28, 5
    rows = (len(cells) + cols - 1) // cols
    sheet = Image.new("RGBA", (cols * cell_w, rows * (cell_h + label_h)), BG)
    draw = ImageDraw.Draw(sheet)
    fnt = font(15)
    for n, (name, idx, label) in enumerate(cells):
        spr = SPRITES[name]
        f = spr.frame(idx)
        if name == "spr_boxbot_gun":
            base = SPRITES["spr_boxbot"].frame(idx).copy()
            base.alpha_composite(f)
            f = base
        box = f.getbbox() or (0, 0, f.width, f.height)
        img = f.crop(box)
        kk = k
        while (img.width * kk > cell_w - 20 or img.height * kk > cell_h - 20) and kk > 1:
            kk -= 1
        img = scale(img, kk)
        cx, cy = (n % cols) * cell_w, (n // cols) * (cell_h + label_h)
        sheet.alpha_composite(img, (cx + (cell_w - img.width) // 2, cy + (cell_h - img.height) // 2 + 6))
        tw = draw.textlength(label, font=fnt)
        draw.text((cx + (cell_w - tw) / 2, cy + cell_h + 2), label, font=fnt, fill=LABEL)
    sheet.convert("RGB").save(DOCS / "sprites_contact_sheet.png")
    return "sprites_contact_sheet.png"


def make_story_strip() -> str:
    """Title screen art + the six intro/ending cutscene frames (spr_scenes)."""
    title = SPRITES["spr_title"].frame(0)
    scenes = SPRITES["spr_scenes"]
    k = 3
    strip_w = len(scenes.frames) * (scenes.w * k + 8) - 8
    t = scale(title.crop(title.getbbox() or (0, 0, title.width, title.height)), 2)
    w = max(strip_w, t.width) + 32
    h = t.height + scenes.h * k + 48
    out = Image.new("RGBA", (w, h), BG)
    out.alpha_composite(t, ((w - t.width) // 2, 12))
    x = (w - strip_w) // 2
    for f in scenes.frames:
        out.alpha_composite(scale(f, k), (x, t.height + 32))
        x += scenes.w * k + 8
    out.convert("RGB").save(DOCS / "title_and_story.png")
    return "title_and_story.png"


# --------------------------------------------------------------------------- rooms
CREATION_ASSIGN = re.compile(r"^\s*(\w+)\s*=\s*(-?\d+(?:\.\d+)?|\"[^\"]*\")\s*$", re.M)


def creation_vars(room_dir: Path, inst: dict) -> dict:
    fn = inst.get("creationCodeFile")
    if not fn:
        return {}
    p = room_dir / fn
    if not p.exists():
        return {}
    out = {}
    for k, v in CREATION_ASSIGN.findall(p.read_text(encoding="utf-8", errors="replace")):
        out[k] = v.strip('"') if v.startswith('"') else float(v)
    return out


def walk_layers(layers):
    for layer in layers:
        yield layer
        yield from walk_layers(layer.get("layers") or [])


class TileSheet:
    def __init__(self, meta: dict):
        self.tw, self.th = meta["tilewidth"], meta["tileheight"]
        self.cols = meta["out_columns"]
        self.img = SPRITE_BY_ID[meta["spriteId"]].frame(0)
        self.cache: dict[int, Image.Image] = {}

    def tile(self, raw: int) -> Image.Image | None:
        if raw & 0x80000000 and (raw & 0x7FFFF) == 0:
            return None
        idx = raw & 0x7FFFF
        if idx == 0:
            return None
        if raw not in self.cache:
            sx, sy = (idx % self.cols) * self.tw, (idx // self.cols) * self.th
            t = self.img.crop((sx, sy, sx + self.tw, sy + self.th))
            if raw & (1 << 28):
                t = t.transpose(Image.FLIP_LEFT_RIGHT)
            if raw & (1 << 29):
                t = t.transpose(Image.FLIP_TOP_BOTTOM)
            if raw & (1 << 30):
                t = t.transpose(Image.ROTATE_270)
            self.cache[raw] = t
        return self.cache[raw]


def tile_solid(room: dict, name: str, px: float, py: float) -> bool:
    for layer in walk_layers(room["layers"]):
        if layer.get("name") == name and layer.get("modelName") == "GMRTileLayer":
            t = layer["tiles"]
            data = t.get("TileSerialiseData") or t.get("SerialiseData") or []
            w, h = t["SerialiseWidth"], t["SerialiseHeight"]
            tx, ty = int(px // 16), int(py // 16)
            if 0 <= tx < w and 0 <= ty < h:
                raw = data[ty * w + tx]
                return (raw & 0x7FFFF) != 0
    return False


def draw_sprite(canvas: Image.Image, spr: Sprite, idx: int, x: float, y: float, sx=1.0, sy=1.0, ox=0, oy=0):
    f = spr.frame(idx)
    if sx != 1 or sy != 1:
        w, h = max(1, int(round(f.width * abs(sx)))), max(1, int(round(f.height * abs(sy))))
        f = f.resize((w, h), Image.NEAREST)
        if sx < 0:
            f = f.transpose(Image.FLIP_LEFT_RIGHT)
        if sy < 0:
            f = f.transpose(Image.FLIP_TOP_BOTTOM)
    px = int(round(x - spr.xorig * abs(sx))) - ox
    py = int(round(y - spr.yorig * abs(sy))) - oy
    tmp = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    tmp.paste(f, (px, py))
    canvas.alpha_composite(tmp)


def render_room(name: str, crop_view: bool = False) -> Image.Image:
    """Composite a room: parallax backgrounds, tile layers and instance sprites.

    Runtime-only details (particles, lasers, elevator rails, GUI) are approximated
    or skipped; the result is a faithful *editor-style* preview of the level layout.
    """
    room_dir = ROOT / "rooms" / name
    room = load_json(room_dir / f"{name}.yy")
    rw, rh = room["roomSettings"]["Width"], room["roomSettings"]["Height"]
    view = (room.get("views") or [{}])[0]
    vw, vh = view.get("wview", 683), view.get("hview", 384)

    # Camera: follow Boxbot like obj_camera does, clamped to the room.
    cam_x = cam_y = 0
    if crop_view:
        for layer in walk_layers(room["layers"]):
            for inst in layer.get("instances") or []:
                if OBJECTS.get(inst["objId"], {}).get("name") == "obj_boxbot":
                    cam_x = min(max(inst["x"] - vw / 2, 0), rw - vw)
                    cam_y = min(max(inst["y"] - vh / 2, 0), rh - vh)
    cw, ch = (vw, vh) if crop_view else (rw, rh)
    ox, oy = int(cam_x), int(cam_y)
    canvas = Image.new("RGBA", (cw, ch), (64, 38, 60, 255))

    layers = sorted(
        (l for l in walk_layers(room["layers"]) if l.get("visible", True)),
        key=lambda l: -l.get("depth", 0),
    )
    parallax = {"background_0": 0.2, "background_1": 0.5, "background_2": 0.75, "background_3": 0.95}
    # Per obj_game/Step_0.gml: layer_x = cam_x * factor, layer_y = cam_y - 100
    preview_cam_x = cam_x if crop_view else 0
    preview_cam_y = cam_y if crop_view else max(0, rh - vh)

    for layer in layers:
        kind = layer.get("modelName")
        if kind == "GMRBackgroundLayer":
            spr = SPRITE_BY_ID.get(layer.get("spriteId"))
            if not spr:
                continue
            f = spr.frame(0)
            lx = preview_cam_x * parallax.get(layer["name"], 0) - ox
            ly = preview_cam_y - 100 - oy
            start = int(lx % f.width) - f.width
            for x in range(start, cw + f.width, f.width):
                canvas.alpha_composite(f, (x, int(ly))) if 0 <= int(ly) else canvas.paste(f, (x, int(ly)), f)
        elif kind == "GMRTileLayer":
            ts = TILESETS.get(layer.get("tilesetId"))
            if not ts:
                continue
            sheet = TileSheet(ts)
            t = layer["tiles"]
            data = t.get("TileSerialiseData") or t.get("SerialiseData") or []
            w = t["SerialiseWidth"]
            for i, raw in enumerate(data):
                tile = sheet.tile(raw)
                if tile is None:
                    continue
                x, y = (i % w) * sheet.tw - ox, (i // w) * sheet.th - oy
                if -sheet.tw < x < cw and -sheet.th < y < ch:
                    canvas.alpha_composite(tile, (x, y)) if x >= 0 and y >= 0 else canvas.paste(tile, (x, y), tile)
        elif kind == "GMRInstanceLayer":
            for inst in layer.get("instances") or []:
                obj = OBJECTS.get(inst["objId"])
                if not obj or not obj["sprite"]:
                    continue
                oname, spr = obj["name"], obj["sprite"]
                v = creation_vars(room_dir, inst)
                x, y = inst["x"], inst["y"]
                idx = inst.get("imageIndex", 0)
                sx, sy = inst.get("scaleX", 1), inst.get("scaleY", 1)
                mech = int(v.get("mech", 1 if oname in ("obj_elevator", "obj_door_gears", "obj_sensor") else 0))
                ci = None
                if oname == "obj_door_gears":
                    typ = int(v.get("type", 0))
                    idx = 0 if typ == 0 else 5
                    # obj_door_gears spawns its obj_door at an offset that depends on "type"
                    door = SPRITES["spr_door"]
                    draw_sprite(canvas, door, typ, x + [0, -48][typ], y + [48, -5][typ], ox=ox, oy=oy)
                    ci = ([22, 17][typ], [18, 23][typ])
                elif oname == "obj_elevator":
                    vertical = v.get("type", "vertical") == "vertical"
                    idx = 0 if vertical else 5
                    ptype = int(v.get("platform_type", 0))
                    draw_sprite(canvas, SPRITES["spr_elevator_platform"], ptype * 5, x + 24, y + 48, ox=ox, oy=oy)
                    ci = (40, 9)
                elif oname == "obj_lever":
                    ci = (2, 10)
                elif oname == "obj_sensor":
                    # m_support: pick the frame by which side touches a "platforms" tile
                    for frame, (px, py) in enumerate([(x - 2, y + 16), (x + 16, y + 34), (x + 34, y + 16), (x + 16, y - 2)]):
                        if tile_solid(room, "platforms", px, py):
                            idx = frame
                    ci = ([1, 26, 27, 1][idx], [7, 17, 21, 7][idx])
                draw_sprite(canvas, spr, idx, x, y, sx, sy, ox, oy)
                if ci and 0 <= mech < len(MECH_COLORS):
                    d = ImageDraw.Draw(canvas)
                    cx, cy = x + ci[0] - ox, y + ci[1] - oy
                    d.rectangle((cx, cy, cx + 4, cy + 4), fill=MECH_COLORS[mech] + (255,))
    return canvas


def make_rooms() -> list[str]:
    made = []
    shots = ["rm_level_1", "rm_level_5", "rm_level_9", "rm_level_15"]
    for name in shots:
        img = render_room(name, crop_view=True)
        scale(img, 2).convert("RGB").save(DOCS / f"{name}_view.png")
        made.append(f"{name}_view.png")
    # Full layouts of a few larger levels
    for name in ["rm_level_5", "rm_level_14", "rm_level_15"]:
        render_room(name).convert("RGB").save(DOCS / f"{name}_full.png")
        made.append(f"{name}_full.png")
    # Overview grid of every level (1-15), downscaled
    thumbs = []
    for i in range(1, 16):
        img = render_room(f"rm_level_{i}").convert("RGB")
        img.thumbnail((360, 220), Image.LANCZOS)
        thumbs.append((i, img))
    cols, cw, chh = 5, 372, 252
    grid = Image.new("RGB", (cols * cw, 3 * chh), BG[:3])
    d = ImageDraw.Draw(grid)
    fnt = font(14)
    for n, (i, img) in enumerate(thumbs):
        cx, cy = (n % cols) * cw + 6, (n // cols) * chh + 6
        grid.paste(img, (cx + (360 - img.width) // 2, cy + (220 - img.height) // 2))
        d.text((cx, cy + 224), f"Level {i}", font=fnt, fill=LABEL[:3])
    grid.save(DOCS / "levels_overview.png")
    made.append("levels_overview.png")
    return made


if __name__ == "__main__":
    produced = []
    produced += make_gifs()
    produced.append(make_contact_sheet())
    produced.append(make_story_strip())
    produced += make_rooms()
    for p in produced:
        print("docs/" + p)
