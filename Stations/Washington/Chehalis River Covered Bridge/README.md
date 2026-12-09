# Chehalis River covered bridge FF-682 (Helsing Junction, Wash.)

Rib Side Works, 9 Dec 2026. Item 6 of `Candidate_Structures_3.md`. First-shape model for review.

## What it was
A covered "double 125' Howe truss" (two covered timber Howe through truss spans of 125 ft on a centre pier) over the Chehalis River near Helsing Junction, with a long low pile trestle across the flats at the west end and a short trestle at the east end. Milwaukee Road bridge FF-682 on the McKenna - Helsing Junction line (Coast Division, the Tacoma - Grays Harbor route; built 1909-10, joining the Union Pacific at Helsing Junction about 12 miles west of Centralia). Not electrified.

## Does it survive?
No sign of it. Google Earth (imagery 2024-2026, viewed from Shops 9 Dec 2026) shows no railroad bridge on the Chehalis near Helsing Junction; the only crossing there is the county road bridge. The exact crossing point was not pinned down (TDQ: find it on the 1918 valuation map sheets V-WA11/8 Rochester and V-WA11/9 Helsing Jct, PDF at Cascade Rail Foundation). When the covered spans were replaced or the line abandoned is not known yet.

## Sources
- MPL MilwRoad 6893 = MRB00162_1, "Chehalias River Bridge", album page "FF-682 - McKenna Line", March 1935: east end three-quarter, broadside from upstream with the east approach, west approach trestle. Caption gives the two 125 ft Howe spans. MPL marks it "no known copyright in the US"; kept in Reference for reference only. Scan is only 558 x 768 px (IIIF full size), so fine detail is guessed.
- Cascade Rail Foundation, Milwaukee Road valuation maps V-11 McKenna - Helsing Junction, 1918 (cascaderail.omeka.net collection 69; sheet 9 Helsing Jct saved at low resolution).
- Style cross-check: the Milwaukee's covered Howe truss over the Skykomish at Monroe, Flickr trackwalker 5244740256 (1960s postcard, reference only): same box, low gable roof, round-topped portal, dark brown boarding.
- Flickr searches for Helsing Junction / FF-682 / Chehalis covered bridge found no photos of this bridge. MPL has no other item for FF-682.
- Floor system, ties, approach bents and piers reuse the Dungeness River PA-130 model (same railroad, same era).

## Estimates (flagged in the .scad header too)
10 panels of 11.4 ft; truss 28 ft high, 18 ft centres; siding skirt 2 ft below the bottom chord, eaves 1.5 ft above the top chord, roof rise 3 ft, eave overhang 1.5 ft; portal opening 14 ft wide, round top springing 19.5 ft; rail 16 ft above the river bar; 3 ft gap over a concrete centre pier 7 ft thick; lap siding read as horizontal; fire-barrel platform on the pier (something is there in the 1935 photo); approach trestle 16 ft spans, 6 shown west and 2 east. Overall: box about 255 ft long, 24 ft wide at the eaves, 34.5 ft high.

Sizes at 1:87 / 1:48 / 1:29: one span 438 / 794 / 1314 mm; covered box 893 / 1619 / 2680 mm; height 121 / 219 / 363 mm.

## Files
- `OpenSCAD / Chehalis_River_Covered_Bridge.scad` - stand-alone model and kit (no includes). PART = "all" for the assembled bridge; other PART values are the print pieces (see header).
- `OpenSCAD / Make Chehalis kit STLs.bat` - writes every print piece to `STL / HO`, `STL / O`, `STL / G` and `DONE - Chehalis STLs.txt`.
- `Notes / Chehalis_River_Covered_Bridge_Building_Instructions.md` - parts list, printing, painting, assembly.
- `Notes / Chehalis_River_Covered_Bridge_review.jpg` - OpenSCAD preview (covered and bare).
- Blender: `RSW / Blender / render_chehalis.py` + "Render Chehalis bridge.bat" (own script; copies in `Blender /` here). Stills go to `RSW / Blender / Renders / Chehalis River Covered Bridge`.
- `Reference /` - MPL 1935 album page, Monroe postcard (reference only), valuation map sheet 9, Google Earth views.

## Open questions (TDQ)
1. Exact crossing location and present remains (piers?) - read the valuation map PDFs at full resolution.
2. A Milwaukee standard drawing for the 125 ft covered Howe truss (truss height, panel count, cover framing).
3. Siding: horizontal lap or vertical board-and-batten? (Monroe looks vertical; the 1935 scan looks horizontal.)
4. What stands on the centre pier; is the pier concrete or timber crib?
5. When the covered spans were replaced or removed.
