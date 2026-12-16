# Milwaukee Road Shops, Milwaukee (Menomonee Valley) - work in progress

An OpenSCAD model of the Chicago, Milwaukee, St. Paul & Pacific shops west of the 35th Street viaduct in Milwaukee (opened 1879-80, closed 1985). Part of Rib Side Works, a project to help keep the memory of the Milwaukee Road alive.

## Files
- `milwaukee_shops.scad` - the whole site: ground, river, track, the 35th St viaduct, transfer tables, outdoor cranes, smokestacks and fuel tanks. It calls every building.
  - `ERA` = 1947 (default) or a later year such as 1965 (Diesel House era). Each building appears from the year it was built.
  - `INTERIOR` = true makes the buildings hollow, with floors, columns, cranes, tracks, pits and rolling stock inside.
- `buildings/` - one file per building, named by its company number and year (CD = car department, LD = locomotive department, SD = store department). Each file opens on its own with its interior. Shared parts are in `shops_lib.scad`.
- Detailed buildings (rev 9) - twelve buildings have their own folder with a `*_detail.scad` and a README: LD-1 and RH-2 roundhouses, LD-3 Diesel House, LD-34, LD-35, LD-36, LD-37, CD-9, CD-25/26, CD-50, CD-70, CD-76. The site file uses these in place of the simple versions.
- `track_lib.scad`, `track_data.scad` - the track, traced from the 1944 plot plan (curves no sharper than about 180 ft radius), joined at the switches and cut back where buildings stand in each era. Tracks run in through 14 x 18 ft doors and carry on inside. Turnouts have point rails, frogs, guard rails, switch stands and bumpers. `TRACK_DETAIL` turns the ironwork on or off.
- `Transfer tables and wash rack/` - the two transfer table pits (car side and locomotive side) with tables, trolley wire and pit rails, and the diesel wash rack (1950 on).
- `tools/` - the scripts that trace and join the track (`track_trace/`) and build the kits (`make_building_kits.py`).
- `render_shops.py`, `render_detail.py` - Blender scripts for the site and building renders.

## Rev 10 (15 Dec 2026) - best guess and best practice
Research intake is frozen; from here the model is best guess from each building's name and use.
- **Grime** (`grime.py`, used by `render_shops.py` and `render_shops_movie.py`): coal-smoke soot on every material, darkest high up and under the eaves, streaks running down, a lighter splash band at the foot, brick coursing and re-pointed patches, black roofs, filmed grey glass, oily cinders. `--era 1975` gives the late look: faded soot, rust, weeds, broken, boarded and painted-over panes. `--clean` turns it off; the .glb always uses plain colours.
- **LD-36** rebuilt from the 1879 machine shop drawing: the east 424 ft is one 112 ft span with a ridge monitor, 19 arched north doors on 22 ft centres onto the transfer pit (18 stalls and the tower door), a south aisle, the 3-storey office block and 5-storey tower at the east end, and the boiler and foundry annex with a 150 ft chimney. West of x -834 stays as the later extension.
- **Turntables**: wooden deck, side cab with a green roof, power arch, concrete pit wall with a pocket at each stall track; water in the pit from 1970.
- **Wash rack**: corrugated screen east, plank screen west, an oil-house platform off the north end and a stone shed off the south end.
- **Interiors** (`detail_lib.scad` shop props): locomotives on blocks with drivers and rods on the floor, lathes, planers, drills, wheel lathes, line shafting (belt era), forges, benches, racks, barrels, wheel set rows, coaches on horses, lamps. Every detailed building is filled by its use (see the handoff list).
- New parts: `wood` (turntable decks, plank screens, scaffold planks, lumber) and `green` (turntable cab roofs).
- **Movie**: `render_shops_movie.py` - title, fade in, orbit, through LD-36 and CD-50, back to the start, fade out (2 min 12 s, 1080p, EEVEE). Frames are saved one by one so a stopped job resumes; `--assemble` makes the MP4.

## Kits
Each detailed building has `Kit/<scale>/OpenSCAD/<name>_<HO|O|G>.scad` - one stand-alone file in millimetres, centred on the origin, set by `PART` (all, brick, roof, glass ...) and `ERA`. They are made by `tools/make_building_kits.py`; edit the detail file, not the kit. In HO most buildings are 0.4 to 2.3 m long (CD-50 is 3.6 m) and the roundhouses about 1.35 m across, so they suit a layout centrepiece or a cut-down version. O and G are display sizes.

## Sources
- Battey & Childs plot plan "Proposed Improvements, C.M.St.P.&P. R.R. Milwaukee Shops", 14 Oct 1944 - the plant as it stood in 1944 and the postwar building program.
- Company plant map "Milwaukee Shops", E-17822, 1975 - building numbers and years.
- Company track map of Milwaukee, 1932 (UWM American Geographical Society Library).
- Sanborn fire insurance map, Milwaukee 1910, vol. 7 sheet 733 (UWM) - materials, storeys, wall heights.
- Wisconsin DNR cleanup case 02-41-000228 site plans (c.2000, 1972, 1992) - true-scale building outlines.
- Milwaukee Road Magazine (Mar 1930, May 1947, Jul-Aug 1963) - building 1, the 1947 aerial key, shop interiors.

## Status
Building outlines are good to about 40 ft. Heights, roof shapes, interiors (column spacing, cranes, machines, contents) and most of the track layout are best guesses and are marked ESTIMATE in the files. Corrections, photos and drawings are very welcome: ribsideworks@gmail.com, or the Comment button on the RSW 3D viewer (https://n9szf.github.io/RSW/).
