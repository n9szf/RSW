# Spokane, Wash. - Union Station (1914), the Milwaukee Road's passenger station (shared with the OWR&N / UP)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-18** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-18 Spokane station.md.
The Milwaukee's east freight house and office (1913-14) are a separate model by another chat in `export/Stations/Washington/Spokane Freight House` (not touched); the river bridge is in `Spokane River Bridge`.

The Milwaukee's transcontinental trains entered Spokane from 15 Sep 1914 (golden spike), leaving the old main line at Plummer Junction, using OWR&N rails from Bell to East Spokane and the new joint terminal on elevated tracks through downtown, then the joint line west to Marengo. Union Station on Trent (later Spokane Falls Blvd) between Washington and Stevens served the OWR&N / UP and the Milwaukee until passenger trains thinned out (11 a day in the 1920s, 5 in 1953); it was torn down in 1972-73 for Expo '74.

## Era chosen: 1914-20 (as opened)
Reason: the best-documented years (Employes' Magazine 1914; Asahel Curtis 1915 photo). Later changes not modelled.

## Sources (company first)
- Employes' Magazine (OCR text in `RSW\Processed\Magazine OCR 1913-1920`): Oct 1913 (Spokane terminals nearly done), Jan 1914 (new depot progressing), **Mar 1914** ($500,000 union depot, steel frame done, polished granite base course), **May 1914 pp 15-17** ("New Union Station, Spokane" and the Spokane line; tracks 24 ft above street grade; passenger station at track level; elevated platform on the freight house roof; freight house 778 x 43 ft), **Oct 1914** (golden spike 15 Sep 1914, joint terminal with the OWR&N), Nov 1914 (Inter-State lunch room in the new station), May 1916 (station elevator).
- MPL MilwRoad: nothing on Union Station in the title search (only name-index pages). The freight house drawings (item 7718) are used by the Spokane Freight House model.
- Research Library (searched 22 Dec, see the section below): annual reports 1876-1977, Magazine 1913-1977 (text), 1943 and 1953 public timetables, 1919 Album index (no Spokane sheet).
- Web, marked: Spokane Historical (Union Pacific Rail Depot: Lost Architectural Masterpiece) - four storeys, red brick and white stone, waiting room on the second floor, demolition 1973; Spokesman-Review Then and Now (4 Jun 2018, 12 Nov 2018, 27 Jul 2020) - construction 1913, opening 14/15 Sep 1914, steel skeleton in concrete, $500,000 from Harriman via Strahorn; Asahel Curtis photo 389 (1915, Wikimedia Commons, public domain); colour interior photo (Jerry Quinn, via Spokane Historical).
- Photos: `RSW\reference\Station photos web\Spokane\` with index.csv.
- Spokane Preservation Advocates (Ronda Hutchings, email 28 Dec 2026): 14 pictures, filed as `SPA ...` in the same folder - six 1960s-70s colour slides by Weston Langford (elevated platforms with butterfly canopies, track level, the second-floor waiting room with arched windows, beamed ceiling, chandeliers and benches; attribute to him, reference only), a colour postcard of about 1920 from Trent Ave, a street view with the UNION STATION / THE MILWAUKEE ROAD / UNION PACIFIC sign, and four Northwest Museum of Arts and Culture pictures with its watermark (1914 street side, elevated platform shed, 1964 overpass; clean copies only from NWMAC). Three are of the Great Northern station, not this one. They confirm the shape already modelled (butterfly platform canopies, arched waiting-room windows, red brick); no sizes, so the model is unchanged.

## Model (OpenSCAD) - FIRST SHAPE
`OpenSCAD/Spokane_Union_Station.scad` on the shared builder. SCALE 29 G, 48 O, 87 HO. Switches DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in), DECK (elevated tracks, platforms, canopies).
- Head house 200 x 70 ft, four storeys (eaves 60 ft), hip roof with a street dormer, red brick (#7A3B2C) over a granite ground storey (#C9C2B2), stone belts and cornice, pilasters, tall arched second-storey windows, entrance canopy on Trent Ave; one-storey granite wing 40 x 50 ft at the east end; elevated concrete deck 24 ft up behind the station with two tracks, two platforms and butterfly canopies. All sizes ESTIMATE from the photo.
- Interior (ESTIMATE): ground floor baggage room, lobby with benches and the great stair up to the waiting room, ticket office; second floor (track level) waiting room with rows of benches and lamp standards (colour photo), ticket counter, stair-well railing, Inter-State lunch room with counter and stools; upper office floors as slabs (left out with the roof off).
- Not modelled: platform-level doors through the track wall, the station elevator, the joint engine terminal / roundhouse (not found), the west approach viaduct.

## Renders
Aurora job `big_f6_1222` (22 Dec): stills and Ektachrome copies to `Blender/Renders/Spokane/`, GLBs `Blender/GLB/stations/Spokane_Union_Station.glb` and `Spokane_Union_Station_inside.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Company facts found (annual reports = AR, Milwaukee Road Magazine = Magazine):
- AR 1914: in the City of Spokane "the terminal tracks and buildings and freight house are completed and in operation"; joint line with the OWR&N from Bell to Spokane.
- Magazine Mar 1914: the steel frame of the new $500,000 union depot complete, concrete work and polished granite base course under way. May 1914: tracks enter at 24 ft above street grade, part of the way on the roof of the freight house. Oct 1914: opening celebration of the "joint union terminals in Spokane".
- Magazine Nov 1914: The Inter-State Co. lunch room in the new Union Station (first purchase). Jan 1924: "the interior of the union depot at Spokane has been redecorated". Jun 1927: a dance in the main waiting room. Sep 1927: the new Olympian exhibited at the station (1 Aug 1927); Jan 1923 and Jul 1958: new refrigerator / apple cars exhibited there.
- Magazine 1935-1958: Spokane Union Depot telegraph office; division superintendent's office (Coast and Rocky Mountain Divisions) in the Union Station (Mar 1958); Spokane roundhouse and yard office mentioned (Feb 1942, Mar 1942, Feb 1945 - foreman P. T. O'Neill retired) but no location, size or stall count.
- Magazine Feb 1930: the Milwaukee freight house runs 778 ft along Trent Ave with a full basement and hydraulic elevators (for the Spokane Freight House model; AR 1939: freight house alterations for lessees; Magazine May 1939: east end remodelled for W. T. Dunn).
- Magazine Jul 1972: "Spokane's Union Passenger Depot and surrounding structures fall before the wrecker's steel ball"; Jan 1973: the Union Station building completely vacated, soon to be demolished; Jun 1974: the Milwaukee transferred the depot and freight-house land for the Expo '74 site.
- Timetables: Mar 1943 - the Olympian (Nos 15/16) and Nos 7/8 Butte - Missoula - Spokane; Sep 1953 - the Olympian Hiawatha (Nos 15/16) and the Columbian (Nos 17/18).
- Not found: Union Station plan or sizes, architect, the joint engine terminal / roundhouse location (TDQ-1210, 1211 stay open). The model is unchanged.

## Historical society reply (28 Dec 2026)
Spokane Preservation Advocates sent photographs (see Sources). Nothing in them changes the 1914-20 shape; the colour slides show the station late in life (1960s-70s).
