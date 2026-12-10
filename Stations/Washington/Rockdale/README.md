# Rockdale, Wash. - Milwaukee Road camp and section buildings (west portal of the Snoqualmie Tunnel)

Rockdale was the camp and station at the west portal of the Snoqualmie Tunnel, which the Chicago, Milwaukee & Puget Sound (Milwaukee Road) built from 1912 to 1914. The tunnel opened on 24 Jan 1915. The post office ran from 1912 to 1915. About 2,500 men worked on the tunnel from both ends. Folder made 9 Dec 2026 (item 8 of Candidate_Structures_4.md). It goes with the Snoqualmie Tunnel West Portal model.

## What the model is
One OpenSCAD file draws five camp buildings, as they stand in the one known photo of Rockdale (about 1913):

| Building | What it is | Interior (ESTIMATE) |
|---|---|---|
| Long bunk house | Two storeys, 96 x 30 ft, with a covered gallery along the front on posts | Kitchen and mess hall below; dormitory with double bunks and two stoves upstairs |
| Gable-front bunk house | Two storeys, 24 x 44 ft, gable to the front, porch. Three stand in a row in the photo, so print three | Foreman's room and bunk room below; dormitory upstairs |
| Compressor house | Long, low boiler and air-compressor house for the tunnel drills, 140 x 44 ft, roof monitor, 80 ft guyed stack, and a 30 ft coal annex at the stack end | Three brick-set boilers, two steam air compressors with receivers, a generator set, a switchboard, drill-steel racks; coal pile in the annex |
| Tool shed | Small gable shed, 16 x 22 ft, light (whitewashed) in the photo. Fitted out as the section tool house | Workbench, tool board, push car, barrels |
| Tank house | Enclosed water tank tower up the line, 20 x 20 ft, hip roof | Pump below; wood tank on a deck at 14 ft |

BLDG = "scene" places them all roughly as in the photo, for renders only. The bunk houses stand on stilts on a hillside that rises 0.4 ft per ft behind the camp (HILL() in the scad file, an estimate); the render draws the same slope.

**Every size is an estimate.** No drawing or plan of any Rockdale building was found. All the sizes are scaled from one photo, taking a door as 7 ft and a storey as about 10 ft. The interiors follow the usual practice for a construction camp.

## Sources
- **Photo WWAMP1984**, "Rockdale CM&PS Ry", about 1912-14. It is in the Cascade Rail Foundation's Walt Ainsworth collection at the PNR Archive, and milwelectric.org also has a copy. It is the only picture of the buildings. It shows the bunk-house row on the hillside (one long building with a gallery, then three gable-front buildings joined by walkways), the long low compressor house with a tall stack in front, a small light-coloured gable shed, a tank house up the line, narrow-gauge spoil tracks, and the highline trestle. The milwelectric caption says the boiler house supplied electricity, steam heat and hot water for the housing, and power for the Ingersoll drills. It also says the Rockdale depot stood beyond the water tank.
- **PNR Archive Plat011899 and Plat011900**: the 1918 station map, Line Segment 397, scale 1 in = 100 ft. This is a BN-era copy with notes up to 1964. It shows an oil tank (retired in place), a transformer, a steam-pipe line, a 103 ft turntable at station 13+66 (retired 1964), the original highline connection to the "PORTAL", and the Continental Telegraph Co. pole line. **No buildings are drawn on it.**
- **Searched with nothing found:** MPL CONTENTdm has no Rockdale item (searched 9 Dec 2026; "Rockdale" finds Wisconsin items only). Flickr has no railroad-era photo of a Rockdale depot or section house. Blair Kooistra's Jan 1978 photo and The Weed Route's Aug 1980 photos show the portal, a semaphore, a YARD LIMIT sign and catenary poles, but no buildings, so the camp was gone by then.
- **Google Earth** (Jul 2026 imagery): the yard flat west of the portal is open ground on the Iron Horse Trail, about 47.395 N, 121.446 W.
- Reference/ holds all of these, with Flickr_list.txt and _download_log.txt. The photos belong to other people: keep them for reference only and do not republish them.

## Files
- OpenSCAD / Rockdale_Camp.scad: the master model, which stands alone (no includes). Set SCALE to 87 for HO (the default), 48 for O or 29 for G, and BLDG to pick the building. PART "all" draws it assembled and in colour; the kit parts are listed in the file header. INTERIOR = 1 draws the interior. CUT = 1 takes the roof off, CUT = 2 cuts the walls 7 ft above the top floor, and CUT = 3 cuts them 7.5 ft above the ground floor with the upper floor taken out.
- OpenSCAD / Kit / Rockdale_Camp_G.scad, _O.scad, _HO.scad: copies of the master with SCALE preset. Remake them, and any missing STLs, with `python3 make_kit.py --stl`.
- STL / G, O, HO: one STL per building and part, named Rockdale_<building>_<scale>_<part>.stl. Each STL holds all the pieces of its part, laid side by side, and every piece fits a 240 mm bed. 54 STLs per scale.
- Notes / Building_Instructions.md: the build guide for all three scales. Notes / Rockdale_Camp_review.jpg: OpenSCAD views, including the cutaways.
- Blender: RSW / Blender / render_rockdale.py and "Render Rockdale.bat". The pictures go to RSW / Blender / Renders / Rockdale. SHOTS=scene,bunk_long,... picks builds.

## Model sizes (length x width x height, mm)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Long bunk house | 1009 x 315 x 307 | 610 x 190 x 185 | 336 x 105 x 102 |
| Gable-front bunk house (each) | 462 x 252 x 310 | 279 x 152 x 187 | 154 x 84 x 103 |
| Compressor house (without annex) | 1471 x 462 x 250 | 889 x 279 x 151 | 490 x 154 x 83 |
| Coal annex | 315 x 462 x 144 | 190 x 279 x 87 | 105 x 154 x 48 |
| Stack (height) | 841 | 508 | 280 |
| Tool shed | 231 x 168 x 163 | 140 x 102 x 98 | 77 x 56 x 54 |
| Tank house | 210 x 210 x 401 | 127 x 127 x 243 | 70 x 70 x 134 |

The whole camp is large: in HO it needs about 600 x 250 mm of layout. In G, the compressor house alone is 1.5 m long.

## Estimates in the model (to check)
- Every length, width, height and roof pitch, and every window and door. Only the window rows on the camera sides show in the photo; the back walls are guessed.
- The gallery and porch depths (8 and 6 ft), and the floors at 3 ft above grade on posts. The photo shows the bunk houses on stilts on a steep slope, but the model stands on flat ground.
- The compressor house: its 140 ft length is scaled from the photo, where it is foreshortened, so it may be shorter. The roof monitor, the stack height (80 ft), the stack's place at the coal end, and the annex size are also estimates.
- Colours: weathered unpainted board walls, tar-paper roofs, and a whitewashed shed (the photo is black and white).
- Every interior.
- The date: the photo is undated (construction, about 1912-14). How long the camp stood after 1915 is unknown. The section crew probably kept the shed and the tank house.

## Not modelled (possible follow-ups)
- The 103 ft turntable at 13+66 (on the 1918 map, retired 1964).
- The Rockdale depot, which stood beyond the water tank and was not seen in any photo.
- The narrow-gauge spoil line and the highline trestle.
