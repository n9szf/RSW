# Tacoma, Wash. - Milwaukee Road passenger depot, 25th and "A" Street (1916)

Rib Side Works, 9 Dec 2026. First-shape model and HO / O / G kits. Item 7 on `../../Candidate_Structures_2.md`.

## What it was
The Tacoma Eastern Railroad's Tacoma passenger station at South 25th and A Street, bought by the Milwaukee Road in 1910. The *Olympian* and *Columbian* left from here when through service began on 29 May 1911, and it stayed the Milwaukee's Tacoma passenger station until the new brick station at East 11th and Milwaukee Way opened on 20 April 1954. The building is gone; the site is beside the rail line below the I-705 ramps (Google Earth, Sep 2025 imagery, in Reference/).

## Sources
- MPL MilwRoad 9482, ICC valuation photo, Washington Section 5A, 1916: "South Side View", "C.M.&St.P.Ry. DEPOT 25th & A St. TACOMA WASH." The only depot photo in the 54-photo Tacoma set (item 9536). Copy in Reference/ for reference only (MPL says no known US copyright; do not republish without checking with MPL).
- HistoryLink essay 10999 (1911 opening, 1910 purchase, 1954 replacement).
- Wikipedia, "Tacoma station (Milwaukee Road)" (the 1954 station; predecessor at S 25th and A, 1.7 mi away).
- Not used: MPL 7132 "Ticket Office Tacoma" ca. 1913 is a counter interior, probably a city ticket office. MPL 7102 (1948) shows a brick building with steel umbrella sheds - not this depot; which Tacoma station it shows is an open question.
- Searched with nothing found: Flickr ("milwaukee depot tacoma", "tacoma eastern depot"). Tacoma Public Library Northwest Room has a human-check page the browser cannot pass; worth a look by hand (search "Milwaukee depot 25th").

## What is known and what is estimated
Known from the photo: long 1 1/2-storey wood building, ridge along the track, one big hipped roof that carries on over a covered platform on square posts with knee braces, five gabled dormers with paired sash on the track side (east one wider), brick chimney near the east end behind the ridge, shingled walls over a drop-siding wainscot, white trim and casings, tall 1-over-1 sash, three track-side doors (steps at the east one), wide plank platform.

Estimated (flagged in the .scad header): 90 x 30 ft size (from window and door sizes; the west end is cut off the print, so the building is taken as symmetric about the middle dormer), heights (plate 10.5 ft, ridge 25 ft), veranda 8 ft deep with posts every 11 ft, the west hip, the whole town side, both end walls, town-side dormers, the TACOMA name boards, chimney size, and all colours (the 1916 photo is black and white: modelled as dark brown-olive body, cream trim, dark shingle roof).

## Files
- `OpenSCAD/Tacoma_Passenger_Depot.scad` - the model (stand-alone, no includes). SCALE 29/48/87, PART "all" or a kit part, SECTION, BED, PAINT.
- `OpenSCAD/Kit/Tacoma_Passenger_Depot_G.scad`, `_O.scad`, `_HO.scad` - the same file preset for each scale.
- `STL/G`, `STL/O`, `STL/HO` - every kit part, pieces side by side.
- `Notes/Building_Instructions.md`, `Notes/Tacoma_Depot_review.jpg` (1916 photo beside the model).
- `Blender/render_tacoma_depot.py` + `Render Tacoma depot.bat` - five 1920x1080 stills to `Renders/`.

## Open questions
1. Real length and depth (a valuation plan or an MPL drawing of the Tacoma depot would settle it; worth a row on the Greg request queue).
2. Town (north) side and both ends: no photo found.
3. Colours in 1916 and later; was it repainted in Milwaukee colours?
4. Did the depot change between 1916 and 1954 (MPL 7102, 1948, shows a brick building with umbrella sheds)?
