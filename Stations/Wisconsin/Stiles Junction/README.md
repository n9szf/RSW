# Stiles Junction, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Stiles Junction 1948 (two photos) (looked at on the web, not copied).
They show: light gable depot, name board high on the side wall, one chimney.
- Size about 50 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Stiles_Junction_Depot_rev1.scad.

## Built
probably 1881-82 union depot (MNRHS); MPL lists 'Stiles, WI' on the 1898 24 x 48 standard plan. Plan: Conflict: MNRHS calls it the 1881 Milwaukee & Northern / Milwaukee, Lake Shore & Western union depot; MPL 6178/8443 list Stiles WI among users of the 1898 Nettenstrom 24 x 48 standard. Wikipedia says same design as Forest Junction depot.. Modelled as built.

## Still standing?
no - collapsed about 2012-13, remains gone by 2015

## What is known
- Colour: unknown (default gray used).
- Changes: Joint station at the diamond of the Milwaukee (ex-M&N) and the MLS&W/C&NW line; agent and interlocking. Abandoned; vandalised by 2011, a pile of timber by 2013, gone by April 2015.
- Interior found: Combined freight room, ticket office and waiting room (Wikipedia). Otherwise unknown.
- MPL drawings are private (in copyright) - modelling only.

## History
Stiles Junction grew where the Milwaukee & Northern main line, part of the Milwaukee Road from 1893, crossed the east-west line built in 1882-83 and run by the Milwaukee, Lake Shore & Western, later the Chicago & North Western. An 1885 timetable called it Grand Trunk Junction. A combined freight and passenger depot stood at the crossing. One source dates it to about 1881 as a union depot of the two roads; Milwaukee company drawings list 'Stiles' among users of an 1898 standard 24 x 48 ft plan, so the building may have been rebuilt or the plan used for the nearby village. In 1927 robbers forced the door and got 9 cents. The depot outlived passenger service and was photographed in 1986, 1999 and 2002. Left to decay, it collapsed and was cleared by 2015.

Town: Stiles Junction was first settled in the late 1860s by Irish-born John Leigh as 'Leighton' (Leightown) and took its railroad name about 1882. (Wikipedia, Stiles Junction, Wisconsin https://en.wikipedia.org/wiki/Stiles_Junction,_Wisconsin ; MNRHS https://www.mnrhs.org/the-railroad/historic-mn/main-line-fort-howard-menominee-river/)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6178 24' X 48' Depot (1898, J.U. Netenstrom; locations incl. Stiles, WI)
- MPL MilwRoad 8443 Standard 24' X 48' Freight and Passenger Depot (1895-1918; Stiles WI listed)
- Milwaukee & Northern RR Historical Society, Main Line Fort Howard to Menominee River (web)
- Wikipedia, Stiles Junction, Wisconsin (web)
- Oconto County WIGenWeb, Stiles Junction Station https://www.usgenwebsites.org/WIOconto/PastScenesOC/StilesJunctionStation.htm (web)
- towns-and-nature blog 2025-06 (web)

## MPL items
- MPL MilwRoad 6178 24' X 48' Depot (1898)
- MPL MilwRoad 8443 Standard 24' X 48' Freight and Passenger Depot (1895-1918)

## Photos (not downloaded - links only)
- Depot at the C&NW/MILW junction (1986-08-04; (c) Doug Lilly / RailPictures.Net): https://www.railpictures.net/photo/663031
- Depot 1999, c.1960s and 2013 remnants (WHS, Larry Easton, R. Hopfensperger) (1960s-2013; various, on MNRHS page): https://www.mnrhs.org/the-railroad/historic-mn/main-line-fort-howard-menominee-river/
- Depot series 1999, 2002, 2006, 2011 (1999-2011; contributors, Oconto County WIGenWeb): https://www.usgenwebsites.org/WIOconto/PastScenesOC/StilesJunctionStation.htm

## Historical society
Oconto County Historical Society (https://ocontohistory.org/). Contact: form only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Stiles_Junction_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Stiles Junction.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Stiles_Junction_Depot.glb, viewer picture Blender / Renders / Fleet / Stiles_Junction_Depot.png).

## Open question
Which design the Stiles Junction depot really was (1881 union depot vs 1898 24 x 48 standard) - compare a photo with MPL 6178; true length.
