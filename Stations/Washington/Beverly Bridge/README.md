# Beverly Columbia River bridge (Milwaukee Road), Grant / Kittitas counties, Wash. - representative section

Chicago, Milwaukee & St. Paul Pacific Extension crossing of the Columbia River just west of Beverly. Built 1906-09: steel from the Pennsylvania Steel Co., concrete piers on bedrock in coffer dams (construction photos annotated "Bates & Rogers"). The Coast Division was electrified in 1919-20; the wire came down in 1972 and the supports were left in place. The line closed in 1980 and the State of Washington took the bridge. Listed on the National Register in 1982 (82004214). After a 2014 fire burned the deck, Washington State Parks rebuilt it for the Palouse to Cascades State Park Trail; it reopened in April 2022. Folder made 9 Dec 2026 (item 10 of the second Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| One Warren deck truss span (220 ft; 160 ft option) + the 269 ft Parker through truss + 3 piers | First shape | Span lengths measured on satellite imagery; truss types from NRHP and photos; depths, member sizes and catenary frames estimated |

- `OpenSCAD/Beverly_Bridge.scad`: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` = "1909", "electric" (default) or "trail"; `RAIL_H` = rail above the water (50 ft today, about 95 ft in 1909 at low water); `DECK` = 220 or 160. Print pieces through PART (see the file header and Notes).
- `OpenSCAD/make_kit.py` + `Make Beverly kit STLs.bat`: export every kit piece for HO, O and G.
- `STL/HO/`: the HO kit (33 pieces). `STL/Beverly_Bridge_O_kit_STLs.zip` (66), `STL/Beverly_Bridge_G_kit_STLs.zip` (115). All railroad era, `RAIL_H` 50, fit a 256 mm bed.
- `Notes/Beverly_Bridge_Building_Instructions.md`: parts list, printing and assembly for G, O and HO.
- `Notes/Beverly_Bridge_review.jpg`: OpenSCAD review views (electric era, 1909 as built, junction pier, 2022 trail deck).
- `Blender/render_beverly.py` + `Render Beverly bridge.bat` (own script). Stills go to `Renders/`.
- `Reference/`: Google Earth view and the satellite span measurement (Shops, 9 Dec 2026). The MPL construction photos are in `Reference/_raw` (public domain in the US per MPL), with the Esri tiles used for measuring.

## Model sizes (220 ft deck span + through span, RAIL_H 50 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Length | 5455 mm | 3296 mm | 1818 mm |
| Rail above the water | 526 mm | 318 mm | 175 mm |
| Deck truss depth | 336 mm | 203 mm | 112 mm |
| Through truss height | 441 mm | 267 mm | 147 mm |

## What the measurements show (Esri z19 imagery, about 0.2 m per pixel, pier to pier)
West abutment, deck girder approach spans of about 97 and 77 ft on steel bents (they replaced the wood trestle approach in 1915), seven deck truss spans of 158-160 ft, three of 218-220 ft, the **269 ft through span**, one 219 ft deck span, two more 160 ft deck spans, and the plate girder over SR 243 at the east end: about 3,000 ft in all. That fits "14 Warren deck trusses + 1 Parker through truss" (NRHP) and "just over 3,000 ft" (2023), not the 2,100 ft and 125 ft spans given on Waymarking. Panel points seen from above: about 26.7 ft (160 ft spans, 6 panels), 27.5 ft (220 ft, 8 panels), 26.9 ft (through span, 10 panels). The modern Google Earth 3D view does not show the steel well enough to measure heights.

## Estimates in the model (to check)
- **Truss depths and widths.** Deck trusses 26 ft (160) and 30 ft (220) between chord centres, 16 ft apart; through truss 32 ft at the hips and 40 ft at mid-span, 18 ft apart. Photo proportions (Roan 2006, Honan 2007, brownlg34 1970s) agree roughly; a drawing or the ICC valuation would settle them.
- **Piers.** 10 x 26 ft at the top, round ends, batter 1 in 24, coping; the stepped junction piers (deck truss on a ledge, through truss on a high block, bearings 9 ft apart) follow the photos but the sizes are guesses.
- **Height.** `RAIL_H` 50 ft over today's Wanapum pool is from photo proportions; 95 ft above the 1909 river is an estimate ("piers rise 85 ft above the river", NRHP summary).
- **Catenary.** Two-pole steel frames with a lattice cross girder at the deck-span ends and mid-span, wire dropped through the through truss and hung from its top struts. The 1970s and 2006-07 photos show frames on the deck spans and none on the through span; their exact design, spacing and the wire heights are estimates. The satellite image shows the pole lines still standing.
- Floor system, shoes, member sizes; the 2022 railing (64 in wire fabric) and slab are simplified; the five 2022 viewing bump-outs are left off.

## Sources
- MPL Milwaukee Road digital collection, "Columbia River Bridge", items 6896, 6906 ("Completed span pier 2-3", 28 Jan 1909), 6911 ("General view", 18 Feb 1909), 6912 and 6931 (site, Feb 1907), 6928 (train on the bridge, "Bates & Rogers"), 6932 (pier under construction). Downloaded on Shops 9 Dec 2026.
- Wikipedia, "Beverly Railroad Bridge" (14 Warren deck trusses, Parker through truss, deck plate girders, piers 85 ft above the river, catenary 1920s-1972, NRHP 1982, reopened April 2022): https://en.wikipedia.org/wiki/Beverly_Railroad_Bridge
- Washington State Parks press release, Beverly Bridge opening (85 ft high, 15 trusses, 2014 fire, April 2022): https://parks.wa.gov/node/916
- Exeltech, Beverly Bridge rehabilitation (3,000 ft, precast deck panels, 64 in railing, SR 243 screening): https://exeltech2023.squarespace.com/portfolio/hb7zs26l927eg9aatjwfabf3znj86e-3p9ck
- Bridgehunter's Chronicles, 2022 awards, "The Beverly Rail-to-Trail Viaduct" (just over 3,000 ft, panel spacing varies span to span, rehab details): https://bridgehunterschronicles.wordpress.com/2023/06/10/2022-bridgehunter-awards-in-the-category-best-restored-historic-bridge-the-beverly-rail-to-trail-viaduct/
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, Beverly (construction 1908, steel from Pennsylvania, 1915 approach rebuild, 1936-1979 photos): https://www.milwelectric.org/?p=1397
- Waymarking, Beverly Railroad Bridge (span list; lengths appear too short): https://www.waymarking.com/waymarks/WM8770_Beverly_Railroad_Bridge_Washington
- Flickr, viewed on Shops 9 Dec 2026 (reference only): brownlg34 "Milwaukee Road rolling east ACROSS THE COLUMBIA at BEVERLY, WA" (catenary frames); Dave Honan "Milwaukee Road Columbia River Bridge - Beverly, WA" (2007; stepped junction piers, portal); Thaddeus Roan "The Milwaukee Road Bridge, Beverly, Washington" (2006; deck truss, shoes, frames). Search: https://www.flickr.com/search/?text=Beverly%20bridge%20Milwaukee%20Columbia
- Google Earth at 46.832 N, 119.944 W, and Esri World Imagery tiles (viewed / downloaded on Shops 9 Dec 2026).

## Leads for exact dimensions
- ICC valuation (1917-20) and Milwaukee Road bridge records for the Columbia River bridge (MPL drawings index is not online; ask through the Greg request queue).
- NRHP nomination 82004214 text (NPGallery is blocked from the cloud; open it on Shops).
- Washington State Parks / Exeltech 2018 condition assessment and 2020 deck drawings (span list, truss depths, pier sizes).
- Engineering News or Railway Age Gazette, 1908-09, on the Pacific Extension Columbia River bridge.
