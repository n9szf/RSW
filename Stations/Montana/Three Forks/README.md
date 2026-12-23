# Three Forks, Montana - Milwaukee Road depot (1908) and the Sacajawea Hotel (1910)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-14** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-14 Three Forks station.md.

The Milwaukee's Milwaukee Land Co. agent John Q. Adams laid out the new Three Forks townsite in 1908; the lot sale was held in the nearly completed depot on 17 Sep 1908. The division point moved here from Lombard in 1909 with a 15-stall roundhouse (company valuation history); a marker says most facilities went about five years later, but the Magazine still mentions the Three Forks roundhouse force in 1926 (see Research Library pass). Three Forks was the east end of the first electrified subdivision (Three Forks - Deer Lodge, first electric runs Dec 1915) and the Olympian's stop for the buses to the Gallatin Gateway Inn and Yellowstone. The depot stands (now a bar and casino); the Sacajawea Hotel across the street is a hotel again. The Railroad and Trident Heritage Center in Milwaukee Park is the Trident (Northern Pacific) depot, moved in 2011 - not this building.

## Era chosen: about 1935 (Olympian and Gallatin Gateway years)
Reason: the best-documented view is the mid-1930s company photo of the Olympian at the depot (MPL MRB00308). The roundhouse is added as a first shape (rev 2, 22 Dec), size known only by its stall count.

## Sources (company first)
- MPL MilwRoad (private - in copyright, MODELLING ONLY): 6991 "Three Forks Montana Passenger Station" (about 1935, Olympian, bus transfer to the Gallatin Gateway Inn, company dairy); 7046 tourists; 7729 freight train; 7535 / 7541 Gallatin Gateway Inn.
- Employes' Magazine 1913-1920 OCR: Feb 1916 (first electric runs Three Forks - Deer Lodge, Dec 1915); Mar 1915 (new Milwaukee hospital at Three Forks); superintendent at Three Forks (1916-17).
- Research Library pass (22 Dec, see below): company valuation history (15-stall roundhouse, combination depot, division offices); Magazine 1914-1947; timetables 1943/1953. No Three Forks sheet in the 1919 Album (index checked).
- Web, marked: Three Forks Area Historical Society (tfhistory.org - 1908 lot sale, 1909 division point); hmdb 141722 Sacajawea Hotel marker; Wikipedia Sacajawea Hotel; Montana Historic Landscape (depot now a bar; hotel); trains.com forum (depot back side used as restaurant and bar/casino).
- Photos (screen copy, web, modelling only): `RSW\reference\Station photos web\Three Forks\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES, about 1935
- `OpenSCAD/Three_Forks_Depot.scad` - frame, 24 x 120 ft ESTIMATE, gable roof on knee braces (5 ft eaves), belt course, three chimneys, platform, train-order signal; RSW default grays. Interior (DEPOT_INTERIOR; DEPOT_ROOF = false), ESTIMATE: waiting room, agent's office, women's waiting room, baggage room, express / freight room.
- `OpenSCAD/Three_Forks_Roundhouse.scad` - NEW (rev 2, 22 Dec): 15 stalls (company valuation history), 100 ft stalls, 90 ft table, frame - all else ESTIMATE; pits, rails, bench. Switches ROOF, INTERIOR.
- `OpenSCAD/Three_Forks_Sacajawea_Hotel.scad` - not a railroad building; simple two-storey hotel 110 x 40 ft with a long columned porch, hip roof, white walls; ground-floor lobby with desk and dining room. ALL ESTIMATE.


## Research Library pass (22 Dec 2026)
R:\Research Library was connected later on 22 Dec; searched: annual reports 1876-1977 (text), Milwaukee Road Magazine 1913-1977 (text), the Mar 1943 and Sep 1953 public timetables, the 1919 Album index, the MRA folders (company valuation histories, "History of PCE Construction"), and the station folders.
- **Company valuation history, Montana Section 3** ("History of PCE Construction", MRA folders): "Combination freight and passenger depots were built at Three Forks and Piedmont ... Engine terminal facilities consisting of a 15 stall round house, turn table, clinker pit, etc. were built at Three Forks." Montana Section 2: the Rocky Mountain Division's local offices were at Three Forks. Washington Section 8 / Gallatin Valley Railway: the Three Forks - Bozeman Hot Springs line was built by the C. M. & Puget Sound in 1910, Belgrade branch 1911; a material yard was at Three Forks.
- Magazine Sep 1914: Sacajawea Park laid out between the hotel and the superintendent's office. Sep 1917: Three Forks divides the Rocky Mountain Division into east and west subdivisions and "was a steam engine division point". Mar 1926: the Three Forks roundhouse force. Aug 1934: the Gallatin Gateway Inn opened for the season. Nov 1946 p 5: a veteran telegrapher recalls working through an earthquake at Three Forks and having "the depot rebuilt almost right over my head" (probably the June 1925 earthquake - date not given). Jan 1947: obituary of a former Three Forks roundhouse foreman.
- **Timetables**: Mar 1943 - the Olympian, 3 Lv/Ar entries in the equipment pages; Sep 1953 - the Olympian Hiawatha and the Columbian, 7 entries.
- Model: **new Three_Forks_Roundhouse.scad** (15 stalls). The depot model already has a freight room (combination depot) - unchanged. TDQ-1198: the 1919 Album has no Three Forks sheet; a plan would have to come from MPL or the Lentzner collection.

## Renders
Aurora job `big_f4_1222` (22 Dec): stills + Ektachrome copies to `Blender/Renders/Three Forks/`; GLBs `Three_Forks_Depot.glb`, `Three_Forks_Depot_inside.glb`, `Three_Forks_Sacajawea_Hotel.glb`; viewer pictures in `Blender/Renders/Fleet/`.

## Open questions
TDQ-1198 under "Big stations" in notes\Research_Notes.md.
