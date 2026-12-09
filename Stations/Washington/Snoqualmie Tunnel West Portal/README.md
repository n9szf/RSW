# Snoqualmie Tunnel West Portal, Rockdale, Wash.

Milwaukee Road (C.M.&St.P.) Coast Division, Snoqualmie Pass. Tunnel 11,894 ft, single track, bored 1912-14, opened 24 January 1915, electrified 1917, last train 15 March 1980; now the Palouse to Cascades State Park Trail. The west portal stands at the Rockdale end at the foot of a talus slope (about 47.3952 N, 121.4443 W; under trees in Google Earth, 9 Dec 2026). Folder made 9 Dec 2026, item 1 of Candidate_Structures_3.md. Companion to `Snoqualmie Tunnel East Portal`.

## Status
| Model | Status | Basis |
|---|---|---|
| West portal hood (two arches, side arcade, ribs, engraved cap), bore liner | First shape, kits for G, O and HO | Flickr photos (1978 railroad era, 2010s-2022 trail era); track opening taken as 17 ft (east portal, confirmed by Tom); lettering per MPL WA-1878 |

## What it looks like
A poured-concrete hood built out about 30 ft from the hill (estimate). Two round arches under a flat roof and a heavy cap: the track arch on the right (as you face it from Rockdale) and a side bay of the same height on the left, closed at the back by a wall with a low niche. The side bay's outer wall is an arcade of three round-headed openings on slender columns; transverse arch ribs inside both bays. "SNOQUALMIE TUNNEL" over "1912 - 1914" engraved in the cap, centred on the centre pier. The purpose of the side bay is not known (rock-fall shelter or room for a second track are guesses).

## Files
- `OpenSCAD/Snoqualmie_Tunnel_West_Portal.scad`: master file. Stand-alone (no libraries). `SCALE` 29 = G, 48 = O, 87 = HO. `PART` all / hood / liner / rock; `SECTION` (G/O hood pieces), `SITE`, `LETTERS`, `PRINT` (hood upside down for printing), `PAINT` (RSW paint convention).
- `Kit/<G scale 1-29 | O scale 1-48 | HO scale 1-87>/OpenSCAD/Snoqualmie_Tunnel_West_Portal_<G|O|HO>.scad`: stand-alone kit files with the scale set.
- `Kit/.../STL/`: print parts (hood: 1 piece HO, 2 O, 8 G; liner segment).
- `Notes/Building_Instructions.md`: printing, assembly, painting. `Notes/Snoqualmie_Tunnel_West_Portal_review.jpg`: OpenSCAD review views.
- `Reference/`: Flickr contact sheets and the Google Earth view (reference only, not for publication).
- Blender: `RSW/Blender/render_snoqualmie_west_portal.py` and `Render Snoqualmie Tunnel west portal.bat` (own script). Stills go to `RSW/Blender/Renders/Snoqualmie Tunnel West Portal`.

## Estimates in the model (to check)
- Scaled from one square-on photo with the track opening = 17 ft: overall 43.5 ft wide x 28.1 ft high; side opening 16 ft; both crowns 22.75 ft; corner piers 4.25 ft; centre pier 2 ft; cap 3.8 ft.
- Hood depth 30 ft and the three arcade bays: counted from side photos, not measured. Arcade openings 7.3 ft wide, springing at 12 ft. Rib spacing and size, wall and roof thickness, niche size, all projections.
- Lettering: name about 16.5 ft long in 10 in letters, date about 5.4 ft long in 5 in figures (from one close-up). Liberation Sans Bold stands in for the bevelled block letters.
- Concrete colour; talus and rock shapes.

## Leads
- PNR Archive WWAMP1988 "West portal ... at Rockdale" and "Milwaukee Road facilities at Rockdale" (catalogue only; ask the archive for scans).
- Standard portal drawings WA-218/250/254 (named on WA-1878; not online at MPL) and any 1912-14 drawing of the Rockdale hood: candidates for the Greg queue.
- Rockdale itself (boiler house, water tank, depot during construction; milwelectric.org) could make a scene with this portal.

## Sources
- https://www.flickr.com/photos/77751108@N00/19181049185/ (ebis50, front view used as the ruler)
- https://www.flickr.com/photos/120320833@N02/21778392662/ (Blair Kooistra, January 1978, railroad era)
- https://www.flickr.com/photos/155854792@N04/ (Microcosmologist II, west-portal-detail set, e.g. 32920399808, 39830818063, 46743598022)
- https://www.flickr.com/photos/takenji1989/52257636904/ ; https://www.flickr.com/photos/jeffconlin/10505126185/
- MPL WA-1878: https://content.mpl.org/digital/collection/MilwRoad/id/9468
- https://atom.pnrarchive.org/index.php/west-portal-of-the-milwaukee-road-tunnel-at-rockdale-washington-undated
- https://en.wikipedia.org/wiki/Snoqualmie_Tunnel ; https://en.wikipedia.org/wiki/Rockdale,_Washington ; https://www.milwelectric.org/?p=1303
