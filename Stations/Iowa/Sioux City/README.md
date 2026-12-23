# Sioux City, Iowa - Milwaukee Road passenger depot (2nd and Pierce) and the 1917-18 engine terminal

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-15** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-15 Sioux City station.md.

Sioux City was the Milwaukee Road's Missouri River gateway: Sioux City & Dakota Division headquarters, a terminal for the Arrow and the Midwest Hiawatha (Chicago - Omaha / Sioux City - Sioux Falls), and from 1917-18 the site of the road's second-largest engine terminal and shops, 5 1/2 miles west of the depot on the Sioux River. The Milwaukee had its own passenger station at 2nd and Pierce Streets (the GN and Burlington used the Union Depot, the C&NW and IC their own station). Passenger trains ended in the mid-1960s. The depot building stands (web); six roundhouse stalls survive as the Sioux City Railroad Museum (NRHP 2018).

## From the Sioux City Public Museum (22 Dec 2026)
Thomas Munson, Archives Manager, sent (3 emails): five photos of the depot at 2nd and Pierce as it looked from 1887 to 1949, before the **1949 remodel** (the depot still stands); a roundhouse view in North Riverside; a "Freedom Train" photo showing the Milwaukee downtown freight house (far right); Sanborn fire-insurance sheets 1890 (11, 13) and 1902 (10, 12, 18) with layout, sizes and the shops. He points to the Sioux City Railroad Museum (in the surviving shops) and to the Milwaukee Railroader special editions on Sioux City.
- New facts: depot standing by 1887 (built about 1887); remodelled 1949. Before 1949 it was a two-and-a-half-storey Victorian depot with steep hipped and gabled roofs, dormers, tall chimneys and a wide canopy roof all round; the flat-roofed brick block of the 1979 photos is the 1949 remodel.
- Model: NOT changed - it shows about 1955, after the remodel. Whether to model the pre-1949 depot instead is TDQ (see Research_Notes, "Historical society replies").
- Photos: RSW\reference\Station photos web\Sioux City\ (credit Sioux City Public Museum). Sanborn sheets: RSW\upload (R:\Research Library not reachable this run; to go to Research Library\RSW\Stations\Iowa\Sioux City\From Sioux City Public Museum\).

## Era chosen: about 1955 (Midwest Hiawatha era)
Reason: when built, the only photos found were from 1971-79 (the building after its 1949 remodel); the build year was not found (now: about 1887, Sioux City Public Museum), so the model shows the depot as it stood in the streamliner years. The roundhouse is shown as the 1950s 30-stall house (before the 1954 cuts finished).

## Sources (company first)
- Employes' Magazine (OCR in `RSW\Processed\Magazine OCR 1913-1920`): **Oct 1916 p 14-15** "New Engine Terminal and Freight Yard at Sioux City" (location, 50 acres, 90 ft turntable, 25-stall roundhouse planned, coaling plant, power house, machine and blacksmith shop, car shop, water station, sand towers, office; freight yard across the river in South Dakota; new double-track Sioux River bridge); 1913 correspondent lists (Sioux City Roundhouse - the older house near downtown); Dec 1916 (general superintendent of the Sioux City Terminal).
- MPL MilwRoad: 7131 "Ticket Office Sioux City Iowa" (city ticket office photo, private - modelling only); Collection 07 Sioux City Division personnel files 1912-14. No depot drawing found.
- Research Library pass (22 Dec 2026): annual reports 1876-1977, Magazine 1913-1977 (OCR text), 1943/1953 timetables, 1919 Album list - see the section below.
- Sioux City Public Museum (Thomas Munson, email 22 Dec 2026): five depot photos 1887-1949, roundhouse and freight-house views, Sanborn maps 1890 and 1902; depot remodelled 1949.
- Government: NRHP 100002243 Milwaukee Railroad Shops Historic District (2018).
- Web, marked: chicagorailfan.com Great Union Stations - Sioux City (three stations; Milwaukee at 2nd and Pierce, stands); Flickr 85864030 photo 10 Nov 1979 (For Sale sign); University of Iowa Vander Maas collection photo (1979); Wikipedia and Heritage Rail Alliance (shops: 1917-18, 30 stalls cut to 6, museum since 1995); Google satellite (footprint scaled).
- Photos (screen copies, web, modelling only): `RSW\reference\Station photos web\Sioux City\`.

## Model (OpenSCAD)
- `OpenSCAD/Sioux_City_Depot.scad` **rev 2 (22 Dec 2026)** - the 1949 station from the company description (Magazine Aug 1949): two-storey main body **42 x 106 ft**, concrete to the window sills, red brick above, Indiana limestone entrance facings and coping, Douglas St entrance at the east end; one-storey baggage / mail / police / signal / ice wing to the west (64 x 32 ft ESTIMATE). Interior from the company room list (lengths ESTIMATE): waiting room with rows of tubular-steel seats and coin-locker recess, ticket office, lunch room with counter and stools, women's lounge, traffic department offices, stair to the second-floor offices; baggage and mail room, west-end offices. Rev 1 (photo-scaled 56 x 44 block + 80 x 32 wing) is replaced.
- `OpenSCAD/Sioux_City_Roundhouse.scad`: 30 stalls, 90 ft turntable (company), brick, pits, rails, smoke jacks, benches (ROOF, INTERIOR switches). ESTIMATE.
- Not modelled: shops, power house, coal dock, sand towers, yard, the old downtown roundhouse.

## Renders
Aurora job `big_f5_1222`: stills + Ektachrome to `Blender/Renders/Sioux City/`, GLBs `Sioux_City_Depot`, `Sioux_City_Depot_inside`, `Sioux_City_Roundhouse`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Company facts (annual reports = AR, Milwaukee Magazine = Mag):
- **Mag Aug 1949 pp 4-6 "Open New Sioux City Passenger Station"**: formally opened **14 July 1949** by President C. H. Buford (wooden key to Mayor Dan J. Conley; the Midwest Hiawatha stood by); cost nearly a quarter of a million dollars; architect **K. E. Hornung**; two storeys, **42 x 106 ft**; concrete to the window sills, smooth red brick above, Douglas Street and track-side entrances faced with Indiana limestone (also sills, coping, trim); first floor waiting room, ticket offices, traffic offices, lunch room, women's lounge, toilets, baggage window, coin lockers; terrazzo floors (brown, cedar, green), beige and green walls, corrugated glass, fluorescent lights; second floor division offices and train-crew lockers; baggage and mail to the west, police / signal / car men / ice at the west end. The Magazine calls it a new station; the Sioux City Public Museum calls it a 1949 remodel of the 1887 depot - both are noted, the model follows the company description.
- AR 1899 and 1900: "$113,490.36 for Passenger Stations at Sioux City, Libertyville, Elk Point, Albert Lea, Rockwell City and other points" and freight warehouses at Sioux City - a passenger-station job at Sioux City in 1898-99 (what was done is not stated).
- Mag Apr 1916: the "$125,000.00 freight house at Sioux City" (downtown). Mag Oct 1916 and Nov 1917: new engine terminal (see above), "modern plant being erected at Atkins and Sioux City". Mag Nov 1920: shower baths, rest and locker rooms at West Yard for roundhouse men. Mag Jun 1921: conductors given a room in the passenger depot.
- **Mag Oct 1925**: 15 stalls of the Sioux City roundhouse destroyed by fire on 4 Aug (1925), rebuilding progressing.
- Mag Dec 1929, AR 1930: new line between Sioux City and Sioux City Yard ($105,889) to remove street crossings.
- Timetables Mar 1943 and Sep 1953: the Arrow (107/108) and the Midwest Hiawatha (102/103, Chicago - Omaha and Sioux City - Sioux Falls), Sioux City - Sioux Falls connections.
- 1919 Album and the R: Stations folders: nothing for Sioux City.
- Open: TDQ-1201 (rest of the engine terminal) is not settled by the Research Library.
