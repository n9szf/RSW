# Grays Lake, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-21 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Shape copied from the standard-plan model Stations / Standard depots / Sheet 12 - depot with pavilions, Grays Lake (this town is the one named on the sheet).

## Built
plan by J. U. Nettenstrom (Album of Depot Plans, 1919 copy); station opened about 1895-1899. Plan: 1919 Album of Depot Plans, sheet 12 (MPL 6184): 20 x 96 ft depot with open pavilions. Modelled as built.

## Still standing?
unknown / probably not - the present Metra station (Lake Street) is a later building; Wikipedia lists the station as rebuilt 1974 and 2013, and Grayslake Historical Society says the Lake Street station was re-dedicated in 2012

## What is known
- Size: 96 x 20 ft overall (depot 40 x 20, two pavilions 20 ft, baggage room 16 ft); material wood frame, lap siding; roof flared hip, shingles, cresting.
- Colour: unknown (Milwaukee default light gray #BDBDB6, trim #55585A).
- MPL drawings are private (in copyright) - modelling only.

## History
The Chicago, Milwaukee & St. Paul put its line through Grayslake in 1899 (Grayslake Historical Society); Wikipedia gives an 1895 opening date for the station. The Milwaukee Road served it on the Madison-Rondout line and North Line suburban service. A Patch article from the society's archives mentions later improvements at the depot and 'a new depot' with remodelling, without dates. Wikipedia records rebuilds in 1974 and 2013; today it is the only two-track, two-platform station on Metra's Fox Lake Subdivision. No source found confirms that the 20x96 album depot was built at Grayslake or what happened to it. Note: Grayslake also had a separate Wisconsin Central (Soo Line) station (1886), on the west side of the Soo track north of Center St - do not confuse the two.

Town: William Gray bought land including part of the lake in 1842; Grayslake was platted as a subdivision in 1886 and incorporated in 1895 (the name presumably comes from Gray's lake, but the society page does not say so). (Grayslake Historical Society, Grayslake History timeline, https://grayslakehistory.org/grayslake-history/ (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from the plan): x = 0 is the right-hand end seen from the track: baggage room 0-16 ft, open pavilion 16-36 ft, women's waiting room 36-50 ft, office 50-62.5 ft, waiting room 62.5-76 ft, open pavilion 76-96 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
Rev 2, 23 Dec 2026: size, windows, eaves, roof and the places of the doors and windows measured off the full-size sheet 12 (MPL MilwRoad 6184), drawn as seen from the track. The first version had the windows and eaves too low.
colours, brackets, openings the sheet shows only on the plan; cresting left off; whether this plan was built at Grays Lake is not confirmed.

## Sources
Company documents first, then government records, then web (marked).
- 1919 Album of Depot Plans, sheet 12 (company drawing, private)
- MPL Milwaukee Road Drawings Collection MRAC 20, Album of Depot Plans, item 6184 '20' X 96 Depot', location Grays Lake IL, architect J.U. Netenstrom (as catalogued)
- Grayslake Historical Society timeline https://grayslakehistory.org/grayslake-history/ (web)
- Patch, 'From the Grayslake Historical Society archives: railroads' https://patch.com/illinois/grayslake/from-the-grayslake-historical-society-archives-railro016ad9c648 (web)
- Wikipedia, Grayslake station https://en.wikipedia.org/wiki/Grayslake_station (web)
- Chicagorailfan.com, Chicago's Lost Stations - Soo Line https://www.chicagorailfan.com/mscsoo.html (web, for the separate Soo depot)
- MRHA Places of Interest https://www.mrha.com/places-of-interest.aspx (web)

## Photos (not downloaded - links only)
- https://content.mpl.org/digital/collection/MilwRoad/id/6184 (Album of Depot Plans (about 1919; undated in record); In Copyright - MPL; reproduction via Milwaukee Public Library Archives)

## Historical society
Grayslake Historical Society (Grayslake Heritage Center and Village Municipal History Museum, 164 Hawley St, Grayslake IL 60030, tel. 847-987-5509) (https://grayslakehistory.org/). Email published by the society: charenehan@aol.com. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Grays_Lake_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Grays Lake.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1221 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Grays_Lake_Depot.glb, viewer picture Blender / Renders / Fleet / Grays_Lake_Depot.png).
