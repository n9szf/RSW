# Puyallup River bridge FF-276 and trestles FF-276B (Milwaukee Road), Tacoma, Wash.

The Chicago, Milwaukee & Puget Sound main line came into Tacoma from the Puyallup valley across the tideflats, crossing the Puyallup River just upstream of today's East 11th Street / Eells Street area on bridge **FF-276**, with long timber trestles (**FF-276B**) on both sides and over the Northern Pacific and O-W.R.&N. tracks. On **18 December 1917** a flood carried the **150 ft through truss** span into the river; the Milwaukee photographed the damage on 19 and 23 December. The crossing is still in use by Tacoma Rail ("Old Milwaukee Road Bridge", 47.2419 N, 122.4031 W): today it is a steel through truss and deck girder spans with a timber trestle at the north-east end (Google Earth, viewed on Shops 9 Dec 2026). Folder made 9 Dec 2026 (item 3 of the fourth Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| 150 ft covered Howe through truss + framed tower bents + framed-bent trestle (1909-1917) | First shape | Span length and through-truss type from the MPL 1917 captions; covered housing and framed bents read from the flood photos; truss proportions and housing taken from the Doty WH-60 model (Milwaukee standard covered Howe, 150 ft); heights estimated |

- `OpenSCAD/Puyallup_River_Bridge.scad`: stand-alone kit file (no includes), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `ERA` = "covered" (default) or "open". `N_APPROACH` = trestle spans each end. Print pieces through PART (see the header and the instructions).
- `OpenSCAD/make_kit.py` + `Make Puyallup kit STLs.bat`: export every kit piece for HO, O and G.
- `STL/HO` (24 pieces), `STL/O` (36), `STL/G` (88). Every piece fits a 256 mm bed.
- `Notes/Puyallup_River_Bridge_Building_Instructions.md`: parts list, printing, painting and assembly.
- `Notes/Puyallup_River_Bridge_review.jpg`: OpenSCAD review views.
- `Blender/render_puyallup.py` + `Render Puyallup bridge.bat` (own script). Stills go to `Renders/`.
- `Reference/`: the four MPL 1917 photos (public domain in the US), Google Earth views of the site today.

## What the photos show
- **MPL 6882** (MRB00158_4) and **6885** (MRB00158_5), "FF276 Puyallup River at Tacoma. 150' thru truss span fell in river Dec. 18, 1917. Photo taken 12-23-17". 6885 is taken from the river: the end of the approach stands on tall framed bents (posts, sash, X bracing, cap) and the wreck of the span lies in the water beside it. A long low gable roof shows in the wreck, so the span is modelled as a covered Howe truss like the Milwaukee's other Washington timber spans (Doty WH-60, Chehalis FF-682, North Bend FF-822). 6882 shows the river with the tall bents on the right and another railroad's steel bridges beyond.
- **MPL 6874** (MRB00158_1), "FF276B Puyallup Riv. Xing, looking east, taken Dec. 19 1917, water about 4 ft below high water mark": from the broken end of the deck (ties, guard timbers, rails) across the gap to the wrecked bent and a long framed trestle beyond.
- **MPL 6883** (MRB00158_2), "FF276B N.P. & O-W.R&N. Xing, looking N.W.": a very long framed trestle over the flooded yard, with a short steel Warren through truss where it crosses the other railroads' tracks (not modelled yet).
- MRB00158_3 is not online.

## Estimates in the model (to check)
- Covered housing: read from one blurred wreck photo. If a pre-1917 photo shows an open truss, use `ERA="open"`.
- Truss: 10 panels of 15 ft, 26.5 ft deep, truss centres 18.5 ft, vertical end posts, member sizes and rods as the Doty model. Housing 22 ft wide, eave 27.5 ft, portal 12 x 21.5 ft.
- Rail 24 ft above low water (photo proportions; kept at 24 ft so the G bents fit the bed).
- Framed bents: 5 posts 12 x 12, outer posts battered 1:6, sill on pile stubs 2 ft above low water, sash at mid height, X bracing in each tier; 14 ft spans. Truss ends on towers of two wide bents 6 ft apart.
- Length of the trestles: the photos show them running hundreds of feet; the model shows only N_APPROACH spans each end.
- The replacement after 1917 (the present steel spans?) and the date the trestles were filled or rebuilt are not known.

## Sources
- Milwaukee Public Library, Milwaukee Road Photograph Collection (MRAC 19), "Flood at Puyallup River Bridge", 1917, structures FF276 / FF276B, Tacoma: items 6874 (MRB00158_1), 6883 (MRB00158_2), 6882 (MRB00158_4), 6885 (MRB00158_5). Rights: no known copyright in the US (NoC-US). https://content.mpl.org/digital/collection/MilwRoad/id/6882 (downloaded on Shops 9 Dec 2026).
- Wikipedia, "List of crossings of the Puyallup River": "Old Milwaukee Road Bridge (above Eells St Bridge)", Tacoma Rail, 47.2419 N 122.4031 W; cites Bridgehunter 47982. https://en.wikipedia.org/wiki/List_of_crossings_of_the_Puyallup_River
- HistoryLink 10999, "Milwaukee Road's S-Turn Trestle (Tacoma)" (J. Caldbick, 2015): the 1,500 ft timber trestle across the filled tideflats to the Tacoma depot (another trestle, west of the river). https://www.historylink.org/file/10999
- Google Earth, viewed on Shops 9 Dec 2026 (Reference/).
- Flickr searched 9 Dec 2026: only a present-day cab view of the steel truss (benagain_photo 21664989328, reference not kept).

## Leads
- Bridgehunter 47982 and the Tacoma Rail / City of Tacoma bridge records for the present spans and their dates.
- MPL valuation records or ICC valuation for FF-276 (1917-1920, after the rebuild).
- MRB00158_3 (not online) and the MPL drawings index for FF-276.
- The N.P. & O-W.R.&N. crossing span (Warren through truss) in 6883 could be a second model.
