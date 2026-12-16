# Boylston, Wash. - Milwaukee Road depot and tunnel No. 45 (Johnson Creek tunnel)

Boylston was the summit station on the Saddle Mountains (Boylston Hill), between Kittitas and the Columbia River at Beverly, on the Coast Division electrification (Othello - Tacoma). The 2.2 % grade climbed from the Kittitas Valley to tunnel No. 45, 1,973 ft long, which the railroad also called the Johnson Creek tunnel. A small agent's depot, a siding and section houses stood just west of the tunnel. The depot was gone by 1979; the line was abandoned in 1980. Today it is the Palouse to Cascades State Park Trail inside the Yakima Training Center. The tunnel is closed (rock falls) with a bypass round it, but both portals still stand. Folder made 9 Dec 2026 (item 14 of Candidate_Structures_3.md).

Note: Candidate_Structures_3.md called the tunnel "No. 46". The number cast in the portal is 45; No. 46 is the first Thorp tunnel.

## What the models are
| Model | Status | Basis |
|---|---|---|
| Boylston depot | Kit parts for G, O and HO | Two photos (1961, 1966); no drawing found |
| Tunnel No. 45 portal | Kit parts for G, O and HO | Close-up and cut photos (2010s), 1971-79 railroad photos, Google Earth 2023 |

## Files
- OpenSCAD / Boylston_Depot.scad: master depot model, uses Stations / _common / rsw_depot.scad. SCALE 87 (default), 48, 29. ERA 2 (default) = cream as photographed 1961-66; ERA 1 = Milwaukee standard gray. PART "all" draws it assembled.
- OpenSCAD / Boylston_Tunnel45_Portal.scad: master portal (stand-alone). SITE = true adds the rock cut for renders. FORM = false drops the board-form lines for a quick coloured preview.
- OpenSCAD / Kit / *_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in). Remake them after any change with make_kit.py.
- OpenSCAD / make_kit.py: rebuilds the kit files and every STL (`python3 make_kit.py <Boylston folder>`).
- STL / G, O, HO: one STL per kit part.
- Notes / Building_Instructions.md and Notes / Boylston_review.jpg (OpenSCAD views).
- Reference: Google Earth 13 Sep 2023 views. The photos are in RSW / reference / Stations / Boylston (Sources.txt lists them); they are other people's photos, for reference only.
- Blender: RSW / Blender / render_boylston.py and "Render Boylston.bat" (own script). Pictures go to RSW / Blender / Renders / Boylston.

## Known
- Depot (PNR Archive WWA-0372, May 1961, from the Olympian Hiawatha; Pat Chester 13 Jan 1966 on milwelectric.org): one-storey wood gable depot; BOYLSTON boards on both end walls; two tall two-over-two windows in each end; shingled gables; lap siding to the plate over a vertical-board skirt; knee brackets under the eaves; two brick chimneys near the ridge; a squared operator's bay with corner posts at the WEST end of the track side, a door just east of it; fenced yard round the east end (the agent lived here). Track on the north side.
- Depot site: gone by 12 Sep 1979 (Leachman: the trees mark the former location). The trees burned in 2014. Google Earth 2023 shows only the grade and the siding bed.
- Portal (Flickr Jordan P 340 "Tunnel 45"; Nicholas D Thomas): plain poured-concrete headwall with board-form lines, no pilasters or wing walls; raised arch ring; drip course a few feet above the crown; cap band with "C. M. & P. S." cut in; "45" cut in to the right of the arch. It fills the end of a near-vertical columnar-basalt cut.
- MPL: nothing is filed under Boylston, Johnson Creek or tunnel 45 (searched 9 Dec 2026).

## Estimates (to check)
- Depot: 24 x 40 ft body (the length is the weakest number), floor 1.5 ft, plate 12 ft above the floor, 7 in 12 roof, 3 ft eaves, 2.5 ft rakes, every opening place (about +-2 ft), bay 8 x 3 ft, chimney places, platform, all colours.
- Portal: opening 16 x 22 ft (springline 14 ft), headwall 32 x 29.25 ft, 2.5 ft thick, drip course at 25 ft, cap 3.75 ft, letter sizes and places, cut width 34 ft; both portals taken as alike.

## Sources
- Pacific Northwest Railroad Archive (Cascade Rail Foundation, Ainsworth collection): "The Boylston, Washington Milwaukee Road depot in 1961" (WWA-0372); Boylston tunnel westbound c1971; eastbound freight at Boylston (WWA-0365).
- Cascade Rail Foundation, "Palouse to Cascades Trail Virtual Tour - Boylston", milwelectric.org/?p=1384 (Pat Chester 1966; Rob Leachman 1979).
- Flickr: Jordan P 340 "Tunnel 45" and "Boylston"; Nicholas D Thomas "the closed Boylston Tunnel"; Blair Kooistra "Train #200, Boylston" and "Boylston Sunset"; Center for Railroad Photography & Art (Bjorklund) Boylston 1978/1979.
- Wikipedia, "Palouse to Cascades State Park Trail" (tunnel numbers 45-50); geocaching GCR2V8 "Boylston Tunnel (Tunnel 45)"; trailchick.com and washingtongravelriding.home.blog trip reports.

## Interior (backfill 15 Dec 2026)
INTERIOR = true (default) in OpenSCAD/Boylston_Depot.scad draws a wood floor, plaster partitions and the shared builder's fittings: agent's office with the bay at the west end 0-12 ft (desk, ticket counter and case, safe), waiting room 12-25 ft (benches, stove), agent's living quarters 25-40 ft. All ESTIMATE - no plan found. DEPOT_ROOF = false takes the roof off to look in. Kit parts are unchanged. GLB remade in aurora job nightly_buildings_1215.
