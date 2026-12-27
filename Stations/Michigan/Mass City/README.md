# Mass City, MI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Mass 1949 (looked at on the web, not copied).
They show: gable depot with very deep bracketed eaves, double door with a transom in the end, light over a dark band.
- Size about 50 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Mass_City_Depot_rev1.scad.

## Built
about 1898-99 (MILW standard plan dated Nov 1898; station listed from 1899; standing in a 1905 photo). Plan: Milwaukee Road standard 24 x 48 ft combined freight and passenger depot, architect J. U. Nettenstrom (same as Grafton and Stiles, Wis.) - attribution per MNRHS. Modelled as built.

## Still standing?
unknown

## What is known
- Colour: unknown (default gray used).
- Changes: Michigan railroad station list gives 50 x 25 ft (close to the 24 x 48 standard). Day agent and night operator in 1918. Fate not found.
- Interior found: A railroad telephone for MILW train crews hung in the depot waiting room (1943). Otherwise unknown.
- MPL drawings are private (in copyright) - modelling only.

## History
Mass was a copper-mining settlement in Ontonagon County. The Milwaukee Road's line to Ontonagon did not run through Mass City itself, so its station stood at 'Mass Station' or Lower Mass, where the Copper Range and Mineral Range lines also met. The depot was probably built about 1898-99 to a Milwaukee standard plan of November 1898 for a 24 x 48 ft frame combination depot, the same design used at Grafton and Stiles in Wisconsin. In 1918 the Milwaukee kept a day agent and a night operator here, and gas-electric car 5925 later worked the branch. What became of the building after the branch declined has not been found.

Town: Copper was found at Mass in 1848 and the Mass Mining Company began work in 1855; the place was called Greenland before becoming Mass City in 1899. (Michigan's Railroad History, Station: Mass, MI https://casite-773312.cloudaccess.net/stations-locations/130-ontonagon-county-66/1668-maas-mi)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6178 '24' X 48' Depot' (1898, J.U. Netenstrom; used at Grafton, Nekoosa, Stiles WI, Walford IA - Mass not listed)
- MPL MilwRoad 8443 Standard 24' x 48' Freight and Passenger Depot (1895-1918)
- Michigan Railroad History station page Mass, MI (web)
- Milwaukee & Northern RR Historical Society, Main Line Menominee River to Ontonagon https://www.mnrhs.org/?p=1463 (web)

## MPL items
- MPL MilwRoad 6178 24' X 48' Depot (1898)
- MPL MilwRoad 8443 Standard 24' X 48' Freight and Passenger Depot (1895-1918)

## Photos (not downloaded - links only)
Copies of the three MNRHS photos were sent by the Ontonagon County Historical Society (Brandi Steiner, 26 Dec 2026) and are now in reference / Station photos web / Mass City (rights as the MNRHS page; credit MNRHS). Same pictures as below - model not changed.
- Mass depot looking NE (probably 1960s; unknown, MNRHS page): https://www.mnrhs.org/?p=1463
- Mass depot east wall from coach window (1905; unknown, MNRHS page): https://www.mnrhs.org/?p=1463
- MILW gas-electric 5925 at Mass depot (late 1940s-early 1950s; unknown, MNRHS page): https://www.mnrhs.org/?p=1463

## Historical society
Ontonagon County Historical Society (https://ontonagonmuseum.org/). Contact: email - ochs@jamadots.com (shown at https://ontonagonmuseum.org/learn-about-us/). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Mass_City_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Mass City.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Mass_City_Depot.glb, viewer picture Blender / Renders / Fleet / Mass_City_Depot.png).

## Open question
Roof form and fate of the Mass depot; confirm it really followed the 1898 24 x 48 plan (MPL 6178 does not list Mass).
