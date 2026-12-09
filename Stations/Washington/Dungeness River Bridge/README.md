# Dungeness River Bridge (PA-130), near Sequim, Wash.

Milwaukee Road (C.M.St.P.&P.) Port Angeles branch. The Seattle, Port Angeles & Western, a Milwaukee Road subsidiary, built the first bridge in 1915-16. The truss was renewed in 1930 to the same design. The east and west approach trestles were rebuilt as pile trestles in 1961 and 1964. Milwaukee Road trains ran until 1980 and Seattle & North Coast trains until 1985. The bridge is on the National Register (82004201, 1982) as one of the last timber Howe through trusses in Washington. Today it is the centre of Railroad Bridge Park on the Olympic Discovery Trail, owned by the Jamestown S'Klallam Tribe. The branch was never electrified. Folder made 9 Dec 2026 (item 3 of the second Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| 156 ft timber Howe through truss + pile trestle approaches, railroad era (1930-1980) and trail era | First shape | NRHP form (156 ft truss, trestle spans), MPL 1922 photos MRB00165 (five views), Flickr 2007-2020 photos, Google Earth |

- OpenSCAD / Dungeness_River_Bridge.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `N_APPROACH` (trestle spans each end), `ERA` ("railroad" or "trail") and `RODS` set the scene. Print pieces through PART, PIECES, PIECE and HALF (see the file header and Notes).
- Dungeness_River_Bridge_HO.stl: assembled bridge, railroad era, 2 approach spans each end, HO.
- STL / HO, O, G: every print piece, cut to fit a 256 mm bed (132 files).
- Notes / Dungeness_River_Bridge_Building_Instructions.md: parts list, printing and assembly.
- Notes / Dungeness_River_Bridge_review.jpg: OpenSCAD review views.
- Reference: MPL photos of PA-130 (Lewis Photo, 14 Feb 1922, public domain in the US), a Milwaukee Road Howe truss in Washington for comparison (WH-52, 1924), Google Earth aerial (Oct 2025 imagery).
- Blender: `RSW / Blender / render_dungeness.py` + "Render Dungeness bridge.bat" (own script). Stills go to `RSW / Blender / Renders / Dungeness River Bridge`.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Truss length | 1640 mm | 991 mm | 547 mm |
| Truss height | 284 mm | 171 mm | 95 mm |
| Truss width over chords | 193 mm | 116 mm | 64 mm |
| Top of rail above the river bar | 210 mm | 127 mm | 70 mm |
| Each approach span | 168 mm | 102 mm | 56 mm |

## Estimates in the model (to check)
- **Height.** The NRHP form says the truss is "22 feet high". The 1922 broadside photos give about 26 to 30 ft overall, so the model takes 22 ft as the height above the deck and uses 27 ft from the bottom of the bottom chord to the top of the top chord.
- **Panels.** 12 panels of 12 ft on the top chord with the end posts battered 6 ft, from counting the rod groups in the 1922 photos (top chord about 0.92 of the bottom chord).
- Truss centres 17 ft; all member sizes; number of rods at each panel point (4 at the ends down to 2 at the middle); floor system (floor beams through the bottom chord, two double stringers, 8 x 8 x 10 ft ties at 14 in, 6 x 8 guard timbers); top laterals and portal knee braces.
- Approach bents (5 piles, outer two battered 1:4, 14 x 14 cap, X sway braces), 16 ft spans (NRHP: 610 ft in 38 spans), rail 20 ft above the gravel bar (NRHP: trestles 19 and 20 ft high).
- End piers as two pile bents. The 1922 photos show the west end on timber crib blocking after the December 1921 flood, which was probably temporary.
- Trail era: plank deck and simple timber railings. The 2015-16 steel west trestle, the 2022 east-end work and the steel replica truss announced in January 2026 are not modelled.

## Sources
- NRHP nomination form, Dungeness River Bridge, 82004201 (1982): https://npgallery.nps.gov/GetAsset/5950efa8-fc4d-42f9-b28c-e9e179c3c40f
- Wikipedia, "Dungeness River Bridge": https://en.wikipedia.org/wiki/Dungeness_River_Bridge
- Sequim Gazette, "Railroad Bridge's truss to be replaced due to wood deterioration" (17 Jan 2026): https://www.sequimgazette.com/2026/01/17/railroad-bridges-truss-to-be-replaced-due-to-wood-deterioration/
- Milwaukee Public Library, Milwaukee Road Photograph Collection (MRAC 19), "Bridge PA-130 over the Dungeness River near Sequim, WA", 1922: items 6894, 6907, 6918, 6924, 6930 (MRB00165_1 to _5). Howe truss WH-52 in Washington, 1924: item 6706. Viewed and saved on Shops, 9 Dec 2026.
- Flickr search "Dungeness River Railroad Bridge Sequim" (about 170 photos; e.g. LeeDo 2016, Jack and Petra Clayton, PhotosByGLP), viewed on Shops 9 Dec 2026: https://www.flickr.com/search/?text=Dungeness%20River%20Railroad%20Bridge%20Sequim
- Google Earth, Railroad Bridge Park, 48.0853 N, 123.1480 W (imagery 14 Oct 2025, viewed on Shops 9 Dec 2026). The river now runs under the west trestle; the truss stands over a dry gravel channel.
- PCAD building 9295: https://pcad.lib.washington.edu/building/9295

## Leads for exact dimensions
- Milwaukee Road standard Howe truss drawings (150 ft class) at MPL; not found in the online drawings so far.
- Jamestown S'Klallam Tribe 2025 inspection report and the 2026 steel replica design drawings will have measured member sizes.
- Washington State DAHP file for 82004201; Historic American Engineering Record has no record found yet.
