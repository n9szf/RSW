# Northfield, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1888 (after the April 1888 fire; some say 1889). Plan: unknown standard; joint Milwaukee and Rock Island; brick, wide overhanging roof. Modelled as built.

## Still standing?
yes - moved 2016 across 3rd St W; event venue and museum (restored 2022)

## What is known
- Material modelled brick, 1 storey(s); size not found (modelled 64 x 24 ft, ESTIMATE); roof modelled hip (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Northfield's Milwaukee Road depot is a one-storey brick station built in 1888 and shared with the Rock Island. It replaced a depot that burned that April, which is probably why brick was chosen. It has a wide, sweeping roof that overhangs the platform. Inside were separate men's and women's waiting rooms around a central fireplace, a baggage room, and the agent's office in the bay window. The depot grew with college traffic, with additions in 1917 and 1944, and it saw campaign stops by President Taft in 1908 and by Eisenhower in 1952. It closed in 1981. When Canadian Pacific planned to demolish it, residents formed Save the Northfield Depot, raised close to $300,000 and moved the building across 3rd Street in January 2016. After a volunteer restoration it reopened in 2022 as an event space, and a transit pavilion was added in 2025.

Town: About five railroad depots once served Northfield, home of Carleton and St. Olaf colleges; the 1888 Milwaukee depot is the last one standing. (Star Tribune 2 Jan 2016; Carleton campus history (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (room LIST from Carleton campus history and KYMN (men's and women's waiting rooms, office in the bay, baggage room); order and sizes ESTIMATE): waiting room 0-18 ft, agent / ticket office 18-30 ft, women's waiting room 30-46 ft, baggage and express 46-64 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7413 "Northfield, Minnesota Depot" (not downloaded)
- Carleton campus history (campushistory.sites.carleton.edu/?p=478) (web)
- west2k.com/mnstations/rice.shtml (web)
- MPR News 9 Oct 2015; Star Tribune 2 Jan 2016; KYMN 2 Jul 2025 (web)
- St. Olaf Northfield history pages (web)

## Photos (not downloaded - links only)
- https://west2k.com/mnstations/rice.shtml (undated; west2k - rights unknown)
- https://content.mpl.org/digital/collection/MilwRoad/id/7413 (unknown; MPL - check item)

## Historical society
Northfield Historical Society - director@northfieldhistory.org (https://northfieldhistory.org/about). Emailed 2026-12-18.

## Files
- OpenSCAD / Northfield_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Northfield.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Northfield_Depot.glb, viewer picture Blender / Renders / Fleet / Northfield_Depot.png).

## Open question
Northfield: room order, size and roof form (MPL 7413; Save the Northfield Depot records).
