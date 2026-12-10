# Warden, Wash. - Milwaukee Road depot (Class A with living rooms, 24 x 76 ft)

Item 14 of Tom's fourth Washington list (Candidate_Structures_4.md). Folder made 9 Dec 2026.

Warden (Grant County) was on the Pacific Extension between Othello and Lind, in the unelectrified Othello-Avery gap. It was the junction for the Marcellus / Moses Lake branch. The depot was built in 1909 and the agency closed on 27 May 1975. The depot survives: it was moved into town and is now a community museum at 1801 W 1st St (46.969 N, 119.043 W).

## What the model is based on
| Fact | Source |
|---|---|
| Milwaukee "Class A" plan with living quarters, 24 x 76 ft, 32 ft freight room; colour-light signal on the old semaphore mast; a rear window made shorter by 1973; closed 27 May 1975; moved | Big Bend Railroad History blog, 3 and 5 July 2016 (Norm Hochhalter photos) |
| West end with WARDEN board and two windows, shingled gable and frieze band, darker wainscot, knee braces, bay, two chimneys, three-light colour-light head, fuel-oil tank, bench | Sept 1975 photo, Cascade Rail Foundation Oliver/Styles collection (milwelectric.org tour day 9, via Wayback). Reference/milwelectric_Warden_depot_Sep1975_CRF_Oliver_755.jpg |
| Track-side order of openings (window, door, bay, windows, long freight wall, freight door near the east end); museum colours | Larry Myhre, Flickr 51577594526, Sept 2021 (Reference) |
| Roof about 27.6 m long | Google Earth 2026 ruler (Reference) |
| Sizes, rooms, details of the standard plan | MPL MilwRoad 8469, Class A plan (Wakpala 1906), as used for the Marcellus model. In copyright, reference only. MPL has no Warden drawing. |

**Estimates** (flagged in the .scad header): every opening place (from the standard plan, checked by eye against the photos), the interior partition places and furniture, the signal place and height, the platform, and the ERA 1 and ERA 2 colours. ERA 2 light gray / dark gray fits the black-and-white 1975 photo but no colour source confirms it.

## Eras
- ERA 1, 1909 to the 1940s: buff and brown (a guess), two-arm semaphore, plank platform.
- ERA 2, 1950s to 1975 (default): Milwaukee standard light gray with dark gray trim and wainscot, colour-light signal, fuel-oil tank, short bed room window.
- ERA 3, museum today: cream with gray-green trim, no signal or platform.

## Files
- OpenSCAD / Warden_Depot.scad: the master model. It uses Stations / _common / rsw_depot.scad. Set SCALE (87 HO default, 48 O, 29 G), ERA, INTERIOR and CUT at the top. PART "all" draws the depot assembled and in colour. The kit parts are listed in the header.
- OpenSCAD / Kit / Warden_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files with the builder copied in. OpenSCAD / make_kit.py remakes them; `python3 make_kit.py stl` also exports every STL.
- STL / G, O, HO: one STL per kit part (ERA 2), 240 mm bed.
- Notes / Building_Instructions.md: the kit build guide, including the lift-off roof.
- Notes / Warden_Depot_review.jpg: OpenSCAD views (ERA 2, ERA 1, roof off, walls cut).
- Reference: research notes, MPL standard plans (8435, 7677, 8447, 8448, 7678 for comparison), Flickr and milwelectric photos, Google Earth views.
- Blender: RSW / Blender / render_warden.py and "Render Warden.bat". Pictures go to RSW / Blender / Renders / Warden: four ERA 2 exterior views, one ERA 1 view, one museum (ERA 3) view, and four interior views with the roof off and the walls cut.

## Model sizes (body 75.5 x 24 ft, ridge 22 ft, platform 105.5 x 11 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 794 x 252 mm | 479 x 152 mm | 265 x 84 mm |
| Ridge height | 232 mm | 140 mm | 77 mm |
| Platform | 1109 x 116 mm | 670 x 70 mm | 370 x 39 mm |
| Signal mast | 294 mm | 178 mm | 98 mm |

## Open items
- No dimensioned Warden drawing. Measuring the museum building, or checking the MPL Album of Depot Plans (6319) sheet by sheet, would confirm the openings.
- The 1975 photo is black and white, so the railroad colours are not confirmed.
