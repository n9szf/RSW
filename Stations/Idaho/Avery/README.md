# Avery, Idaho - Milwaukee Road division point: depot (about 1909-10), substation (1915-17), roundhouse and motor shed

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-08** (Tuesday big-station build, started 22 Dec 2026). Handoff: claude/Handoff - ST-08 Avery station.md.

Avery (Shoshone County, on the St. Joe River below St. Paul Pass) was built from 1906 as a Pacific Extension division point: end of the Missoula Division, where trains changed engines. From Jan 1917 it was the west end of the Rocky Mountain electrification (Harlowton - Avery, 440 miles); later diesels ran through and Avery kept electric helpers until June 1974. The line was abandoned in 1980. The depot stands, owned by the community (museum, post office, library, community room; NRHP 1984). Avery had 10 train arrivals and departures in the 1943/1953 equipment pages (history-book handoff).

## Era chosen: 1915-17 (depot as built, substation new, steam roundhouse still busy)
Reason: the best-documented years - the two 1915 NARA photos (depot track side, substation), the Employes' Magazine 1913-1920 (lunch room, substation, roundhouse, yard notes) and the electrification opening in Jan 1917. Later changes (shed addition at the freight end, end of the lunch room, 1974 diesel era) are not modelled.

## Sources (company first)
- Employes' Magazine (OCR text in `RSW\Processed\Magazine OCR 1913-1920`): Jun 1913 (electrification Avery - Harlowton approved); Nov 1914, Feb, Apr, Jul, Oct 1915 (The Inter-State Co. lunch room at Avery, managers Mr. and Mrs. C. H. Fuson, night waitress, mantle lamps, small space); Aug 1915 (substation list, Avery and Two Dot terminal substations); **Oct 1915 pp 12-14** (substation buildings, rooms, colours; Avery, East Portal and Drexel pitched roofs); Sep 1915 (Avery yard, yardmaster Kidneigh); Oct 1916 (Avery yards extended); Nov 1916 (wiring Avery yards); Dec 1916 (commissary building and bunk house moved, ice house extended); Feb 1917 (substation in service, electric operation from 21 Jan 1917); Mar 1917 (roundhouse forces cut; "they date everything in Avery from the year the substation was built"); Nov 1917, Sep 1918 (roundhouse foreman, blacksmith); Jul 1919 (roundhouse path, turntable lights, creek between the substation bungalows).
- MPL MilwRoad (private - in copyright, modelling only): WA428 (1909) conductors' room / ticket office partition for Kittitas, also for Avery; photos MRB00779 (1972) and MRB00791 (1965) freight trains at Avery. No Avery depot plan found in the MPL search.
- University of Montana, Mansfield Library: **Jay Lentzner Collection of Milwaukee Road Western Extension Records** - Avery station maps (1915), Avery hotel floor and alteration plans (1944), Avery substation plans and elevations, Rocky Mountain Division building records for Avery (about 1909-1949), Avery building abandonments (1969-77). Not seen yet - TDQ.
- Research Library pass (22 Dec, see below): company valuation history (12-stall roundhouse etc.), AR 1937, AR 1942, Magazine Jun 1927, timetables 1943/1953. No Avery sheet in the 1919 Album (index checked).
- Government: NRHP 84001142, Avery Depot (North Idaho 1910 Fire Sites TR, Cort Sims 1984) - description; NARA 298403 (1915 photo of the substation, public domain; filed as "railroad station").
- Web, marked: Spokesman-Review 27 Aug 1999 (125 x 30 ft, raised for a new foundation, 180 tons; museum, post office, library); Wikipedia (Avery station; Avery, Idaho); Idaho Heritage Trust (1994, 1995, 2025 grants); visitnorthidaho.com (museum, rail cars); wx4.org Avery page (Aug 1974 photos: roundhouse, through-truss turntable, motor shed, substation behind the depot; 1915 depot photo); "The Terminal at Avery" (Railroad Modeler, milwaukeeroadarchives.com: wire 24 ft 2 in, one turntable for the steam house and the electric shed, two-track lead).
- Photos (screen copies, web, modelling only): `RSW\reference\Station photos web\Avery\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES, era 1915-17
Shared builder `_common/rsw_depot.scad`, in colour (PAINTS). SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
- `OpenSCAD/Avery_Depot.scad` - 125 x 30 ft frame, gable roof (plate 12 ft, pitch 0.5, 6 ft eaves on brackets), two outsets on the town (hill) side, belt course and water table (two-tone siding), three chimneys, AVERY gable boards, plank platform, train-order semaphore (switch SIGNAL). Switches DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
  Interior (ESTIMATE, no plan): waiting room at the west end (benches, stove, ticket window), agent / ticket office, conductors' room (table, lockers, bench), Inter-State lunch room (counter with 9 stools, back bar, three small tables by the track windows) with the kitchen behind a partition (range under the chimney, work table, sink, back door), baggage / express / freight room at the east end (scale, crates, cart, wagon door in the freight outset).
- `OpenSCAD/Avery_Substation.scad` - brick, block A (transformer room, gable to the tracks) 30 x 90 ft, block B (motor-generator room, ridge along the track) 60 x 40 ft, lower hipped link with the hooded office door. Interior: transformers, horn-gap frames, two MG sets, switchboard, floor track, turntable and car, office; 5 ft wainscot. All sizes ESTIMATE (Magazine standard sizes, 1915 photo).
- `OpenSCAD/Avery_Roundhouse.scad` - REV 2: 12-stall frame roundhouse (company valuation history; was 6), 90 ft through-truss turntable, taller 30 x 130 ft electric motor shed with the trolley wire; pits, rails, smoke jacks, bench. Switches ROOF, INTERIOR. All ESTIMATE.
- Not modelled: yard tracks (renders use two ESTIMATE tracks), freight / ice house, commissary, bunk houses, company hotel, operators' bungalows, water tank, sand tower, shop building.
- Every guessed number is marked ESTIMATE in the file headers. Colours: RSW default light gray body #BDBDB6, dark gray trim #55585A (no colour photo).


## Research Library pass (22 Dec 2026)
R:\Research Library was connected later on 22 Dec; searched: annual reports 1876-1977 (text), Milwaukee Road Magazine 1913-1977 (text), the Mar 1943 and Sep 1953 public timetables, the 1919 Album index, the MRA folders (company valuation histories, "History of PCE Construction"), and the station folders.
- **Company valuation history, Idaho Section 1** ("History of PCE Construction", MRA folders; company record): "An engine terminal consisting of a twelve stall round house, fuel oil storage, turn table, sand storage, clinker pit, coal storage, ice house, etc., were built at Avery" on expensive fill in the river valley; "it was necessary to construct apartment houses and a hotel for the convenience of the employes"; combination passenger and freight depots at Avery, St. Joe, St. Maries and Sorrento; a substation at Avery fed at 100,000 volts from the Montana Power plant at Thompson Falls. The wagon road St. Joe - Avery was built by H. C. Henry, Avery - Taft by Winston Brothers.
- **AR 1937**: a new water station at Avery (well, pumping equipment and tank). **AR 1942**: a station for fuelling diesel locomotives built at Avery.
- Magazine Feb 1917 (substation in service Jan 1917), Mar 1917 ("they date everything in Avery from the year the substation was built"), Jun 1927 (roundhouse foreman transferred to Avery), Aug 1951 and Aug 1954 (roundhouse laborer; Spokane - Avery passenger runs).
- **Timetables**: Mar 1943 - the Olympian; 6 Lv/Ar entries in the equipment pages; "Pacific Time west of Avery, Idaho" (Avery was where the clocks changed). Sep 1953 - the Olympian Hiawatha and the Columbian; 6 entries; same time-zone note.
- Model: **Avery_Roundhouse.scad rev 2 - 12 stalls** (motor shed moved beside the wider fan). Depot and substation unchanged. TDQ-1181 (Lentzner drawings) and 1182 (colours) still open.

## Renders
Aurora job `avery_st08_1222` (22 Dec): stills and Ektachrome versions to `Blender/Renders/Avery/`, GLBs `Blender/GLB/stations/Avery_Depot.glb`, `Avery_Depot_inside.glb`, `Avery_Substation.glb`, `Avery_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Open questions
See TDQs under "Big stations" in notes\Research_Notes.md (Lentzner Avery drawings; colours).
