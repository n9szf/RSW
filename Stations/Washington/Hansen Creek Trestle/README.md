# Hansen Creek Trestle (Milwaukee Road bridge FF-88), near Bandera, King County, Wash.

Curved steel deck-girder viaduct on steel towers across the Hansen Creek gully on the west slope of Snoqualmie Pass, about four miles west of the Snoqualmie Tunnel. Coast Division main line, under catenary from 1927 to 1972 (the portal frames that carried the wire still stand on the bridge). The line closed in 1980. Today the bridge is on the Palouse to Cascades State Park Trail with a gravel deck and chain-link fence. Folder made 9 Dec 2026 (item 3 of the third Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| Whole bridge: 4 steel towers, 9 girder spans on a curve, 4 catenary portals, 2 abutments | First shape | MPL photos 1950-51 (towers, curve, portals), Flickr trail photos (portals and latticed towers today), Google Earth (length, curve) |

- OpenSCAD / Hansen_Creek_Trestle.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` = "railroad" (ties, rail, catenary wire, handrail) or "trail" (gravel deck, chain-link fence; portals kept). Print pieces through PART (see the file header and Notes).
- OpenSCAD / make_kit.py + "Make Hansen Creek kit STLs.bat": exports every piece for HO, O and G and splits anything that will not fit a 250 mm bed (halves for bents and side panels, lengths for girders, decks and the G portal).
- STL / HO (29 files) and STL / Hansen_Creek_Trestle_O_kit_STL.zip (41) and _G_kit_STL.zip (62): every print piece, already exported and checked for size.
- Notes / Hansen_Creek_Trestle_Building_Instructions.md: parts list, printing and assembly for G, O and HO.
- Notes / Hansen_Creek_Trestle_review.jpg: OpenSCAD review views.
- Blender / render_hansen_creek.py + "Render Hansen Creek trestle.bat" (own script; forested gully, creek, simple fir trees). Stills go to `Renders`.
- Reference / Google Earth top views (imagery 8 Jul 2025).

## Model sizes (whole bridge, rail 120 ft over the creek)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Length along the curve (backwall to backwall) | 4834 mm | 2921 mm | 1612 mm |
| Rail over the creek bed | 1261 mm | 762 mm | 420 mm |
| Deepest tower base width | 509 mm | 308 mm | 170 mm |
| Portal top over the rail | 294 mm | 178 mm | 98 mm |

The whole bridge is long; a layout can use the two middle towers and the 70 ft span between them as a scene, or lower the rail by changing `TOWER_H`.

## Estimates in the model (to check)
- **Span plan.** 4 towers with 40 ft tower spans, 3 spans of 70 ft between towers and 45 ft end spans = 460 ft between backwalls. Published length is about 480 ft; Google Earth shows 440-480 ft of deck between the tree lines and marks on the deck about 100-120 ft apart, which fits a 110 ft tower spacing. The MPL views show 4 towers.
- **Curve.** A uniform 640 ft radius (about 9 degrees), curving left going east; measured on Google Earth as about 20 degrees of turn over the middle 65 m. Each girder span is a straight chord.
- **Heights.** Rail 120 ft over the creek bed at the deepest tower; rail over the ground at the towers 72 / 112 / 120 / 90 ft. One web page says "200 feet above Hansen Creek"; the 1950-51 photos do not look that tall, so 120 ft was used. `TOWER_H` and `RAIL_Z` are parameters.
- Girder depths (5 ft end, 4 ft 6 in tower, 7 ft long spans), girder centres 7 ft, leg batter 1 in 6 across the track, 22 ft panels from the top down, member sizes, pedestals 5 ft, abutments.
- The real legs, struts and braces are latticed built-up members (clear in Flickr close-ups); the kit prints them solid.
- Catenary portal: poles 8 ft 6 in each side of the centre line on the bent caps, cross beam 28 ft over the rail with knee braces, one feeder crossarm. Contact wire 22 ft, messenger 25 ft (render only).
- Railroad-era deck: ties 8 x 8 x 10 ft at 14 in, 6 x 8 guard timbers, a pipe handrail on the outer side (MPL 6682 shows a rail along one edge). Trail deck and fence are simplified.
- Paint: black in the 1950s photos; rust brown today.

## Sources
- Milwaukee Public Library, Milwaukee Road Archives (viewed on Shops 9 Dec 2026, reference only, in copyright): item 6682, MRB00035, "Hansen Creek Bridge, FF88 near Bandera, WA" (1951 colour); item 7093, MRB00417_03, "The Olympian train #15 travels over Hansen Creek trestle, FF-88 near Bandera" (1950). https://content.mpl.org/digital/collection/MilwRoad/id/6682 and /id/7093
- Soul of a Community, "Tunnels and Trestles" (about 480 ft long, curving, about four miles west of the tunnel): https://www.soulofacommunity.com/single-post/tunnels-and-trestles
- Flickr (viewed on Shops 9 Dec 2026): "Hansen Creek trestle" by nabuckley (3212599699, 6965762943), takenji1989 (52257377138, 52257635559), madicarlson (28241238894, 28241297314, 28782576931 and others), blacknall (51351964821 portal frame, 51351965176), "Iron Horse Ride Sep 08". Close-up of the latticed towers: https://www.flickr.com/photos/blacknall/51351964821/
- Google Earth / Google Maps, "Hansen Creek Railroad Trestle", 47.3849 N, 121.5210 W (imagery 8 Jul 2025, viewed on Shops 9 Dec 2026).
- Washington Trails Association trip report "McClellan Butte TH to Hansen Creek Trestle" (Dec 2022).

## Leads for exact dimensions
- Milwaukee Road bridge records / ICC valuation for FF-88 (span list, tower heights, curve).
- Washington State Parks bridge inspection records for the Palouse to Cascades Trail west section.
- Cascade Rail Foundation research archive (research.milwelectric.org).
