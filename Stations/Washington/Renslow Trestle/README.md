# Renslow Trestle (Johnson Creek viaduct), Kittitas County, Wash. - representative section

Milwaukee Road (C.M.St.P.&P.) Coast Division, electrified Othello - Cle Elum (energized about 1919-20), east of Kittitas near Ryegrass summit. A timber trestle stood here by 1909; the steel viaduct replaced it in 1910. The line closed in 1980. Today the bridge is part of the Palouse to Cascades State Park Trail across Interstate 90. Washington State Parks added a concrete deck and safety rail, and it opened to trail users in 2021. Folder made 8 Dec 2026 (item 14 of the Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| Steel tower viaduct, representative section (towers + 30 ft tower spans + 75 ft girder spans) | First shape | 678 ft, 12 spans, about 110 ft over the valley floor, 82 ft over I-90; 5 towers seen in a 2023 Flickr photo; tower spacing about 105 ft from Google Earth shadows |

- OpenSCAD / Renslow_Trestle.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `N_TOWERS`, `RAIL_H`, `ERA` ("railroad" or "trail") and `CATENARY` set the scene. Print pieces through PART (see the file header and Notes).
- Renslow_Trestle_HO.stl: two towers assembled (railroad era), HO.
- Notes / Renslow_Trestle_Building_Instructions.md: parts list, printing and assembly for G, O and HO.
- Notes / Renslow_Trestle_review.png: OpenSCAD review views (three towers; one tower; trail era).
- Blender: `RSW / Blender / render_renslow.py` + "Render Renslow trestle.bat" (own script; does not touch render_cle_elum.py). Stills go to `RSW / Blender / Renders / Renslow Trestle`.

## Model sizes (two towers, default RAIL_H 82 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Length (2 towers + 1 span) | 1419 mm | 857 mm | 473 mm |
| Top of rail | 862 mm | 521 mm | 287 mm |
| Tower base width | 371 mm | 224 mm | 124 mm |
| Each extra tower + span adds | 1103 mm | 667 mm | 368 mm |

## Estimates in the model (to check)
- **Span plan.** 12 spans in 678 ft fits five 30 ft tower spans and seven 75 ft spans, and Google Earth shadows put the towers about 105 ft apart. But one oblique 2023 photo makes the long spans look only about 1.3 to 1.5 times the tower spans. Tower and span lengths are parameters (`TS`, `GS`) so they are easy to change once a drawing or a measurement turns up.
- Girder depths (4 ft and 7 ft 6 in), girder centres 7 ft, leg batter 1 in 6 across the track and plumb along it, panel heights (about 17 to 20 ft), member sizes, the concrete pedestals.
- Deck: ties 8 x 8 x 10 ft at 14 in, 6 x 8 guard timbers.
- Catenary: the pole on a cap outrigger is a guess. The 2023 photos show tall poles at the bridge ends; how the wire was carried over the bridge in 1920-1980 needs a period photo.
- Trail deck and railing (2021) are simplified.

## Sources
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, day 6 (678 ft, 12 spans, ~110 ft, 1909 timber / 1910 steel, 1964 and 1978 train photos): https://www.milwelectric.org/palouse-to-cascades-trail-virtual-tour-day-6/
- MyNorthwest, "Iconic Renslow Trestle over I-90 set to open to public in March" (2021; 680 ft, ~1909, State Parks deck and rail): https://mynorthwest.com/history/all-over-the-map-iconic-renslow-trestle-over-i-90-set-to-open-to-public-in-march/2494300
- Flickr search "Renslow trestle" (e.g. Alan Flor, 17 May 2023, viewed on Shops): https://www.flickr.com/search/?text=Renslow%20trestle
- Google Earth, Renslow Former Railroad Trestle, 46.9564 N, 120.3041 W (viewed on Shops 8 Dec 2026).
- Milwaukee Public Library digital collections: searched "Renslow", "viaduct Washington", "Boylston trestle" on 8 Dec 2026, nothing for this bridge. (MPL does have "Kittitas, WA Passenger and Freight Depot" drawings.)

## Leads for exact dimensions
- ICC valuation records (1917-27) and Milwaukee Road bridge records: the bridge number and span list.
- Cascade Rail Foundation research archive (research.milwelectric.org), Milwaukee Road Historical Association.
- Washington State Parks 2018-2020 deck project drawings (span lengths, tower spacing).
- Measure in Google Earth with the ruler: tower to tower along the deck.
