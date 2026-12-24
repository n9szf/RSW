# Milwaukee Road Union Depot, Everett Street, Milwaukee (1886)

HAND-BUILT station: the depot generator must not overwrite this folder.

The Milwaukee Road's Union Depot on Everett Street in Milwaukee, Wisconsin, as built in 1886 (architect E. Townsend Mix), with the 1889 power house and the train shed.

## What's here

| Folder | What it holds |
|---|---|
| `OpenSCAD/MILW_Everett_Street_1886_full_size.scad` | The model. It is generated, so edit the scripts below rather than this file. |
| `OpenSCAD/gen_everett_3d.py`, `gen_interior.py`, `gen_site.py` | The Python scripts that write the `.scad` (building, interior, and site with power house and train shed). |
| `Drawings 2D/Everett_1886_drawing_set.pdf` | The 14-sheet drawing set. |
| `Drawings 2D/*.pdf`, `*.dxf`, `*.py` | The single sheets as PDF and DXF, and the scripts that draw them. |
| `Drawings 2D/Everett_2D_decisions.md` | The best-guess decisions made where the drawings are missing. |
| `3D/make_everett_glb.py` | The Blender script that makes the 3D file. |
| `OpenSCAD/Everett_Street_1886_kit.scad`, `_kit_HO.scad` | The printable HO kit (see below). Generated, so edit `make_everett_kit.py`. |
| `Kit HO/` | The 14 HO print files (STL), ready to slice. |

The 3D file itself, `Everett_Street_1886_full_size.glb`, is on the [3d-models release](https://github.com/n9szf/RSW/releases/tag/3d-models) with the other 3D files. You can also see it in the [3D viewer](https://n9szf.github.io/RSW/) under Stations, Wisconsin.

## Using the model

- **Full size:** 1 unit = 1 foot. Set `U = 304.8` to work in millimetres.
- **For renders and VR, not printing.** The full-size model has its interior and is not a kit. For printing use the HO kit below.
- **Parts:** the `PART` variable picks one material group, for example `PART = "r_brick";`. Leave it empty (`PART = "";`) for everything.

## Where the drawings run out

Where original drawings were missing, the model uses best guesses based on the station drawings and the 1894 Sanborn map. Each guess is listed in `Drawings 2D/Everett_2D_decisions.md`. Corrections and photos are welcome.

## HO kit (rev 1, 20 Dec 2026 - not test-printed yet, TDQ-1154)

The 1886 building, outside only, at 1:87: 1.12 m long, 0.22 m deep, 0.65 m to the tower vane.
Open `OpenSCAD/Everett_Street_1886_kit_HO.scad`. `SHOW = "all"` shows it assembled; set `SHOW` to a part name (and `TILE` to the section number) to make one print. `LIST = true` lists the parts.
The kit is made by `OpenSCAD/make_everett_kit.py` from the full-size model, so it has every window, arch and door of the 2D set. To rebuild it after the full-size model changes:
`python3 make_everett_kit.py MILW_Everett_Street_1886_full_size.scad .` (run in the `OpenSCAD` folder).

**14 prints on a Bambu P1S** (files in `Kit HO/`; tallest part 246 mm, so leave the bed height at 250 mm or more):

| Part | Prints | What it is |
|---|---|---|
| walls_east, walls_west | 1 each | the emigrants' (east) and baggage (west) end blocks, with their stepped gables and end pavilions |
| walls_main_1 to walls_main_4 | 1 each | the main block, cut at x = 54, 98, 141, 178, 220 and 263 ft |
| walls_tower_base | 1 | the tower up to 60 ft, with the entrance arches and the main block beside it |
| tower_shaft | 1 | the tower from 60 to 118 ft, with the corner turrets |
| tower_top | 1 | clock gables, pyramid roof, turret cones, finial deck and vane rod |
| roof_east, roof_west | 1 each | the end-block roofs, with dormers, chimneys, lanterns and spires |
| roof_main | 3 | the main roof, with dormers, cross gables and chimneys; hole for the tower |

- **Walls** are hollow, 1.4 ft thick (about 5 mm), and open at the top. Floor ties 1 ft high across the bottom hold the street and track walls of each section together. Print upright, no supports.
- **Windows** are open: glaze from behind with clear sheet if you like. **Doors** are recessed panels.
- **Roofs** lift off. They drop over the wall tops, which locate them. The flat roof decks need tree supports underneath, and only there.
- **Tower:** glue walls_tower_base, tower_shaft and tower_top on top of each other (joints at 60.5 ft and 118 ft, just under the clock gables).

**Simplified from the full-size model:** no interior. The building stands on the sidewalk line, so the basement and the fall of the ground at the east end are left out (ESTIMATE). One chimney at the west end of the main block is carried down into the west roof, because it floats in the full-size model. Spire and finial rods are thickened to at least 0.9 mm. Not in the kit: carved ornament, cresting, the street porch (TDQ-570), the train shed (549 ft, about 1.9 m in HO), the power house and the platforms.

Review picture: `Notes/Everett_Street_1886_kit_HO_review.jpg` (made from the print files, not the model). Print list: `print_parts_kit.json`.

## Questions

[ribsideworks@gmail.com](mailto:ribsideworks@gmail.com)

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1950 (Everett Street scenes): not compared in detail. Model not changed.
