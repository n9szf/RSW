# AM-03-01 Superliner I coach - draft 3 (5 Dec 2026)

Draft 3: window and door layout from photos of the real cars (actionroad.net, perspective-corrected):
11 upper windows a side (5.62 ft wide on 6.83 ft centres, was 17 small ones), side door 47.45 ft from
the A end (both sides), louvre grilles over the trucks (diagonal). Lower windows copied from sleeper
32065 - ESTIMATE until a coach broadside is measured. Draft 2 design file kept in notes.
See claude/Amtrak photo measurements - Superliner (2026-12-05).md.

---- draft 2 notes ----
# AM-03-01 Amtrak Superliner I coach - draft 2 (1 Dec 2026)

**Prototype:** Pullman-Standard, Hammond IN, 1978-81. 102 coaches, 34000-34101. First coach accepted was 34013 (27 Oct 1978). First revenue run Chicago - Milwaukee, 26 Feb 1979. Empire Builder (via Milwaukee and La Crosse) was the first long-distance train with Superliners for good, 28 Oct 1979. Trucks Waggon Union MD-76 (8 ft 6 in wheelbase).

**Model:** 34013, Phase VII paint (default). G 1:29, O 1:48, HO 1:87.

## What changed in draft 2 (full-size sources)
- Body cross-section from **Amtrak drawing B 066-00050 Rev A, Bi-Level Pass. Car clearance diagram** (RSW\reference\Amtrak): roof arc R16'-2" centred at rail level, R1'-6" roof corners, sides 10'-2" apart, lower sides tapering in below 2'-4" as the outline does. Body kept 0.5 in inside the outline. Truck centres 59'-6" (drawing note 3A).
- Lower-level floor **15 in above rail** (FRA platform-gap study); well underside 10 in (outline allows 9.38 in).
- Side door 75.5 in high (Amtrak Fleet Strategy).
- Check picture: `notes\AM-03-01 draft2 end section vs B066-00050.png` (red = Amtrak outline, grey = model wall).
- Draft 1 files are kept in `notes\` with "(draft 1)" in the name.

## Files (scad\)
- `AM-03-01_superliner_i_coach.scad` - design file (uses `Amtrak\common\`). Edit this one.
- `AM-03-01_superliner_i_coach_G.scad`, `_O.scad`, `_HO.scad` - stand-alone kits made by `common\make_amtrak_kit.py`. These are the download files.

## Print pieces (Bambu P1S, 236 mm usable)
| Scale | Body | Floor | Splice bands | Body size |
|---|---|---|---|---|
| G | 4 pieces | 4 pieces | 3 | 879 x 107 x 161 mm |
| O | 3 pieces | 3 pieces | 2 | 531 x 65 x 97 mm |
| HO | 2 pieces (or 1 laid corner to corner) | 2 end decks | 1 | 293 x 36 x 54 mm |

Set `PART` ("body", "floor", "splice") and `SECTION` (0, 1, ...) and export each piece. Body pieces print upright on the closed well bottom; window tops bridge, no supports. The ends over the trucks are open underneath. Body joints fall between windows; floor joints are offset from the body joints. A splice band (three strips) glues inside the body over each joint, with the window strip cut away. In HO the body's well bottom is the floor, so the floor piece is just the two end decks with the truck bolsters and Kadee pads. All pieces test-exported in all three scales on 1 Dec 2026.

Trucks: G and O from the shared truck library (Waggon Union MD-76 - not made yet, TDQ-AM-06); HO bought trucks. Truck pivot screw holes at the truck centres.

## Still ESTIMATE (need a Superliner diagram - TDQ-AM-21)
- Body 83 ft 8 in over end sills; drop-centre well from 17 ft 6 in each end; end underside 4 ft above rail; upper floor 8 ft 8 in.
- Upper windows: 17 a side, 3 ft 2 in wide, sill 10 ft 4 in, head 13 ft. Lower windows: three, one side only, B-end side of the door. Door 37 ft from the A end, 3 ft 4 in wide.
- Smooth stainless sides (no flutes).
