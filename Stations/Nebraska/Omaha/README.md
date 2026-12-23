# Omaha, Nebraska - Omaha Union Station (1931), the Milwaukee Road's Omaha terminal

**HAND-BUILT** - not made by the generator. Big-station thread **ST-22** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-22 Omaha station.md.

The Milwaukee Road reached the Missouri at Council Bluffs; its Chicago - Omaha trains (the Arrow, later the Midwest Hiawatha) crossed the river and ran into Omaha's Union Station, the Union Pacific's terminal shared by most roads (Employes' Magazine May 1913: trains "running to the Union Depot at Omaha"; Jun 1918: car inspectors at the Omaha Union Station and the Union Transfer at Council Bluffs). In Council Bluffs the Milwaukee shared the 1899 Rock Island depot (now the RailsWest Railroad Museum) - that depot is already modelled in `export\Stations\Iowa\Council Bluffs` (nightly build, 19 Dec) and is not touched here.

## Era chosen: 1931-1950s (the 1931 Art Deco station)
Reason: the present building is the best documented (NHL nomination 2021) and served every Milwaukee streamliner; the 1899 Frost depot it replaced is not modelled.

## Sources (company first)
- Employes' Magazine May 1913, Jun 1918 (see above). MPL MilwRoad (private - modelling only): 7156, 7158, 7161, 7162 "Ticket Office Omaha, Nebraska" (city ticket office photos); 6977 Christening Midwest Hiawatha; 8214/8232/8234 Challenger first day; Iowa Division timetables 1955-1970.
- Not searched this run (R:\Research Library not connected): annual reports, Magazine 1921-1977 (Midwest Hiawatha at Omaha), 1943/1953 timetables.
- Government: NHL nomination, Omaha Union Station (2021) - sizes, finishes, platforms; NRHP 1971.
- Web, marked: Wikipedia (Underwood, dates, terra cotta, railroads, Durham Museum); photo of the track side today (culturalheritageonline, modelling only).

## Model (OpenSCAD) - FIRST SHAPE, simple masses (SCALE 87 default; 48 / 29 work)
- `OpenSCAD/Omaha_Union_Station.scad`: 440 x 90 ft; track-level storey 24 ft; central Great Hall block 160 x 90 x 62 ft with five tall windows a side and piers; two-storey wings; four-storey west pylon centre; street canopy; long track-level concourse with clerestory; four platforms with umbrella sheds. Beige terra cotta #D9CBA8. Interior (INTERIOR, ROOF false to look in): terrazzo floor, the six 20 ft and two 10 ft double-sided benches, ticket office projecting 18 ft with twelve booth windows, black marble wainscot, three chandeliers, lunch counter in the east wing, baggage counter, track-level carts. Sizes not in the NHL text are ESTIMATE.

## Renders
Aurora job `big_f5_1222`: stills + Ektachrome to `Blender/Renders/Omaha/`, GLBs `Omaha_Union_Station`, `Omaha_Union_Station_inside`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
- AR 1886: real estate at Omaha ($89,521) - the Milwaukee bought into Omaha with the Council Bluffs line.
- Mag May 1913: the new through trains Nos. 19 and 20 "running to the Union Depot at Omaha". Mag Jun 1918: the joint car inspection of Omaha, South Omaha and Council Bluffs dissolved; inspectors formerly at the Omaha Union Station moved to the east yard at Council Bluffs.
- Mag Sep 1929: the new Arrow shown at the Omaha passenger station. **Mag Mar 1931**: "a new Union Station at Omaha" assuming recognizable shape (opened 1931).
- **AR 1930**: at Omaha "a one-story brick freight house and office building 45 ft. x 200 ft." built for $81,500 - the Milwaukee's own Omaha freight house (not modelled - TDQ-1244).
- Timetables Mar 1943 and Sep 1953: the Arrow (107/108) and the Midwest Hiawatha (102/103) to and from Omaha.
- 1919 Album and R: Stations folders: nothing for Omaha. No company plan of the Union Station; the model is unchanged.
