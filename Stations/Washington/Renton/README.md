# Renton, Wash. - Milwaukee Road Substation No. 27 (1920)

The substation for the Seattle line of the Coast Division electrification, built 1920. Unlike the other Coast substations it carried advertising for the passing trains: a lamp-lit billboard on the front roof, "THE OLYMPIAN - BEST to the EAST", and "THE MILWAUKEE ROAD" in lit letters on the front frieze. The brick building **still stands** at 450 Shattuck Ave S, Renton: offices since 1978, additions in 2007 and 2015, "Substation No. 27" still on the south wall. Folder made 9 Dec 2026 as item 1 of Tom's second list of Washington structures (`../Candidate_Structures_2.md`).

| Model | Status | Basis |
|---|---|---|
| Substation No. 27, as in the 1920s-60s | First shape kit (HO, O, G from one file) | Journal of Electricity 1919 standard T plan (84 x 50 ft high-tension room, 60 x 40 ft motor-generator room); form, sign and towers from the King County assessor photos (c.1938-63) and 1978/1987/2026 photos on Flickr; site from Google Earth |

## Files
- `OpenSCAD/Renton_Substation_27.scad` - the model, stand-alone (no includes). SCALE 29 / 48 / 87. PART all / wall / roof / billboard / signframe / roofsteel / arrester / tower / mgset / list. Walls split at pilasters to fit BED; letters print the right way round.
- `STL/HO/` - the HO kit pieces (walls, roofs, billboard, sign frame, roof steel, arrester, tower, motor-generator set).
- `Notes/Renton_Substation_27_Building_Instructions.md` - print list for all three scales, assembly, painting, sources.
- `Notes/Renton_Substation_27_review.jpg` - four OpenSCAD views.
- Renders: `RSW/Blender/render_renton.py` + `Render Renton substation.bat` write 5 stills to `RSW/Blender/Renders/Renton`.
- O and G pieces: export from the .scad (`PART="list"` gives the piece count; billboard with HALF=1 and 2).

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Footprint (building) | 883 x 946 mm | 533 x 572 mm | 294 x 315 mm |
| Height to rear coping | 462 mm | 279 mm | 154 mm |
| Billboard | 420 x 137 mm | 254 x 83 mm | 140 x 46 mm |

## Estimates in the model (to check - TDQs)
- Heights: rear room 44 ft, front room 30 ft to the coping (photo proportions).
- Window sizes, counts and places; the door places; the arched lower window in the 1987 end wall is left out (may be a 1978 change).
- Billboard 40 x 13 ft on three posts, 6 lamps; frieze letter height 3 ft.
- Place of the "SUBSTATION No. 27" tablet (today on the south wall; placed over the front roof on the track side).
- Second lattice tower at the east end (seen in the assessor photo; place estimated); roof bushing frames and arresters.
- Brick colour: red-brown today; the 1978 and 1987 prints look buff.
- Front room centred on the rear room (satellite roofs about 64 x 45 ft and 96 x 35 ft including later work).

## Leads
- Puget Sound Regional Archives: King County property record card and assessor photos for 440/450 Shattuck Ave S (the source of the 1920s-60s photos).
- Renton History Museum (photos; held a 2023 talk on Cedar Falls and Renton electrification).
- MPL: nothing under Renton online; ask Greg (request queue) for Coast Division substation drawings and the Renton sign.
- Flickr brownlg34 album "MILWAUKEEScape - THE SUBSTATIONS" may have 1970s Renton views.
