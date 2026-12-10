# South Cle Elum, Wash. - Milwaukee Road Coast Division station group

Milwaukee Road (C.M.&St.P.) crew-change point in Kittitas County, on the electrified Coast Division. Folder made 28 Nov 2026. Tom chose this site on 28 Nov 2026.

## The buildings
| Model | Status | Basis |
|---|---|---|
| Passenger and freight depot (1909, "Type V") | First shape | NRHP text and HistoryLink: 132 x 24 ft, bell-cast hipped roof, dormers, operator's bay, freight room at the east end |
| Substation No. 24 (1917-19) | First shape | NRHP text: brick L plan, 40 ft high, gabled wings at right angles, tall steel windows in recessed bays, spur through wood doors on the west, brick rounds in the east and west gables |
| Freight house, standard 24 x 48 ft | First shape, TYPICAL | Album sheet 125 / drawing B-755 (Walworth, Mobridge). South Cle Elum had no separate freight house; it is added as a typical Milwaukee Road standard |
| Substation operator's bungalow (1919), one kit for all three | First shape | NRHP text (site IDs 5-7): 1 1/2 storey Craftsman, side gable, porch left of centre, scalloped vergeboards, knee brackets, 3-over-1 sash, flared shiplap skirt, cellar doors west, originally red. All dimensions estimated (32 x 24 ft). See Notes / Operator_Bungalow_Instructions.md |
| Trainmen's bunkhouse (1909, moved and enlarged 1920) | First shape | NRHP text (89000210 and 03000305): two-storey L-shaped wood frame, shiplap. Burned 2018, so it's modelled as it stood. See Notes / Bunkhouse_Building_Instructions.md |
| Coal and ice shed (1909-10) | First shape | NRHP text: 18 x 10 ft wood frame, shiplap, cedar shingle roof, east of the depot. See Notes / Coal_Ice_Shed_and_Oil_House_Instructions.md |
| Brick oil house (1908) with open shed | First shape | NRHP text: brick with an iron roof, 24 ft x 14 ft 8 in. Same instructions file as the coal and ice shed |
| Wooden water tank (1910) on concrete piers | First shape | NRHP text, measured on the surviving foundation |
| Eight-stall roundhouse and turntable (1910) | First shape | NRHP foundation survey. The roundhouse was demolished after 1927 and only foundations remain |

## Files
- OpenSCAD / South_Cle_Elum_Depot.scad, South_Cle_Elum_Substation.scad, South_Cle_Elum_Freight_House.scad: built with the shared depot builder (Stations / _common / rsw_depot.scad), in colour via PAINTS. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections yet.
- Notes / South_Cle_Elum_review.png: contact sheet of the three first-shape models.
- Notes / Building_Instructions.md: draft build guide for G, O and HO.
- OpenSCAD / South_Cle_Elum_Operator_Bungalow.scad, Notes / Operator_Bungalow_Instructions.md and Notes / South_Cle_Elum_Operator_Bungalow_review.jpg: the operator's bungalow (28 Nov 2026).
- OpenSCAD / South_Cle_Elum_Bunkhouse.scad, South_Cle_Elum_Coal_Ice_Shed.scad, South_Cle_Elum_Oil_House.scad, South_Cle_Elum_Water_Tank.scad, South_Cle_Elum_Roundhouse.scad: the yard structures (28 Nov 2026).
- Renders: RSW / Blender / Renders / South Cle Elum, made by RSW / Blender / render_cle_elum.py ("Render South Cle Elum.bat"), which has one BUILD entry per building.

## Model sizes
| Model | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot with platform | 1387 x 252 mm | 838 x 152 mm | 462 x 84 mm |
| Substation | 1009 x 841 mm | 610 x 508 mm | 336 x 280 mm |
| Freight house with platforms | 631 x 378 mm | 381 x 229 mm | 210 x 126 mm |
| Roundhouse building (pit 326 mm across in HO) | 1722 x 1827 mm | 1041 x 1104 mm | 574 x 609 mm |

## Estimates in the models (to check)
- Depot: wall and ridge height, roof pitch, window count and spacing, dormer size and places, size of the north kitchen addition, chimneys, platform, colours. Today it is painted red. The 1909-1980 Milwaukee Road colours are not confirmed.
- Substation: all plan dimensions, which wing is longer, bay count, window size, roof pitch, brick colour. The outdoor transformer and transmission steel is not modelled. Only the eight tower footings are shown, and their places are estimates.
- Freight house: door widths and colours.

## Sources
- NRHP nomination, South Cle Elum Yard (03000305, 2003): https://npgallery.nps.gov/pdfhost/docs/NRHP/Text/03000305.pdf
- HistoryLink essay 10642, South Cle Elum: https://www.historylink.org/file/10642
- Wikipedia, South Cle Elum Yard: https://en.wikipedia.org/wiki/South_Cle_Elum_Yard
- Cascade Rail Foundation (depot museum): https://www.milwelectric.org/visit/
- 1919 Album of Depot Plans (MPL record 6319), private reference: sheet 146 "Cle Elum, Wash. 1918" (still to get), sheet 27 24 x 48 standard freight house 1900 (still to get), sheet 125 Walworth freight house B-755.

## Leads for exact dimensions
- Album sheet 146, Cle Elum, Wash. 1918. This may be the depot's own plan.
- The NRHP cites the 1919 USRA "Cle Elum Trainmen's Building Plans", the 1921 station map, the 1925 Sanborn map, and the 1927 ICC valuation records.
- The Cascade Rail Foundation research archive (research.milwelectric.org) and the Friends of the South Cle Elum Depot.

---

# Roundhouse, boiler room and 85 ft turntable - version 2 (added 9 Dec 2026)

Batch 4 item 2 (Stations/Washington/Candidate_Structures_4.md). Replaces the 28 Nov first shape. Built 1909-10, steam only, taken down soon after 1927; the turntable was sold in 1937 to the Green Bay & Western. Pits, pylons and the turntable pit survive on the Iron Horse State Park trail (NRHP 03000305 sites 16-17). Turntable centre 47.18195 N, 120.95501 W.

## Files
- OpenSCAD / South_Cle_Elum_Roundhouse.scad: master (SCALE 29/48/87; PART all, roundhouse, stall, boiler, leanto, turntable, kit_* parts; ROOF, CUTAWAY, CUT_UPPER, BR_ROOF, INTERIOR, OPEN_DOORS, SITE).
- OpenSCAD / make_roundhouse_kit.py: remakes Kit / South_Cle_Elum_Roundhouse_G/_O/_HO.scad and, with `stl`, all 22 STLs per scale in STL / G, O, HO (about a minute).
- Notes / Roundhouse_Building_Instructions.md (v2) and South_Cle_Elum_Roundhouse_review.jpg (OpenSCAD views: assembled, cutaway, inside stall 4, outer wall).
- Blender: RSW / Blender / render_cle_elum_roundhouse.py + "Render South Cle Elum roundhouse.bat" -> Blender / Renders / South Cle Elum roundhouse (4 exterior + 4 cutaway stills). The old "roundhouse" entry in render_cle_elum.py draws the old shape.
- Reference: RSW / reference / Stations / South Cle Elum / Roundhouse (INDEX.txt): CWU Krueger 421 (1925), milwelectric c.1919-20 view, trail signs 6 and 8, ruins photos, Esri/Google satellite with NRHP rings, MPL 7315 Spirit Lake roundhouse for smoke-jack style.

## Known
NRHP: 8 stalls at 8 deg, 92 ft deep, pits 72 x 4 ft x 37 in with a stringer ledge 2 ft up, pylons 1 ft 5 in, boiler room at the outer W end of stall 1, water box in stall 8, pit 43/39 ft radius with a 4 ft ledge, pier 7 ft 5 in. Satellite: pit door ends 116-125 ft, outer ends 194-196 ft from the centre. 1925 photo: low door wall with 8 doors on square posts, roof rising outward to a clerestory sash band and tall outer wall, plain end walls, lean-to by the W doors, tall boiler house with two stacks.

## Estimates
Door wall at 108 ft and outer wall at 200 ft; all heights (18 ft doors wall, clerestory 22-27 ft, outer wall 28 ft); doors 12 x 15 ft; windows; smoke jacks (MPL 7315 style); boiler room 24 x 18 ft, 16 ft walls, 65 ft stacks; lean-to 38 x 9 ft; deck-girder bridge; interior fittings; colours.

## Leads
1925 Sanborn map of Cle Elum (South Cle Elum sheet); 1927 ICC valuation notes; the full-size Kerman c.1919-20 print (milwelectric was down on 9 Dec); Cascade Rail Foundation trail-sign originals.
