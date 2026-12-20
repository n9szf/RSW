# Everett, WA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1911 - company valuation record: a large frame freight depot with 'temporary passenger facilities' at the end of the Everett branch. Plan: none found. Modelled as built.

## Still standing?
probably yes - near 32nd St and McDougall Ave, Everett, by Everett Station; reported as a restaurant; identity not confirmed

## What is known
- Size: unknown - modelled 100 x 30 ft ESTIMATE; storeys 1; roof gable; material frame.
- Colour: unknown (default gray used).
- Changes: A Trains forum post says the Milwaukee depot survives about half a block west of the Everett Station (Amtrak/Sound Transit) entrance at 32nd St and McDougall Ave, apparently moved; Waymarking lists a 'Milwaukee Road Depot' there used as a restaurant (but says built about 1900 by the Great Northern) - conflicting.
- Interior found: Passenger rooms were a 'temporary' fit-out inside the freight depot (valuation record). Division engineer's offices were in Everett.
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee reached Everett around 1911 with its Everett branch, probably running north through Snohomish. Everett was the northern end of the Milwaukee in Washington. Right of way through the city was expensive, and the company put up a large frame freight depot that also held 'temporary' passenger rooms, along with an oil plant, a turntable and the division engineer's offices. A 1930 guide put the Milwaukee station about three-quarters of a mile from the Great Northern depot. The Milwaukee building is said to survive near the modern Everett Station at 32nd Street and McDougall Avenue, probably moved and reused, but the sources disagree, so this needs checking on the ground.

Town: Everett was one of three cities reached by major railroads in its early years: the Great Northern, the Northern Pacific and the Milwaukee Road. (Everett Herald, 'A nostalgic glimpse at how trains shaped Everett' https://www.heraldnet.com/news/a-nostalgic-glimpse-at-how-trains-shaped-everett)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-40 ft, agent / ticket office 40-52 ft, freight room 52-100 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 100 x 30 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road Washington valuation, Section 9 Everett Branch (company document, via milwaukeeroadarchives.com) https://milwaukeeroadarchives.com/Construction/WashingtonSection9.pdf
- MPL MilwRoad search 'Everett' - only Everett Street (Milwaukee, Wis.) items
- Trains.com forum, 'Northern Pacific in Everett, WA' https://forum.trains.com/t/northern-pacific-in-everett-wa/186842 (web)
- Waymarking, Milwaukee Road Depot - Everett, Washington https://www.waymarking.com/waymarks/WM79V7_Milwaukee_Road_Depot_Everett_Washington (web)
- Everett Herald (web)

## MPL items
- none found

## Photos (not downloaded - links only)
- none found

## Historical society
Everett Public Library Northwest Room / Snohomish County historical groups - not checked (search limit reached). Contact: none found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Everett_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Everett.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Everett_Depot.glb, viewer picture Blender / Renders / Fleet / Everett_Depot.png).

## Open question
Confirm whether the building by Everett Station is the Milwaukee freight/passenger depot, and get any photo of it in Milwaukee days.
