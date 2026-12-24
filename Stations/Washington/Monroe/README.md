# Monroe, Wash. - Milwaukee Road depot (Everett branch)

Long one-storey wood combination depot built in 1911 by M. L. Maltby for $2,841.29 (Waymarking). It survives at 321 North Lewis Street, Monroe (47.8585 N, 121.9702 W), and was a hair salon, the "Hair Depot", in 2009. The project notes say it was moved there about 1947. Kit made 23 Dec 2026 in the pattern of the Duvall depot.

## What the model is
| Model | Status | Basis |
|---|---|---|
| Monroe depot | Kit parts for G, O and HO, two eras | Five 2009 photos (photo-scaled) and the roof measured from three aerial sources |

No drawing was found. The roof size is measured; everything else is scaled from the photos, so treat the details as estimates (see below).

- **ERA 1 (default)** = as built, 1911-1930s: orange siding over a dark brown wainscot, white windows, shingle roof, brick chimney, MONROE boards. These colours come from the painted sign in front of the building, which is a modern painting and not a period record. GRAY = 1 paints it Milwaukee standard light gray and dark gray instead (estimate).
- **ERA 2** = the salon as photographed in 2009: dark red, white trim, green standing-seam roof, 1-over-1 windows, timber deck with railing.

## Which way round
x = 0 is the WEST (waiting room) end and x = 88 ft the EAST (freight) end. The track side is north (+y), the side with the three-window bay. Duvall is the other way round.

## Interior
INTERIOR = 1 draws a fitted interior, from west to east: waiting room (15 ft), agent's office with the bays (14 ft 6 in), second waiting room (17 ft), freight room (41 ft). CUT = 1 takes the roof off; CUT = 2 also cuts the walls at 7.5 ft. The whole interior is an ESTIMATE: no plan or interior photo was found. Kit part "interior" replaces "floor".

## Files
- OpenSCAD / Monroe_Depot.scad: the master model. SCALE 87 HO (default), 48 O, 29 G.
- OpenSCAD / Kit / Monroe_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files. Remake them with OpenSCAD / make_kit.py after any change to the master.
- STL / G, O, HO: one STL per kit part, ERA 1. The folder "ERA2 salon" inside each holds the eight parts that differ for ERA 2.
- Notes / Building_Instructions.md: build guide for all three scales.
- Notes / Monroe_Depot_review.jpg and Monroe_Depot_interior_review.jpg: OpenSCAD views.
- Renders / Monroe_renders_contact.jpg: contact sheet of the Blender pictures; full size in RSW / Blender / Renders / Monroe.
- Reference: photos, roof measurements and sources.txt.
- RSW / Blender / render_monroe.py and "Render Monroe.bat".
- Older first-shape model, kept because the station viewer uses it: OpenSCAD / Monroe_WA_Depot.scad (60 x 24 ft, sizes guessed, now known to be too short). Its README is Notes / README_first_shape_2026-12-23.md; Notes / Book page - Monroe.md and Story.json also still describe it.

## Model sizes (body 88 x 24 ft, roof 96 x 32 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 925 x 252 mm | 559 x 152 mm | 308 x 84 mm |
| Ridge height | 210 mm | 127 mm | 70 mm |
| Roof (one slope, print 2) | 1009 x 188 mm | 610 x 114 mm | 336 x 63 mm |
| Track platform (ERA 1) | 1093 x 126 mm | 660 x 76 mm | 364 x 42 mm |

## Known (from the photos and from above)
- Roof about 29.2 x 9.7 m (USGS), 29.6 x 10.0 m (Esri, Apr 2025), 29.3 x 10.6 m (OpenStreetMap). The model roof is 29.3 x 9.8 m.
- Gable roof, wide eaves all round with a boarded soffit, knee braces along the eaves and five under each rake.
- Narrow lap siding above a belt at the window sills, wide lap siding below it, narrow siding up into the gables, no corner boards.
- Track side, west to east: window pair, door, bay with three tall windows, door, two window pairs, two doors, window pair.
- Town side, west to east: X-braced freight door, bay with two small window pairs, door, two high square windows, large braced freight door.
- Two windows in each end wall.

## Estimates in the model (to check)
- Body 88 x 24 ft: the roof less 4 ft overhangs. One tape measure along the long wall would settle it.
- Floor 1 ft 5 in above grade, wall plate 12 ft above the floor, roof pitch 6 in 12 (give or take 1).
- Every opening place and size: projected from the photos, about +-1 ft. The doors, windows and freight doors on the two long walls came out within 1 ft of each other, and the knee braces came out evenly spaced, which supports the 88 ft length.
- Both bays 14 ft 6 in x 3 ft. The depth is hidden under the eaves. The town-side bay may be a later addition.
- ERA 1: 6-over-6 windows (seen today only in the town bay), one track-side freight door where two later doors are now, chimney place, platform, steps and all colours.
- Left out of ERA 2: air conditioners, gutters, vent pipes and electrical masts, the "321" number, the street sign.

## Sources
See Reference / sources.txt. The best remaining lead is a 9.1 MB PDF of historic photos collected by Buddie Williams (Historical Publications); its web site is gone and no archived copy was found.
