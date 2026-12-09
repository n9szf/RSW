# Tokul Creek Trestle (Milwaukee Road bridge FF-842), near Snoqualmie, Wash.

Rib Side Works, 9 Dec 2026. Washington list 3, item 2. First-shape model of the whole bridge, for review.

Curved framed-timber trestle with a 75 ft steel deck girder over Tokul Creek on the Everett branch (Cedar Falls - Snoqualmie - Duvall - Everett). Built 1911, stringers renewed 1949, line abandoned 1973, concrete trail deck 1989, King County rehab 2015-16. It **survives** on the Snoqualmie Valley Trail (about 47.5571 N, 121.8243 W). The Everett branch was never electrified, so no catenary.

## Files
| Path | What |
|---|---|
| `OpenSCAD/Tokul_Creek_Trestle.scad` | stand-alone model and kit file (no includes). `PART="all"` is the assembled bridge; the header lists every print piece |
| `OpenSCAD/make_kit.py`, `Make Tokul kit STLs.bat` | export all kit STLs for HO, O and G, splitting pieces to a 245 mm bed, and write `..._parts.txt` |
| `STL/HO`, `STL/Tokul_Creek_Trestle_O_kit_STLs.zip`, `STL/Tokul_Creek_Trestle_G_kit_STLs.zip` | kit STLs (HO 29 files loose; O 36 and G 56 files zipped to keep the Drive copy quick, each with its parts list) |
| `Notes/Tokul_Creek_Trestle_Building_Instructions.md` | parts, bent table, printing, assembly, paint |
| `Notes/Tokul_Creek_Trestle_review.jpg` | OpenSCAD views of the model |
| `Blender/render_tokul.py`, `Render Tokul Creek trestle.bat` | review renders -> `Renders/` (railroad era, new 1912 timber, trail today) |
| `Reference/` | MPL 6705 (1912) screen copy, Flickr screen copy, Google Earth views (9 Dec 2026) |

## Sources
- **MPL Milwaukee Road Archives 6705** (MRB00055), "Tokul Creek Bridge", structure FF842, 1912; album caption "Tokul Creek Bridge 120' High, July 1912". Rights NoC-US. Shows the framed bents, the X bracing in every storey and bay, and the plate girder on timber towers. https://content.mpl.org/digital/collection/MilwRoad/id/6705
- Snoqualmie Valley Record: framed bents on timber sills, "a 75-foot steel girder supports the center span, with 16- and 15-foot trestles on either side", tightly curving, 1949 stringers, 1989 concrete deck. https://www.valleyrecord.com/?p=1152
- Biking Bis 2016 (400 ft, canyon 120 ft deep, 2015-16 rehab, about $2.1 million): https://www.bikingbis.com/?p=22121 ; DJC 2016 (120 ft above the creek, Massana / Otak): https://www.djc.com/news/co/12090650.html ; MTS Greenway: https://mtsgreenway.org/location/tokul-trestle/
- Flickr "Tokul Creek Trestle" (32 photos, e.g. michael.burroughs 52279934018: bents and X bracing along the curve today, metal mesh railing).
- Google Earth on Shops, 9 Dec 2026: deck visible through trees, curving about 20 degrees over the visible 110 m; the canyon is fully forested so the bents cannot be counted from the air.
- MPL has no other Tokul item (searched title, all fields, FF842, Snoqualmie, Everett, 9 Dec 2026).

## Estimates (also in the .scad header)
- Curve radius 1000 ft (about 5 deg 45 min), from the Google Earth top view. Check against a King County trail plan or a track chart.
- Span plan: girder bearings 73 ft apart (75 ft girder), one 15 ft tower bay and eight 16 ft bays each side, 16 ft to the bulkhead: 391 ft overall. The 16 ft / 15 ft bays come from the Valley Record; the count is fitted to "about 400 ft".
- Ground line: a symmetric V canyon, rail 120 ft over the creek. The real canyon is not symmetric.
- Bents: 4 posts 12x12 (outer batter 2.5 in 12, inner 1 in 12), storeys 20 ft down from the cap, 3x10 braces and girts, 12x12 cap and sill. Tall bents in the 1912 photo may have more posts in the lower storeys.
- Deck: 3 stringers 8x16 per rail, ties 8x8x10 ft at 14 in, 6x8 guard timbers; girder 7 ft deep on 6.5 ft centres.
- Trail deck and railing shapes are approximate (Flickr).

## Open questions (TDQ)
1. A King County bridge inspection or the Otak 2015 rehab drawings would give the real bent count, heights, curve and member sizes.
2. Is the 75 ft girder the original 1911 girder? It is in the 1912 photo.
3. Bent posts in the lower storeys (4 or more) - needs a clear side photo of a tall bent.

## Renders
Run `Blender/Render Tokul Creek trestle.bat` on Shops; pictures go to `Renders/`.
