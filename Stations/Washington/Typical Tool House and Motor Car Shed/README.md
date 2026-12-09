# Typical section tool house and motor-car shed - Milwaukee Road, Washington

Item 10 on the Washington list (`../Candidate_Structures.md`). Made 8 Dec 2026 in the "Milwaukee Road electric West coast station" project. **TYPICAL**, and labelled as such: it is not one documented building at one site.

## Status
| Model | Status | Basis |
|---|---|---|
| Section tool house, 20 x 32 ft, with front porch | First shape | 1916 ICC valuation photo "Tool House, Tacoma Sound Term." (MPL, annotated with sizes and materials) |
| Motor-car shed, 10 x 14 ft, with 12 ft set-off | First shape, ESTIMATE | Typical single-car shed; siding, sash and doors follow the 1916 Tacoma hand car repair shop |
| Generic section motor car | First shape | Generic four-wheel car, yellow as in a 1980 Coast Division photo |

## Files
- `OpenSCAD/Typical_Tool_House_and_Motor_Car_Shed.scad`: one file, PART = all / tool_body / tool_roof / shed_body / shed_roof / setoff / car. SCALE 29 = G, 48 = O, 87 = HO. SIDING_TOOL / SIDING_SHED = paper / drop / bb. Uses `../../../_common/rsw_depot.scad`. Not cut into print sections yet.
- `STL/`: HO STLs of each part.
- `Notes/Building_Instructions.md`: sizes per scale, printing, assembly, colours, estimates.
- `Notes/Tool_House_review.png`: OpenSCAD review sheet.
- Blender: `RSW/Blender/render_tool_house.py` and `Render Tool House.bat` (its own script; the shared render_cle_elum.py is not touched). Stills go to `RSW/Blender/Renders/Typical Tool House`.
- Reference: `RSW/reference/Stations/Typical tool house and motor car shed/` holds the three 1916 MPL valuation photos (tool house, hand car repair shop, section foreman's office). They are public domain in the US per MPL; MPL asks that requests for reproductions go to MPLArchives@milwaukee.gov.

## Sources
- MPL Milwaukee Road Archives, Valuation Dept. records MRAC 14, "ICC Photographs of Valuation Section 5A, Tacoma, WA" (1916): https://content.mpl.org/digital/collection/MilwRoad/id/9536 (items 9512 Tool House, 9521 Hand Car Repair Shop, 9526 Section Foreman's Office).
- Flickr, The Weed Route, "M-19 Fairmont Speeder, The Abandoned Milwaukee Road" (Aug 1980): https://www.flickr.com/photos/124078743@N08/14105279750/
- NRHP Multiple Property Documentation 64500705 (Milwaukee Road in Washington): lists tool sheds among division-point buildings, with no plan.
- Checked with no result: the 1919 Album of Depot Plans index (depots and freight houses only), the PNR Archive, the MPL drawings page (index not online).

## Google Earth
This is a typical building, so there is no one site to look at in Google Earth. The 1916 tool house stood in the Milwaukee Road's Tacoma Sound Terminal yard on the tideflats; that site was not checked.
