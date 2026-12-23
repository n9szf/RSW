# Coon Rapids, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Shape and rooms from the 1919 Album of Depot Plans sheet 19 (Coon Rapids, Nov 1898): waiting room 17 ft, office 11 ft with bay, waiting room 17 ft, low-floor freight room 24 ft with a 10 ft baggage room inside it, high-floor freight room 24 ft; hip roof with cresting (cresting left off).

## Built
about 1898 (MPL Album of Depot Plans sheet dated 1898); line built 1881. Plan: 1919 Album of Depot Plans sheet 19, '24 x 95 Coon Rapids Depot', J. U. Nettenstrom, Nov 1898 (MPL 6191). Modelled as built.

## Still standing?
unknown - shown in a 1981 Coon Rapids Enterprise photo

## What is known
- Size: 95 x 24 ft (from sources); storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: Still standing in a 1981 photo; later fate not found.
- Interior found: See the plan sheet we hold for room lengths.
- MPL drawings are private (in copyright) - modelling only.

## History
Coon Rapids began in 1864 with a saw and grist mill on the Middle Raccoon River. When the Chicago, Milwaukee and St. Paul built its line to Council Bluffs through southern Carroll County in 1881, the Western Town Lot Company laid out a new town a short way west, and merchants moved there over the next few years. The Milwaukee's Album of Depot Plans has a 24 by 95 foot depot drawn for Coon Rapids in 1898 by J. U. Nettenstrom, so the depot was probably built or rebuilt about then. A photo of about 1930 shows the station between the Grettenburg and Miller grain elevators. The depot was still standing in a 1981 photo taken for the Coon Rapids Enterprise. What became of it after that was not found.

Town: In September 1959 Soviet leader Nikita Khrushchev visited Roswell Garst's farm at Coon Rapids, a famous moment of the Cold War thaw. (Wikipedia, Coon Rapids, Iowa https://en.wikipedia.org/wiki/Coon_Rapids,_Iowa)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from the plan): x = 0 is the right-hand end seen from the track: freight room 0-49 ft (high floor 0-24 ft; a 10 ft baggage room inside it by the waiting room, not drawn), women's waiting room 49-66 ft, office 66-77.5 ft, waiting room 77.5-95 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
Rev 2, 23 Dec 2026: size, windows, eaves, roof and the places of the doors and windows measured off the full-size sheet 19 (MPL MilwRoad 6191), drawn as seen from the track. The first version had the windows and eaves too low.
colours, brackets, openings the sheet shows only on the plan; cresting left off.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6191 24' X 95' Coon Rapids Depot (1898) (company documents)
- MPL MilwRoad 9469/9470 Iowa Division timetables (company documents)
- Carroll County IAGenWeb, Coon Rapids sketch (web)
- Wikipedia, Coon Rapids, Iowa (web)
- Fortepan US photos FI0024567 and FI0025948 (web)

## MPL items
- MPL MilwRoad 6191 24' X 95' Coon Rapids Depot, J.U. Nettenstrom, Album of Depot Plans (1898)

## Photos (not downloaded - links only)
- Coon Rapids station and depot between grain elevators (about 1930; not stated (Fortepan US, Coon Rapids Enterprise)): https://fortepan.us/categories/all/FI0024567
- Street scene with the Milwaukee depot (1981; not stated (Fortepan US, Coon Rapids Enterprise)): https://fortepan.us/categories/all/FI0025948

## Historical society
Carroll County Historical Society (Carroll County Historical Museum) (https://www.cityofcarroll.com/carroll-county-historical-society). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Coon_Rapids_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Coon Rapids.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Coon_Rapids_Depot.glb, viewer picture Blender / Renders / Fleet / Coon_Rapids_Depot.png).

## Open question
Whether the depot still stands or when it was removed.
