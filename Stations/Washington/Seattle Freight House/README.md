# Milwaukee Road Seattle Freight House (1909-1910)

Rib Side Works, 9 Dec 2026. Item 4 of `Candidate_Structures_2.md`. **First shape model.**

The Chicago, Milwaukee & Puget Sound freight house in Seattle stood on the block between
Utah Ave S and 1st Ave S, running south from S Massachusetts St (today's SoDo).
It was 660 ft long: a 120 x 80 ft brick head building (two-storey office at the street end,
then a one-storey brick freight room) and a 540 ft frame freight shed behind a division fire wall.
A 185 ft roof sign read CHICAGO, MILWAUKEE & PUGET SOUND RAILWAY, and a FREIGHT STATION sign
with two herald panels hung across the office front.

## Sources
- Milwaukee Public Library, Milwaukee Road drawing collection (MRAC 20), item 7699
  "Freight House at Seattle, Washington Drawings", A. Munster, consulting engineer:
  WC-123 foundation plan, sections, team-side elevation (Mar 1909, MPL 7695);
  WC-124 first and second floor plans, front and track-side elevations, section (May 1909, MPL 7696);
  WC-131 frame shed elevations and door details (Feb 1909, MPL 7697);
  WC-132 general plan with full team- and track-side elevations and the roof sign (1910, MPL 7698).
- MPL 8450 "Sign for Front of Seattle Freight Station" (C.M.&P.S. Bridge & Building Dept., 1910).
- The MPL drawings are marked **in copyright**: used as reference only; not copied into this folder.
- Google Earth (July 2024 imagery, viewed 9 Dec 2026): the building is gone; small buildings and
  parking on the block. Picture in `Reference/`.
- Flickr search (9 Dec 2026): no photos of this building found.

## Known (from the drawings)
- Brick building 120 x 80 ft; office 61'-1" x 80', two storeys, flat roof with brick cornice and
  brick-on-edge coping, belt course at the second floor, first floor 3'-6" above grade, cellar.
- Frame shed 540 ft x 80 ft; centre posts 46'-3" from the team side; timber trusses; low gable
  with galvanized-iron ridge skylights; prepared roofing.
- Team side: 32 doors 8 x 9 ft, a 4 x 8 ft window over each. Track side: 20 ft panels, each with
  2 doors 8 x 9 ft and 4 windows 4 x 4 ft above (64 doors).

## Interior (added 9 Dec 2026)
From WC-124 first and second floor plans and section C-C, and the WC-131 south end framing:
- **First floor, front 40 ft of the brick building:** lobby along the street front behind a counter
  with wire screen, cashier's room (team side) and car clerks' room (track side), stair hall between,
  men's room with the fire-proof vault (5 x 7 ft inside, double brick walls), the "Center" clerk's pen
  (3 ft wood partition, 4 ft wire screen), men's lavatory. Floor to floor 13'-5 5/8".
- **Second floor (61 x 80 ft):** central hall and stair (21 risers), offices, a second vault over the
  first, general office counter, glass-partitioned office, ladies' rest room, ladies' and men's toilets.
  Rooms 10 ft clear.
- **Freight floor:** 12 x 12 posts at 20 ft centres under 12 x 22 girders; the freight room roof is
  strutted from posts. **Frame shed:** rows of posts with knee braces carrying purlins under the rafters.
- Freight (crates, barrels, 4-wheel freight trucks) is decoration, not from the drawings.
- `ROOFS = false` takes the roofs off; `UPPER = false` also leaves off the office second floor so the
  first-floor offices show.
- Changed with this pass: shed eave raised to 20.5 ft and ridge to 26.5 ft (scaled from the WC-131 end
  elevation, about 17 ft floor to plate), brick room parapet 22 ft, shed end now has the 5 windows of
  WC-131 instead of doors, and the office rear wall is open below the second floor (girder), as on the plan.

## Estimated (flagged in the .scad header)
Interior: post rows in the shed, partition thickness, door places, stair run, counters, all interior colours.
Shell: brick room parapet, office roof 29 ft and parapet 31.5 ft,
roof overhangs (4 ft team side, 8 ft track side), track platform 8 ft wide, office window places and
sizes, chimney, roof-sign posts, front sign size (about 35 x 3.5 ft), and **all colours**.

## Size - the model is compressed
`BAYS` sets the number of 20 ft shed bays. Default 6 (model 240 ft long). Prototype is 27 (660 ft).

| Scale | BAYS = 6 | BAYS = 27 (full) | Width |
|---|---|---|---|
| HO 1:87 | 841 mm | 2.31 m | 280 mm |
| O 1:48 | 1.52 m | 4.19 m | 508 mm |
| G 1:29 | 2.52 m | 6.94 m | 841 mm |

## Files
- `OpenSCAD/Seattle_Freight_House.scad` - master model (PART, SECTION, BAYS, SCALE, PAINT).
- `OpenSCAD/Kit/Seattle_Freight_House_G|O|HO.scad` - stand-alone kit files with the scale set.
- `STL/HO`, `STL/O`, `STL/G` - print pieces for BAYS = 6, shell and interior (floor only for HO; use a base board in O and G).
- `Notes/Building_Instructions.md`, `Notes/Seattle_Freight_House_review.jpg` (OpenSCAD views).
- `Blender/Render Seattle Freight House.bat` + `render_seattle_freight_house.py` - review stills to `Renders/`.

## Open questions
1. Any photo of the freight house (Seattle Municipal Archives, MOHAI, UW Special Collections, Asahel Curtis) to fix heights and colours.
2. Was the frame shed ever lengthened, rebuilt or sided in later years, and when was it torn down?
