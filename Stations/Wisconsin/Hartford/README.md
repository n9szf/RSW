# Hartford, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
unknown - line opened 1855 (La Crosse & Milwaukee); MPL drawings dated 1892, 1906, 1912 suggest a depot of about 1892 with later additions. Plan: none found (MPL items listed in README not seen). Modelled as built.

## Still standing?
no - razed by the Milwaukee Road after passenger service ended in March 1958 (per local recollection); site on a small triangle at Main St (Hwy 83) and Wisconsin St, north end of downtown, now erased

## What is known
- Modelled as: one-storey frame (probably), gable roof; size 72 x 24 ft ESTIMATE.
- Plan / builder: CM&StP company drawings (MPL lists J. T. W. Jennings, J. U. Nettenstrom, J. A. Lindstrand as architects). Material: unknown. Colour: unknown (default gray).
- Wings: an addition to the depot drawn (MPL 8186); details not recorded here. Changes: Addition(s) about 1906/1912 per MPL item dates. Wisconsin Street was bent around the depot; after removal the street was straightened.
- Interior found: MPL has a hot water heating and plumbing drawing (8187)
- MPL drawings are private (in copyright) - modelling only.

## History
The La Crosse & Milwaukee Railroad built through Hartford in 1855, and the line later became part of the Milwaukee Road's Milwaukee-Oshkosh route. The company's surviving drawings for the Hartford passenger station carry dates of 1892, 1906 and 1912, pointing to a station of the early 1890s that was enlarged as the town grew. Hartford boomed after 1906 with the Kissel Motor Car Company, and the depot saw local events such as Company D of the 5th Wisconsin Infantry leaving for Camp McCoy in 1917. Passenger service ended in March 1958 and the railroad razed the depot soon after. Wisconsin Street, which had bent around it, was straightened. The line is now operated by the Wisconsin & Southern.

Town: Hartford was home of the Kissel Motor Car Company, incorporated in 1906 by Louis Kissel and his sons; it built cars there from 1907 to 1930 and quickly became the town's largest employer. (Wikipedia - Hartford, Wisconsin (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-26 ft, agent / ticket office 26-38 ft, baggage and express 38-48 ft, freight room 48-72 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 72 x 24 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 8188 Hartford, Wisconsin Passenger Station (1892, 1906, 1912)
- MPL MilwRoad 8185 Elevations, Floor Plan, and Details
- MPL MilwRoad 8186 Addition to the Depot
- MPL MilwRoad 8187 Elevation and Floor Plan, Hot Water Heating and Plumbing
- MPL MilwRoad 8318 'The Old Wood Train' in Hartford, Wisconsin, 1887
- Dennis DeBruler, Hartford, WI: Lost Milwaukee Depot, towns-and-nature.blogspot.com, 11 Nov 2024 (web)
- Wikipedia - Hartford, Wisconsin (web)

## Photos (not downloaded - links only)
- depot with troops (Co. D, 5th Wis. Inf.) leaving, plus street view and 1952 USGS aerial (1917 (troop photo); 1952 aerial; photos reposted from a Facebook group - unknown; USGS aerial public domain): https://towns-and-nature.blogspot.com/2024/11/hartford-wi-lostmilwaukee-depot.html

## Historical society
Hartford Historic Preservation Foundation (150 Jefferson Ave, Hartford WI 53027) (https://www.chandelierballroom.com/hartford-historic/). Status: none found.

## Files
- OpenSCAD / Hartford_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Hartford.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Hartford_Depot.glb, viewer picture Blender / Renders / Fleet / Hartford_Depot.png).

## Open question
Build year and a public photo of the depot itself; MPL drawings 8185/8188 should give size and layout.
