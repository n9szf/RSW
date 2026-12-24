# Chicago, Illinois - Chicago Union Station (1925), north end: the Milwaukee Road's tracks, train sheds and concourse

**HAND-BUILT** - not made by the generator. Station thread **ST-01** (started 7 Dec 2026, model 23 Dec 2026). Handoff: claude/Handoff - ST-01 Chicago Union Station.md.

Chicago was the Milwaukee Road's main passenger terminal. From 16 May 1925 its trains used the north end of the new Chicago Union Station: ten stub tracks running north from the concourse at Adams Street. The Milwaukee was one of the station's owners (with the Burlington and the Pennsylvania), and its general offices were in the Union Station building.

## Era and scope chosen (Tom, 7 Dec 2026)
- Only the part the Milwaukee Road used: the north tracks, platforms, train sheds and the concourse building's north side.
- As opened in 1925, before the Daily News Building (1929) went over the north end of the north platforms.

## Sources (company first)
- Milwaukee Road Magazine Jun 1925 pp 3-6 "The New Union Station in Chicago" (ten north tracks for this company's trains, longest platform 1,360 ft, room-size table); May-Jun 1969 (concourse demolished from 14 May 1969); Mar 1956 (information booth).
- Railway Age 4 Jul 1925, W. S. Lacher, "Noteworthy Passenger Terminal Completed at Chicago" - text, north-end map (p8), station level plan (p10), E-W section (p13), typical train shed cross section (p18).
- Railway Signaling Mar 1925, T. Holt, "Interlockings of New Chicago Station" - track and signal plans.
- Architectural Forum Feb 1926, A. Shaw - plans (basement plan shows the baggage ramps), concourse photos.
- HABS IL-1249 (2018). 2012 CUS Master Plan. Library of Congress, Jack Delano photos, Jan-Feb 1943.
- PDFs: `R:\Research Library\RSW\Stations\Illinois\Chicago Union Station\Sources (public)\`. Key pages as pictures: `RSW\reference\Stations\Illinois\Chicago Union Station\`.
- Chicago History Museum (GAPW drawings, accession 1985.130): asked 7 Dec 2026, no answer yet.

## Model (OpenSCAD) - FIRST SHAPE (SCALE 87 default)
`OpenSCAD/Chicago_Union_Station_North.scad`
- 10 tracks, 5 passenger platforms (13'9-1/2" wide, 7-3/4" above rail, ramps up 7.12% to the concourse floor) and 4 baggage platforms between them (10'7" wide, 1'8" high, ramps down 6.75% to the basement baggage room).
- Train sheds from the p18 section: one bay per platform pair, 44'9" (column to column), columns 41'8" apart on the passenger platform centre lines, flat arch girders 17 ft clear above rail, a pointed (heart-truss) monitor over each passenger platform with glass-tile sides and a ridge cap, a 3'8" smoke slot over every track, a gable skylight over each baggage platform. Sheds stop at the street viaducts (Adams, Monroe, Madison, Washington - places ESTIMATE).
- Concourse building north part: 245 ft wide, 84 ft nave with a barrel vault (crown 90 ft above the floor) and 68 ft side aisles, tall arched windows to the sheds, gates to the platform ramps, baggage ramp openings. Interior: floor and columns at 34 ft bays.
- Switches: ROOF = false to look in; INTERIOR; SHED_TO = x in feet where the drawing stops (for short test pieces).
- Not modelled yet: the head house west of Canal St, the North Tower and interlocking, the freight transfer tracks, the mail building, track ladders north of Washington St, the Daily News Building (1929, later era).

## Open questions (TDQs to file)
- Shed bay: Railway Age text prints 49'9" column to column; the p18 drawing gives 44'9" (used).
- Baggage-platform track centres: text 21'3", drawing 21'6" (used).
- Monitor height: the p18 dimension reads 28'0" (could be 23'0") to the top of the truss, plus a 2'0" ridge (28 used).
- Viaduct places, platform lengths (only the longest, 1,360 ft, is known), shed ends, concourse windows and roof details.

## Renders
Not yet. Cloud test views (OpenSCAD) in `Notes\`. Next: aurora render queue (stills, GLBs).
