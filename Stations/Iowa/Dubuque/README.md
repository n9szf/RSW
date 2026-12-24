# Dubuque, Iowa - Milwaukee Road passenger depot (two-storey brick, as photographed 1897) and shops roundhouse

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-13** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-13 Dubuque station.md.

Dubuque was a Milwaukee division headquarters (Dubuque Division, later Dubuque & Illinois) on the river line from Savanna to La Crescent, and home of the Dubuque Shops north of 17th Street (red-brick roundhouse 1871 for 24 engines, annex 1902, power plant and blacksmith shop 1903, coal chute 1905; about 1,000 men in 1906; mostly closed 1929, gone about 1954). The Hiawatha called at the Milwaukee depot in Oct 1936; the depot was torn down in 1965 (Encyclopedia Dubuque).

## Era chosen: 1897 (the photograph)
Reason: the only good view - Harger and Blish, Dubuque and Its Neighborhoods (1897), public domain. Build date and plan not found (TDQ). The depot kept this two-storey form until it was cut to one storey and modernised in 1942 (AR 1942; Magazine Feb 1943).

## Sources (company first)
- Employes' Magazine 1913-1920 (RSW\Processed OCR): Dubuque Shops and Dubuque Division correspondents; new machines (Jul 1913), pilot and hand car shop 20 x 45 ft (Nov 1913), repair yard machine shop (Feb 1914), shop buildings and safety (Feb 1916), "the new roundhouse" (Jul 1915).
- MPL MilwRoad: Dubuque Division timetables only (9056, 9065, 9463-9466) - no depot drawing found in the search.
- Web (marked): Encyclopedia Dubuque - "Milwaukee Railroad Shops" and "Chicago, Milwaukee and St. Paul Railroad" (depot photo HB2a from Harger and Blish 1897; Hiawatha 1936; depot demolished 1965).
- Photo: `RSW\reference\Station photos web\Dubuque\` with index.csv.
- Research Library pass 22 Dec 2026 (R:\Research Library connected): annual reports 1876-1977 (OCR text), Milwaukee Road Magazine 1913-1977 (OCR text), Mar 1943 and Sep 1953 public timetables, Research Library\RSW\Stations folders and the 1919 Album sheets - see the section below.

## Research Library pass (22 Dec 2026)
- **AR 1942 and Magazine Feb 1943: the passenger depot at Dubuque was remodelled and modernised in 1942 - "converted from a two-story to one of modernistic design"; the division freight and passenger office moved into it.** So the two-storey depot modelled here (1897 photo) stood until 1942; the depot torn down in 1965 was the one-storey 1942 form.
- Magazine Jan 1919: "The Dubuque depot is being treated to a coat of paint" (colour not given).
- Shops (annual reports): 1879 and 1886 real estate at Dubuque $10,301.50; 1886 Dubuque shops building $2,652 and an iron turntable $2,089.21; improvements at Dubuque Shops 1899-1910 (e.g. $20,482.71, $9,380.65); 1919 additional boiler facilities and power plant improvements; 1930 new shop machinery (one of the principal repair points); 1934 crane truck and lift truck. Magazine Nov 1913: flange fire shop 16 x 60 ft with two travelling hoists (steel car repairs). Magazine Feb 1914: new woodwork on a roundhouse extension being primed. Magazine Feb 1919: Dubuque car shops being abandoned (work to Milwaukee and Minneapolis). Magazine Jul 1915: rumours of the shops moving to Perry after Perry's new roundhouse. Magazine Sep 1967: the shops in Dubuque had closed.
- Timetables: Mar 1943 - Dubuque served by connecting trains to and from Savanna: No. 21 (Ar 4.20 pm) / No. 22 (Lv 2.05 pm) with the Midwest Hiawatha, No. 23 (Ar 7.08 pm) / No. 24 (Lv 5.00 pm). Sep 1953 - Dubuque reached only by Milwaukee bus (Dubuque - Delmar; Ar 4.05 / 6.30 pm, Lv 1.30 / 3.55 pm).
- Research Library\RSW\Stations: no Dubuque folder, no album sheet, no magazine plan.
- Result: no plan or size found - **model unchanged** (1897 two-storey form confirmed as the pre-1942 depot). New TDQ-1243 (1942 one-storey form).

## Model (OpenSCAD) - FIRST SHAPES, 1897
- `OpenSCAD/Dubuque_Depot.scad` - two-storey brick main block 72 x 32 ft (plate 24 ft), hipped roof, centre square tower with a pyramid roof and finial, two gabled dormers on the track side, two tall chimneys, ground-floor track canopy on brackets, one-storey hipped brick baggage / express wing 24 x 26 ft. Switches DEPOT_INTERIOR, DEPOT_ROOF.
  Interior (ESTIMATE, no plan): ground floor general waiting room, ticket office, women's waiting room, news / lunch room; upper floor of division offices (floor, corridor, partitions, desks) with a stair; wing with scale, cart and crates.
- `OpenSCAD/Dubuque_Roundhouse.scad` - first shape of the shops roundhouse: 24 brick stalls, 80 ft deck turntable, pits, rails, smoke jacks (switches ROOF, INTERIOR). Every size ESTIMATE.
- Not modelled: shop buildings, power plant, coal chute, freight house, yard.

## Renders
Aurora job `big_f3_1222`: `Blender/Renders/Dubuque/`, GLBs `Dubuque_Depot.glb`, `Dubuque_Depot_inside.glb`, `Dubuque_Roundhouse.glb`.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1955: the low modernised depot of 1942 (see TDQ-1243), not the 1897 form modelled. Model not changed.
