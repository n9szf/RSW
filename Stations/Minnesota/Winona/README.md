# Winona, Minn. passenger station (1888)

Milwaukee Road station. Folder made 11 Dec 2026 by the nightly buildings task.
**Evidence: National Register sizes and photographs of 1921 to 2018; heights by eye.**

**HAND-BUILT** on the shared builder (Stations / _common / rsw_depot.scad); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Redrawn 23 Dec 2026
Rev 2: redrawn, as it stood about 1921.
- Sizes from the National Register nomination (13000327): main building 24 x 73 ft, toilet wing 13 x 18 ft, breezeway 34 ft, baggage room 24 x 26 ft.
- Put right: the toilet wing is at the EAST end. The old model had it between the main building and the breezeway.
- Photographs (looked at on the web, not copied): valuation sheet of 20 May 1921 (MPL MilwRoad 7402), Ritzman 1951, Great American Stations 2012, Andy Tucker (Flickr) and others.
- They show: "1 story & attic" (so the walls are lower than the 21 ft of the old model), a steep roof with flared eaves and clipped ends, a cross gable over the bay, small many-sided dormers, limestone corners and window frames, deep curved brackets, and a steep roof with shingled gables on the baggage room.
- By the 1921 sheet the two chimneys of the main building were already gone and the baggage room had one.
- The 1921 sheet names the company plans: 16-1159, sheets 1 to 23 ("building is reversed end for end"). Those would settle the heights.
- ESTIMATE: every height and roof slope, exact places of openings, the town side, breezeway posts, colours of 1921. The brackets are simplified. The baggage-room cupola named in the nomination does not show in 1921 and is left off.
- Where older notes below differ, this section is right. The model before this one: Notes / Winona_Depot_rev1.scad. Uses _common / depot_gables.scad (new).

## Built
1888

## Still standing?
Yes - 65 E. Mark St., Amtrak station (Empire Builder, Borealis) and CPKC offices. NRHP 13000327 (2013).

## History
The CM&StP built this red brick station in 1888 for about $15,000, to replace a small 1871 combination depot near Mark St. J. T. W. Jennings, the company architect, drew it with separate men's and women's waiting rooms either side of the ticket office, a breezeway to a brick baggage room, and a steep slate roof. The 1886 annual report already lists "Depot, Winona" at $10,716. Chimneys, dormers and the wing cupola went later; the interior was remodelled in 1961. During the Milwaukee Road's last bankruptcy it nearly came down, but the Winona Heritage Association, the Soo Line and Amtrak restored it in 1986-89. The Milwaukee Road freight house also survives.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: women's waiting room (east), ticket office, men's waiting room (west), as in the National Register nomination; furniture ESTIMATE.

## Sources
Company documents first, then government records, then web (marked).
- Annual report 1886 text: "Depot, Winona ... 10,716" (Research Library / RSW / Annual Reports / Text)
- MPL 7402 Winona depot, ICC photo 1921 (NoC-US); 8418 freight house; 8416/8417 200 x 40 freight house plan and details (Winona?)
- NRHP 13000327 nomination (npgallery) - dimensions
- Web: Wikipedia "Winona station"; Great American Stations WIN
- Photos (web, (c)): railpictures.net 740782 (2020)

## Files
- OpenSCAD / Winona_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Winona.md
- Renders and GLB: aurora job nightly_buildings_1211 (Blender / Renders / Stations / Nightly, Blender / GLB / stations).

## Estimates in the model
Every height and roof slope, exact places of openings, the town side, breezeway posts, colours of 1921.

## Next
Winona: find company plans 16-1159 (sheets 1-23) for the heights; the 8416/8417 freight-house sheets are for the freight house, not modelled yet.
