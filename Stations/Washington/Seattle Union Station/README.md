# Seattle Union Station (Oregon & Washington Station) - Milwaukee Road passenger terminal, Seattle

Rib Side Works, 9 Dec 2026. First-shape model with HO / O / G kits. Item 4 on `../Candidate_Structures_3.md`.

## What it was
Built 1910-11 for the Union Pacific's Oregon-Washington Railroad & Navigation Co. at 4th Avenue South and South Jackson Street, architect Daniel J. Patterson; opened 20 May 1911. The Milwaukee Road leased space from the start: its *Olympian* and *Columbian* left from here from 28 May 1911, Milwaukee electric locomotives (EP-1 boxcabs, EP-2 bipolars) worked in from 1927, the *Olympian Hiawatha* from 1947, and the Milwaukee's last passenger train left in 1961. It is a stub-end station: trains backed in and out. The building survives (NRHP 74001960), was restored in 1999 and is Sound Transit's office; the Great Hall is still open for events.

## Sources
- NRHP nomination, Union Station, Seattle (1974), NPGallery asset e8d4e2c5... and photo form d996df97... (plan, wings, vault 60 x 160 ft, 45 ft lunette, four-storey entrance block, materials, Milwaukee history). https://npgallery.nps.gov/AssetDetail/NRIS/74001960
- PCAD building 6248; HistoryLink essay 1697; american-rails.com "Seattle Union Station" (Milwaukee dates, 55 ft vault, stub end).
- Photos in `Reference/` (reference only, keep with the model, do not republish): MOHAI 11078 "Exterior of Oregon-Washington Station, Seattle, 1916" (via Wikimedia Commons); Wikimedia Commons "Seattle - Union Station 01/02/03" (north front, west side, south end) - see each Commons file page for author and licence before any reuse.
- Google Earth (Jul 2024 imagery, viewed and measured on Shops 9 Dec 2026): top-down site and a 3D view looking SSW over Jackson Street (`Reference/`). Measured about 160 ft E-W x 220 ft N-S over the roof edges; wings about 31 ft deep; entrance block about 100 x 42 ft.
- MPL Milwaukee Road collection: searched 9 Dec 2026, nothing of the building (6720 is a dining car interior "at Seattle Union Station", 7050 the *Olympian* near Seattle, 1930). MPL 7126/7128/7138 are the downtown ticket office, not this building.
- Flickr: many modern photos; worth a look by hand: "A Milwaukee Road Electric Bipolar with a Passenger Train", "Union Station, Seattle, 1912", "Seattle Union Station".

## What is known and what is estimated
Known: plan and massing (entrance block, two three-storey office wings with projecting end bays and low red-tile hip roofs, barrel-vault waiting room under a gable roof with a ridge skylight, one-storey concourse across the track end), the 45 ft lunette, the balcony and parapet-gable clock front with a flat awning on brackets and chains over three sets of triple doors, dark red brick with cream terra cotta cornices, bands and trim, overall size from Google Earth, bay rhythm from the photos.

Estimated (flagged in the .scad header): every height (wing cornice 46 ft, entrance block 60 ft, pediment 73 ft, vault eave 50 / ridge 68 ft, concourse 18 ft), window and door sizes, wing bay count (2 end bays + 11), lunette springing, the concourse front (today's 1999 front differs), hidden inside walls, roof pitches and all colours. The real ground falls to track level at the south end; the model stands on level ground. The tracks, platforms and sheds are not modelled.

## Great Hall interior (added 9 Dec 2026)
Sources: MOHAI 448 (ca 1911, north end of the hall, via Wikimedia Commons) and Commons "Union Station (Seattle) interior, June 2025 - 01" (looking south). Modelled: barrel vault (crown 55 ft as published) on a cornice over square pilasters, a transverse rib and a crown skylight in every bay, an arched relief panel with a gilt monogram disc in each side bay, doors in alternate bays, green tile wainscot, cream plaster, white floor with a dark border band, long double oak benches, the north end with its arch moulding and monogram lunette panel and three doors to the lobby, the south end with the lunette, the clock at its foot and three doors to the concourse. Estimated: bay length (about 20 ft), springing 26.5 ft, skylight and panel sizes, door positions, bench size and layout; the coffering is simplified to two long ribs. The wings and the entrance-block lobby are left empty.

Switches: `INTERIOR` (hall on/off), `ROOF` (outer vault roof on/off) and `CEIL` (hall ceiling on/off) - set `ROOF = false` and `CEIL = false` for a cutaway. On the model the vault roof lifts off, then the ceiling bays lift out.


- `MODE = "compressed"` (default, and the kit STLs): 120 x 126 ft, wings of 2 end bays + 6 bays, narrower vault (44 ft) and entrance block (76 ft), same heights and details. HO about 420 x 440 mm footprint.
- `MODE = "full"`: real size 160 x 216 ft (HO about 560 x 760 mm; O 1.0 x 1.4 m).
- `PART = "flat"`: the front 10 ft of the building on a backing plate, as a relief for a backdrop.

## Files
- `OpenSCAD/Seattle_Union_Station.scad` - the model (stand-alone, no includes). SCALE 29/48/87, MODE, PART "all"/"flat"/kit part, SECTION, BED, PAINT.
- `OpenSCAD/Kit/Seattle_Union_Station_G.scad`, `_O.scad`, `_HO.scad` - the same file preset for each scale.
- `OpenSCAD/make_kit.py` + `Make Seattle Union Station kit STLs.bat` - export every kit piece for HO, O, G (add `full` for the full-size model).
- `STL/HO`, `STL/O`, `STL/G` - compressed-model kit, one STL per bed-sized piece (`..._<part>_pNN.stl`): HO 43, O 95, G 216 pieces for the building plus the interior parts (`hall_*`, `bench`); also as one zip per scale in `STL/`.
- `Notes/Building_Instructions.md`, `Notes/Seattle_Union_Station_review.jpg` (photos beside the model).
- `Blender/render_seattle_union_station.py` + `Render Seattle Union Station.bat` - 1920x1080 stills to `Renders/` for the compressed and full-size models: five outside, three inside the Great Hall, two cutaways.
- `Reference/` - photos and Google Earth views listed above.

## Open questions
1. Real heights and floor levels: a building section (UP drawings, or the 1999 restoration drawings at the Seattle DON / Sound Transit) would settle them.
2. The original 1911 concourse and track-side elevation, and the train sheds / platform canopies the Milwaukee used.
3. Milwaukee-era signs on the building (the 1916 photo shows a name sign along the east wing cornice).
4. The wing bay count (taken as 13 bays a side from the 1916 photo).
