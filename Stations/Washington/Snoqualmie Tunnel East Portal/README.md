# Snoqualmie Tunnel East Portal, Hyak, Wash.

Milwaukee Road (C.M.&St.P.) Coast Division, Snoqualmie Pass. Tunnel 11,894 ft, single track, bored 1912-14, opened 1915, electrified 1917, last train 15 March 1980; now the Palouse to Cascades State Park Trail. The east portal stands at the Hyak trailhead (about 47.393 N, 121.394 W; under tree cover in Google Earth, so photos are the better guide). Folder made 8 Dec 2026, item 4 of Tom's Washington list.

## Status
| Model | Status | Basis |
|---|---|---|
| East portal face, bore liner, trail-era doors | First shape, kits for G, O and HO | Photos 1974, 1979, 2000s, 2020; proportions from MPL drawing WA-1878 (1915) "Portal without wing walls" |

## Files
- `OpenSCAD/Snoqualmie_Tunnel_East_Portal.scad`: master file. Stand-alone (no libraries). `SCALE` 29 = G, 48 = O, 87 = HO. `PART` all / face / liner / wing_l / wing_r / doors / rock. `DOORS`, `SITE`, `WINGS`, `LETTERS`, `PRINT`, `PAINT` (RSW paint convention).
- `Kit/<G scale 1-29 | O scale 1-48 | HO scale 1-87>/OpenSCAD/Snoqualmie_Tunnel_East_Portal_<G|O|HO>.scad`: stand-alone kit files with the scale set.
- `Kit/.../STL/`: print parts (face, or four face pieces in G; liner segment; optional doors).
- `Notes/Building_Instructions.md`: printing, assembly, painting.
- `Notes/Snoqualmie_Tunnel_East_Portal_review.png`: OpenSCAD review views.
- Blender: `RSW/Blender/render_snoqualmie_portal.py` and `Render Snoqualmie Tunnel east portal v3.bat` (latest stills in `Renders/Snoqualmie Tunnel East Portal/v3`) (own script; it also saves the MPL drawing to `RSW/reference/Stations/Snoqualmie Tunnel East Portal`). Stills go to `RSW/Blender/Renders/Snoqualmie Tunnel East Portal`.

## Estimates in the model (to check)
- Opening 17 ft wide, springline 14.5 ft, crown 23 ft above subgrade (scaled from photos with cyclists and an SD40-2 as the ruler).
- Pilaster, plinth, cap and name-cap sizes are WA-1878 proportions; projections from the wall face and wall thickness are guesses.
- Tom (9 Dec 2026): opening size is right; letters are engraved into the concrete; no tunnel number; railroad era.
- Letter font: Liberation Sans Bold stands in for the standard's bevelled block letters. Date line size.
- Concrete colour. The kit is the railroad era; the trail-era doors STL is kept only for a modern scene.

## Leads
- Standard portal detail drawings WA-218, WA-250, WA-254 (named on WA-1878; not found in the MPL online collection; ask MPL through the Greg queue).
- The 1912 Railway Employees' Magazine article on the tunnel; ICC valuation records for Tunnel 50.
- West portal at Rockdale (twin arch) would be a natural second kit.

## Sources
- MPL WA-1878: https://content.mpl.org/digital/collection/MilwRoad/id/9468
- https://en.wikipedia.org/wiki/Snoqualmie_Tunnel
- https://american-rails.com/snoqualmie.html
- https://www.milwelectric.org/?p=1313
- https://www.railpictures.net/photo/757304 (east portal, Nov 1974)
- https://www.flickr.com/photos/railphotoart/35119325102/ (east portal, 18 Jul 1979)
- https://www.flickr.com/photos/77502424@N00/49960342906/ (east portal with doors, 2020)
- https://commons.wikimedia.org/wiki/Category:Snoqualmie_Tunnel
