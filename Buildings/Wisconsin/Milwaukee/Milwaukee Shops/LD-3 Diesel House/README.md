# LD-3 Diesel House - detailed model

Milwaukee Road Shops, Menomonee Valley. "Diesel Servicing Bldg", in service by 1950. It was the running-maintenance house for the diesel fleet and stood just east of the 35th St viaduct, beside Roundhouse No. 2.

This is the first building in the Shops given its own detailed project. The site model (`../milwaukee_shops.scad`) now draws this model in place of the plain outline. `../buildings/LD03_diesel_house.scad` calls `ld3_site()`.

## Files
- `LD03_diesel_house_detail.scad` - the model, in feet, full size, in a local frame: x runs along the tracks, 0,0 is the middle of the main house.
  - Switches: `PART`, `ERA`, `INTERIOR`, `SCALE`.
  - `ERA` 1950-1967 shows the house as built; 1968 on adds the blue south addition.
- `LD-3 preview.png` - exterior and roof-off views (OpenSCAD preview, not a render).

## What is in it
- **Main house, 1948.** 282 x 92 ft of 20 ft bays.
  - Four tracks with inspection pits and three raised concrete platforms between them.
  - Corrugated siding over a concrete base course, a band of steel-sash windows in every bay, and 16 x 20 ft track doors at both ends.
  - Warren roof trusses: 25 ft 6 in to the bottom chord, 6 ft deep at the walls and 8 ft at mid-span.
  - Flat crowned roof with a row of exhaust vents over each track.
- **Machine bay** at the west end, 57 x 60 ft: drop table pit and a 30 ton crane with a 52 ft span.
- **North annex:** two storeys of brick for offices and locker rooms.
- **1968 south addition:** 45 ft wide, light blue siding, single-slope roof from 28 ft 6 in to 30 ft 6 in, two tracks, 18 x 20 ft overhead doors at both ends.
- **Outside:** a black steel sanding tower over the north track lead, plus fuel and lube oil tanks.
- **Interior units:** simple F/GP-size blocks (part `cars`).

## Sources
Private reference copies are in the Research Library.
- C.M.St.P.&P. drawing B-6719, "Diesel Servicing Bldg - General Layout Plan", LD-3, 1948:
  - 335 ft 6 in face to face of walls and 20 ft bays.
  - Tracks, pits, raised platforms, lube oil supply.
  - Machine bay with drop table and 30 ton crane.
  - Office and locker rooms.
- R.A. Karske's section drawings of the main house and the 1968 south addition.
- Survey at Diesel House, Engineering Dept., June 21, 1968.
- Wisconsin DNR case 02-41-000228, site plan c.2000. This gives the true outline; the model matches it within a few feet.
- R.A. Karske's colour photos, 1970s-80s, for the siding, window bands, vents, blue addition, brick annex and sanding tower.

## Estimates (E)
- Machine bay height (40 ft) and annex height (28 ft).
- Window and door sizes and places, vent spacing.
- Sanding tower and tank places.
- Unit placement.
- The exact year of the south addition: the 1968 survey is used.
