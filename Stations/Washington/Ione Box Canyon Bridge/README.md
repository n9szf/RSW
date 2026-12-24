# Pend Oreille River bridge at Box Canyon, near Ione, Wash.
Milwaukee Road (ex Idaho & Washington Northern) Metaline Falls branch. Rib Side Works, Dec 2026.
NRHP 82004270. **Still standing and in use** (Pend Oreille Valley Railroad). Never electrified.

## What it is
- Riveted steel **deck** trusses about 140 ft above the 1910 river, about 2 miles north of Ione, just upstream of Box Canyon Dam (48.7799 N, 117.4100 W).
- West (Ione, Highway 31) bank: 145 ft shore span, an anchor arm whose bottom chord rises from the pier and closes to a point at the abutment.
- Over the gorge: 280 ft Pratt channel span, 10 panels of 28 ft, 50 ft deep, trusses 22 ft apart.
- East bank: an 80 ft deck plate girder resting on the channel-span end, up to the cliff top, then a short timber approach. About 500 ft overall.
- Erected 10 July to about 1 Oct 1910 by cantilevering the channel span out from the west bank, with 600 tons of rails on the shore span as counterweight. Both spans share one shoe on the bank pier. Steel by Pennsylvania Steel Co., erected by McCreary & Willard, Spokane. Milwaukee Road 1916-1979; Port of Pend Oreille since 1979.
- Box Canyon Dam (1955) raised the water, so today the lower piers are under the pool.

## Sources (copies and links in Reference/, see Reference/Sources.txt)
- Railway Age Gazette, 18 Nov 1910, pp. 960-961 (printed spans, depth, truss spacing, shore panels 4 x 28 ft 3 in + 32 ft).
- Engineering News, 12 Jan 1911, p. 46 (erection).
- HAER / Washington bridge inventory form, L. Soderberg 1979 (NRHP file).
- Photos: R. Ashworth 2009 and B. Brooks 2016 (Wikimedia Commons, free licences); M. Farnsworth 2016 (railpictures.net 584712, reference only).
- Google Earth views (2026) for the layout. MPL has no photos or drawings of this bridge.

## Known vs estimated
- Printed: spans 145 / 280 / 80 ft, channel depth 50 ft, truss centres 22 ft, shore panel lengths, rail ~140 ft up.
- From photos: panel counts, web layout, mid-height struts in channel panels 3, 5, 6, 8, shore depths 50/41/33/27/19/0 ft (+/- 2 ft), floorbeams on top of the chords, double floorbeam at the pier, pier shapes.
- Estimated: which shore panel is the 32 ft one (taken next to the pier), floorbeam 7 ft and stringer 5.5 ft deep, girder 8 ft deep, pier sizes and rock levels, member sizes, 1916 paint (black; today dark red-brown).

## Files
- OpenSCAD/Box_Canyon_Bridge.scad: stand-alone model and kit file for every scale (SCALE 87 / 48 / 29, PART, ERA "1916" or "today").
- OpenSCAD/make_kit.py + "Make Box Canyon kit STLs.bat": export all kit STLs into STL/<scale>.
- STL/HO, STL/O, STL/G: kit parts (already exported).
- Blender/render_box_canyon_bridge.py + "Render Box Canyon bridge.bat": 4 review stills into Renders/.
- Notes/Building_Instructions.md.

## Model size
| Scale | Overall length | Channel truss | Rail above 1910 river |
|---|---|---|---|
| HO 1:87 | 1.88 m | 984 x 183 mm | 490 mm |
| O 1:48 | 3.41 m | 1.78 m x 332 mm | 889 mm |
| G 1:29 | 5.64 m | 2.94 m x 550 mm | 1.47 m |
On a layout the bridge can be built over a lower gorge: shorten the piers (ROCK_P, ROCK_E in the .scad) and the scenery, not the trusses.
