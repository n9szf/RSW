# Minneapolis, Minnesota - Milwaukee Road Depot (1899)

**HAND-BUILT model - do not let the depot generator overwrite it.**

Status 28 Nov 2026: rev 2 in `OpenSCAD/Minneapolis_Depot.scad` - sizes read from the half-size MPL sheets (TDQ-219, TDQ-646). Rev 1 (26 Nov) was a first shape from the small copies.
Tom 11/26: model all of it - head house with the 1899 tower, the midway, the 625 ft train shed and the baggage building - in G, O and HO (set SCALE = 29 / 48 / 87 at the top of the file).

The 1899 Charles S. Frost depot (rev 2 sizes): head house 121 x 120 ft, pink granite first story (23 ft), buff ("yellow") brick above, Roman arches through stories 2-3, cornice 54 ft, parapet 60 ft; tower 23 ft square to a 188 ft finial with a scaled Giralda-style spire (removed May 1941 - NRHP's "140 ft" is low; the drawing and the 1908 photo agree on about 175-188 ft); midway 30 ft deep; train shed 600 ft (24 bays of 25 ft), about 94 ft wide, Fink trusses, glazed clerestory and louvred lantern, four stub tracks in 1899; baggage building 237 x 26 ft (58 ft two-story end) with a 75 ft stack.

Open question (TDQ): the shed drawing is 63 ft to the lantern ridge, but the 1908 photo and the NRHP show about 40 ft as built. Rev 2 keeps the drawn profile scaled to 40 ft. The building still stands (Renaissance Minneapolis Hotel, The Depot).

Switches at the top of the .scad: SHOW_SHED, SHOW_BAGGAGE, SHOW_TRACKS, SHOW_INTERIOR (on - for the headset), SHOW_UMBRELLA (off).

Interior (6 Dec 2026, for the headset): first floor from sheet 07 - general waiting room 84-2 x 57-0, two stories high, with 10 ft brown enamel-brick dado, round arches on 16-6 bays, mosaic roundels (arms of the States / of cities), clerestory casements, arched oak ribs on corbels, paneled oak ceiling with three ceiling lights; hall and tower vestibule, smoking room, men's toilet, check room, news stand, pantry, lunch room (U counter, stools, tables), women's waiting and retiring rooms, telegraph, office, women's toilet, south hall, ticket office (counters, brass grilles); white marble floor with black border; plain upper floors seen through the windows. Glass is see-through in the GLB; lamp globes glow. Sources and ESTIMATEs in the .scad. Review picture: Notes / Minneapolis_Depot_interior_review.png.

Size: the complex is about 760 ft long - G about 26 ft (8 m), O about 16 ft, HO about 8.7 ft. Not cut into print sections yet.

Sources (all private drawings stay in the Research Library):
- MPL drawings 1899, MilwRoad 8483-8502 - Research Library / RSW / Stations / Minnesota / Minneapolis / MPL drawings 1899 (private - in copyright); see Sheet names.md there. Half-size copies (about 5000 px, "NN <title> (MilwRoad NNNN) half.jpg") saved 28 Nov by Processed / Get Minneapolis MPL drawings.bat; rev 2 is read from these.
- NRHP nomination 1978 and photos, web photos 01-14 - reference / Station photos web / Minneapolis (index.csv).
- Notes / Photo sources - Minneapolis.md - link list.
- Notes / Minneapolis_Depot_review.png - rev 2 pictures.

Next: north and track-end fronts from sheets 02 and 04; second/third floor and roof plans (08, 09); interior if wanted; then cut print sections per scale.
