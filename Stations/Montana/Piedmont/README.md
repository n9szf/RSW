# Piedmont, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1908 (line built 1907-08; MPL 1907 standard two-storey depot plan lists Piedmont). Plan: CM&StP 'Standard Two Story Depot with Living Rooms for Western Lines', 1907, J. A. Lindstraud (MPL 7678); also used at Terry, Roundup, Musselshell. Modelled as built.

## Still standing?
unknown

## What is known
- Size: unknown - modelled 56 x 24 ft ESTIMATE; storeys 2; roof gable; material frame.
- Colour: unknown (default gray used).
- Changes: An electrical substation was built at Piedmont for the 1915-17 electrification. Roof form not confirmed.
- Interior found: Agent's living rooms on the upper floor (per plan title); other details unknown
- MPL drawings are private (in copyright) - modelling only.

## History
Piedmont lay at the east foot of Pipestone Pass in Jefferson County, where the Milwaukee Road's Pacific extension began its climb over the Continental Divide toward Butte. Track was laid west from Piedmont in the fall of 1907, and the line east to Lombard was finished between January and July 1908. The Milwaukee's 1907 standard drawing for a two-storey depot with living rooms for its western lines names Piedmont as one of the places it was built, along with Terry, Roundup and Musselshell. The agent probably lived upstairs, with the waiting room, office and freight room below. Piedmont had water for the steam engines, and when the line was electrified in 1915-17 it got one of the substations that fed the overhead wire. Electric locomotives still worked near Piedmont in 1970.

Town: Piedmont was the Milwaukee Road's base at the east foot of Pipestone Pass, with a water stop and one of the substations for the 1915-17 mountain electrification. (American-Rails.com, Pipestone Pass - https://american-rails.com/pipestone.html)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-13.8 ft, agent / ticket office 13.8-25.8 ft, freight room 25.8-42.3 ft, living quarters 42.3-56 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 56 x 24 ft, plate 20 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7678 Standard Two Story Depot with Living Rooms for Western Lines (1907)
- American-Rails.com Pipestone Pass (web)
- RailPictures.Net photo 406036 (web)

## MPL items
- MPL MilwRoad 7678 Standard Two Story Depot with Living Rooms for Western Lines (1907 drawing, J. A. Lindstraud; lists Terry, Roundup, Musselshell, Piedmont)

## Photos (not downloaded - links only)
- Milwaukee E50 box-cab electrics on ballast train near Piedmont (10 April 1970; photographer's copyright (Steve Patterson)): https://www.railpictures.net/photo/406036

## Historical society
Jefferson Valley Museum (Whitehall) (https://jeffersonvalleymuseum.org/). Contact: email - jvmuseumstaff@jeffersonvalleymuseum.org (shown at https://jeffersonvalleymuseum.org/). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Piedmont_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Piedmont.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Piedmont_Depot.glb, viewer picture Blender / Renders / Fleet / Piedmont_Depot.png).

## Open question
A photo of the Piedmont depot and the dimensions from the 1907 standard plan
