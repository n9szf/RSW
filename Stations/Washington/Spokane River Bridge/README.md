# Spokane River Bridge (EE-1406), near Spokane Bridge, Wash.

Milwaukee Road (C.M.St.P.&P.) Spokane - Dishman - McGuires line, the link from Spokane to the Metaline Falls branch (ex Idaho & Washington Northern). It crosses the Spokane River just east of the Washington-Idaho line, beside today's I-90, and runs on north of the freeway toward Post Falls and McGuires. Four deck plate girder spans on concrete piers, with an arched concrete viaduct at each end. The line was never electrified, so there is no catenary. Folder made 9 Dec 2026 (item 15 of the third Washington list). Grade C: one photo, no drawing.

**It survives.** Google Earth (July 2024 imagery, viewed from Shops 9 Dec 2026) shows the four spans and three river piers still standing, decked as a trail, at about 47.6957 N, 117.0396 W. That is a few hundred feet into Idaho, although the Milwaukee Road caption calls it "near Spokane Bridge, WA". Trees hide the two viaducts on the aerial views, so whether they still stand is not checked.

## Model
| Model | Status | Basis |
|---|---|---|
| Four 80 ft deck plate girder spans, 3 river piers, 2 end piers, west viaduct (2 arches) and east viaduct (5 arches), railroad era and trail era | First shape | MPL photo MRB00129 (1920), USGS 1973 quad, Google Earth 2024 |

- OpenSCAD / Spokane_River_Bridge.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` = "railroad" or "trail"; `GROUND` = 1 adds water and banks. Print pieces through PART, PIECES / PIECE (girder spans) and TX / TZ or CUT_X0 / CUT_X1 (tiles). Every estimate is flagged in the file header.
- OpenSCAD / make_kit.py + "Make EE-1406 kit STLs.bat": exports every print piece; viaducts and parapets are cut at column centres (G also at the crowns).
- Spokane_River_Bridge_HO.stl: the assembled bridge, railroad era, HO.
- STL / HO (18 files), STL / O (28), STL / G (65). The O and G folders are also zipped. All pieces fit a 240 mm square bed except the G river pier (250 x 253 mm high, needs a 256 mm bed).
- Notes / Spokane_River_Bridge_Building_Instructions.md: parts list, printing and assembly.
- Notes / Spokane_River_Bridge_review.jpg: OpenSCAD review views.
- Blender / render_spokane_river_bridge.py + "Render Spokane River bridge.bat" (own script). Stills go to Renders.
- Reference: the 1920 MPL photo (public domain in the US), USGS Liberty Lake 1973 map crop, three Google Earth views (2024). Reference / _raw holds the MPL search results and Flickr search pages.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Whole bridge, end to end (528 ft) | 5.55 m | 3.35 m | 1.85 m |
| One girder span | 830 mm | 502 mm | 277 mm |
| Top of rail above low water | 336 mm | 203 mm | 112 mm |
| River pier, footing to seat | 253 mm | 153 mm | 84 mm |
| East viaduct (5 arches) | 1450 mm | 876 mm | 483 mm |
| Viaduct width | 168 mm | 102 mm | 56 mm |

For a layout, the river section alone (four spans and the end piers) is 1.15 m in HO.

## Estimates in the model (to check)
Everything below is read from the one 1920 photo and the aerial views. No drawing has been found.
- Girder spans 80 ft centre to centre of bearings, girders 8 ft deep at 7 ft centres, stiffeners every 5 ft, six cross frames, bottom lateral X bracing. The photo shows four spans. The aerial gives a river about 245 ft wide, which fits four spans of 70 to 85 ft.
- Top of rail 32 ft above low water; girder seats 22.5 ft. From the photo, the piers stand about 2.2 girder depths above the water.
- River piers 7 ft along the track at the top with a 1 in 24 batter, 18 ft across with round ends, and a 1 ft coping. End piers are 10 ft with a back wall up to the viaduct deck.
- Viaducts: 22 ft clear openings between 4 ft full-width column walls (26 ft centres), 4 ft round haunches, 3 ft of deck at the crown, a ballasted deck 16 ft wide between 1 ft parapets, and 8 ft end blocks into the fills. The photo shows two openings at the west end and five at the east end, where the last one runs into the embankment.
- Ground under the viaducts: 12 ft (west) and 8 ft (east) above low water.
- Open deck of 8 x 10 in x 10 ft ties at 14 in, with 6 x 8 guard timbers.
- Trail era: a plain deck and pipe railings. Today's deck and railing were not checked up close.
- Colours: weathered concrete and black girders (the renders show the 1920 concrete lighter).

## Sources
- Milwaukee Public Library, Milwaukee Road Photograph Collection (MRAC 19), "Spokane River Bridge", "Spokane River bridge, EE-1406 near Spokane Bridge, WA", 1920, MRB00129, content.mpl.org MilwRoad item 6714 (NoC-US). Fetched on Shops 9 Dec 2026.
- MPL item 6917, "The Olympian crossing bridge near Spokane" (1938), is a tall steel trestle (the Latah Creek / High Bridge area in Spokane), not EE-1406. It is not used.
- USGS 7.5' Liberty Lake quadrangle, 1973: the C.M.St.P.&P. crosses the river just east of the state line. https://prd-tnm.s3.amazonaws.com/StagedProducts/Maps/HistoricalTopo/PDF/WA/24000/WA_Liberty%20Lake_241996_1973_24000_geo.pdf
- Route: "Spokane - Dishman - McGuires (on 22nd Subdivision - Metaline Falls line)", From the Panhandle to the Palouse blog: http://fromthepanhandletothepalouse.blogspot.com/2012/
- Idaho and Washington Northern Railroad (Milwaukee Road from 1914, later the Metaline Falls branch): https://en.wikipedia.org/wiki/Idaho_and_Washington_Northern_Railroad
- Google Earth, 47.6957 N, 117.0396 W, imagery 15 Jul 2024, viewed from Shops 9 Dec 2026.
- Flickr searches ("Milwaukee Road Spokane River bridge", "Spokane Bridge railroad", "Milwaukee Road Spokane Valley", "Milwaukee Road Coeur d'Alene bridge") on Shops, 9 Dec 2026: no photo of this bridge found.

## Leads for exact dimensions
- Milwaukee Road bridge records for EE-1406 (Valuation Section, Idaho Division) at MPL; the MPL drawings index is not online.
- Idaho Transportation Department or the trail owner (probably the North Idaho Centennial Trail; not checked) inspection reports for the trail bridge would give span lengths and pier sizes.
- A site visit or trail photos would settle the viaducts and the girder depth.
