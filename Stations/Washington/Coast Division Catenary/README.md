# Coast Division catenary poles and feeder (typical set) - Milwaukee Road, Washington

Item 2 of Tom's list of 15 Washington structures. Folder made 8 Dec 2026. This is a **typical** set for the Othello - Tacoma electrification (3000 V DC, 1919-20 to 1972), not one surveyed location. It goes beside any Washington scene: South Cle Elum, Hyak, Kittitas and the rest.

## What is in the set
| Piece | What it is | Basis |
|---|---|---|
| Bracket pole | Cedar pole with a steel mast arm near the top, held by a tie rod from the pole top. The messenger hangs from the arm end on a string of disc insulators | ERJ 1914 (single-pole bracket construction on single track). The 1979 East Kittitas photo shows the arm near the top and the tie rod |
| Feeder crossarm | Four-pin wood crossarm a few feet below the arm, carrying the 500 MCM feeder (two 700 MCM cables on heavy grades) | Marston & Curtis 1915 (four-pin crossarm on the trolley pole). The 1979 photo shows the crossarm below the arm |
| Supplementary negative | 4/0 copper on a pole-top pin, tapped to the rail every 4,000 ft | Marston & Curtis 1915 |
| Catenary | One steel messenger and two 4/0 grooved copper contact wires 24 ft above the rail, with hangers every 15 ft on each wire (staggered) | Marston & Curtis 1915, ERJ 1914, NRHP MPD |
| Feed tap | Feeder to messenger every 1,000 ft | Marston & Curtis 1915 |
| Cross span | Two 45 ft poles, a span wire and messenger drops over two tracks. The passing track has one contact wire | ERJ 1914, Marston & Curtis 1915 |
| Anchor pole | Dead-end pole with a back guy and an anchor, at least one every mile | Marston & Curtis 1915 |
| 1937 stub | Creosoted pine stub bolted beside a rotted cedar butt | Sol survey (c.1973). Dark stubs show in the 1979 photo |

## Files
- `OpenSCAD/Coast_Division_Catenary.scad`: one stand-alone file (no include, no BOSL2). `SCALE` 29 = G, 48 = O, 87 = HO. `PART` = `all` (review scene), `wires`, or a print piece: `pole`, `spanpole`, `bracket`, `crossarm`, `base`, `stub`, `anchor`, `gauge`. Also `HALF` (G poles and gauge), `STUB`, `FEEDERS`. Colours go through PAINTS/paint() like the other RSW station files.
- `STL/HO/`: HO print pieces (checked 8 Dec 2026).
- `Notes/Catenary_Building_Instructions.md`: build guide for G, O and HO.
- `Notes/Coast_Catenary_review.jpg`: low-resolution test renders and an OpenSCAD close-up.
- Renders: `RSW/Blender/render_coast_catenary.py` + `RSW/Blender/Render Coast Catenary.bat` (its own script; it does not touch render_cle_elum.py). Output goes to `RSW/Blender/Renders/Coast Division Catenary`.

## Estimates in the model (to check)
Every size below is an estimate until a Milwaukee Road overhead standard drawing turns up: pole length (42 ft bracket, 45 ft span, set 6 ft), pole diameters (13 in at grade, 8 1/2 in at the top), pole 11 ft from track centre, mast arm 3 in pipe 12 1/2 ft long at 30 ft, tie rod from 34 ft, four 7 in suspension discs, crossarm 3 1/2 x 4 1/2 in x 8 ft at 27 ft, pin places, contact wires 5 in apart, stagger 9 in, span wire at 32 ft, track centres 13 ft, stub size and colours. Pole spacing is 150 ft. railvids.ca gives 130 ft as the Milwaukee/GN standard.

## Sources
- R. Marston & C. Curtis, "Transmission and Contact Systems" (CM&StP), Nov 1915: https://www.milwaukeeroadarchives.com/Electrification/1915%20November,%20Transmission%20and%20Contact%20Systems%20Marston%20Curtis.pdf
- Electric Railway Journal, "The C.M.&St.P. Electrification", 21 Nov 1914: https://milwaukeeroadarchives.com/Electrification/1914%2021%2011%20The%20CM&StP%20Electrification%20Elec%20Ry%20J.pdf
- J.B. Cox, "Contact System of the Butte, Anaconda & Pacific", GE Review Aug 1915 (the Milwaukee copied the BA&P overhead, except for the double contact wire).
- NRHP Multiple Property Documentation, "Historic Resources of the Milwaukee Road in Washington, 1909-1945" (contact wire 24 ft above the rail).
- Trains.com forum, "Differences between the Milwaukee Road's two electrified divisions" (Doris - Kittitas feeders: two 700 MCM cables).
- railvids.ca, "Catenary for steam railroad electrification" (Milwaukee modelling notes: 130 ft spacing, loop hangers, rusty brown finish): http://www.railvids.ca/MilwRd/models/cat.htm
- northeast.railfan.net MILWdata5 (Sol survey: 1937 creosoted pine stubs, cedar poles).
- Photo: Blair Kooistra, "January 12, 1979, looking up the ramp at East Kittitas", Flickr: https://www.flickr.com/photos/120320833@N02/34320708552/ (also his "Train #200, Boylston", 12 Sep 1979).

## Leads not yet followed
- The milwaukeeroadarchives.com links to "Line Construction on the CM&StP Electrification" (ERJ 15 May 1915), "Poles for the CM&StP Electrification" (ERJ 1 Aug 1914), "Pole Lines of the CM&StP" (Electrical Review 30 Sep 1916), "Western Red Cedar Poles" (1917) and E.S. Johnson, "Electrification of the Coast and Cascade Divisions" (GE Review Apr 1920) all return 404 on the site itself (checked 8 Dec 2026). These would settle the pole and bracket sizes. They may be in Google Books or HathiTrust.
- MPL digital collection (searched through Shops 8 Dec 2026): no overhead or catenary drawings in the Milwaukee Road collection. It does hold "Cle Elum Electrification Substation" photos (MilwRoad items 8808 and 7533), which show the pole line beside Substation 24.
- Google Earth: nothing of the overhead survives on the Palouse to Cascades Trail except some catenary supports on the west-slope trestles. These are worth a look for the trestle bracket variant.
