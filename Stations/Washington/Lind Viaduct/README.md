# Lind Viaduct (Milwaukee Road bridge EE194a), Lind, Adams County, Wash.

Chicago, Milwaukee & St. Paul (Pacific Extension, later Idaho Division) steel deck-girder viaduct over Lind Coulee and the Northern Pacific Pasco-Spokane main line (now the BNSF Lakeside Sub), just west / south of Lind. A long timber trestle (EE194, photographed 1907, MPL 6675) came first; it was replaced by this steel viaduct: a plain concrete abutment, four steel towers, **two arched concrete piers either side of the NP track**, a fifth tower, and an **arcaded concrete abutment** at the high end. 830 ft on 13 spans. Line closed 1980 and the steel was taken down; BNSF blasted one of the arched piers on 15 March 2014 for its double track. The arcaded abutment and one arched pier still stand beside the BNSF. **Not electrified**: Lind lies in the gap between the Coast (Othello) and Rocky Mountain (Avery) districts. Folder made 9 Dec 2026 (item 7 of the third Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| Crossing section (arcaded abutment, tower T5, both arched piers) and the whole 13-span bridge | First shape | MPL 6877 side view (layout and proportions), 6887 and 6889 (pier and arcade details), 830 ft / 13 spans (Cascade Rail Foundation), Google Earth |

- OpenSCAD / Lind_Viaduct.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `LAYOUT` "crossing" (default) or "full"; `ERA` "railroad" (1909-1980) or "ruins" (today); `RAIL_H` (70 ft). Steel towers adapted from the Tekoa trestle file (sister viaduct of 1908), now battered along the track as well as across it, as the photo shows.
- OpenSCAD / make_kit.py + "Make Lind kit STLs.bat": exports every print piece for one or all scales and splits each until it fits a 250 mm bed.
- STL / HO (33 loose files), Lind_Viaduct_O_kit_STLs.zip (67), Lind_Viaduct_G_kit_STLs.zip (112): whole bridge, every piece within 250 mm.
- Notes / Lind_Viaduct_Building_Instructions.md: sizes, parts list, printing and assembly for HO, O and G.
- Notes / Lind_Viaduct_review.jpg: OpenSCAD review views beside MPL 6877.
- Blender / render_lind.py + "Render Lind viaduct.bat" (own script): five stills to `Renders` (crossing as in 6877, from the NP track, arcade close-up, all 13 spans, ruins today).
- Reference / MPL 6675, 6877, 6887, 6889 (public domain in the US per MPL; reference copies), Google Earth views of the site.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Crossing section incl. arcade | 4220 mm | 2550 mm | 1407 mm |
| Whole bridge | 9985 mm | 6033 mm | 3328 mm |
| Top of rail (70 ft) | 736 mm | 445 mm | 245 mm |

## Layout read from MPL 6877 (all estimates)
Arcade | 80 ft | T5 tower 60 ft | 60 ft | pier P2 | 90 ft over the NP | pier P1 | 60 ft | T4 60 ft | 60 ft | T3 60 ft | 60 ft | T2 60 ft | 60 ft | T1 60 ft | 60 ft | plain abutment = 13 spans, 830 ft.

## Estimates in the model (to check)
- **Span plan.** Measured on the 1909-10 side photo (6877) near T5, where foreshortening is least: the tower span is about equal to the girder spans, the NP span about 1.3-1.4 times and the arcade span about 1.3 times. Fitted to the published 830 ft: 11 x 60 + 80 + 90. Lengths are parameters (`TS`, `GS`, `AS`, `NPS`).
- **Height.** Top of rail 70 ft above the NP rail, from T5's height-to-width ratio in 6877. Ground under T4-T1 rising 6 to 36 ft and the far abutment, read from the same photo.
- **Piers.** Cap 27 x 19 ft, shaft 24 x 16 ft at the top, 1 in 24 batter, 12 ft round-headed opening through the pier across the track (seen broadside in 6877, on the side face in 6887).
- **Arcade.** End tower 16 x 20 ft with arches in its end and side faces; two side walls 2.5 ft thick with four 20 ft bays and 13 ft arches, crowns 6 ft under the coping, bottoms following a 1.2 : 1 embankment. Google Earth shows the remaining arcade about 30 m long, NW of the BNSF.
- Girders 7 ft deep on 7 ft centres; tower members, pedestals and deck as Tekoa; handrail on one side (6877, 6887); ties 8 x 8 x 10 ft at 14 in.
- The real tower members are latticed; the kit prints them solid.
- The NP crosses at a skew; the model squares it.

## Sources
- Milwaukee Public Library, Milwaukee Road Archives (viewed and downloaded on Shops 9 Dec 2026; "believed to be in the public domain under the laws of the United States"): 6675 "Lind Viaduct, EE194" (1907 panorama, timber trestle with a train) https://content.mpl.org/digital/collection/MilwRoad/id/6675 ; 6877, 6887, 6889 "Bridge EE194a" (steel viaduct, pier and arcade close-ups) https://content.mpl.org/digital/collection/MilwRoad/id/6877 , /id/6887 , /id/6889
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, Lind (EE194A, 830 ft, 13 spans; first a timber trestle; concrete piers either side of the NP; 1979 photo over Lind Coulee and the BN; BNSF pier demolition 15 March 2014): https://www.milwelectric.org/?p=1446
- D. J. Cooley, "Lind, WA" (2020 photo; viaduct crossed the NP west of town, only the concrete supporting structure remains): https://djcooley.com/railfan/location/WA/BNSF_Lakeside/wa_lind.htm
- RailPictures.Net 418025 (concrete abutments and pillars still stand) and 302137 ("only part of the old viaduct still stands"): https://www.railpictures.net/photo/418025 , https://www.railpictures.net/photo/302137
- Flickr (searched on Shops 9 Dec 2026, reference only): "Crossing the NP, Lind, Washington, June 8, 1979" (Train 200 on the bridge); "Past the Milwaukee Road Stonehenge" (1995, the arcade, https://www.flickr.com/photos/120320833@N02/51590760633/); "Trestle Remains"; "Former Milwaukee Road Trestle (Lind WA)" ("just south of Lind"); "Milwaukee Road viaduct. Lind, Washington"; "MILW remnants, Lind, Washington"; "In the shadow of the Milwaukee"; "ABANDONED MILW OVERPASS, LIND, WA 2012"; "Milwaukee Relics". Search: https://www.flickr.com/search/?text=Milwaukee%20Road%20Lind
- Google Earth (imagery 1 Jul 2026, viewed on Shops 9 Dec 2026): arcaded abutment about 46.9677 N, 118.6435 W; arcade to the far embankment about 300 m.

## Leads for exact dimensions
- ICC valuation records and Milwaukee Road bridge records for EE194 / EE194a (span list, pier drawings). MPL drawings index is not online.
- Cascade Rail Foundation research archive (research.milwelectric.org); Milwaukee Road Historical Association.
- A site visit: the arcade and the standing pier can be measured from the BNSF right of way edge (permission needed).
