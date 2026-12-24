# Monroe, Wis. passenger depot (J. T. W. Jennings)

Milwaukee Road (C.M.&St.P.) depot. Folder made 24 Nov 2026.
Source drawing: Album sheet 144 (marked 14), drawing 2005, July 1888 (J. T. W. Jennings). Private reference (in copyright): Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
About 45 miles from Madison.

## From the drawing
62 ft 6 in x 20 ft; two waiting rooms 24 ft 3, octagonal office bay 11 ft, baggage 12 ft; steep hipped roof with flared eaves, gabled dormer, iron cresting; lap siding with vertical boards below.

## Files
- OpenSCAD / Monroe_Depot.scad: FIRST SHAPE MODEL. Built with the shared depot builder (Stations / _common / rsw_depot.scad), in colour via PAINTS so make_glb.py makes a coloured .glb. SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections yet.
- Notes / Monroe_Depot_review.png: track side and town side.
- Blender / GLB / stations / Monroe_Depot.glb: the 3D file, made by 'Make station GLBs.bat'.
- Reference: photos (links below - Claude cannot download them; save any you want into this folder).

## Estimates in the model
Wall and ridge heights where not written on the sheet, window count and spacing, door panels, colours (Milwaukee Road depot colours still to confirm).

## Photo leads
- Saved by Historic Monroe, moved in 1993 to 21st St and WI 69; now the National Historic Cheesemaking Center. Photo before the move (1989): https://www.railpictures.net/photo/609867
- Photo and history: https://pbase.com/trailryder/image/48261732
- Monroe Times article with a historic view: https://themonroetimes.com/local-news/national-historic-cheesemaking-center-monroe-train-depot


## Colours (photos, 24 Nov 2026)
railpictures.net (Greg Mross) colour photo before the 1993 move: pale yellow body #D2BC82, maroon-brown trim and wainscot #6E4040, green shingles #4F5C4C, red brick chimney. This was a later repaint; the Milwaukee Road standard was light gray with dark gray trim (the builder default).
Photos: RSW/reference/Station photos web/Monroe/ (index.csv there lists the source of each).

## Colours and details from Tom's photo (15 Dec 2026)
Colour slide, winter, late 1960s (MILW caboose, 1960s cars): `reference/Station photos web/Monroe/08 Monroe depot winter late 1960s (Tom).png`.
- Milwaukee Road era colours (white-balanced on the snow): light tan body #BCA48F, dark maroon-brown trim, brackets and board wainscot #5E4A48, dark gray shingles #4F5058, red brick chimney. These replace the 1989 repaint colours above. The model now uses them.
- Seen in the photo: deep curved brackets under the flared eaves all round, the gabled wall dormer sided like the walls, one big brick chimney at the roof peak, MONROE board under the eave on the track side, a bench on the platform, and a separate gabled building with its own chimney joined by a low canopy to the west (probably the baggage/freight house - not modelled yet, TDQ).
- Rooms (shared-builder interior): women's waiting 0-19.5 ft, office with the octagonal bay 19.5-30.5 ft, general waiting 30.5-50.5 ft, baggage 50.5-62.5 ft (the sheet gives the office 11 ft and baggage 12 ft; the split of the waiting rooms is ESTIMATE).
- Now HAND-BUILT: in CUSTOM in `_common/generator/make_depots.py`, so the generator leaves it alone.

## Where it is now (Tom, 15 Dec 2026)
Tom: the depot was moved to the place in this map link: https://maps.apple/p/DqAz3f909k.oE6 (Claude could not open Apple Maps links). This agrees with the 1993 move by Historic Monroe to 21st St and WI 69, where it is the National Historic Cheesemaking Center. Still stands: yes (moved).

## Rev 3 (16 Dec 2026) - hand-built details from Tom's photo
- Gabled wall dormer (10 ft wide, sided, pair of windows) over the octagonal office bay, rising above the flared eave.
- Deep curved brackets under the eaves every ~6 ft on both long sides and the ends (trim colour), as in the photo.
- One big brick chimney (about 4 x 2.5 ft) standing well above the peak.
- The separate gabled building (32 x 20 ft, ridge along the track, its own chimney, freight door on the track side) joined to the depot by a low flat canopy - probably the baggage / freight house.
- The sheet's openings are mirrored end for end so the model matches the photo (separate building at the left end seen from the track, dormer left of centre, chimney right of it). Which way the 1888 sheet was drawn is not known.
- ESTIMATE: every size above (scaled from the photo), the separate building's use and openings, the canopy.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
