# Seabury Bridge (EE-70A), near Oakesdale, Wash.

Milwaukee Road (C.M.St.P.&P.) main line, Idaho Division, between Rosalia and Tekoa. At Seabury the line crossed the North Fork Pine Creek valley first on a 46-span timber trestle, 721 ft long and 67 ft high. About 1914-15 the trestle was replaced by bridge EE-70: a 130 ft steel Pratt through truss on concrete piers, with concrete arch approaches of 86 ft and 66 ft (EE-70A), and a Y-shaped concrete arch culvert for the creek (EE-70B). The truss crossed the Spokane & Inland Empire interurban (later Great Northern, then a BN grain branch), which ran along the valley on its own pile trestle, and a farm road. It made a three-level crossing. The Milwaukee crossing was never electrified (the Idaho Division gap, Avery to Othello). The interurban is gone; the farm road still runs under the bridge. **The bridge survives** on the Palouse to Cascades State Park Trail (photos 2016 and 2025), at 47.1996 N, 117.2063 W. Folder made 9 Dec 2026 (item 8 of the third Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| 130 ft Pratt through truss, two truss piers, west (86 ft) and east (66 ft) concrete arch approaches, interurban pile trestle and valley; railroad era (1915-1980) and trail era | First shape | MPL photos May 1915 (MRB00130, two views), Cascade Rail Foundation virtual tour (spans and history; photos 1975, 1976, 1979, 2016), Flickr photos 1979 (Doug Harrop), 2007, 2025, Google Earth |

- OpenSCAD / Seabury_Bridge.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` ("railroad" or "trail"), `SCENE` (valley and interurban) and `SKEW` (interurban angle) set the scene. Print pieces through PART, PIECES, PIECE, LEVELS, LEVEL, MIRROR and YSPLIT (see the file header and Notes).
- STL / HO: every HO print piece (19 files). STL / Seabury_Bridge_O_kit_STLs.zip (30 files) and Seabury_Bridge_G_kit_STLs.zip (60 files). All fit a 256 x 256 x 256 mm printer. "OpenSCAD / Make Seabury kit STLs.bat" remakes all three scales into STL / HO, O and G (double-click after a change).
- Notes / Seabury_Bridge_Building_Instructions.md: parts list, printing and assembly.
- Notes / Seabury_Bridge_review.jpg: OpenSCAD review views.
- Reference: MPL photos of EE-70 (May 1915, public domain in the US), Google Earth top view (Sept 2023 imagery), and a contact sheet of web photos 1975-2025 (copyright of their owners: reference only, do not publish).
- Blender: `RSW / Blender / render_seabury.py` + "Render Seabury bridge.bat" (own script). Stills go to `RSW / Blender / Renders / Seabury Bridge`.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Truss length (bearings) | 1366 mm | 826 mm | 455 mm |
| Truss height | 347 mm | 210 mm | 116 mm |
| Truss width over chords | 191 mm | 115 mm | 64 mm |
| West approach (beyond the truss pier) | 820 mm | 495 mm | 273 mm |
| East approach (beyond the truss pier) | 589 mm | 356 mm | 196 mm |
| Whole bridge, abutment end to abutment end | 2943 mm | 1778 mm | 981 mm |
| Rail above the farm road | 631 mm | 381 mm | 210 mm |
| Interurban rail above the road | 252 mm | 152 mm | 84 mm |

## Estimates in the model (to check)
- **Known:** truss 130 ft; approaches 86 ft (west) and 66 ft (east); 5 panels, Pratt, X counters in the centre panel, latticed portals and sway struts, two round arches on each approach (photos).
- **Truss:** 5 panels of 26 ft; 33 ft from the bottom of the bottom chord to the top of the top chord, scaled from the SD40-2s in the 1979 Harrop photo (top chord about 29 ft above the rail); truss centres 17 ft; all member sizes; floor beams 4.5 ft and stringers 3 ft deep.
- **Approaches** (scaled from the 1975 broadside photo): west = truss pier 10, arch 22, pier 7, arch 22, abutment 27 ft; east = truss pier 10, arch 20, pier 6, arch 20, abutment 10 ft. Arch crowns 15 ft below the rail, semicircular. Spandrel walls 16 ft over, truss piers 22 ft wide, batter 1:24. Ballasted deck with pipe railings on the parapets.
- **Which end is west:** from the 1979 photo of westbound train 201 (the longer approach is at the west end).
- **Heights:** rail 60 ft above the farm road (the old trestle was 67 ft high over the creek bed). Interurban rail 24 ft up, on a 6-span pile trestle. In the photos the interurban passes under the east half of the truss on a skew; the model sets it square to the valley (change SKEW).
- **Fill:** spill-through embankment slopes about 1.3:1, coming up to the foot of the approach piers. The concrete culvert EE-70B for the creek is not modelled.
- **Trail era:** plank deck on the ties inside the truss, gravel on the approaches (as in the 2016 photo).

## Sources
- Milwaukee Public Library, Milwaukee Road Photograph Collection (MRAC 19), "Bridge EE70 over Great Northern Railway tracks near Seabury, WA", May 1915: items 6872 (MRB00130, "Seabury Bridge") and 6871 (MRB00130_02). Public domain in the US (NoC-US). Viewed and saved on Shops, 9 Dec 2026. https://content.mpl.org/digital/collection/MilwRoad/id/6872
- Cascade Rail Foundation, "Palouse to Cascades Trail Virtual Tour - Pandora to Tekoa" (EE-70, EE-70A, EE-70B; photos by Allen Miller 1979, David Klawunder 1975 and 1976, Mark Borleske 2016 and later): https://www.milwelectric.org/?p=1650
- Flickr (viewed on Shops 9 Dec 2026): Doug Harrop Collection, Western Crossroads Railway Museum, "Seabury WA 08/10/1979" https://www.flickr.com/photos/193288719@N07/54130334453/ ; Eric Strang, "Milwaukee Road bridge - Seabury, WA" (2007) https://www.flickr.com/photos/cheneyeric/8470882445/ ; Theaty Hannington, "Seabury Bridge, Milwaukee Road" (2025) https://www.flickr.com/photos/196847189@N04/54851853141/
- OpenStreetMap (Palouse to Cascades State Park Trail, way 139934957 tagged bridge; old interurban grade, way 322514646), read through the Overpass API on Shops.
- Google Earth, 47.1996 N, 117.2063 W (imagery 15 Sept 2023, viewed on Shops 9 Dec 2026). The rural area has no 3D mesh, so the top view only shows the trail crossing the old interurban grade and the farm road.
- USGS GNIS: Seabury (locale), Whitman County, 47.1955 N, 117.2066 W (Oakesdale quadrangle).

## Leads for exact dimensions
- Milwaukee Road bridge drawings for EE-70 / EE-70A (MPL drawings index is not online) and the ICC valuation notes for the Idaho Division.
- Washington State Parks has trail bridge inspection reports for the Palouse to Cascades Trail (Malden to Tekoa) with measured spans and heights.
- A visit: tape the approach arches and the truss panel length from the trail deck.
