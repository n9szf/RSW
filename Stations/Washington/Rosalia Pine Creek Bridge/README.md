# Rosalia, Wash. - Milwaukee Road Pine Creek concrete arch bridges (1914-15)

Bridges EE-90 A (east) and EE-90 B (west), 2.5 miles east of Rosalia, Whitman County, on the Puget Sound line. NRHP 82004310 "Rosalia Railroad Bridge" (1982). Folder made 8 Dec 2026 (item 15 on the Washington list).

**Never under wire.** Rosalia lies in the steam/diesel gap between the Rocky Mountain electrification (ending at Avery) and the Coast electrification (starting at Othello), so the model has no catenary. Today the bridges carry the Palouse to Cascades State Park Trail.

## What it is
Two reinforced-concrete open-spandrel arch bridges 334 ft apart on one 3-degree curve, replacing the 1907 timber trestle (2,177 ft). Built 1914-15 by the Milwaukee Road engineering department (chief engineer C. F. Loweth; J. F. Pinson, assistant engineer B&B, Seattle). Concrete was chosen partly for looks, as the bridges are seen from two other railways and the highway.

| Bridge | Crosses | Make-up (west to east) |
|---|---|---|
| West, EE-90 B, 502 ft | SR 271 highway, Spokane & Inland Empire interurban, Pine Creek, farm road | U-abutment, two deep concrete spans (one is the concrete-encased skew through girder over the highway), skew arch (west springing 14 ft higher), three arches 68 ft 6 in clear (77 ft 6 in centres), 60 ft steel deck plate girder, bent, short concrete span, 40 ft abutment |
| East, EE-90 A, about 290 ft | Northern Pacific (Palouse line, now BNSF / PCC) | abutment, two concrete spans, 100 ft arch (rise 50 ft), four concrete spans, abutment |

Both arches: two separate ribs joined by six ties, ribs 15 ft 3 in apart, round-headed spandrel openings 8 ft wide, solid concrete parapet with coping. The structure (not the floor) is split lengthwise into two units.

## Files
- `OpenSCAD/Rosalia_Pine_Creek_Bridge.scad` - both bridges in one parametric file, coloured through PAINTS (concrete, foundation, steel, ties, railing, ground). Uses `Stations/_common/rsw_depot.scad` for paint(). SCALE 87 = HO (default), 48 = O, 29 = G.
  - `BRIDGE` = "west" (default), "east" or "both" (with the 334 ft fill when GROUND=1).
  - `PART` = "all", "list", "span" (printed upside down, deck on the bed), "pier" (piers, bents, abutments).
  - `INDEX` picks the part (see `PART="list"`); `TX`/`TZ` cut a part into bed-sized tiles (`BED_X`, `BED_Z`, default 250 mm).
  - `CURVE` 1/0 (3-degree curve, broken at each support), `RAILING` 0/1 (pipe railing seen in 1998), `GROUND` 0/1 (rough terrain for renders).
- `Notes/Building_Instructions.md` - kit guide for HO, O and G.
- `Notes/Rosalia_review.png` - OpenSCAD review views.
- `Rosalia_West_Bridge_HO.stl`, `Rosalia_East_Bridge_HO.stl` - whole bridges in HO for viewing (print from the per-part files instead).
- Blender: `RSW/Blender/render_rosalia.py` + `Render Rosalia bridge.bat` (own script; pictures to `RSW/Blender/Renders/Rosalia Pine Creek Bridge`).

## Model sizes (whole bridge, deck to footing)
| Bridge | HO 1:87 | O 1:48 | G 1:29 |
|---|---|---|---|
| West (502 ft) | 1.76 m x 77 mm, 240 mm high | 3.19 m x 140 mm, 435 mm high | 5.28 m x 231 mm, 720 mm high |
| East (293 ft) | 1.03 m long, 230 mm high | 1.86 m long | 3.08 m long |
| One 68.5 ft arch span | 240 x 77 x 234 mm | 435 x 140 x 424 mm (4 tiles) | 720 x 231 x 701 mm (9 tiles) |

In G the full bridge is a garden landmark over 5 m long; one arch plus two piers (about 0.9 m) makes a good stand-alone section. Shorten by removing arches from the `WEST` list.

## Known vs estimated
Known (NRHP text, AREA 1916 Proceedings, Railway Age Gazette Feb 1916): span lengths above, east arch rise 50 ft, rib size and spacing of the east arch, six ties, 8 ft spandrel arches on 1 ft 6 in x 2 ft 8 in columns, ~30 ft solid wall over the east crown, 3-degree curve, single track, footings on gravel 12-19 ft down (east) / rock 4-10 ft below the creek.

Estimated (flagged in the .scad header): arch curve and west intrados rise (46 ft; the NRHP "rise of 62 ft" is read as springing to deck), deck height 62 / 60 ft, west rib 3.5 x 3.5-7 ft, number of spandrel openings, pier width 9 ft, deck width 20 ft, fascia and parapet, end-span lengths and bents, plate girder section, ground levels, concrete colour.

## Sources
- NRHP nomination 82004310 (Historic Bridges/Tunnels in Washington State TR): https://npgallery.nps.gov/GetAsset/07b7f305-7d2f-4463-846a-d93fda36a2ee
- "Rosalia Bridge Construction", Proceedings, American Railway Bridge and Building Association, 1916: https://milwaukeeroadarchives.com/Construction/1916%20Rosalia%20Bridge%20Construction,%20Proceedings,%20American%20Railway%20Bridge%20and%20Building%20Association.pdf
- Milwaukee Public Library, Milwaukee Road collection, "Concrete Arch Bridge over Pine Creek" (EE-90 A and B, June 1915), items MilwRoad 6693, 6867, 6869, 6876, 6884, 6886: https://content.mpl.org/digital/collection/MilwRoad/id/6693
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour - Rosalia: https://www.milwelectric.org/?p=1619
- Industrial History blog (photo collection, 1916 AREA figures): https://industrialscenery.blogspot.com/2023/09/1915-trailmilwaukee-road-rosalia-bridges.html
- Wikimedia Commons, Category: Rosalia Railroad Bridge; Flickr (C. Hanchey "Rosalia Railroad Bridge No. 1"; bill hooper, 20 Mar 1998); Google Earth (imagery 3/6/2025, 47.2222 N 117.3636 W).

## Leads for exact dimensions
- Railway Age Gazette, Feb 1916, and J. A. L. Waddell, *Bridge Engineering* (1916): both describe the bridges and may carry the elevation drawing.
- Milwaukee Road bridge plans for EE-90 A/B (MPL engineering drawings; ask through the Greg request queue, not by email).
- HAER/DAHP "Historic Bridges and Tunnels in Washington State" survey file.
