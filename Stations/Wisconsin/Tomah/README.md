# Tomah, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1903 (railfan caption '1903 built'; Amtrak and Wikipedia say early 1900s; MPL holds a 1919 ICC valuation photo). Plan: none found (wood depot described as typical of Milwaukee design of its period). Modelled as built.

## Still standing?
yes - 121 W Washington St at N Superior Ave, Tomah; Amtrak station (Empire Builder, Borealis), owned by CPKC

## What is known
- Size: unknown - modelled 80 x 24 ft ESTIMATE; storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: Replaced an earlier depot near the Glendale Road crossing. Amtrak ADA rebuild finished November 2025 (about $5 million): new 330 ft heated high-level platform, ramps, lighting, waiting room air conditioning.
- Interior found: The Amtrak waiting room now fills one corner of the original building; a caretaker opens and closes it. No historic plan found.
- MPL drawings are private (in copyright) - modelling only.

## History
Tomah was on the Milwaukee Road's main line from Milwaukee to La Crosse and the Twin Cities, later the route of the Hiawathas and the Empire Builder. The present wooden depot was built about 1903 and replaced an earlier station near the Glendale Road crossing. A railroad valuation photographer recorded it in 1919. Tomah was more than a whistle stop. In 1907 the Milwaukee moved its frog shop here from Milwaukee: a cream-brick building about 75 by 200 feet, a block from the depot, that made track switches and employed about 100-150 men. The depot is still a working Amtrak station. In 2025 Amtrak rebuilt the platform and approaches for accessibility, while the old frame building with its corner waiting room stayed in use.

Town: Tomah takes its name from Thomas Carron, a Green Bay trader known to the Menominee as Chief Tomah; the town was founded in 1855, and Frank King, creator of the comic strip Gasoline Alley, grew up there. (Wikipedia, Tomah, Wisconsin - https://en.wikipedia.org/wiki/Tomah,_Wisconsin)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-42.5 ft, agent / ticket office 42.5-54.5 ft, baggage and express 54.5-80 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 80 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7500 Tomah, Wisconsin Passenger Depot (1919 ICC valuation photo)
- Wisconsin Architecture and History Inventory 79316, Chicago, Milwaukee and St. Paul Passenger Depot, 121 W Washington St (clapboard, vernacular) - https://www.wisconsinhistory.org/Records/Property/HI79316
- Wisconsin AHI 76730, Chicago, Milwaukee and St. Paul Frog Shop (1907) - https://wisconsinhistory.org/Records/Property/HI76730
- Wikipedia, Tomah station (web) - https://en.wikipedia.org/wiki/Tomah_station
- Great American Stations, Tomah WI (web) - https://www.greatamericanstations.com/stations/TOH
- rrpicturearchives, '1903 Built Milwaukee Road Depot' (web) - https://mountie17.rrpicturearchives.net/showPicture.aspx?id=4875993

## MPL items
- MPL MilwRoad 7500 Tomah, Wisconsin Passenger Depot (1919, ICC valuation photograph; believed public domain in US)

## Photos (not downloaded - links only)
- ICC valuation photo of the passenger depot (1919; MPL: believed public domain in the US): https://content.mpl.org/digital/collection/MilwRoad/id/7500
- Depot, northwest corner, track side (2016-11-05; Richard Hopfensperger, rights reserved): https://mountie17.rrpicturearchives.net/showPicture.aspx?id=4875993

## Historical society
Tomah Area Historical Society (museum, 321 Superior Ave) (https://www.travelwisconsin.com/museums-history/tomah-area-historical-society-museum-192255). Contact: none found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Tomah_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Tomah.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Tomah_Depot.glb, viewer picture Blender / Renders / Fleet / Tomah_Depot.png).

## Open question
Roof form and overall length: check the 1919 MPL photo and a Sanborn sheet (roof set as hip is a guess)
