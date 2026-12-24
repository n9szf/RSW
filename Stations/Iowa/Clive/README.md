# Clive, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from two photographs of the original depot** (Clive Historical Society, about the 1950s and 1965). The first version was a guessed 40 x 20 ft.
- Size: 18 x 38 ft; eaves about 11 ft, ridge about 18.7 ft. Length +/- 3 ft, the rest +/- 1 ft; scaled from the doors, since no written size was found.
- Shape as in the 1950s picture: upright boards and battens over a low lap-sided base, ticket bay, double freight doors on both sides. By 1965 it had been covered in lap siding and had lost the bay.
- The building in Swanson Memorial Park was not used, because it may be a replica. Its window by the door is where the original had freight doors.
- Still ESTIMATE: far end, rooms.
- The Clive Historical Society page also shows a depot labelled Clive that has WELDON on its wall; it is not this one.
- Photos: reference / Station photos web / Clive (3).
- The first version is kept as Notes / Clive_Depot_rev1.scad.

## Built
about 1882 per Wikipedia (line opened 1882 as St. Louis-Des Moines Northern); the restored building may be a replica. Plan: none found. Modelled as built.

## Still standing?
yes - Swanson Memorial Park, near NW 86th St and Swanson Blvd, Clive (restored; small businesses use the depot)

## What is known
- Size: 18 x 38 ft (scaled, see Rev 2); storeys 1; roof gable; material frame.
- Colour: unknown (default gray used).
- Changes: Moved off railroad property to Swanson Memorial Park and restored; a local post suggests it may be a replica based on an old photo of the Clive depot.
- Interior found: unknown
- MPL drawings are private (in copyright) - modelling only.

## History
Clive began in 1882 as a coal-mining stop and shipping point on the narrow-gauge St. Louis-Des Moines Northern Railway, which put a depot here that year. The line later became part of the Milwaukee Road's Des Moines-Spirit Lake branch, probably about 1899, and the Milwaukee appears in Iowa Division timetables through 1967. The Clive Historical Society holds photos of the depot from the early 1900s and of the 'Milwaukee Depot' about the 1930s and about 1965. A depot building was later moved off railroad property to Swanson Memorial Park beside the 1911 Swanson House, and restored. Some local historians think the park building may be a replica built from an old photo, so its age is not certain. The rail line through Clive is now owned by the Iowa Interstate. In 2025 the Clive Historical Society closed and its caboose was sold and moved to Missouri, but the depot and Swanson House stayed in the park.

Town: Clive incorporated on 18 August 1956, after West Des Moines looked at annexing it; the origin of the name is not certain, though it is thought to honour Robert Clive. (Wikipedia, Clive, Iowa https://en.wikipedia.org/wiki/Clive,_Iowa ; Notes on Iowa https://www.notesoniowa.com/post/iowa-history-daily-august-18-incorporation-of-clive)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): freight room 0-15 ft (sign end), agent / ticket office 15-27 ft, waiting room 27-38 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
See Rev 2 above.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 9469 and 9470 Iowa Division timetables 1960 and 1967 list Clive (company documents)
- Wikipedia, Clive, Iowa (web)
- Notes on Iowa, Incorporation of Clive (web)
- towns-and-nature.blogspot.com 2022 post on the Clive depot (web)
- Clive Historical Society Google Sites pictures page (web)

## MPL items
- MPL MilwRoad 9469 Iowa Division Timetable No. 1 (1960)
- MPL MilwRoad 9470 Iowa Division Timetable No. 11 (1967)

## More photos (links)
- Clive depot, early 1900s; Milwaukee depot about 1930s; Milwaukee depot about 1965 (1900s-1965; unknown - Clive Historical Society): https://sites.google.com/view/clive-historical-society/pictures
- Restored depot in Swanson Park and links to Facebook photos (2022-2025; various): https://towns-and-nature.blogspot.com/2022/11/clive-ia-milwauke-road-depot.html

## Historical society
Clive Historical Society (closed 2025 per Clive Police post) (https://sites.google.com/view/clive-historical-society/pictures). Contact: none found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Clive_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Clive.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Clive_Depot.glb, viewer picture Blender / Renders / Fleet / Clive_Depot.png).

## Open question
Whether the Swanson Park building is the original depot or a replica; a tape measure there would help either way.
