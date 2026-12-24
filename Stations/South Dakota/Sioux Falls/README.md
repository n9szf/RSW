# Sioux Falls, S. Dak. - Milwaukee Road passenger depot (1894) and freight house (1894)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-07** (Tuesday big-station build, started 15 Dec 2026). Handoff: claude/Handoff - ST-07 Sioux Falls station.md.

Chicago, Milwaukee & St. Paul quartzite passenger depot at 501 N. Phillips Ave and 5th St, and quartzite freight house across 5th St at 400 N. Phillips, both built 1894 when the road replaced its first Sioux Falls station. Sioux Falls was on the Canton - Egan line (branch from Renner to Madison until the 1930s; web, railfanguides.us) and had 18 train arrivals and departures in the 1943 and 1953 equipment pages. The depot was razed and rebuilt from Oct 1945 to Apr 1946 (flat roof, north addition); passenger trains ended in 1965; restaurant from 1976; today offices of a non-profit. The freight house stands, little changed (Startup Sioux Falls since 2022).

## Era chosen: 1894 as built (TDQ-866)
Reason: the 1894 quartzite depot is the documented form (NRHP description, 1896 Sanborn footprint) and served all trains until late 1945, covering the steam, Arrow and early streamline era of the RSW fleet. The 1946 rebuild is the TDQ alternative.

## Sources (company first)
- Annual report 1946: "modernization of passenger stations at ... Sioux Falls, South Dakota".
- Milwaukee Magazine: Dec 1927 (station renovated, new paint of various colours, new French doors); Sep 1930 (Sioux Falls Construction Co. building a new six-stall roundhouse, foundations poured, timber framework up; foreman Forsberg had waited 15 years); Sep 1934 (station cleaned); May 1940 (Service Club rooms in the passenger station); Jan 1946 (station "in the process of being razed and rebuilt", Dec 1945); Jun 1946 (new passenger station opened mid-April after six months of construction).
- Timetables: 1943 and 1953 equipment pages (18 Lv/Ar entries). MPL MilwRoad: nothing for the Sioux Falls buildings (only name-index pages and a 1960 Iowa Division timetable).
- Government: NRHP Old Courthouse and Warehouse Historic District nomination (1981), sites 16 (passenger depot, 501 N. Phillips) and 17 (freight depot, 400 N. Phillips) - materials, roof, alterations, dates. Sanborn-Perris Sioux Falls Aug 1896 (Library of Congress), sheets 3 and 5 - footprints (crops in Research Library / RSW / Stations / South Dakota / Sioux Falls).
- Web, marked: Waymarking WMAM97 (present building, flat roof); Dakota News Now 16 May 2024 (freight depot, Startup Sioux Falls); SDPB (quartzite quarrying, town fact).
- **No photo or plan of the 1894 depot found** (TDQ-867). Historical societies asked 15 Dec - see "Historical society contacts.csv".

## Model (OpenSCAD) - FIRST SHAPE, 1894
Shared builder `_common/rsw_depot.scad`, in colour (PAINTS). SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = roof off to look in).
- `OpenSCAD/Sioux_Falls_Depot.scad` - Sanborn 1896 footprint: main block 56 x 32 ft, wing toward Phillips Ave at the 5th St end in two steps (14.5 x 47, 13 x 57 ft); quartzite walls; truncated hip roofs with bell-cast kick and 6 ft eaves. ESTIMATE: plate 15 ft, pitch, flat deck height, floor 3 ft (basement), all openings, chimneys, colours (stone pink-red #A8746A, trim dark gray #55585A, dark roof), half storey not drawn.
  Interior (ESTIMATE, no plan): general waiting room at the 5th St end running into the wing (benches, coal stove, ticket window), women's waiting room in the wing's outer end (partition with doorway, benches, stove), agent / ticket office with the track-side bay (desk, counter, case, safe), baggage and express room at the north end (scale, crates, cart, stair to the half storey).
- `OpenSCAD/Sioux_Falls_Freight_House.scad` - about 158 x 40 ft, quartzite, low gable roof carried over a 10 ft track-side dock canopy, stepped gable parapets with flat caps, office at the south end; freight-room interior. ESTIMATE: heights, openings, canopy posts, street dock.
- Not modelled yet: the 1930 six-stall roundhouse and the yard (TDQ-868); track places are ESTIMATE in the renders.

## Renders
Aurora job `sioux_falls_st07_1215` (15 Dec): stills and Ektachrome versions to `Blender/Renders/Sioux Falls/`, GLBs `Blender/GLB/stations/Sioux_Falls_Depot.glb` and `Sioux_Falls_Freight_House.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## TDQs
866 era (1894 or 1946 rebuild), 867 photos and roof form, 868 roundhouse and yard.

## Update 15 Dec 2026 (Tom's photos and Argus-Leader clippings)
- Credit (17 Dec): the Argus-Leader pages and the two book pictures came from Siouxland Libraries (Pete, Downtown Branch, email 15 Dec 2026). Pictures are from Rick W. Mills, The Milwaukee Road in Dakota (pg 19) and Railroading in the Land of Infinite Variety (pg 38) - private, modelling only. Pete suggests the Irene Hall Museum Resource Center (Siouxland Heritage Museums; first hour free, then fees) for plans and details - not contacted.
- Photos of the 1894 depot (Tom, book scans: pg 19 "circa 1900" track side with hacks waiting; pg 38 postcard "Milwaukee Depot Sioux Falls S.Dak." with a streetcar). They show a FULL hip roof with a bell-cast kick to a short ridge and a centre chimney (not a flat deck), one gabled dormer with a round-headed two-light window and two eyebrow dormers on a long side, wide eaves, and the roof carried past the north end as a platform canopy on posts with knee braces. Model changed to match (dormer places and canopy length ESTIMATE). Book titles not yet known - TDQ.
- Sioux Falls Daily Argus-Leader 14 Feb 1889: travellers call the first depot "a mighty mean little depot for a big town" and "a barn"; the Milwaukee had plans drawn for a new depot.
- Evening Argus-Leader 2 Mar 1895: the old depot burned on the Fourth of July 1894 (thought incendiary); new passenger depot (Phillips Ave and Fifth St) and freight depot of Sioux Falls granite (quartzite); all trains use the new passenger depot from Monday 4 March 1895; yards refitted; total outlay about $75,000.
- Daily Argus-Leader 29 Apr 1901: Milwaukee excursion trains into Sioux Falls.
- Daily Argus-Leader 30 Jul 1923: the ICC valued the depot grounds (about five acres) at $100,000 and the depot at $11,000; a city planner wanted a union depot east of the Sioux River.
- Daily Argus-Leader 9 Oct 1945: Chamber of Commerce protests confusion at the depot while it is fenced off for the rebuilding.
- Clippings: `Research Library\RSW\Stations\South Dakota\Sioux Falls\Newspapers\` (Newspapers.com pages, private use). Photos: `RSW\reference\Station photos web\Sioux Falls\` (book scans, private use).

## Compared with photographs, 23 Dec 2026
Flickr album 'South Dakota Milwaukee Depots': the picture is of the stone freight house; the general shape agrees; not measured, small details not checked. Model not changed.
