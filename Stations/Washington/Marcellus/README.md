# Marcellus, Wash. - Milwaukee Road standard depot with living rooms (TYPICAL)

Item 6 of Tom's second Washington list (Candidate_Structures_2.md). Folder made 9 Dec 2026.
Marcellus was a small Adams County station on the Pacific Extension east of Othello (post office 1911-1926). It got the C.M.&St.P. Class A "Passenger and Freight Depot with Living Rooms" standard plan in 1910. No photo of the Marcellus depot itself has been found, so this model is labelled **typical**: it is the standard plan, and it serves for any small Milwaukee town that had one (Wakpala, Judith Gap, Baker, Reeder, Scranton, Haynes, Superior, Bearmouth, Drummond, Gold Creek, Garrison, Marcellus). Set NAME in the file for another town.

Site check, Google Earth (Oct 2023 imagery, 47.234 N, 118.405 W): only the old grade and a farm are left (Reference/Google_Earth_Oct2023_Marcellus_site.jpg).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Combination depot: waiting room, ticket office with telegraph bay, agent's living rooms, freight room | First shape, kit parts for G, O and HO | MPL drawing 8469 (sizes, layout, details), photos of the surviving twin at Drummond, Mont. (colours) |

ERA 1 = 1910-1930s (buff body, brown trim - a guess; plank platform). ERA 2 = 1940s-1970s Milwaukee orange with brown-red trim and wainscot, as on the restored Drummond depot. ERA 2 is the default.

## Files
- OpenSCAD / Marcellus_Depot.scad: the master model, built with the shared builder Stations / _common / rsw_depot.scad. SCALE 29 G (default), 48 O, 87 HO. ERA, NAME and FRT (freight room length) are set at the top. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Marcellus_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in, no BOSL2). Made from the master; edit the master and remake them.
- STL / G, O, HO: one STL per kit part (ERA 2, NAME MARCELLUS, FRT 16); every piece of a part sits side by side. Pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: kit build guide for G, O and HO.
- Notes / Marcellus_Depot_review.jpg: four OpenSCAD views (three ERA 2, one ERA 1).
- Reference / Google_Earth_Oct2023_Marcellus_site.jpg.
- Blender renders: RSW / Blender / render_marcellus.py and "Render Marcellus.bat" (own script). Pictures go to RSW / Blender / Renders / Marcellus.

## Model sizes (body 59.5 x 24 ft, ridge 22 ft, platform 89.5 x 11 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 625 x 252 mm | 378 x 152 mm | 208 x 84 mm |
| Ridge height | 232 mm | 140 mm | 77 mm |
| Platform | 941 x 116 mm | 568 x 70 mm | 314 x 39 mm |
| Pieces to print | about 30 | about 17 | about 12 |

## Known (from the drawing, MPL MilwRoad id 8469, A8490)
- 24 ft wide. Passenger and living part 43 ft 6 in long; freight room "variable" (Wakpala 20 ft, Judith Gap 30 ft). The sheet's station list has "1910 Marcellus Wash." added in pencil.
- Gable roof, "1/4 pitch" (6 in 12), wide eaves on knee brackets (4 ft 6 in), 2x4 x 14 ft studs, 12 ft ceilings, floor on piles, platform 16 ft from the track centre line.
- Rooms from the waiting-room end: general waiting room, ticket office with a three-sided telegraph bay on the track side, bed room, sitting room, kitchen, pantry, closet, then the freight room with 6 x 8 ft doors and 4-light transoms on both sides.
- Two-over-two windows (4 lights 14 x 36); a high band of 4 lights 16 x 24 in the freight end; 6 in lap siding over vertical-board wainscot; shingled frieze at the window heads and shingled gables; two brick flues near the centre line.
- The Drummond twin (1910) survives at the Historical Museum at Fort Missoula: orange body, brown-red trim and wainscot, dark roof, two ridge chimneys, name board in the gable.

## Estimates in the model (to check)
- Marcellus freight room 16 ft: the pencil entry is faint (could be 18). FRT changes it.
- Window and door centres scaled from the sheet's dimension strings read at low resolution (about +- 1 ft); the kitchen door on the town side is a guess.
- Floor 1.8 ft and wall plate 15.5 ft above grade, eave 5 ft, rake 4 ft, bay 9.5 x 3 ft, chimney places 21 and 37.5 ft from the waiting-room end, platform 11 ft wide.
- ERA 1 colours are a guess. Which end of the Marcellus depot faced east is not known.

## Sources
- Milwaukee Public Library, Milwaukee Road Archives, drawing "Passenger and Freight Depot with Living Rooms at Wakpala, South Dakota" (1906-1909), MilwRoad id 8469: https://content.mpl.org/digital/collection/MilwRoad/id/8469 (in copyright: reference only, not copied here).
- Historical Museum at Fort Missoula, Drummond Depot: https://buildings.fortmissoulamuseum.org/?p=24
- Flickr, Kevin Stewart, "Drummond Depot - Historical Museum at Fort Missoula" (colour photos): https://www.flickr.com/photos/kevystew/9568745391/ and https://www.flickr.com/photos/kevystew/9571541090/
- RailPictures.Net 641312, Superior, Mont. depot (same plan) Sept 1967: https://www.railpictures.net/photo/641312/
- Marcellus, Washington (Wikipedia: location, post office 1911-1926).

## Leads
- Read the MPL sheet at full size for exact opening places (the IIIF crops at 1600 px are readable).
- Photos of the other WA/MT towns on this plan (Superior 1967, Drummond, Gold Creek, Garrison) for platform, signs and colours by era.
- 1927 ICC valuation notes for Marcellus (was the depot still there, and when it was retired).
