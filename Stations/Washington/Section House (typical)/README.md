# Section foreman's house (typical) - Milwaukee Road, Washington

Item 9 of the Washington list. A **typical** building, labelled as such: the company house that stood beside the section tool house at the small stations of the Puget Sound line. Folder made 8 Dec 2026.

## What it is based on
- **Drawing (exact):** Chicago, Milwaukee & Puget Sound Ry., "24' x 26' Agent's Dwelling", Seattle, 1909, J.J. Harding. Noted "This plan to be used at Kittitas, Beverly". ICC structure 16-109. Milwaukee Public Library, Milwaukee Road Archives, MRAC 20, item WA272: https://content.mpl.org/digital/collection/MilwRoad/id/8615 (in copyright, private reference). It was read through Shops on 8 Dec 2026, but no copy is saved in RSW yet.
- **Why a dwelling plan:** no Milwaukee Road section-house drawing for Washington is online. The railroad's standard section house plans are listed in the Jay Lentzner collection at the University of Montana (Archives West xv335219). They include a Montana two-storey plan (1909), two-room and four-room standards (1912) and a four-room standard (1925), but none of them is digitised. This 1909 Puget Sound four-room cottage is the line's own standard small-station house in Washington, so it stands in as the section house.
- **Other searches:** MPL's online Milwaukee Road collection has no "section house" drawings (searched 8 Dec 2026). Its Tacoma 1916 ICC set has a Section Foreman's Office (9526), a Bunk House (9510) and a Tool House (9512). Flickr turned up no Milwaukee Road section house photos. The 1991 NRHP multiple-property form for the Milwaukee Road in Washington says section houses stood at stations such as Cheviot, Boylston and Whittier. Only foundations remain there, so there is no present-day building to view in Google Earth.

## Files
| File | What |
|---|---|
| OpenSCAD/Section_House_Typical.scad | Working model. Uses `../../../_common/rsw_depot.scad`. SCALE 29/48/87, PART all/body/roof/porches, QX/QY halves for G |
| Kit/Section_House_Typical_G.scad, _O.scad, _HO.scad | Stand-alone kit files with the builder inlined (no includes), SCALE preset |
| Kit/STL/ | Print parts for every scale (see Notes/Building_Instructions.md) |
| Notes/Building_Instructions.md | How to print and build it in G, O and HO |
| Notes/Section_House_Typical_review.jpg | OpenSCAD preview: track side, back, kitchen end |
| RSW/Blender/render_section_house.py + "Render Section House.bat" | Blender stills to RSW/Blender/Renders/Section House (typical) |

## Model sizes (whole model with stoops and eaves)
| G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|
| 292 x 399 x 208 mm | 177 x 241 x 126 mm | 97 x 133 x 69 mm |

## Estimates (to check)
- Floor height above grade (2 ft) and plate height (9 ft clear plus joists).
- Rear wall openings: kitchen door place, small pantry and closet sash.
- Rear gable truss (the drawing shows only the front gable).
- Chimney height.
- Colours: RSW Milwaukee Road light gray with dark gray trim (depot default), not confirmed for dwellings.
- Whether section foremen got this exact plan, or the 1912 four-room section house standard.

## Interior (added 16 Dec 2026)
INTERIOR = true (default) in OpenSCAD/Section_House_Typical.scad: hollow walls with the openings cut, wood floor, plaster partitions for the four rooms on the blueprint (kitchen, dining room, bedroom, living room), kitchen range at the chimney, tables, bed, dresser, parlour stove. Room sizes and furniture ESTIMATE; pantry and closet left out. DEPOT_ROOF = false leaves the roof off; INTERIOR = false gives solid walls for the print kits (the Kit files are unchanged).
