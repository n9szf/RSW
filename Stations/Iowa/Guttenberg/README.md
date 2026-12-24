# Guttenberg, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
Standing by November 1898, the date on album sheet 10, which says "as built at Guttenburg Iowa"; built year not found. It is taken to be the successor of the first station of 1871. Modelled as built.

## Still standing?
no - gone by 2004 (no historic railroad buildings left)

## What is known
station and freight house built 1871 on two city blocks along Third Street (NRHP MPDF 2004). Line: Milwaukee Road river line Dubuque - La Crosse (built 1871 by the Chicago, Dubuque & Minnesota; Milwaukee from 1880).

## History
The Chicago, Dubuque & Minnesota Railroad reached Guttenberg in 1871; the first passenger train arrived on 9 October. The city had bought $30,000 of railroad stock to bring the line, and the town gave two city blocks for the station and freight house, built that year along Third Street. The river line became part of the Milwaukee system about 1880. Passenger trains on the river line between Dubuque and La Crosse ended on 8 June 1951. A 2004 historic survey found no railroad buildings left in Guttenberg, though trains still run on the original line. A company drawing dated November 1898 shows the depot "as built" here: 28 by 70 feet, with two waiting rooms at one end, the office with its bay window, and a freight room with a high floor and a high platform for loading cars. The model follows that drawing. No photograph has been found.

Town: Guttenberg was settled in 1845 by Germans of the Western Settlement Society of Cincinnati and named, it is said, after the printer Johannes Gutenberg. (NRHP Multiple Property Documentation Form, Guttenberg (2004))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from the plan): x = 0 is the right-hand end seen from the track: freight room 0-40.5 ft (high floor 0-20 ft), office 40.5-52 ft, two waiting rooms 52-70 ft (drawn as one).

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road collection search 'Guttenberg' (16 hits, all name indexes and 1985 personnel lists)
- 1919 Album of Depot Plans, sheet 10, 28 x 70 passenger and freight depot, Nov 1898 (MPL MilwRoad 6182; company drawing, private; the sheet spells the town Guttenburg, so the search missed it)
- NRHP MPDF Historical and Architectural Resources of Guttenberg, Iowa, 1850-1955 (2004) - https://npgallery.nps.gov/NRHP/GetAsset/NRHP/64500892_text
- Waukon Junction paper, Waukon Standard (web) - https://waukonstandard.com/content/waukon-junction-allamakee-county-iowa-paper-delivered-allamakee-county-historical-society
- MPL items found: 6182

## Historical society
none found - none found

## Files
- Notes / Guttenberg_Depot_1871_guess.scad: the first version, a guess at the 1871 station.
- OpenSCAD / Guttenberg_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Guttenberg.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Guttenberg_Depot.glb, viewer picture Blender / Renders / Fleet / Guttenberg_Depot.png).

## Estimates in the model
Rev 2, 23 Dec 2026: rebuilt from the full-size sheet 10 (MPL MilwRoad 6182); the first version was a guessed shape.
colours, brackets, openings the sheet shows only on the plan; cresting left off.

## Open question
A photo of the depot, the year it was built, and when it was torn down.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
