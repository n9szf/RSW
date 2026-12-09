# Milwaukee Road 100 kV transmission line, Coast Division, Wash.

The Milwaukee Road built its own three-phase 100,000-volt AC line along the right of way (1917-19) to feed Substations 21-28 on the Coast Division: Taunton 21, Doris 22, Kittitas 23, Cle Elum 24, Hyak 25, Cedar Falls 26, Renton 27, Tacoma 28. Power came from Washington Water Power and Puget Sound Traction, Light & Power through the Inter-Mountain Power Co. The line was almost all **single wood poles**, not steel towers. Steel appears only at the substations. Folder made 8 Dec 2026 (item 3 on Tom's list of 15 Washington structures).

## The four models (one OpenSCAD file, `STRUCT` picks one)
| STRUCT | What it is | Basis |
|---|---|---|
| `tangent` | Standard line pole. 50 ft cedar pole, one 12 ft crossarm with two 6-disc strings, top phase on a pole-top bracket, ground wire on top | 1916 Electrical Review article; 1978 Kooistra photo west of Kittitas (triangle head) |
| `longspan` | The same pole for spans of 450 ft and more: double crossarms and side guys | 1916 article, Curtis 1915 Fig. 4 |
| `deadend` | Two-pole anchorage (H-frame), double arms, 7-disc strain strings both ways with jumpers, 4 guys a pole. One at least every mile, and at angles of 10-30 degrees | 1916 article, Curtis 1915 Figs. 5 and 6 |
| `tower` | Steel terminal tower at Substation No. 24 on the NRHP footings (8 ft 4 in x 18 ft 3 in centres), dead-ending the line and the slack span to the building | NRHP 03000305 footings; MPL photo 8808 of the west gable entrance. Tower itself is **ESTIMATED** (no photo of it found yet) |
| `scene` | A short run (spans shortened to 150 ft) of two tangents, an anchorage and the tower, with wires. For renders only | |

## Files
- `OpenSCAD/MILW_100kV_Transmission_Line.scad`: stand-alone (no includes, no BOSL2). `SCALE` 29 = G, 48 = O, 87 = HO. `PART` = all, pole, arm, topbracket, hframe, strings, tower, footings. Estimates are listed in the file header.
- `STL/HO/`: HO print parts (pole, arm, top bracket, H-frame arm, footings, tower, string sprues).
- `Notes/Building_Instructions.md`: the build guide for G, O and HO.
- `Notes/100kV_Line_review.jpg`, `Notes/100kV_Line_scene_preview.jpg`: OpenSCAD previews.
- `RSW/Blender/render_100kv_line.py` + `Render 100 kV Line.bat`: Blender stills to `RSW/Blender/Renders/100 kV Transmission Line`. The scene shot loads `South Cle Elum/OpenSCAD/South_Cle_Elum_Substation.scad` so the tower stands on its west footing group.

## Model sizes
| Item | Real | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|---|
| Pole above grade | 43 ft | 452 mm | 273 mm | 151 mm |
| Pole butt / top | 14 in / 8 in | 12.3 / 7.0 mm | 7.4 / 4.2 mm | 4.1 / 2.3 mm |
| Crossarm | 12 ft | 126 mm | 76 mm | 42 mm |
| H-frame arm | 26 ft | 273 mm | 165 mm | 91 mm |
| Insulator disc | 10 in | 8.8 mm | 5.3 mm | 2.9 mm |
| 6-disc string | 3.9 ft | 41 mm | 25 mm | 14 mm |
| Steel tower, with peaks | 40 ft | 421 mm | 254 mm | 140 mm |
| Tower base (footing centres) | 18 ft 3 in x 8 ft 4 in | 192 x 88 mm | 116 x 53 mm | 64 x 29 mm |
| Conductor | 0.446 in | 0.39 mm | 0.24 mm | 0.13 mm |

## Known (sources)
- Wood poles of Western red cedar, 45 and 50 ft standard with 8 in tops, 45-80 ft where needed. Washington fir crossarms 4 3/4 x 5 3/4 in, braced with 1/4 x 2 in galvanized flats. 10 in porcelain discs, 6 per string on line poles and 7 on anchorages. Angle-iron drop brackets at the arm ends. Spans: 300 ft standard (Curtis), 440 ft (1916 article), and 1,200-1,400 ft over canyons. Double arms and side guys at 450 ft and over. Anchorages are two poles, heavily guyed with 4 guys a pole. *Electrical Review*, 30 Sep 1916, "Pole Lines of the C.M.&St.P."; Marston and Curtis, Nov 1915.
- Three 2/0 six-strand hemp-core copper conductors (0.446 in), plus one steel ground wire. Railroad-built tie lines, Taunton to Cedar Falls and Renton to Tacoma. *Journal of Electricity*, 1 Apr 1919; "Over the Mountains by Electric Power", 1920.
- The substation list and numbers are from the 1920 brochure.
- Substation No. 24 has eight concrete tower footings, in two groups of four, west and east. NRHP 03000305.
- The line enters No. 24's west gable through three wall bushings under a sheet-iron hood. Each conductor is dead-ended on a strain string on the wall above. MPL Milwaukee Road Archives item 8808 (and 7533), ca. 1920, viewed on Shops: https://content.mpl.org/digital/collection/MilwRoad/id/8808
- The 1978 photo shows tall single poles beside the track west of Kittitas: one string at the pole top and two at the crossarm ends. Blair Kooistra, "Hot Rail at West Kitty": https://www.flickr.com/photos/120320833@N02/36939072144 (all rights reserved; for reference only).
- Today (Google Earth, imagery 5/17/2026): the substation building stands west of the depot. Puget Sound Energy has a modern switchyard and pole yard just north-west of it. No steel or footings are visible from the air.
- The Washington NRHP multiple-property form (64500705) says the Wanapum-Hyak line still had its "single pole structures" when the utility proposed replacing them with H-frames.

## Estimates (to check, TDQ)
These are all listed in the .scad header: pole setting depth, butt size, arm position and length, the top-phase bracket, disc pitch and hardware, H-frame pole spacing and X-braces, guy leads, and every part of the steel tower (height, members, arms, which way it faces) and the colours. The NRHP gives the footing spacing as E-W 18 ft 3 in, so the model puts the long side along the line.

## Leads
- Marston and Curtis 1915 (milwaukeeroadarchives.com). Its Figs. 1-7 are drawings of each structure type, but the text-only copy did not include them. Saving the PDF on Shops and reading the figures would fix most estimates.
- General Electric Review, April 1920, "Electrification of the Coast and Cascade Divisions". The PDF is image-only; read it on Shops.
- Cascade Rail Foundation archive (research.milwelectric.org), Hyak and Cedar Falls substation photos.
- MPL Milwaukee Road Archives has no line photos under "transmission", "pole" or "tower". Its Kittitas and Beverly depot drawings (8510-8513, 8615) are useful to the Kittitas thread.
