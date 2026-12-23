# Elk Point, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-21 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Shape copied from the standard-plan model Stations / Standard depots / Sheet 22 - 24x100 passenger and freight depot, Elk Point SD (this town is the one named on the sheet).

## Built
plan dated 17 Nov 1899 (J. U. Nettenstrom); construction to this plan not confirmed. Plan: 1919 Album of Depot Plans, sheet 22 (MPL 6304/6305): 24 x 100 ft passenger and freight depot. Modelled as built.

## Still standing?
unknown - no record found of survival, move or demolition; Elk Point does not appear in the SD SHPO depot list (which lists surviving depots), so probably gone

## What is known
- Size: 100 x 24 ft; material wood frame, lap siding; roof flared hip, passenger end higher, cresting.
- Colour: unknown (Milwaukee default light gray #BDBDB6, trim #55585A).
- MPL drawings are private (in copyright) - modelling only.

## History
Elk Point was on the Dakota Southern line from Sioux City, which reached Vermillion at the end of 1872 and Yankton in 1873, and later became part of the Milwaukee Road. The CM&StP built north from Elk Point toward Beloit, Iowa (opposite Canton) in 1878, making Elk Point a junction with lines running east, west, north and south. The Milwaukee's 1899 Album of Depot Plans has a standard 24 x 100 ft passenger and freight depot drawn for Elk Point by J.U. Nettenstrom; no source found confirms it was built to that plan, but a station with a depot agent existed in the 1920s-40s and an old postcard of the 'Elk Point Train Station' exists. A memoir says passengers could leave trains for about fifteen minutes to visit a 'Depot Hotel snack bar'. The building's fate is unknown; the lines are now operated by BNSF (west) and Dakota & Iowa Railroad (north).

Town: Near present Elk Point, about 22 August 1804, the Lewis and Clark Expedition held a vote that elected Patrick Gass sergeant (19 of 27 votes) after the death of Sgt. Charles Floyd - often called the first election by U.S. citizens west of the Mississippi. The town was named for the abundant elk in the area and is the Union County seat. (National Park Service, Elk Point Election Site, https://www.nps.gov/places/elk-point-election-site.htm (web); Wikipedia, Elk Point, South Dakota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from the plan): x = 0 is the right-hand end seen from the track: women's waiting room 0-20.5 ft, office 20.5-37 ft, waiting room 37-54.5 ft, freight room 54.5-100 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
Rev 2, 23 Dec 2026: size, windows, eaves, roof and the places of the doors and windows measured off the full-size sheet 22 (MPL MilwRoad 6194), drawn as seen from the track. The first version had the windows and eaves too low.
colours, brackets, openings the sheet shows only on the plan; cresting left off; which waiting room was the women's; whether built to this plan.

## Sources
Company documents first, then government records, then web (marked).
- 1919 Album of Depot Plans, sheet 22 (company drawing, private)
- Milwaukee Public Library, Milwaukee Road Drawings Collection MRAC 20, Album of Depot Plans: '24' X 100' Passenger and Freight Depot Elk Point SD', J.U. Nettenstrom, 1899 (pointers 6304, 6305, 6194)
- SD State Historic Preservation Office, South Dakota's Railroads (historic context), Appendix 2 timeline: 1878 Milwaukee Road Beloit (Iowa) - Elk Point; Appendix 3 depot list (no Elk Point entry) https://history.sd.gov/preservation/docs/SDRailroad.pdf
- USD Reading Room, 'The railroad reached Vermillion 150 years ago' (web) https://readingroom.usd.edu/post/the-railroad-reached-vermillion-150-years-ago
- Don Fowler, 'Elk Point' memoir part 4, 2012 (web) https://fowler2012reunion.blogspot.com/2012/06/elk-point-by-don-fowler-part-4.html
- John Marvig bridges, Elk Point page (web) https://johnmarvigbridges.org/Elk%20Point.html
- NPS Elk Point Election Site (web); Wikipedia Elk Point SD (web)

## Photos (not downloaded - links only)
- https://content.mpl.org/digital/collection/MilwRoad/id/6304/ (1899 (drawing); MPL: in copyright, use as permitted by law)
- https://content.mpl.org/digital/collection/MilwRoad/id/6305/ (1899 (drawing); MPL: in copyright, use as permitted by law)
- https://content.mpl.org/digital/collection/MilwRoad/id/6194/ (1899 (drawing, general); MPL: in copyright, use as permitted by law)
- https://fowler2012reunion.blogspot.com/2012/06/elk-point-by-don-fowler-part-4.html (old postcard, undated; unknown)
- https://oldpostcards.com/uspostcards/south-dakota-elk-point.html (unknown (dealer listing, depot card not verified); unknown)

## Historical society
Union County Historical Society / Union County Museum (Charles Murtha House), Elk Point (https://www.travelsouthdakota.com/elk-point/union-county-historical-society-museum). No published email. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Elk_Point_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Elk Point.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1221 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Elk_Point_Depot.glb, viewer picture Blender / Renders / Fleet / Elk_Point_Depot.png).
