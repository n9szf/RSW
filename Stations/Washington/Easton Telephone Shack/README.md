# Milwaukee Road Easton, Wash. telephone shack

Rib Side Works, 9 Dec 2026. Item 14 of `Candidate_Structures_2.md`. First shape model, HO, O and G.

A small grey line-side telephone shack from Easton (Coast Division, MP 2097.2, at the east foot of
Snoqualmie Pass). It is the last Milwaukee Road building from Easton. It **survives**: the Cascade
Rail Foundation moved it in Oct 2008 to the old main line (now the Palouse to Cascades trail) at the
west end of South Cle Elum yard, and volunteers restored it by April 2009 with a copy of the
original EASTON station sign. Small and quick to build, and it fits anywhere along the line.

## Files
| Path | What |
|---|---|
| `OpenSCAD/Easton_Telephone_Shack.scad` | Master model. `SCALE` 87/48/29, `PART` = `all` or a kit part, `PAINT` for renders |
| `OpenSCAD/Kit/Easton_Telephone_Shack_HO/O/G.scad` | Stand-alone kit files (same model, scale preset) |
| `STL/HO`, `STL/O`, `STL/G` | One STL per kit part; `_kit_plate` (HO, O) = every part on one plate |
| `Notes/Building_Instructions.md` | Parts, print and build steps, colours |
| `Notes/Easton_Telephone_Shack_review.png` | OpenSCAD check picture |
| `Blender/render_easton.py`, `Blender/Render Easton Shack.bat` | Review renders -> `Renders/` |
| `Reference/` | Google Earth view of the present site |

Photos (2008-2009, milwelectric.org / Cascade Rail Foundation) are in
`RSW/reference/Stations/Easton Telephone Shack` - reference only, not for republishing.

## Size of the model
| | HO 1:87 | O 1:48 | G 1:29 |
|---|---|---|---|
| Body (6 x 8 ft) | 21 x 28 mm | 38 x 51 mm | 63 x 84 mm |
| Ridge above grade (about 9.8 ft) | 34 mm | 62 mm | 103 mm |
| With porch and ties | 30 x 31 mm | 54 x 56 mm | 89 x 92 mm |

## What is known
- One-room wood shack; gable roof with the ridge along the long side, roll roofing, narrow eaves.
- Lap siding with corner boards; one long side has a hinged door with wide flat trim boards and a
  plank deck ("front porch") along it; it sits on railroad crossties.
- A 4-light sash in each gable end, set off-centre away from the door side (front end: 2009
  photos; rear end: Oct 2008 moving photo, where it was boarded up).
- EASTON name board, white with black letters, across the front gable (copied from the original
  station sign in 2009).
- Grey, matched to original paint found under the trim in 2008.

## Estimates (flagged in the .scad header)
All dimensions are scaled from the photos (no drawing exists; MPL has only a 1916 indoor booth at
West Allis, D9919, not this type): 6 x 8 ft body, 7 ft 6 in walls, 5/12 roof, door 2 ft 4 in x 6 ft 6 in
and its place, window 1 ft 10 in x 2 ft 4 in, sign 5 ft 11 in x 1 ft 3 in, porch 2 ft 6 in deep,
three crossties, exact greys. The rear long wall is shown blank (no photo of it). Before 2008 the
shack stood at Easton; its exact spot there is not known.

## Sources
- milwelectric.org: "Telephone Shack MOVED" (Mark Borleske, Oct 2008, `?p=372`) and "Easton Telephone
  Shack Rehabilitation Completed" (May 2009, `?p=369`), with 4 photos; Wayback copy of the CRF photo
  gallery (Oct 2008 moving photo).
- Google Earth, May 2026 imagery: trail at the west end of South Cle Elum yard (the shack itself is
  too small to pick out).
- Flickr: no photos of the shack found (Dec 2026); The Weed Route's Aug 1980 Easton speeder-trip
  photos show the town and NP water tank only.

## Interior (backfill 15 Dec 2026)
No interior needed: a line-side telephone shack with its floor already drawn. GLB remade in aurora job nightly_buildings_1215.
