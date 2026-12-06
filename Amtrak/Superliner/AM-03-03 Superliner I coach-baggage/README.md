# AM-03-03 Amtrak Superliner I coach-baggage - draft 1 (5 Dec 2026)

Pullman-Standard 1980, cars 31000-31047. Model number 31013 (the measured car). Phase VII default.

## Files (scad)
- `AM-03-03_superliner_i_coach_baggage.scad` - design file (uses ..\..\..\common)
- `_G`, `_O`, `_HO` - stand-alone kits (open in OpenSCAD, set PART and SECTION, export STL)
- PART = body / floor / splice; SECTION = -1 whole, 0.. print piece for the P1S (236 mm)

## Sources
- Body section: Amtrak drawing B 066-00050 (bi-level clearance). Floor 15 in (FRA). Truck centres 59 ft 6 in.
- Window, door and grille layout: broadside photo of 31013 (actionroad.net), perspective-corrected
  (claude/Amtrak photo measurements - Superliner (2026-12-05).md). Upper 11 windows 5.62 ft on 6.83 ft;
  baggage door 25.5-30.9 ft; side door 47.45 ft from the A end; grille over the B-end truck on side A.
- ESTIMATE: side B is a copy of side A (grille moved to the A end); window heights; body length 83 ft 8 in.

## Sizes
- HO 293 x 36 x 54 mm, 2 body pieces (or 1 diagonal). O 531 mm, 3 pieces. G 879 mm, 5 pieces, 4 splice bands.
