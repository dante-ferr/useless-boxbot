# Useless Boxbot

> A puzzle-platformer about a "defective" box-shaped robot who turns out to be the only one immune to the virus that took over his factory.

![Title screen and intro cutscenes](docs/title_and_story.png)

<p align="center">
  <img src="docs/boxbot_walk.gif" alt="Boxbot walking" height="150">
  <img src="docs/boxbot_turn.gif" alt="Boxbot turning around" height="150">
  <img src="docs/boxbot_guns.gif" alt="Boxbot with the gun upgrade" height="150">
</p>

![Level 15 preview](docs/rm_level_15_view.png)

## Play it / open it

| What | How |
| --- | --- |
| **Play (Windows build)** | **[gamejolt.com/games/useless_boxbot/509060](https://gamejolt.com/games/useless_boxbot/509060)**. Download *Useless Boxbot - Game Jam Edition* (v0.1.0) or the v0.1.1 package and run the `.exe`. No browser (HTML5) build was published. |
| **Open the source** | Install **GameMaker Studio 2 v2.2.x**, then *File → Open* `Useless Boxbot.yyp` and press **F5** (run). See [Opening in GameMaker](#opening-in-gamemaker) for newer versions. |
| **Rebuild the README images** | `uv run --with pillow tools/make_previews.py` (Python 3 + [uv](https://docs.astral.sh/uv/); nothing else needed) |

GameMaker is proprietary, so the game itself can't be built in a container or from the command line. The project files are complete, and the published build is on GameJolt.

## About the game

*Useless Boxbot* is a short 2D pixel-art puzzle-platformer made in GameMaker Studio 2 for the **first NoNeJam**, the one-week game jam of the NoNe GameMaker course community, in June 2020, where it **won 2nd place**. It was published on GameJolt on 22/06/2020 ([gamejolt.com/games/useless_boxbot/509060](https://gamejolt.com/games/useless_boxbot/509060), Windows build, playable there); the first package is called *"Game Jam Edition"*.

Why "first": the page carries the `#nonejam` tag, and the later editions ran on itch.io after it: [NoNeJam 2](https://itch.io/jam/nonejam2) (9–19 Jan 2021) and [NoNeJam 3](https://itch.io/jam/nonejam-3) (3–13 Jul 2021).

The story is told in an intro cutscene that you advance with Space (condensed from the in-game English text):

> On a distant planet inhabited by robots, Boxbot, a defective robot, has always been despised by the other robots for doing nothing. [...] One day the factory is infected by a virus. Boxbot's outdated circuits are incompatible with the virus, so he is the factory's last hope: he must reach the control room and defeat it.

You guide Boxbot through **15 factory levels** (`rm_level_1` to `rm_level_15`). To get through them you:

- pull **levers** and stand on **sensors** (or push boxes and enemies onto them) to power colour-coded mechanisms,
- ride **elevators** that move vertically or horizontally, and open **gear doors**,
- push **boxes** around to reach ledges and hold down sensors,
- avoid **lava pools**, spikes and three enemy types (wanderer, turret and flying bots),
- pick up two upgrades: the **steam maker** (a jetpack-like jump/glide with a limited steam bar) and **guns**.

The ending screen says the boss fight was planned for a future release. The game is fully bilingual (English / Portuguese, selectable on the menu), and your progress is saved between sessions.

<p align="center"><img src="docs/enemies.gif" alt="Enemies: wanderer bot, turret bot, flying bot, explosion"></p>

### Controls

Taken from the input code (`obj_boxbot/Step_0.gml`, `obj_lever/Step_0.gml`, `obj_game`, `obj_button`):

| Key | Action |
| --- | --- |
| ← / → | Walk (Boxbot spins around when changing direction) |
| Space | Steam jump / glide (after picking up the steam maker); hold to keep rising while steam lasts |
| X | Shoot (after picking up the guns) |
| Z | Interact (pull levers) |
| Esc | Restart the current level |
| Space | Advance the story cutscenes |
| Mouse | Menu: Play, Restart Progress, language selection |

## Screenshots (rendered from the project files)

These images were made by `tools/make_previews.py`. It reads the room `.yy` files and composites the parallax backgrounds, tile layers and placed instances. Runtime-only effects (steam particles, elevator rails, HUD) are not drawn.

| Level 1 | Level 5 |
| --- | --- |
| ![Level 1](docs/rm_level_1_view.png) | ![Level 5](docs/rm_level_5_view.png) |
| **Level 9** | **Level 15** |
| ![Level 9](docs/rm_level_9_view.png) | ![Level 15](docs/rm_level_15_view.png) |

All 15 levels:

![All levels overview](docs/levels_overview.png)

Sprites:

![Sprite contact sheet](docs/sprites_contact_sheet.png)

Full-size level layouts: [level 5](docs/rm_level_5_full.png), [level 14](docs/rm_level_14_full.png), [level 15](docs/rm_level_15_full.png).

## Technical highlights

Everything below comes from the GML in this repository:

- **String-based state machines** for every actor. Boxbot has `stop / moving / spinning / jumping / dead` states. Doors use `closed / rise / opened / lower`, elevator platforms use `start / to_end / end / to_start`, and enemies use `moving / fire / dead`.
- **Pixel-perfect custom collision** (`scr_collision`, `scr_collide`) that moves one pixel at a time against a list of solid objects *and* a `platforms` tile layer. It also handles **carry-over velocity** from moving elevator platforms and boxes underneath, and **crush detection**: Boxbot dies when squeezed between two solids.
- **Tile-based collision** with `tilemap_get_at_pixel` on the bounding-box corners and edges (`scr_tile_meeting`). A separate `damage` tile layer makes lava and spikes lethal.
- **Colour-coded mechanism system.** A global `global.mechanism[color][...]` table links *activators* (levers, sensors) to *receptors* (gear doors, elevators) through 4 colour channels, and every device draws its channel colour as a small indicator light. Sensors fade their activation in and out with `lerp` and can be mounted on any wall: they choose their orientation from the neighbouring tiles.
- **Box pushing.** `instance_place_list` finds the boxes Boxbot is pushing and slows him down while he moves them.
- **Inheritance hierarchy**: `obj_entity → obj_enemy_dad → obj_wanderer_dad → obj_wanderer_bot`, `obj_mechanism_dad → lever / sensor / elevator / door_gears`, `obj_item_dad → steam / guns item`.
- **Enemy AI.** Wanderer bots turn around at walls and ledges. Turret bots scan left and right with a ray march and fire a 3-bullet spread. Flying bots patrol between two points and, when they have line of sight (`collision_line`), release a ring of damaging steam.
- **Juice**: a hit-flash fragment shader (`shd_flash`), screen-fade room transitions, a 4-layer parallax background, a camera that follows Boxbot with `lerp`, an animated steam bar above Boxbot, particle steam/explosions and per-room music.
- **Data-driven text & scenes.** All UI and story strings sit in a localisation list (EN/PT-BR), and the cutscene sequence is a `ds_grid` of sprite, text and next room. Progress, upgrades and language are saved to `savedata.ini`.
- A **laser / mirror-box** puzzle mechanic and a **pressure sensor** were prototyped (`obj_laser*`, `obj_mirror_box`, `obj_pressure_sensor`) but aren't used in any level.

## Opening in GameMaker

- **Project format:** GameMaker Studio 2 **v2.2.x** (`.yyp` with `"mvc": "1.0"` resources and GUID-named sprite frames, from before the 2.3 project format). The project file doesn't record the exact IDE build.
- **GameMaker Studio 2 v2.2.x:** opens as-is.
- **GameMaker 2.3 / LTS and newer:** the IDE offers to convert the project when you open it. The only blocker found when a local copy was converted with **IDE 2.3.1.542** was an instance variable named `function` in `obj_button` (a reserved keyword since 2.3). It has since been renamed to `button_function` in `obj_button/Create_0.gml`, `obj_button/Step_0.gml` and the four menu-button creation-code files in `rooms/rm_menu/`, so no manual fix is needed after conversion. Recent GameMaker releases may not import 2.2 projects directly; if so, convert it in GameMaker LTS first.
- Target platform used for release: Windows, 60 FPS, 683×384 view scaled to 1366×768.

## Development period

| Evidence | Date |
| --- | --- |
| GameJolt page created / published | **2020-06-22** (UTC) |
| Build *"Game Jam Edition"* v0.1.0 | uploaded 2020-06-22 |
| v0.1.1 release | published 2020-07-02 (64-bit Windows build re-uploaded 2020-07-16) |
| First player comments on GameJolt | 2020-06-22 to 2020-08-04 |
| Git history (single "Backup" commit) | 2021-09-06, when the project was uploaded to GitHub, not when it was developed |

So the game was made in **June 2020** during the first NoNeJam, with a small post-jam update in early July 2020.

### Pre-AI project

Dante made this game in June 2020, at 14, before high school (he entered IFBA Campus Seabra in 2022) and about a year and a half after he started programming with a GameMaker course on 21 Nov 2018. It predates AI coding assistants (ChatGPT launched on 30 Nov 2022): all code and art were written by hand.

## Repository layout

```
Useless Boxbot.yyp   GameMaker Studio 2 (v2.2) project
objects/             36 objects with their GML events
scripts/             collision / animation helpers
rooms/               menu, cutscene room (rm_level_0), a template room and 15 levels
sprites/ tilesets/   pixel art (sprite frames are <frame-guid>.png)
sounds/ fonts/ shaders/
tools/make_previews.py   generator for the images in docs/
docs/                README images (generated)
```

## Credits

Game, code and art by Dante Ferreira (GameJolt: [@Aaroneye](https://gamejolt.com/@Aaroneye)). These free third-party sounds from freesound.org were credited on the GameJolt page:
[coolguy244e #266916](https://freesound.org/people/coolguy244e/sounds/266916/),
[SamsterBirdies #435692](https://freesound.org/people/SamsterBirdies/sounds/435692/),
[Vurca #315753](https://freesound.org/people/Vurca/sounds/315753/).
