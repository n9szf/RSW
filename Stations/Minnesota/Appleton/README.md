# Appleton, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 64 x 24 ft.
- Plan: album sheet 103, built in 1914 (MPL MilwRoad 6274).
- Size: 142 ft long; passenger end 63 x 28 ft, freight end 79 x 24 ft. Walls: wood frame. Roof: flared hip, slate, higher over the passenger end.
- Estimates: town-side openings partly read from the floor plan; the coal and boiler rooms not drawn; colours.
- Source: MPL MilwRoad 6274, album sheet 103, built in 1914 (company drawing, private reference).
- The first version is kept as Notes / Appleton_Depot_rev1.scad.

## Built
1914 (the company sheet says "Built in 1914"); the first depot was two-storey. Plan: album sheet 103, built in 1914 (MPL MilwRoad 6274).

## Still standing?
yes - moved, now a private residence at about 2270 90th St SW, west of Appleton (no track)

## What is known
- Size and shape: see Rev 2 above.
- Colour: unknown (default gray).
- Wings: unknown. Changes: The original two-storey depot at the west end of Rooney (formerly Centre) Street, east of the tracks, was replaced by a one-storey frame station on the same site. That station was later moved west of town and made into a house. Sources disagree on its date (1899-1909 vs 1914), and MPL holds a 1919 plan.
- Interior found: rooms on the company plan
- MPL drawings are private (in copyright) - modelling only.

## History
Appleton, on the Pomme de Terre River in Swift County, was laid out in 1872 and was served by both the Chicago, Milwaukee & St. Paul and the Great Northern. The Milwaukee's first depot was a two-storey frame building at the west end of what is now Rooney Street, on the east side of the tracks. Photographs of it from the 1890s survive. It was later replaced on the same site by a one-storey frame station. The company's album of plans says it was built in 1914, though one local source puts it between 1899 and 1909. After the station closed it was moved west of town, where it still stands as a private house. The Great Northern had its own depot in Appleton.

The company's drawing of the depot (album sheet 103, built in 1914) gives its size, rooms and openings, and the model follows it.

Town: Appleton was named after Appleton, Wisconsin. Minnesota governor and U.S. Senator Elmer A. Benson was born here in 1895. (Wikipedia - Appleton, Minnesota (citing Upham, Minnesota Geographic Names, 1920) (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
town-side openings partly read from the floor plan; the coal and boiler rooms not drawn; colours.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6274 Passenger Station Appleton Minn. (1919)
- west2k.com Minnesota stations - Swift County (web)
- LakesnWoods.com Appleton gallery (web)
- Wikipedia - Appleton, Minnesota (web)
- MPL MilwRoad 6274, album sheet 103, built in 1914 (company drawing, private reference)

## Photos (not downloaded - links only)
- CM&StP depot, Appleton (probably the original two-storey depot) (1890s; unknown - postcard/photo on LakesnWoods): https://lakesnwoods.com/images9/Appleton-depot-1890s.jpg
- CM&StP depot, Appleton (1920s; unknown): https://lakesnwoods.com/images9/Appleton-depot-1920s.jpg
- Milwaukee depot, Appleton (1990s; unknown): https://lakesnwoods.com/images9/Appleton-depot-1990s.jpg
- old two-storey depot and moved depot now a residence (appletoncmstpold.jpg, appletonmilw.jpg) (undated; unknown): https://west2k.com/mnstations/swift.shtml

## Historical society
Swift County Historical Society / Museum, 2135 Minnesota Ave, Benson MN (https://exploreminnesota.com/profile/swift-county-historical-museum/2258 (own site swift-museum.org gave no email)). Status: none found.

## Files
- OpenSCAD / Appleton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Appleton.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Appleton_Depot.glb, viewer picture Blender / Renders / Fleet / Appleton_Depot.png).
- Notes / Appleton_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Open question
A photograph to check the model against.
