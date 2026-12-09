# Malden, Wash. - Milwaukee Road division depot, roundhouse and turntable

Malden (Whitman County) was the headquarters of the Columbia Division (Avery to Cle Elum, about 300 miles) from 1909. It had the depot, an eight-stall roundhouse with an 85 ft turntable, a boiler house, coal, sand and oil plants, ice houses, and from 1911 a separate headquarters (dispatchers') building. The dispatchers left for Spokane in 1914 and 1918, the roundhouse closed in December 1926, the depot came down in the 1970s-80s, and the town burned in the Babb Road fire of September 2020. Only the turntable pit and some concrete bases are left. Folder made 9 Dec 2026 (item 15 of Candidate_Structures_2.md, documentation grade C).

## What the models are
| Model | Status | Basis |
|---|---|---|
| Depot, 1909 | First shape, kit parts for G, O and HO | Photos about 1910, 1911 and 1974 (no plan found) |
| Roundhouse (8 stalls), 85 ft turntable, boiler house | First shape, kit parts for G, O and HO | Photo about 1910, 1915 fire photos, track map excerpt "8 tracks each 154.5 ft long" |

Depot ERA 1 = about 1910 (three chimneys, plank platform, dark colours, a guess). ERA 2 = 1974 (two chimneys and a round ventilator, cream walls, white trim, green roof, from a colour slide). ERA 2 is the default.

## Files
- OpenSCAD / Malden_Depot.scad and Malden_Roundhouse.scad: master models, built with the shared builder Stations / _common / rsw_depot.scad. SCALE 29 G (default), 48 O, 87 HO. PART "all" draws everything assembled and in colour; the kit parts are listed in each file header.
- OpenSCAD / Kit / *_G.scad, *_O.scad, *_HO.scad: stand-alone kit files (builder copied in, no BOSL2). Made from the masters; edit the master and remake them.
- STL / G, O, HO: one STL per kit part with all its pieces side by side (use "split to objects" in the slicer, or set SECTION = n in the kit file for one piece). Pieces fit a 240 mm bed. Stalls 2 to 7 are the same: print the "2to7_print6" files six times.
- Notes / Building_Instructions.md: kit guide for both buildings.
- Notes / Malden_review.jpg: OpenSCAD views (depot both eras, roundhouse, one stall).
- Reference: two Google Earth screenshots (Mar 2025 imagery).
- Reference / web: photos, the track map excerpt and MPL sheets gathered 9 Dec 2026, with INDEX.txt. Private reference only; the owners keep all rights.
- Blender renders: RSW / Blender / render_malden.py and "Render Malden.bat" (own script). Pictures go to RSW / Blender / Renders / Malden.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body (110 x 24 ft) | 1156 x 252 mm | 698 x 152 mm | 385 x 84 mm |
| Depot roof top | 229 mm | 138 mm | 76 mm |
| Depot platform (220 ft) | 2312 mm | 1397 mm | 771 mm |
| One stall, door wall to outer wall (97 ft) | 1020 mm | 616 mm | 340 mm |
| Turntable pit across the coping | 946 mm | 572 mm | 315 mm |
| Turntable bridge (85 ft) | 893 mm | 540 mm | 298 mm |
| Roundhouse, turntable and boiler house together | about 2.4 x 2.1 m | about 1.5 x 1.3 m | about 0.8 x 0.7 m |

## Known (from sources)
- Depot and roundhouse built 1909; the dispatcher's office was in the depot attic until the 1911 headquarters building. First Olympian stopped 29 May 1911.
- Depot: one storey, wood frame, drop siding over a wainscot, wide eaves on knee brackets, hip roofs: a long low hip and a taller hip over the west part (attic). MALDEN board on the end wall. 1974 colours cream, white and green.
- Roundhouse: 8 stalls, each track 154.5 ft long, 85 ft turntable with two leads, boiler house and office beside it; wood frame with drop siding, double hinged doors with glazed upper panels, a band of transom sash over the doors, one smoke jack per stall, a tall stack behind. Burned 23 Sep 1915, reopened 20 Jan 1916, closed Dec 1926.

## Estimates in the models (to check)
- Depot: 110 x 24 ft, 12 ft walls, roof pitches 6/12 and 9/12, 3 ft eaves, the tall block 40 ft long at the west end, every door and window place and size, operator's bay, platform size, about-1910 colours.
- Roundhouse: 9 degree stalls, door wall 100 ft and outer wall 197 ft from the turntable centre, walls 22 ft at the doors rising to 27 ft, doors 13 x 16 ft, windows, pits, jacks, boiler house 38 x 24 ft and its 62 ft stack, pit depth, lead bearings, plank-deck bridge, colours (RSW default light gray and dark gray).
- Which way the depot and roundhouse face on the ground. Google Earth (imagery 6 Mar 2025, checked 9 Dec 2026 on Shops): the old grade is now the Palouse to Cascades Trail, running roughly east-west between Pine Creek (north) and the town; the Malden trailhead parking loop (about 47.2312 N, 117.4650 W) sits on the old yard, with open grass and pines east of it. The roundhouse pits seen in the 2016 photo do not show clearly from the air. Screenshots are in Reference.

## Sources
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, Malden: https://www.milwelectric.org/?p=1565 (1910 postcard, 1911 Olympian views, roundhouse about 1910, 1915 fire, track map excerpt, 1974 Klawunder slide, 2016 foundation photos).
- HistoryLink essay 23552 (Malden): https://historylink.org/File/23552
- Spokesman-Review, 6 Sep 2021, history of Malden: https://spokesman.com/stories/2021/sep/06/history-of-malden-washington
- Spokane Historical, Historic Malden: From Boom to Bust: https://spokanehistorical.org/items/show/421
- Milwaukee Public Library, MRAC drawings 8510-8512 (Kittitas 1909 depot; sheet 8512 notes the office partition was also used at Malden). In copyright: reference only.
- Flickr search "MILW Malden Washington" (photo pages listed in Reference / web / flickr_malden.txt; the images could not be downloaded).

## Leads for exact sizes
- Great Northern Railway Historical Society, "Milwaukee Road map, Malden, 1916" (Right of Way and Track Map, item EBP2529): https://atom.pnrarchive.org/index.php/milwaukee-road-right-of-way-and-track-map-malden-washington-1916
- The full track map the milwelectric excerpt comes from (Allen Miller collection).
- 1919 Album of Depot Plans index (look for a Malden sheet) and the 1916-20 ICC valuation notes.
- Washington Rural Heritage (Whitman County Library) "Railroad roundhouse, Malden, about 1910".
