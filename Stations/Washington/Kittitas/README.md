# Kittitas, Wash. - Milwaukee Road station group

Milwaukee Road (C.M.&St.P.) town on the electrified Coast Division, Kittitas County, 7 miles east of Ellensburg. Folder made 8 Dec 2026. Each building has its own section below, added by the thread that modelled it; append, do not overwrite.

## Substation No. 23 (1919)
Added 8 Dec 2026 by the Kittitas substation thread. First-shape kit, stand-alone file.

| | |
|---|---|
| OpenSCAD | OpenSCAD / Kittitas_Substation.scad (SCALE 29 G, 48 O, 87 HO; PART "all", "wall", "roof", details, "list") |
| Instructions | Notes / Kittitas_Substation_Instructions.md |
| Review picture | Notes / Kittitas_Substation_review.jpg |
| HO STL (assembled, review only) | Kittitas_Substation_HO.stl |
| Blender | RSW / Blender / render_kittitas_substation.py + "Render Kittitas substation.bat" -> Blender / Renders / Kittitas |

Model size (main building, without yard): G 883 x 948 mm, O 533 x 572 mm, HO 294 x 316 mm; rear block 36 ft and front wing 26 ft to the coping.

**Known:** No. 23 at Kittitas (Rails Unlimited 1919 photo list); brick, tar-and-gravel flat roof, T plan with a 50 x 84 ft high-tension room in the rear and a 40 x 60 ft motor-generator room in front (Journal of Electricity, 1 Apr 1919, describing the Coast substations); Westinghouse equipment, 3 units ultimate (Elec. Ry. Journal, 22 Jun 1918); built 1919, razed 1974-80, only a concrete slab left (Wikipedia, Cascade Rail Foundation). 1976-78 photos and sketches by brownlg34 on Flickr show the tall rear block, lower front wing, pilasters and two tiers of windows, roof insulator frame, three outdoor transformers and a lattice tower.

**Estimates (to check):** which way the 84 ft and 60 ft walls face (both along the track here, front wing centred), heights, belt courses, bay counts and window sizes, door places, roof steel, yard layout, brick colour. The 1919 article may describe the standard plan rather than Kittitas itself.

**Checked with nothing found:** MPL digital collections (no Kittitas substation drawing; Cle Elum, Cedar Falls and Tacoma Jct. substation photos exist); WA State Parks 2024 depot survey (V101) does not reach the substation slab; Google Earth (2026 imagery) shows the cleared site but no slab could be picked out at the depot's west side.

**Sources**
- Journal of Electricity, 1 Apr 1919, "Railway Electrification in Washington": https://www.milwaukeeroadarchives.com/Electrification/1919%20Railway%20Electrification%20in%20Washington%2004011919%20Journal%20of%20Electricity.pdf
- Electric Railway Journal, 22 Jun 1918, substation equipment: https://www.milwaukeeroadarchives.com/Electrification/SubstationEquipmentforCoastDivisionElecRyJour06221918.pdf
- Rails Unlimited, Milwaukee Road substations: https://railsunlimited.ribbonrail.com/Photos/milwaukee-substations.html
- Cascade Rail Foundation, Kittitas virtual tour: https://www.milwelectric.org/?p=1346
- Wikipedia, Kittitas Depot: https://en.wikipedia.org/wiki/Kittitas_Depot
- Flickr, brownlg34 (all rights reserved, view only): https://www.flickr.com/photos/milwest_vistas/5756596647/ , /15893014086/ , /5832745082/ , /22771401233/ , /5757128224/
- RailPictures.net 570469 (depot and substation, 1970s): https://www.railpictures.net/photo/570469

## Depot (1909) and tool / motor-car shed
Added 8 Dec 2026 by the Kittitas depot thread. First-shape model, uses the shared builder `Stations / _common / rsw_depot.scad`.

| | |
|---|---|
| OpenSCAD | OpenSCAD / Kittitas_Depot.scad (SCALE 29 G, 48 O, 87 HO; PART "all", "depot", "depot_roof", "shed", "shed_roof", "platform"; SPLIT [n, i]; ERA "2024" or "gray") |
| Instructions | Notes / Kittitas_Depot_Instructions.md |
| Review picture | Notes / Kittitas_Depot_review.jpg |
| HO STLs (one per part) | Kittitas_Depot_Depot_HO.stl, _Depot_Roof_, _Tool_Shed_, _Tool_Shed_Roof_, _Platform_HO.stl |
| Blender | RSW / Blender / render_kittitas.py + "Render Kittitas.bat" -> Blender / Renders / Kittitas (2024 colours, then gray) |
| Reference | RSW / reference / Stations / Kittitas (2024 State Parks drawings and specs, MPL plans 8510/8511/8512/8615, Google Earth aerial) |

Model size: depot body G 724 x 294 mm, O 437 x 178 mm, HO 241 x 98 mm; roof G 764 x 320 mm, O 462 x 193 mm, HO 255 x 107 mm.

**Not concrete.** The project's first list called this a concrete depot; it is a wood-frame C.M.&P.S. standard **20 x 60 ft "Lombard Type"** depot (1909 plan WA228, also used at Beverly and Doty). The National Register form's "about 20 x 48 ft" is wrong; the 1909 plan and the 2024 measured drawings both give 60 ft.

**Known (2024 drawings, dimensioned):** 60'-0" x 20'-0"; bay 9'-0" x 3'-0" at 33'-9" to 42'-9" from the west end; freight room west (25'-10"), office, waiting room east (15'-10 1/4"); ceilings 11'-1 1/4" to 11'-8"; gable overhang 6'-4", eaves about 5 ft; freight doors 6 x 8 ft north and south; bevel siding, V-board wainscot, scalloped frieze and gable boards, open gable truss, brackets, shingle roof, east-end chimney. Tool shed 15 x 30 ft, 8.5 ft west, south wall in line with the depot's track wall (site survey V101).

**Estimates (to check):** window and door places and sizes (scaled, not dimensioned), plate height and roof pitch (scaled from the section), shed height and doors (one 1990 photo), platform, railroad-era colours (model default is the 2024 restoration paint layout: orange, deep red, black).

**Sources**
- WA State Parks, Kittitas Depot Historic Preservation drawings EW-C6619 (2024): https://parks.wa.gov/sites/default/files/2024-11/EW-C6619%20PTC-Kittitas%20Depot%20Preserv-Dwgs.pdf and specs .../EW-C6619%20PTC-Kittitas%20Depot%20Preserv-Specs.pdf
- Milwaukee Public Library, Milwaukee Road collection: "20' X 60' Passenger and Freight Depot Lombard Type" (1909, WA228) https://content.mpl.org/digital/collection/MilwRoad/id/8510 ; compound "Kittitas, WA Passenger and Freight Depot" id 8513; agent's dwelling id 8615
- NRHP 92001582 nomination and 1990 photos: https://npgallery.nps.gov/NRHP/GetAsset/NRHP/92001582_text and _photos
- Cascade Rail Foundation, Kittitas virtual tour: https://www.milwelectric.org/?p=1346
