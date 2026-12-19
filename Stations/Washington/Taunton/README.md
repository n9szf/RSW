# Taunton, Wash. - Milwaukee Road Substation No. 21 (1919)

This is the easternmost substation of the Washington electrification, 9 miles west of Othello in Adams County. The brick building still stands, empty, south of the main line and the Taunton siding. The folder was made on 8 Dec 2026 as item 6 of Tom's list of Washington structures.

| Model | Status | Basis |
|---|---|---|
| Substation No. 21 | First shape | Journal of Electricity 1919: brick T plan, 50 x 84 ft high-tension room in the rear, 40 x 60 ft motor-generator room in front, flat tar-and-gravel roofs. Placement from Google Earth, form from 2009-2022 Flickr photos |

## Files
- `OpenSCAD/Taunton_Substation.scad` is the model. It uses `../../../_common/rsw_depot.scad`. Set SCALE to 29 (G), 48 (O) or 87 (HO). Colours come from PAINTS. It is not cut into print sections yet.
- `Taunton_Substation_HO.stl` is the whole HO model in one piece.
- `Notes/Taunton_Substation_Building_Instructions.md` covers what is known and what is estimated, the sizes, printing, assembly and sources.
- `Notes/Taunton_Substation_review.png` shows four OpenSCAD views.
- Blender: `RSW/Blender/render_taunton.py` and `Render Taunton substation.bat` write 5 stills to `RSW/Blender/Renders/Taunton`.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Footprint | 883 x 993 mm | 533 x 600 mm | 294 x 331 mm |
| Height | 457 mm | 276 mm | 152 mm |

## Estimates in the model (to check)
The following are estimates and are flagged in the .scad header:
- The heights.
- The 20 ft offset of the front room.
- Every window and door.
- The south wall (no photo found).
- The annex size.
- The bushing, arrester and feeder bracket details.
- The brick colour.

Today's outdoor transformers and lattice steel are later utility work and are left out.

## Leads for exact dimensions
- MPL Milwaukee Road drawings: the MPL digital collection search (content.mpl.org) found nothing for Taunton on 8 Dec 2026, so ask Greg through the MPL request queue for substation drawings (Coast/Columbia Division, Westinghouse stations: Taunton, Doris, Kittitas).
- The ICC valuation records (1920s).
- Bigbend Railroad History (2009 trip with Fred Hyde) has interior photos.

## Interior (nightly buildings 2026-12-18, interior backfill)
INTERIOR = true: hollow brick walls (1.3 ft) with the window and door openings cut and doorways between the rooms, concrete floors; motor-generator room with two MG sets on bases, slate operating board with the breaker gallery, travelling crane; high-tension room with the two indoor transformers and seven oil-switch cells; annex office (desk, chair, stove). Water table and belt course made rings. All interior sizes ESTIMATE. DEPOT_ROOF = false leaves off the roof deck, roofs, bushings and arresters.
GLB Taunton_Substation.glb (new name) and viewer picture in aurora job nightly_buildings_1218.
