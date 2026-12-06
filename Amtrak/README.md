# RSW - Amtrak passenger cars

Started 1 Dec 2026. Amtrak cars in G (1:29), O (1:48) and HO (1:87), modelled in OpenSCAD, rendered in Blender on the aurora queue. One chat (thread) per car family; see the project docs `claude/Amtrak car handoffs - index.md` and `claude/Amtrak car chat starters.md`.

## Decisions (Tom, 1 Dec 2026)
- Amtrak cars have their own folder here, not the MILW fleet pipeline (except AM-10, which adds Amtrak paint to existing MILW kits).
- Default paint: **Phase VII** (2022 on: midnight blue and red separated by white arcs; door accent colour by class - green coach, light blue business, red first).
- Printer: **Bambu P1S**, 256 mm bed (236 mm usable). Bodies are cut into sections at window piers: an 85 ft car is about G 4-5 pieces, O 3, HO 2.

## Folders
- `common\` - shared library (`amtrak_common.scad`), paint table for Blender (`amtrak_phases.json`), test shell (`amtrak_test_shell.scad`).
- `notes\` - Amtrak notes.
- `Amfleet\`, `Superliner\`, `Horizon\`, `Viewliner\`, `Venture\`, `Heritage\` - one folder per car inside, each with `notes\`, `scad\`, `README.md`.

## Kit rules
- One stand-alone .scad per car: SCALE ("G" / "O" / "HO"), SECTION (-1 whole, 0.. print piece), PART, CAR_TYPE, PHASE.
- Paste `amtrak_common.scad` into the kit at release (kits must not need include<>).
- Use `section_plan(L, PIERS)` for the joints; pins from `joint_pin_holes`.
- Flutes on stainless cars (Amfleet, Viewliner, Heritage); Horizon is flat aluminium.
- Trucks: G and O printed from the shared truck library (Budd Pioneer, Waggon Union MD-76, GSI-G70, Siemens - asked of the truck chat); HO bought trucks. Kadee coupler pads.
- Anything not from a drawing or photo is marked ESTIMATE in the kit header.

## Tested
OpenSCAD 2021.01, 1 Dec 2026: test shell exports in all three scales; P1S plan G 5 / O 3 / HO 2 sections, every piece under 236 mm.
