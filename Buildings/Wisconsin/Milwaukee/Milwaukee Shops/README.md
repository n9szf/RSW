# Milwaukee Road Shops, Milwaukee (Menomonee Valley) - work in progress

An OpenSCAD model of the Chicago, Milwaukee, St. Paul & Pacific shops west of the 35th Street viaduct in Milwaukee (opened 1879-80, closed 1985). Part of Rib Side Works, a project to help keep the memory of the Milwaukee Road alive.

## Files
- `milwaukee_shops.scad` - the whole site: ground, river, track, the 35th St viaduct, transfer tables, outdoor cranes, smokestacks and fuel tanks. It calls every building.
  - `ERA` = 1947 (default) or a later year such as 1965 (Diesel House era). Each building appears from the year it was built.
  - `INTERIOR` = true makes the buildings hollow, with floors, columns, cranes, tracks, pits and rolling stock inside.
- `buildings/` - one file per building, named by its company number and year (CD = car department, LD = locomotive department, SD = store department). Each file opens on its own with its interior. Shared parts are in `shops_lib.scad`.
- `render_shops.py` - Blender script for the renders.

## Sources
- Battey & Childs plot plan "Proposed Improvements, C.M.St.P.&P. R.R. Milwaukee Shops", 14 Oct 1944 - the plant as it stood in 1944 and the postwar building program.
- Company plant map "Milwaukee Shops", E-17822, 1975 - building numbers and years.
- Company track map of Milwaukee, 1932 (UWM American Geographical Society Library).
- Sanborn fire insurance map, Milwaukee 1910, vol. 7 sheet 733 (UWM) - materials, storeys, wall heights.
- Wisconsin DNR cleanup case 02-41-000228 site plans (c.2000, 1972, 1992) - true-scale building outlines.
- Milwaukee Road Magazine (Mar 1930, May 1947, Jul-Aug 1963) - building 1, the 1947 aerial key, shop interiors.

## Status
Building outlines are good to about 40 ft. Heights, roof shapes, interiors (column spacing, cranes, machines) and most of the track layout are best guesses and are marked ESTIMATE in the files. Corrections, photos and drawings are very welcome: ribsideworks@gmail.com, or the Comment button on the RSW 3D viewer (https://n9szf.github.io/RSW/).
