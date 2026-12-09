# Doty Bridge WH-60, Chehalis River at Doty, Wash.

Milwaukee Road bridge WH-60 on the Raymond - Willapa Harbor line, over the Chehalis River at Doty, Lewis County. The first bridge, a timber Howe through truss, went up on falsework in 1914 (MPL item 6707). It was replaced by a covered Howe truss built between July 1924 and January 1926 for $23,000: 150 ft long, 22 ft wide and 29.5 ft high, a "standard Milwaukee Road covered bridge" built by company forces, plain and unornamented. The housing kept rain off untreated ties and timber. Weyerhaeuser bought the line in 1936 and ran logging trains over it (later the Chehalis Western). The bridge was cut off from the line by 1965 and was derelict by 1976, when it was the last covered railroad bridge in Washington. It was put on the NRHP in 1982 (82004260), reported destroyed, and removed from the list on 16 July 1990. Nothing of it shows on the 2024 imagery. Folder made 9 Dec 2026 (item 10 of the third Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| 150 ft covered Howe through truss + pile trestle approaches (1926-1976); same truss uncovered as WH-60 in 1914 | First shape | NRHP / DAHP sizes (via Wikipedia), Lewis County Historical Museum photo P2735 (end view), MPL 6707 (1914 construction) |

- OpenSCAD / Doty_Howe_Truss_Bridge.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` ("covered" or "open"), `N_APPROACH` (trestle spans each end) and `RODS` set the scene. Print pieces through PART, PIECES, PIECE, HALF and END (see the file header and Notes).
- Doty_Howe_Truss_Bridge_HO.stl: assembled covered bridge, 2 approach spans each end, HO.
- STL / HO: every HO print piece (24 files). STL / Doty_Bridge_O_kit_STLs.zip (36 pieces) and Doty_Bridge_G_kit_STLs.zip (88 pieces). All fit a 256 mm bed. Remake them all with "OpenSCAD / Make Doty kit STLs.bat".
- Notes / Doty_Bridge_Building_Instructions.md: parts list, printing, painting and assembly.
- Notes / Doty_Bridge_review.jpg: OpenSCAD views (covered, open 1914, end view next to the museum photo).
- Reference / _downloads: MPL 6707 (WH-60 1914) and 6706, 6709, 6712 (other Washington Howe trusses), the museum photo, search results and logs. Reference / Google_Earth_2024-06_Doty_crossing_today.jpg.
- Blender: `RSW / Blender / render_doty.py` + "Render Doty bridge.bat" (own script). Stills go to `RSW / Blender / Renders / Doty Howe Truss Bridge`.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Truss / housing length | 1577 mm | 953 mm | 526 mm |
| Housing width | 231 mm | 140 mm | 77 mm |
| Housing height (skirt to ridge) | 321 mm | 194 mm | 107 mm |
| Truss depth | 279 mm | 168 mm | 93 mm |
| Truss centres | 194 mm | 117 mm | 65 mm |
| Portal opening, width x height above rail | 126 x 226 mm | 76 x 137 mm | 42 x 75 mm |
| Top of rail above low water | 252 mm | 152 mm | 84 mm |
| Each approach span | 168 mm | 102 mm | 56 mm |

## Estimates in the model (to check)
- **Housing.** 22 ft wide and 150 ft long are published. The 29.5 ft height is taken as bottom of the bottom chord to the ridge: eave 27.5 ft, roof rise 1.5 ft, overhang 9 in. The end view measured off the museum photo (with the 22 ft width as the scale) agrees within about a foot.
- **Portal opening** 12 ft wide and 21.5 ft clear above the rail, top corners clipped 2.75 ft at 45 degrees; two slots 3.5 ft x 5 in at 11.5 and 13 ft above the rail, left of the opening. All from the one photo; the other portal has not been seen, so the slots are mirrored.
- **Sides.** No photo of the sides was found. They are modelled as plain horizontal boards (10 in exposure) with no windows. Many railroad covered bridges had a light slot under the eaves; add one if a photo shows it.
- **Truss.** 10 panels of 15 ft, 26.5 ft deep, vertical end posts (as in the 1914 photo), truss centres 18.5 ft, all member sizes, 2 to 5 rods per panel point, floor system as Dungeness PA-130.
- **Approaches and piers.** 16 ft pile trestle spans and pile-bent piers, rail 24 ft above low water. The approach lengths and pier type are not known.
- **Colour.** The photo is black and white. Oxide red is a guess; weathered grey is just as likely.
- **1914 WH-60** is shown as the same truss without the housing. It may have been covered once finished; the 1914 photo shows it only during erection.

## Sources
- Wikipedia, "Doty Bridge" (from the NRHP nomination and the Centralia Daily Chronicle 1965-1976): https://en.wikipedia.org/wiki/Doty_Bridge
- NRHP Historic Bridges and Tunnels in Washington State thematic nomination (L. Soderberg, 1980), item 29, Doty Bridge, "the last standard Milwaukee Road covered bridge": https://npgallery.nps.gov/NRHP/GetAsset/1a0d2c7a-78c2-4c49-b6b8-ec19b4ac2e07 . NRHP 82004260; Washington DAHP property 26117.
- Lewis County Historical Museum, "Doty, WA covered RR bridge", object P2735 (Jesson collection): https://hub.catalogit.app/10164/folder/entry/17a37530-a803-11ed-9fcc-5b384716e3e8 . Viewed on Shops 9 Dec 2026; copy in Reference/_downloads for reference only.
- Milwaukee Public Library, Milwaukee Road Photograph Collection: item 6707 "Construction of Howe truss bridge WH-60 near Doty" (1914); items 6706, 6709 (WN-40 pony truss), 6712 for comparison. Downloaded on Shops 9 Dec 2026, reference only (MPL items may be under copyright).
- Wikipedia, "Weyerhaeuser Pe Ell Bridge" (a similar, smaller covered Howe pony truss on the same river, 1934).
- Google Earth, Doty, 46.6346 N, 123.2827 W (imagery 21 Jun 2024, viewed on Shops 9 Dec 2026): a modern bridge crosses the Chehalis at the listed coordinates; no trace of WH-60 visible.
- Flickr searched 9 Dec 2026 ("Doty covered bridge", "Doty bridge Chehalis"): only present-day photos of the modern crossing (Jimmy Emerson 2017) and the Willapa Hills Trail; no photo of the covered bridge.

## Leads for exact dimensions
- The NRHP individual nomination for 82004260 (photos, possibly a measured sketch); NPGallery search loads by script and was not reached.
- Lewis County Historical Museum: other prints (ca. 1960s, 1977, 1982) and the book *History of the Lewis County Rails* (Jill Kangas).
- Milwaukee Road standard covered Howe truss drawings (150 ft class), 1924 Coast Division bridge files.
