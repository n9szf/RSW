# Seattle, Wash. - Chicago, Milwaukee & Puget Sound Ry. city ticket office, ca. 1912

Rib Side Works, 9 Dec 2026. First-shape model with full interior, removable top, and HO / O / G kits.
Item 4 on `../Candidate_Structures_4.md`.

## What it was
Before Union Station opened (1911) and for years after, the Milwaukee sold tickets downtown from a city
ticket office. The MPL photo set "Ticket Office Seattle Washington" (ca. 1912, C.M.&P.S. Railway, MRB00562)
shows two different storefronts:
- **MPL 7138 (modelled):** a corner store in a light terra-cotta office block with the dark sign band
  "Chicago, Milwaukee & Puget Sound Railway Co." on both street faces. Building and corner NOT identified.
- **MPL 7144 / 7126:** the CM&PS office as one bay of a rusticated stone block, next to the Pennsylvania
  System office and the Trans-Atlantic Steamship Office (doors 113 and 115, "Entrance 2nd Ave."). Most
  likely the Burke Building, NW corner of 2nd Ave & Marion St (1889-91, demolished 1971; now the Henry M.
  Jackson Federal Building, 915 2nd Ave). Medium confidence; no source names the CM&PS office there.
- Later: 1322 Fourth Avenue, White Building, 1926-1953, then the Vance Building, 3rd & Union (caption of
  MPL 8481, 1948 canopy lettering drawing "Travel the Route of the Olympian Hiawatha").

## Sources (Reference/)
- MPL MilwRoad 7138 (corner storefront, exterior), 7150 (ticket office interior: counter, floor, lights,
  paintings), 7143 (another counter interior, tile floor, bench), 7128 (upstairs general office),
  7126 and 7144 (steamship-office block). All ca. 1912, "no known US copyright" per MPL; copies here for
  reference only. 7181 (ca. 1920 interior) and 8481 (1948 drawing) are marked In Copyright: kept on Shops only.
- Google Earth views (from Shops, 9 Dec 2026) of the Burke Building site and the White Building site.
- Flickr: searched, nothing relevant. No plan, Sanborn sheet or directory entry found online.

## What is known and what is estimated
Known from 7138: corner store, square corner pier with a door each side of it, 4 bays on the long face and
2+ on the short face, terra-cotta piers on granite plinths, dark panelled bulkheads, big plate glass in two
lights, a row of transom lights, dark sign band with light serif letters on both faces, dentil cornice,
cluster-globe lamp posts at the curb, CM&PS decals in the windows, grouped windows and lozenge panels above.
Known from 7150: curved-end dark-wood counter on a dark marble base, ticket case and desks behind it,
Greek-key border in a terrazzo floor, globe chandeliers and pendants, beamed ceiling, dark wainscot, large
framed landscapes high on the walls, clock, display easels and folder racks.

Estimated (flagged in the .scad header): size 66 x 36 ft, every height (storefront head 14, sign band
14-16.5, cornice 18, ceiling 16), only ONE upper storey is modelled (the real block was 6+), the plan of
the interior (7150 fitted to this room; that 7150 is this room is likely, not proven), all colours.

## Files
- `OpenSCAD/Seattle_Ticket_Office.scad` - the model (stand-alone). SCALE 29/48/87, PART "all" or a kit part,
  SECTION, BED, PAINT, ROOF (false = removable top off), INTERIOR (false = no furniture).
- `OpenSCAD/Kit/Seattle_Ticket_Office_G.scad`, `_O.scad`, `_HO.scad` - presets per scale.
- `OpenSCAD/make_kit.py` + `Make Seattle ticket office kit STLs.bat` - export every kit piece.
- `STL/HO`, `STL/O`, `STL/G` - kit pieces, one STL per bed-sized piece.
- `Notes/Building_Instructions.md`, `Notes/Seattle_Ticket_Office_review.jpg`.
- `Blender/render_seattle_ticket_office.py` + `Render Seattle ticket office.bat` - 9 stills to `Renders/`
  (4 outside, 3 interior, 2 cutaway).

## Open questions
1. Which building and corner is 7138? A 1911-13 Polk directory or Sanborn map would settle it.
2. Were 7138 and 7150 the same room?
3. Real sizes and colours.
