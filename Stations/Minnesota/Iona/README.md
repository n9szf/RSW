# Iona, MN - Milwaukee Road depot

**HAND-BUILT** shape (redrawn 2026-12-28 from two photographs sent by Murray County Museums; first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-24 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it). Research Library (R:) could not be granted to this session and content.mpl.org is blocked from the cloud, so no album sheet, MPL drawing, annual report, magazine or timetable text was opened.

Master list name: "Iona Lake".

## Built
before 1909 (photographed on a postcard copyrighted 1909; town platted 1878 beside the line). Plan: none found. Modelled: as in the 1909 photograph.

## Still standing?
unknown - listed as a station of the past

## Model
Two-storey office and agent's-rooms part (18 x 20 ft, plate 18 ft) with a one-storey freight wing (30 x 18 ft, plate 12 ft), both wood frame with gable roofs along the track; track-side bay with a shed lid, freight slider with a row of small lights, chimney on the two-storey ridge. Sizes scaled from the 1909 photo (people on the platform) - ESTIMATE. Colour: Milwaukee default light gray #BDBDB6, trim #55585A (no colour photograph).

## History
The Milwaukee's station at Iona, in Murray County, was called 'Iona Lake' in the timetables, although there is no Iona Lake anywhere nearby. It stood on the east side of Parnell Avenue, south of the tracks, and trains made regular stops there. It is in the indexes of 1910, 1943 and 1953.

A 1909 postcard, 'Scene at Union Depot, Iona, Minn.', shows the depot from the track: a two-storey frame building with the agent's rooms upstairs, a bay window and the Wells Fargo & Co. Express sign by the office door, and a long one-storey freight wing with the 'IONA LAKE' sign at its end, beside the W. W. Cargill elevator. A second postcard, mailed in 1917, shows the same depot at the end of a row of grain elevators. No other railroad is known to have reached Iona; 'union' on the card may only be the photographer's word. (Photographs: Murray County Museums.)

Town: Iona was platted in 1878 by Father Martin McDonnell next to the Chicago, Milwaukee and Southern Minnesota Railroad, and became a village in 1896.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms in the two-storey part (x0 from x = 30, length, kind): [[0, 10, 1], [10, 8, 0]] - ESTIMATE; the freight wing is one open room; upper floor (agent's rooms) as a plain floor.

## ESTIMATE
The sizes (scaled from a photo), the depth of both parts, the town side and end openings, the rooms, the colours (photos are black and white).

## Sources
Company documents first, then government records, then web (marked).
- Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company)
- west2k.com Minnesota railroad stations - Murray County (web)
- Murray County, Minnesota - Iona community page (government web)
- Murray County Museums (Nick Demuth, email 28 Dec 2026): postcard 'Scene at Union Depot, Iona, Minn.', St. Paul Souvenir Co. 1909, and postcard 'Elevators & R.R. Yards, Iona, Minn.', postmarked 1917 - reference / Station photos web / Iona

## Historical society
Murray County Historical Society - emailed 24 Dec 2026; Murray County Museums replied 28 Dec 2026 with two photographs (no interior photos, colours or stories known; the Iona Journal microfilm is away being digitized). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Iona_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Iona.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job hs_replies_1228 (redrawn shape); first shape nightly_buildings_1224 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Iona_Depot.glb, viewer picture Blender / Renders / Fleet / Iona_Depot.png).
