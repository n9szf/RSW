# Snoqualmie River bridge FF-836 (Milwaukee Road), near North Bend, Wash.

A single 160 ft riveted Pratt through truss over the Snoqualmie River between North Bend and Snoqualmie, on timber pile piers with short timber trestle approaches. It was built about 1911 for the Chicago, Milwaukee & Puget Sound (the Milwaukee's Washington company) on the line from Cedar Falls through North Bend and Snoqualmie to Everett. That line was a branch and was **never electrified**; the electrified main line ran Cedar Falls - Maple Valley. The line closed in 1980. **The bridge survives**: it carries the Snoqualmie Valley Trail over the river at SE Reinig Road (47.5293 N, 121.8066 W). It was closed for a while after an arson fire in 2014. Folder made 9 Dec 2026 (item 9 of the third Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| 160 ft Pratt through truss, 2 pile piers, 3 trestle spans each end | First shape | Truss type and panel count from MPL photos and a 2014 photo; length measured on satellite; depth, width, member sizes, piers and heights estimated |

- `OpenSCAD/Snoqualmie_River_Bridge.scad`: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` = "1911" (postcard, bare pile piers), "1928" (default: piers boxed in with plank sheathing, as in the 1928 paint-crew photo) or "trail" (today: plank deck, railing, rusty steel). `RAIL_H` = rail above low water (24 ft, estimate). Print pieces through PART (see the file header and Notes).
- `OpenSCAD/make_kit.py` + `Make Snoqualmie kit STLs.bat`: export every kit piece for HO, O and G.
- `STL/HO/`: the HO kit, 1928 era, loose (15 pieces). `STL/Snoqualmie_Bridge_O_kit_STLs.zip` (23) and `STL/Snoqualmie_Bridge_G_kit_STLs.zip` (33), 1928 era. `STL/Snoqualmie_Bridge_HO_trail_kit_STLs.zip`: the HO trail-era set (19 pieces: plank deck, railing, bare piers). Every piece fits a 256 mm bed.
- `Notes/Snoqualmie_River_Bridge_Building_Instructions.md`: parts list, printing and assembly for G, O and HO.
- `Notes/Snoqualmie_River_Bridge_review.jpg`: OpenSCAD review views.
- `Blender/render_snoqualmie_bridge.py` + `Render Snoqualmie bridge.bat` (own script). Stills go to `Renders/`.
- `Reference/`: MPL photos (6905 is public domain in the US; 6901 and 6909 are in copyright, reference only), a 2014 Flickr photo (reference only), Google Earth and Esri views of the site (Shops, 9 Dec 2026).

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Truss length | 1703 mm | 1029 mm | 568 mm |
| Truss height | 333 mm | 201 mm | 111 mm |
| Whole scene (truss, piers, 3 approach spans each end) | 2733 mm | 1651 mm | 911 mm |
| Rail above low water | 252 mm | 152 mm | 84 mm |

## What the photos and the site show
- **MPL 6909** (postcard "Steel bridge C.M.&P.S.R. near North Bend Wash.", marked FF-836): side view from the river. Eight panels (seven top-chord panel points), Pratt diagonals falling toward mid-span, X counters in the two middle panels, inclined end posts, piers of clustered timber piles with caps, timber trestle approaches. The C.M.&P.S. name dates the card to before 1912.
- **MPL 6901** (postcard, same series): looking through the portal along the track. Lattice portal with knee braces, latticed top struts at every panel point, top lateral bracing, open-deck ties with guard timbers.
- **MPL 6905** (1928, paint crew on the bridge, public domain): same truss; both piers now boxed in with diagonal plank sheathing; trestle approach at the east end.
- **Flickr cmh2315fl, 11 Aug 2014**: the same eight-panel truss, rust-brown, with a trail deck and railing, standing on bare timber pile bents. The caption calls it a "1916 Warren through truss"; the web is Pratt (verticals at every panel point, diagonals all leaning one way in each half), and the 1911 postcard shows the same span, so the 1916 date is doubtful (it could be a re-decking or a replacement of an identical span; check).
- **Esri World Imagery z19, 9 Dec 2026**: the truss runs NNW-SSE across the river, about 49 m (160 ft) over the end posts. Google Earth (May 2025) shows it in place; its 3D mesh is too rough to read heights.

## Estimates in the model (to check)
- Truss depth 30 ft between chord centres and truss centres 17 ft (usual proportions for a 160 ft single-track span of 1910; photo proportions agree roughly).
- Member sizes, floorbeams (4 ft) and stringers (3 ft), shoes.
- Rail 24 ft above low water (photo proportions).
- Pile piers: 3 rows of 6 piles, 10 x 22 ft, caps, wales and X bracing; the 1928 sheathing up to the caps. Approach bents: 5 piles (outer two battered) at 15 ft spacing; only three spans each end are modeled.
- Trail deck: planks on the ties and a 54 in railing (typical King County rail-trail deck; not measured).

## Sources
- MPL Milwaukee Road Photograph Collection (MRAC 19), "Snoqualmie River Bridge", bridge FF-836: items 6901 (MRB00164_3, ca. 1928, in copyright), 6905 (MRB00164_1, 1928, "Paint crew can be seen on bridge", no known copyright in the US), 6909 (MRB00164_2, ca. 1928 catalogue date, in copyright). https://content.mpl.org/digital/collection/MilwRoad/id/6905 (viewed on Shops 9 Dec 2026).
- Flickr, cmh2315fl, "Former Milwaukee Road Snoqualmie River Bridge (King County, Washington)", 11 Aug 2014 (reference only): https://www.flickr.com/photos/cmhpictures/15429869011
- Snoqualmie Valley Museum photo records: covered Howe truss FF-822 over the South Fork just west of the North Bend yard (built 1911, torn down 13 Nov 1972 and replaced by a second-hand steel span): https://snoqualmievalleymuseum.pastperfectonline.com/photo/080F1C84-DBCC-4D85-90E2-939994374830 and https://snoqualmievalleymuseum.pastperfectonline.com/photo/BE434619-C190-43D5-8AAB-020689483761
- Wikipedia, "Snoqualmie Valley Regional Trail" (Reinig Bridge over the Snoqualmie River, steps at its north end): https://en.wikipedia.org/wiki/Snoqualmie_Valley_Regional_Trail
- OpenStreetMap (bridge ways of the Snoqualmie Valley Trail, old operator MILW), Google Earth and Esri World Imagery, viewed on Shops 9 Dec 2026.

## Leads for exact dimensions
- King County Parks bridge inspection / 2014 fire repair records for the Reinig trail bridge (span, depth, width).
- Milwaukee Road bridge records or ICC valuation for FF-836 (MPL; ask through the Greg request queue).
- More Flickr / Snoqualmie Valley Museum photos of the bridge in railroad days (pier sheathing, approach length).
