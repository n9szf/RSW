# Appleton, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
unknown - first depot was two-storey; replaced by a one-storey station, dated 1899-1909 by one source and 1914 by another; MPL passenger station plan dated 1919. Plan: none found (MPL items listed in README not seen). Modelled as built.

## Still standing?
yes - moved, now a private residence at about 2270 90th St SW, west of Appleton (no track)

## What is known
- Modelled as: one-storey frame, flared hip (1919 plan not seen); size 64 x 24 ft ESTIMATE.
- Plan / builder: Milwaukee Road company plan (MPL 'Album of Depot Plans', 1919); architect unknown. Material: frame. Colour: unknown (default gray).
- Wings: unknown. Changes: The original two-storey depot at the west end of Rooney (formerly Centre) Street, east of the tracks, was replaced by a one-storey frame station on the same site. That station was later moved west of town and made into a house. Sources disagree on its date (1899-1909 vs 1914), and MPL holds a 1919 plan.
- Interior found: unknown
- MPL drawings are private (in copyright) - modelling only.

## History
Appleton, on the Pomme de Terre River in Swift County, was laid out in 1872 and was served by both the Chicago, Milwaukee & St. Paul and the Great Northern. The Milwaukee's first depot was a two-storey frame building at the west end of what is now Rooney Street, on the east side of the tracks. Photographs of it from the 1890s survive. It was later replaced on the same site by a one-storey frame station. One source dates this between 1899 and 1909, another gives 1914, and the Milwaukee Road's records include an Appleton passenger station plan dated 1919, so the date is still uncertain. After the station closed it was moved west of town, where it still stands as a private house. The Great Northern had its own depot in Appleton.

Town: Appleton was named after Appleton, Wisconsin. Minnesota governor and U.S. Senator Elmer A. Benson was born here in 1895. (Wikipedia - Appleton, Minnesota (citing Upham, Minnesota Geographic Names, 1920) (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-24 ft, agent / ticket office 24-36 ft, baggage and express 36-46 ft, freight room 46-64 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 64 x 24 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6274 Passenger Station Appleton Minn. (1919)
- west2k.com Minnesota stations - Swift County (web)
- LakesnWoods.com Appleton gallery (web)
- Wikipedia - Appleton, Minnesota (web)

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

## Open question
Is the 1920s photo the 1919-plan depot? Need the replacement depot's date and size
