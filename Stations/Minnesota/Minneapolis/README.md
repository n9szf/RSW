# Minneapolis, Minnesota - Milwaukee Road Depot (1899)

**HAND-BUILT model - do not let the depot generator overwrite it.**

Status 7 Dec 2026 (ST-04 thread): ERA switch added (1899 = tower with spire; 1941 = flat-top tower after May 1941 with MILWAUKEE ROAD letters); print parts cut for G, O and HO (`print_parts.json`, `OpenSCAD/Minneapolis_print_G|O|HO.scad`, not test-printed); book renders sent to aurora (job `minneapolis_depot_1207`, pictures land in `Renders/`); book page in `Notes/Book page - Minneapolis.md`. Shed height settled 12/06: 40 ft as built (TDQ-731).

Earlier - status 28 Nov 2026: rev 2 in `OpenSCAD/Minneapolis_Depot.scad` - sizes read from the half-size MPL sheets (TDQ-219, TDQ-646). Rev 1 (26 Nov) was a first shape from the small copies.
Tom 11/26: model all of it - head house with the 1899 tower, the midway, the 625 ft train shed and the baggage building - in G, O and HO (set SCALE = 29 / 48 / 87 at the top of the file).

The 1899 Charles S. Frost depot (rev 2 sizes): head house 121 x 120 ft, pink granite first story (23 ft), buff ("yellow") brick above, Roman arches through stories 2-3, cornice 54 ft, parapet 60 ft; tower 23 ft square to a 188 ft finial with a scaled Giralda-style spire (removed May 1941 - NRHP's "140 ft" is low; the drawing and the 1908 photo agree on about 175-188 ft); midway 30 ft deep; train shed 600 ft (24 bays of 25 ft), about 94 ft wide, Fink trusses, glazed clerestory and louvred lantern, four stub tracks in 1899; baggage building 237 x 26 ft (58 ft two-story end) with a 75 ft stack.

Shed height: the drawing is 63 ft to the lantern ridge, but the 1908 photo and the NRHP show about 40 ft as built. Tom 12/06 (TDQ-731): keep 40 ft. The building still stands (Renaissance Minneapolis Hotel, The Depot).

Switches at the top of the .scad: ERA (1899 / 1941), SHOW / PRINTER / TILE / LIST (print parts), SHOW_SHED, SHOW_BAGGAGE, SHOW_TRACKS, SHOW_INTERIOR (on - for the headset), SHOW_UMBRELLA (off).

Interior (6 Dec 2026, for the headset): first floor from sheet 07 - general waiting room 84-2 x 57-0, two stories high, with 10 ft brown enamel-brick dado, round arches on 16-6 bays, mosaic roundels (arms of the States / of cities), clerestory casements, arched oak ribs on corbels, paneled oak ceiling with three ceiling lights; hall and tower vestibule, smoking room, men's toilet, check room, news stand, pantry, lunch room (U counter, stools, tables), women's waiting and retiring rooms, telegraph, office, women's toilet, south hall, ticket office (counters, brass grilles); white marble floor with black border; plain upper floors seen through the windows. Glass is see-through in the GLB; lamp globes glow. Sources and ESTIMATEs in the .scad. Review picture: Notes / Minneapolis_Depot_interior_review.png.

Size: the complex is about 760 ft long - G about 26 ft (8 m), O about 16 ft, HO about 8.7 ft.

ERA 1941 (7 Dec; company sources found 22 Dec): Milwaukee Road Magazine June 1941 p.6 (contract let to remove everything above the brickwork; clock stays), July 1941 p.20 (cupola removal under way 17 June 1941), Sept 1941 p.28 (new amber neon tower signs). Page images in Notes / Magazine 1941. Newspapers: permit card #303, 12 May 1941. Before 1941 the tower had MILWAUKEE R.R. / ROCK ISLAND / SOO LINE signs under the clocks - not modelled (Tom 12/22, TDQ-1241). Dials changed to 8 ft 6 in per the Magazine, inside the 11 ft surround (12/22, TDQ-1242). The copper-and-wood cupola came off; the tower now stops at the corbelled arcade and heavy cornice (121 ft on sheet 01) with a dark stepped cap (photos 09, 10). "MILWAUKEE / ROAD" letters on a frame under the clocks on all four faces - ESTIMATE (photos show two faces). `OpenSCAD/Minneapolis_Depot_1941.scad` sets ERA = 1941 so make_glb.py also builds a 1941 GLB.

Print parts (7 Dec, not test-printed): open `OpenSCAD/Minneapolis_print_G.scad` (or _O, _HO) or use MR Print Files. Exterior only. Parts: head_walls (open top), head_roof (roof deck moved down to the cut so it prints flat), tower_all (drops into a 23 ft notch in the front wall; ERA picks the tower), midway_all, baggage_building, baggage_stack, shed_bay-print24 (print 24), shed_end (last truss and glazed gable). Rails are left off - use real track. Sections per part:
| Scale | P1S | GIGA |
|---|---|---|
| G | head_walls 108, head_roof 36, tower 36, midway 24, baggage 44 + 3, shed bay 20 (x24), shed end 10 | 4, 4, 3, 2, 4 + 1, 2 (x24), 2 |
| O | 32, 16, 5, 4, 7 + 2, 6 (x24), 6 | 4, 4, 2, 1, 2 + 1, 1 (x24), 1 |
| HO | 4, 4, 3, 2, 4 + 1, 2 (x24), 2 | 1, 1, 1, 1, 2 + 1, 1 (x24), 1 |
OpenSCAD 2021 warns that head_roof and the shed bay "may need repair" (touching boxes); the slicer fixes it. Review picture: Notes / Minneapolis_era_and_parts_review.png.

Sources (all private drawings stay in the Research Library):
- MPL drawings 1899, MilwRoad 8483-8502 - Research Library / RSW / Stations / Minnesota / Minneapolis / MPL drawings 1899 (private - in copyright); see Sheet names.md there. Half-size copies (about 5000 px, "NN <title> (MilwRoad NNNN) half.jpg") saved 28 Nov by Processed / Get Minneapolis MPL drawings.bat; rev 2 is read from these.
- NRHP nomination 1978 and photos, web photos 01-14 - reference / Station photos web / Minneapolis (index.csv).
- Notes / Photo sources - Minneapolis.md - link list.
- Notes / Minneapolis_Depot_review.png - rev 2 pictures.

Next: test print HO (TDQ-739); north and track-end fronts from sheets 02 and 04; second/third floor and roof plans (08, 09); rebuild the GLBs for the new dials.
