# Milwaukee Shops - building files (rev 8, 11 Dec 2026)

- `../milwaukee_shops.scad` is the **master** file. It draws the site (ground, river, tracks, 35th St viaduct, stacks, transfer tables, fuel tanks) and calls every building file below with `use <buildings/...>`.
  - Parameters: `PART`, `ERA` (1947 or 1965), `INTERIOR` (false = solid buildings for site renders; true = hollow buildings with floors, columns, cranes, floor tracks, pits and rolling stock).
- `shops_lib.scad` holds the shared helpers: roofs, windows, rectangular and DNR-polygon buildings, the roundhouse, and an interior kit (columns, crane bays, floor tracks, pits, box car, coach, diesel, steam locomotive, wheelset, machine).
- Each building file opens on its own. It shows that building with its interior; the 1950+ buildings open in the 1950 era.
- Outlines: DNR survey (c.2000) for the buildings that stood until then; the 1944 Battey & Childs plot plan for the car side and the rest; the 1975 plant map for a few small ones.
- Names: company numbers and years from the 1975 company plant map (E-17822, 9-8-75); uses at closing from Exhibit MOE-3 (c.1985). `K..` = buildings on the 1932 map that are gone by 1975; `X..` = unnumbered.
- Rev 7 renamed files: B01 -> CD30, LD34 (machine shop) -> LD36, LD36-37 -> LD37 + LD34 (1951), DK -> CD71, CD75 -> CD73, SD27 -> CD27, DV1/DV2 -> CD89/CD94; K02/K05-K09/K11 replaced by SD50, CD21, CD24, CD41, CD70, CD76-78. Old files can be deleted.

## Interiors with source backing
| File | Interior | Source |
|---|---|---|
| CD50_freight_car_shop_1929 | 7 N-S tracks, 3 overhead crane bays, box cars on trucks and on metal horses, end doors per track | Magazine Jul-Aug 1963 pp. 4-6 ("seven-track shop building"); column spacing, crane heights E |
| LD36_locomotive_machine_erecting_shop | Crane bay, N-S stall tracks with pits off the E-W transfer table (1975 map), machine tools; steam engines before 1955, diesels after | 1910 Sanborn (steel truss, iron columns); Magazine 1963 p. 6 |
| LD37_locomotive_blacksmith_shop | Furnaces with stacks along the north wall, hammers and anvils | 1910 Sanborn (furnaces on the N wall); hammers E |
| CD09_wheel_shop (1950+) | Machine row, wheelset storage, floor track | Magazine 1963 p. 6 photos; DNR "wheel shop" |
| RH1, RH2 roundhouses | One door per stall, 4 x 70 ft pits, posts, smoke jacks, engines | DNR pit sizes; 1879 LSRHA drawing |
| LD03_diesel_house | 4 through tracks on the 37 deg axis with pits and diesels | DNR / 1972 plan; tracks E |
| CD70_passenger_car_repair_1913, CD76_paint_sandblast_shop_1946 | 3 tracks, coaches, scaffolds | Magazine 1963 (stencilling from scaffolds); layout E |
| LD35, SD43 | Boilers on stands; foundry crane and cupolas | E |
All other buildings: shell and floor only.

E = estimate. When a drawing arrives (LSRHA 1879 machine shop drawing, MPL), change only that building file.

Rev 8 renamed files again (CD30 -> CD50, and use names on the car rows). Files the master no longer uses are left off GitHub automatically and can be deleted.
