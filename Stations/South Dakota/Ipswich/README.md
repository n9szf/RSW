# Ipswich, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-21 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Ipswich (disused) (looked at on the web, not copied).
They show: plain two-storey gable depot, bare wood.
- Size about 44 x 26 ft; wood frame, two-storey part; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Ipswich_Depot_rev1.scad.

## Built
unknown (town and line 1883). Plan: none found. Modelled as built.

## Still standing?
unknown (probably not - SD SHPO extant-depot list names no Milwaukee depot at Ipswich; only a moved C&NW depot from Miranda used as a residence)

## What is known
- Colour: unknown (Milwaukee default light gray #BDBDB6, trim #55585A).
- MPL drawings are private (in copyright) - modelling only.

## History
Ipswich was founded in 1883 as the end of the Chicago, Milwaukee & St. Paul line built west from Aberdeen, placed in the middle of the triangle formed by Freeport, Edmunds and Georgetown. It took the Edmunds County seat from Edmunds. The line was later extended west and became part of the Milwaukee's Pacific Coast main line. A Milwaukee handcar house at Ipswich is pictured in the SD SHPO railroad survey. The SHPO extant-depot list shows only a former C&NW depot from Miranda moved to Ipswich as a residence; no surviving Milwaukee depot at Ipswich is listed, so the Milwaukee depot probably is gone (not confirmed). No source found for the depot's build date, plan or size.

Town: Town platted by Milwaukee superintendent Charles H. Prior, who named it after Ipswich (England or Massachusetts); Ipswich was the home of J.W. Parmley, a founder of the Yellowstone Trail, and a stone arch spans the Yellowstone Trail (US 12) in town. (Wikipedia, Ipswich, SD; SD SHPO South Dakota's Railroads; Ipswich Tribune 'The library remembers when' 2019 (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad digital collection search 'Ipswich': only employee-magazine name index and 1985 personnel pages, no depot drawings/photos
- SD SHPO, South Dakota's Railroads, Fig. 30 handcar house at Ipswich; Appendix 2 Aberdeen-Ipswich 1883; Appendix 3 Miranda C&NW depot moved to Ipswich, residence (web)
- https://edmunds.sdcounties.org/?p=174 (web)
- https://en.wikipedia.org/wiki/Ipswich,_SD (web)
- https://ipswichtribune.com/story/2019/03/27/about-us/the-library-remembers-when/632.html (web)
- https://www.ipswichtribune.com/story/2018/08/22/news/local-historical-sites-planning-open-house/244.html (web)

## Photos (not downloaded - links only)
- none found

## Historical society
Edmunds County Museum / Parmley House and Parmley Land Office (Ipswich). No published email. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Ipswich_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Ipswich.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1221 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Ipswich_Depot.glb, viewer picture Blender / Renders / Fleet / Ipswich_Depot.png).
