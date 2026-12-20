# South Cle Elum, Wash. - handoff to RSW (8 Dec 2026)

This work was done in a separate Claude project ("Milwaukee Road electric West coast station") from 28 Nov 2026. From now on it carries on in the normal RSW chat. Everything is in this folder: `RSW / export / Stations / Washington / South Cle Elum`. Read README.md here for the building list, model sizes, estimates and sources. This file says what is done, what is not, and how it fits RSW.

## What was built (all "first shape", 28 Nov 2026)
Every model is one OpenSCAD file in `OpenSCAD/`, built with the shared builder `Stations / _common / rsw_depot.scad` (`include <../../../_common/rsw_depot.scad>`), coloured through PAINTS. `SCALE = 29` (G) is the default in every file; 48 = O, 87 = HO.

| Building | OpenSCAD | Instructions (Notes/) | HO STL |
|---|---|---|---|
| Depot (1909 Type V) | South_Cle_Elum_Depot.scad | Building_Instructions.md | yes |
| Standard freight house 24 x 48 (TYPICAL, not at Cle Elum) | South_Cle_Elum_Freight_House.scad | Building_Instructions.md | yes |
| Substation No. 24 (1917-19) | South_Cle_Elum_Substation.scad | Building_Instructions.md | yes |
| Roundhouse and turntable (1910) | South_Cle_Elum_Roundhouse.scad | Roundhouse_Building_Instructions.md | yes |
| Water tank (1910) | South_Cle_Elum_Water_Tank.scad | Water_Tank_Building_Instructions.md | yes |
| Trainmen's bunkhouse (ERA railroad/inn) | South_Cle_Elum_Bunkhouse.scad | Bunkhouse_Building_Instructions.md | yes |
| Coal and ice shed | South_Cle_Elum_Coal_Ice_Shed.scad | Coal_Ice_Shed_and_Oil_House_Instructions.md | yes |
| Brick oil house with open shed | South_Cle_Elum_Oil_House.scad | Coal_Ice_Shed_and_Oil_House_Instructions.md | yes |
| Substation operator's bungalow (one kit for all three) | South_Cle_Elum_Operator_Bungalow.scad | Operator_Bungalow_Instructions.md | no |

- Review pictures: `Notes/*_review.png/jpg`, `Notes/Coal_Shed_Oil_House_preview.jpg`, contact sheets in `Renders/`.
- Blender: `RSW / Blender / render_cle_elum.py` + "Render South Cle Elum.bat" (one BUILD entry per building: depot, substation, freighthouse, bungalow, bunkhouse, coalshed, oilhouse, tank, roundhouse). Stills are in `RSW / Blender / Renders / South Cle Elum` (20 PNGs, per-paint HO STLs in `_stl`). Shops renders on CPU, about 20 s a still.
- Reference: `RSW / reference / Stations / South Cle Elum` (NRHP 03000305 and 89000210 PDFs, photos, pulled through Shops because npgallery and Wikipedia are blocked from the cloud).

## Not finished
1. **Print kits.** No model is cut into print sections yet, and there are no per-scale kit files. Only HO STLs exist (8 of 9; the bungalow has none). G and O STLs and stand-alone `_G/_O/_HO.scad` kit files still need making, the same way as the passenger-car kits (stand-alone single files, no BOSL2).
2. **Dimensions to confirm.** Most sizes are estimates (listed in README.md and each file header). Best sources still to get: 1919 Album sheet 146 "Cle Elum, Wash. 1918" (likely the depot plan), sheets 24 and 27 (standard freight houses), the 1919 USRA "Cle Elum Trainmen's Building Plans" (bunkhouse front unit: NRHP says 21 ft across the gables, photos suggest about 30 ft; model uses 30), the 1925 Sanborn map. Tom was to save the album sheets to RSW/upload.
3. **Colours.** Railroad-era (1909-1980) depot, bunkhouse and bungalow colours not confirmed.
4. **Substation yard.** Outdoor transformers and 100 kV transmission steel not modelled; only tower footings.
5. **wip/.** `wip/South_Cle_Elum_Operator_Bungalow.scad` is an early 1.9 KB draft, superseded by the full OpenSCAD/ file. Keep or delete. (The project also had a wip copy of rsw_depot.scad; it was identical to `_common/rsw_depot.scad`, so it was not copied.)
6. **15 more Washington structures.** `../Candidate_Structures.md` (in the Washington folder) proposes Hyak sub #25, catenary set, 100 kV tower, Snoqualmie Tunnel east portal, Kittitas depot, Taunton sub #21, Kittitas and Cedar Falls subs, standard section and tool houses, Othello and Ellensburg depots, snowshed, Renslow trestle, Pine Creek arch. Tom has not approved the list. Each site would get its own folder under `Stations / Washington`.
7. **TDQs filed 8 Dec 2026.** Items 1-6 are TDQ-777 to TDQ-784 under "South Cle Elum, Washington" in `notes/Research_Notes.md` (Stations part).

## How it fits RSW (rsw-workflow)
- Files live in `export / Stations / Washington / <site>` like Wisconsin and Minnesota, sharing `_common/rsw_depot.scad`.
- Renders follow the Shops .bat rule: Claude edits render_cle_elum.py and writes the .bat, Tom double-clicks it. Several chats have edited render_cle_elum.py, so edit a fresh copy with exact insertions.
- Work order puts buildings after the passenger cars, Boxcab, electrics and caboose (TDQ-726), so South Cle Elum waits its turn unless Tom moves it up.
- First job in RSW: file TDQs for items 1-7 (under a new "South Cle Elum, Washington" heading, starting at the current Next free code), then build kits when buildings come up.

## Update 20 Dec 2026 (RSW chat)
- **Roundhouse** kits are done (9 Dec, another chat): Kit / South_Cle_Elum_Roundhouse_G/_O/_HO.scad and STL / G, O, HO (make_roundhouse_kit.py). Eight buildings still to kit (TDQ-777).
- **Album sheets:** sheets 24 and 27 (standard freight houses) are in RSW/upload. Sheet 146 "Cle Elum, Wash. 1918" is in the album index but NOT in MPL's online scans - it has to be asked of MPL (TDQ-778, TDQ-780). notes/Album_of_Depot_Plans_download_list.md links are one page off for sheets 24 and 27 (real MPL pages 6196, 6199).
- **Depot photos and satellite** filed in RSW / reference / Stations / South Cle Elum / Depot (INDEX.txt): CWU 1912, c1915, 1920; 2012 Commons colour; yard view; Esri z19 satellite (0.203 m/px); two photos of caboose 01988.
- **Depot model rev 2** (OpenSCAD/South_Cle_Elum_Depot.scad; rev 1 kept in wip/; review picture Notes/South_Cle_Elum_Depot_rev2_review.jpg): one gable dormer per slope over the bay, bay at 21 ft from the west end, own bell-cast roof (eave above the window heads), maroon panelled wainscot, orange/maroon colours. The HO STL in the folder is out of date. Tom: "as we learn more, we will fix them."
- **TDQ-1157:** the shared builder rsw_depot.scad draws a mirror image when the town is north of the track; the rev 2 depot matches the photo only when flipped.
- Open: TDQ-777 to TDQ-784 and TDQ-1157. Kits wait for buildings in the work order (TDQ-726).
