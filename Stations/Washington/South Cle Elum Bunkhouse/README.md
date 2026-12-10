# South Cle Elum, Wash. - Milwaukee Road trainmen's bunkhouse (1909 / 1920)

Two-storey, L-plan wood crew bunkhouse at 526 Marie Ave / Westside Rd, South Cle Elum (47.1829, -120.9535), just across the tracks from the depot and Substation No. 24. NRHP 89000210 (1989) and resource 1 of the South Cle Elum Yard district (NRHP 03000305). Built 1909; moved and given its side-gabled wing in 1920; railroad use to 1974; Moore House / Iron Horse Inn B&B from 1984; roof and upper floor burned 4 Nov 2018 (the 2026 imagery shows a new dark roof). Folder made 9 Dec 2026 (item 1 of Candidate_Structures_4.md). It replaces the 28 Nov first-shape bunkhouse in `../South Cle Elum/OpenSCAD`, which had no interior.

## Files
- `OpenSCAD/South_Cle_Elum_Bunkhouse.scad` - stand-alone master model (no includes). PART "all" draws it assembled and coloured; CUT "none" / "roof" / "ground" / "section" (dollhouse); ERA "railroad" / "inn"; INTERIOR true/false.
- `OpenSCAD/Kit/South_Cle_Elum_Bunkhouse_G.scad`, `_O.scad`, `_HO.scad` - the same with SCALE preset.
- `OpenSCAD/make_kit.py` + "Make Bunkhouse kit.bat" - rebuild the kit files and every STL.
- `STL/G`, `STL/O`, `STL/HO` - one binary STL per part and piece (G 63, O 29, HO 19 files).
- `Notes/Building_Instructions.md`, `Notes/Bunkhouse_review.jpg` (OpenSCAD views: outside, roof off, upper floor off, dollhouse).
- `Blender/render_bunkhouse.py` + "Render Bunkhouse.bat" - 11 stills to `Renders/` (outside, inn colours, roof off, ground floor, dollhouse).
- `Reference/` - Google Earth 17 May 2026 top views and ruler shots, Street View Aug 2013, Flickr screenshots, MPL Tacoma 1916 bunk houses (for comparison), `Sources.txt`. The NRHP PDFs and older photos are in `RSW/reference/Stations/South Cle Elum/Bunkhouse`.

## Known
- NRHP 89000210 (L. Garfield 1988-89): L plan; front-gabled unit 51 ft along the sides; recessed side-gabled wing 51 ft across its facade, 28 ft deep; post-and-pier foundation, wood skirt; drop siding, corner boards; brick chimney on the front-unit ridge; 4/4 sash in plain casings; five windows a floor on the wing facade and on the side of the front unit; three upper windows and a four-light attic sash in the front gable; centred door with a pair of windows each side; pair at the south-east corner; shed-roofed porch across the front gable on plain posts with a railing, steps at the front and side. Inside: lobby-living room at the front with the stair in the corner (large newel post); tongue-and-groove walls and wainscot; upstairs double-loaded corridors; rooms typically 8 x 10 ft; panelled doors. 32 rooms.
- Street View Aug 2013: front gable faces east to the road; south side has four single windows and a pair at the east end on each floor; chimney on the ridge a little west of the middle; wing facade five bays with a narrow pair at the junction; wing rear has evenly spaced single windows.
- Google Earth 17 May 2026: wing along the west, front unit along the south, projecting about 31 ft (with porch) east of the wing's roof edge; overall about 78 x 70 ft over the roofs.
- MPL: nothing filed under the bunkhouse, Cle Elum trainmen or South Cle Elum (searched 9 Dec 2026). The Tacoma 1916 ICC set (9536) has two bunk houses for comparison only.

## Estimates (to check)
- Front-unit width 28 ft (NRHP types 21; photos scale 28-30; Google Earth about 33 with eaves).
- Floor 2 ft above grade, upper floor 9 ft higher, plate 20.3 ft, main roof 6.5 in 12, wing roof 4.5 in 12, eaves 1.25 ft.
- All window sizes and places on the rear and north walls, the side door, the porch (7.5 ft deep), the room plan, washrooms, furniture, stair place, chimney place, railroad-era colours.
- Not modelled (post-1974): rear kitchen, deck in the crotch of the L, exterior stair and upper door at the wing's north end, metal roof, the remodelled lobby.

## Sources
- NRHP nomination 89000210 (NPS, 1989) and South Cle Elum Yard district 03000305 (2003).
- Seattle Times, "Railroad bed & breakfast", 13 Oct 1999 (28 rooms; $1,420 in 1909; house rules; closed 1974).
- Cascade Rail Foundation, "Fire at the Iron Horse B&B", milwelectric.org/?p=1159; DAHP "Milwaukee Road Bunkhouse (aka Iron Horse Inn) Damaged by Fire", dahp.wa.gov/node/10455.
- Google Earth (imagery 17 May 2026), Google Street View (Aug 2013).
- Flickr: jlcummins (Nov 2013, rear from the north-west), LeeDo (May 2014), Microcosmologist (Jun 2015), pixlkitten (2007), vargattila3 (2009 interior). Other people's photos, for reference only.
