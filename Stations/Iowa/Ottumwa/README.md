# Ottumwa, Iowa - Milwaukee Road passenger station (about 1892, joint with the Wabash)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-24** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-24 Ottumwa station.md.

Ottumwa was on the Milwaukee's Kansas City line (Kansas City Division; division offices, yard and roundhouse at Ottumwa Junction, the main-line station off Sherman Street). Passenger trains also used a downtown station beside the Jefferson Street viaduct, reached by the City Track and shared with the Wabash. The Burlington and Rock Island used the separate Ottumwa Union Depot (rebuilt 1951; NRHP 2008).

## Era chosen: as drawn, about 1892
Reason: the only documented form - four company sheets (floor and basement plans, track and street elevations, end elevations and section). No photo, no later drawings found. Whether it was built exactly so (a pencil note asks to swap the baggage room and the general waiting room ends) is a TDQ.

## Sources (company first)
- MPL MilwRoad 8076 (elevation on main track), 8077 (elevation on street), 8078 (floor plan, sheet 2994, ref 16-1061), 8079 (end elevations and cross section), 8080 (set record: shared with the Wabash, by the Jefferson Street viaduct, City Track; other station off Sherman St) - C.M.&St.P. B&B Dept, J. T. W. Jennings architect, about 1892. PRIVATE - in copyright, modelling only. Not saved (Research Library not connected).
- MPL 9024: 24 x 80 ft station "Ottumwa line" used at Preston, Iowa (not this building).
- Employes' Magazine 1913-1920 (RSW\Processed OCR text): Ottumwa Junction roundhouse foremen (J. H. Lord 1913, Harry Collins 1914), chief yard clerk, dispatchers' and general offices at Ottumwa Junction, new cement platform at Ottumwa Junction for transferring passengers (Oct 1913), ticket clerk at the Ottumwa passenger station (Apr 1916).
- Web (marked): Wikipedia "Ottumwa station" (Milwaukee and Wabash used a separate depot on Jefferson Street about a quarter mile away); University of Iowa Vander Maas Railroadiana via iowaheritage.org: "Ottumwa, Iowa. MILW" 1952 photo of a two-storey wooden depot with carts (47ottumwa04 - probably Ottumwa Junction), 1990 photo of a single-storey brick MILW yard office / depot (47ottumwa05). Educational use only - not copied.
- Research Library pass 22 Dec 2026 (R:\Research Library connected): annual reports 1876-1977 (OCR text), Milwaukee Road Magazine 1913-1977 (OCR text), Mar 1943 and Sep 1953 public timetables, Research Library\RSW\Stations folders and the 1919 Album sheets - see the section below.

## Research Library pass (22 Dec 2026)
- `R:\Research Library\RSW\Stations\Iowa\Ottumwa\MPL drawings 10-10 (private - in copyright)\Ottumwa passenger station - sheet 16-1061-2..5.jpg` are small copies of the **same about-1892 set** used for the model (sheet 2994 / 16-1061: track and street elevations, floor plan with the basement note, end elevations and section) - no later station. **Model unchanged.**
- AR 1879 / 1882: on the line from Cedar Falls to Ottumwa, depot grounds purchased at Ottumwa. AR 1929: additions to the depot, freight and office buildings at Ottumwa Junction. AR 1942: a 100,000-gallon steel water tank built at Ottumwa. AR 1943: a Diesel fuelling station built at Ottumwa; carrier telephone circuit Marion - Ottumwa.
- Magazine Oct 1916: "a new roundhouse at Ottumwa Junction some day" - the old roundhouse's roof and east end wall were in poor shape and it was only about half big enough. Magazine Jul 1916, 1924, 1928, 1932, 1942: roundhouse foremen at Ottumwa Junction. Magazine Feb 1919: the yard office at Ottumwa Junction moved to new quarters in the West Yard; the roundhouse and storekeeper's offices to follow.
- Timetables: Mar 1943 - the Southwest Limited (No. 25 Milwaukee - Kansas City, Ar 2.21 am; No. 26, Lv 12.18 am; coaches, parlor-solarium car Kansas City - Ottumwa) called at **"Ottumwa (Sherman St.)"**; Sep 1953 - still Ottumwa (Sherman St.), 12.22. So by the 1940s through trains used the Sherman Street station at the junction, not the Jefferson Street station modelled here (see TDQ-1229).
- Result: no new plan or size. TDQ-1228 (room swap) not settled - the R: sheets carry the same pencil note.

## Model (OpenSCAD) - FIRST SHAPE, as drawn about 1892
Shared builder `_common/rsw_depot.scad`, in colour. SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
- `OpenSCAD/Ottumwa_Depot.scad` - 96 x 23 ft, one storey on a basement (floor 2.5 ft), steep hipped roof with 5 ft eaves on brackets, octagonal office bay on the track side (drawn three-sided), centre louvred cupola with a tall spire (about 52 ft to the finial), two big double doors, two track-side stoops, chimney, platform. Switches DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
  Interior (rooms and lengths from the plan, fittings ESTIMATE): baggage room (scale, crates, cart), men's waiting room (benches, stove), office with telegraph desk, counter, case and safe, men's and ladies' toilets behind it, general waiting room 40 ft (benches, stove), furnace registers.
- Not modelled: Ottumwa Junction yard, roundhouse, division offices (no sizes found), the City Track and viaduct.
- ESTIMATE on every guessed number in the file header. Colours: RSW default grays (no photo).

## Renders
Aurora job `big_f3_1222`: stills and Ektachrome copies to `Blender/Renders/Ottumwa/`, GLBs `Blender/GLB/stations/Ottumwa_Depot.glb` and `Ottumwa_Depot_inside.glb`, viewer pictures in `Blender/Renders/Fleet/`.
