# Roundup, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1907-08 (Milwaukee arrived 1907; built to the 1907 standard two-storey depot plan, MPL 7678). Plan: Milwaukee standard two-storey depot with living rooms for western lines, 1907, J. A. Lindstrand (MPL 7678). Modelled as built.

## Still standing?
yes - at the head of Main Street (US 87) by the old right of way, Roundup; light industrial use (exact address not found)

## What is known
- Size: unknown - modelled 72 x 24 ft ESTIMATE; storeys 2; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: Abandoned in 1985 when the Milwaukee left; saved and reused for light industry.
- Interior found: Agent's living rooms upstairs per the standard plan title; no other details found.
- MPL drawings are private (in copyright) - modelling only.

## History
Roundup grew up where a north-south cattle trail crossed the Musselshell valley. The Milwaukee Road's Pacific extension arrived in 1907 and a new town was laid out, with the depot at the top of a T-shaped plan facing Main Street. Coal mines opened the same year and made Roundup a mining town. The Milwaukee's 1907 standard drawing for a two-storey western depot with living rooms lists Roundup among the places it was built, along with Terry, Musselshell and Piedmont. So the depot was probably a large frame building with the agent's home upstairs. The line through Roundup was abandoned in 1985. The depot could have been pulled down, but it survives in light industrial use.

Town: Roundup was named for the open-range cattle roundups held there in the 1880s; Tony Boyle, who led the United Mine Workers from 1963 to 1972, was a Roundup native. (Montana Memory Project record on Roundup history https://www.mtmemory.org/nodes/view/128501)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-15.8 ft, agent / ticket office 15.8-27.8 ft, baggage and express 27.8-37.3 ft, freight room 37.3-56.2 ft, living quarters 56.2-72 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 72 x 24 ft, plate 20 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7678 Standard Two Story Depot with Living Rooms for Western Lines (1907) (company documents)
- Montana Historic Landscape, Roundup: 19th Century Trail Crossroads (web)
- Wikipedia, Roundup, Montana (web)
- Montana Memory Project Roundup record (web)

## MPL items
- MPL MilwRoad 7678 Standard Two Story Depot with Living Rooms for Western Lines, J. A. Lindstrand (1907) - lists Terry, Roundup, Musselshell, Piedmont

## Photos (not downloaded - links only)
- Roundup depot today (about 2015; blog author copyright): https://montanahistoriclandscape.com/wp-content/uploads/2015/02/img_0050.jpg

## Historical society
Musselshell Valley Historical Museum (http://www.mvhm.us/). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Roundup_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Roundup.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Roundup_Depot.glb, viewer picture Blender / Renders / Fleet / Roundup_Depot.png).

## Open question
Confirm the depot's dimensions and present colour; the museum's own site could not be read (an email is shown only on the county website).
