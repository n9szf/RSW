# Othello, Wash. - Milwaukee Road passenger depot and lunchroom

Division point at the east end of the Coast Division electrification (the gap from Othello east to Avery was never wired). Adams County. Folder made 8 Dec 2026 (item 11 of Tom's Washington list). The building is gone: the city timeline says no railroad structures were left by 1999, and the site beside Main Street is empty on Google Earth (Feb 2026 imagery).

## What the model is
| Model | Status | Basis |
|---|---|---|
| Passenger depot with crew lunchroom, about 1910 | First shape, kit parts for G, O and HO | 25 x 125 ft one-storey frame building (City of Othello history timeline), photos 1910, 1913, about 1958, 1976, 1977-80 |

ERA 1 = 1910-1940 (plank platform, no annex). ERA 2 = 1950-1980 (lower gabled annex on the north end, paved platform). ERA 2 is the default.

## Files
- OpenSCAD / Othello_Depot.scad: the master model, built with the shared builder Stations / _common / rsw_depot.scad. SCALE 29 G (default), 48 O, 87 HO. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Othello_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (the builder is copied in; no BOSL2). Made from the master; edit the master and remake them.
- STL / G, O, HO: one STL per kit part, every piece of the part side by side (use "split to objects" in the slicer, or set SECTION = n in the kit file for one piece). Pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: kit build guide for G, O and HO.
- Notes / Othello_Depot_review.png: four OpenSCAD views (both eras).
- Blender renders: RSW / Blender / render_othello.py and "Render Othello.bat" (own script, not render_cle_elum.py). Pictures go to RSW / Blender / Renders / Othello.

## Model sizes (body 125 x 25 ft, platform 190 x 16 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 1314 x 263 mm | 794 x 159 mm | 438 x 88 mm |
| Ridge height | 192 mm | 116 mm | 64 mm |
| Platform | 1997 x 168 mm | 1207 x 102 mm | 666 x 56 mm |
| Pieces to print | about 42 | about 24 | about 16 |

## Known (from sources)
- 25 x 125 ft; crew lunchroom (the "Beanery", earlier the "Interstate beanery") in the north half; boardwalks to the passenger platform. A 1913 excursion ate lunch in the depot beanery.
- Railroad west is compass south here; the main line runs along the track side. Othello also had a separate freight depot, so this building is the passenger depot.
- From the photos: straight gable roof with the ridge along the track, wide eaves on diagonal knee braces, bead-board wainscot with drop siding above, tall sash, brick chimneys on the ridge, a king-post stick truss in each gable with the OTHELLO name board under it, a lower gabled annex on the north end by 1976. Light body, dark trim and dark roof in 1958-1980.

## Estimates in the model (to check)
No plan has been found. The MPL digital collections have no Othello drawing (search 8 Dec 2026; they do have Kittitas).
- Wall height 12 ft, roof pitch 5.4 in 12, eave 4 ft, rake 2 ft.
- Every door and window place and size; the operator's bay (place 42 ft from the south end, 12 x 2.5 ft); room layout of the south half (baggage room at the south end, waiting rooms, office).
- Three chimneys and their places; annex 12 x 17 ft with a 10 ft wall; platform 190 x 16 ft.
- All colours. The 1976 colour slide looks tan, but the 1977-80 Flickr views look white, so the model uses a light warm grey with dark brown-grey trim. The 1910-1940 colours are unknown.

## Sources
- City of Othello history timeline: https://www.othellowa.gov/othello-history-timeline
- Cascade Rail Foundation, Othello tour (1910 Curtis view, about 1958 Ainsworth WWA-0398, 1955 aerial): https://www.milwelectric.org/palouse-to-cascades-trail-virtual-tour-day-9/
- Big Bend Railroad History: Hanford Branch (1913 crowd at the depot): http://www.bigbendrailroadhistory.com/2022/09/hanford-branch.html ; 1976 Othello View (Gary Brown, gable end): http://www.bigbendrailroadhistory.com/2022/11/1976-othello-view.html ; Two Milwaukee Photos By Asahel Curtis: http://www.bigbendrailroadhistory.com/2026/11/two-milwaukee-photos-by-asahel-curtis.html
- Flickr, brownlg34 "OTHELLO__Lineside buildings" album, e.g. OTHELLO DEPOT from the sand tower, Aug 1980: https://www.flickr.com/photos/milwest_vistas/5619345884/
- HistoryLink 22988 (Othello; depot photos 1911 and undated): https://historylink.org/file/22988
- Pacific Northwest Railroad Archive WWA-0397 "Milwaukee Road depot and icehouse at Othello" (not yet seen).

## Leads for exact sizes
- Milwaukee Road 1919 Album of Depot Plans index: look for an Othello sheet (Coast Division, 1910 or the 1920s beanery change).
- 1927 ICC valuation records and any Sanborn map of Othello.
- Pacific Northwest Railroad Archive (Ainsworth collection) WWA-0397 and other depot views.
- brownlg34's Flickr album has about 54 Othello views (1977-80) for window and door places.

---

# Othello engine terminal - roundhouse, turntable and sand tower (added 9 Dec 2026)

Item 11 of Stations/Washington/Candidate_Structures_3.md. Steam from the east and electrics from the west shared the roundhouse and shop tracks; after the 1950s it served diesels, crews changed here, and the Beverly helpers were based here. Closed 1980; only foundations were left by 2008. The Othello icehouse is a separate model (folder Icehouse).

## What the model is
| Model | Status | Basis |
|---|---|---|
| 10-stall wood roundhouse with office annex, 100 ft turntable, sand tower and dry-sand house (1950s-1980) | First shape, kit parts for G, O and HO | Photos only: 1955 aerial, 1958, 1976, 1978, 1980 |

## Files
- OpenSCAD / Othello_Roundhouse.scad: master model (shared builder Stations / _common / rsw_depot.scad). PART "all" draws everything; PART "sand" the sand tower alone; kit parts are listed in the header.
- OpenSCAD / make_roundhouse_kit.py: remakes Kit / Othello_Roundhouse_G.scad, _O.scad, _HO.scad (stand-alone) and, with the argument `stl`, all 15 STLs per scale.
- STL / G, O, HO / Othello_Roundhouse_*: one STL per kit part. Stalls 2 to 9 are the same: print the "2to9_print8" files eight times.
- Notes / Othello_Roundhouse_Building_Instructions.md and Notes / Othello_Roundhouse_review.jpg (OpenSCAD views).
- Reference / Roundhouse: screen captures of the photos and Google Earth views used, with INDEX.txt. Private reference only; the owners keep all rights.
- Blender renders: RSW / Blender / render_othello_roundhouse.py and "Render Othello roundhouse.bat". Pictures go to RSW / Blender / Renders / Othello.

## Model sizes
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| One stall, door wall to outer wall (115 ft) | 1209 mm | 730 mm | 403 mm |
| Door wall radius (62 ft) | 652 mm | 394 mm | 217 mm |
| Turntable pit across the coping | 1104 mm | 667 mm | 368 mm |
| Turntable bridge (100 ft) | 1051 mm | 635 mm | 350 mm |
| Door wall height (26 ft) | 273 mm | 165 mm | 91 mm |
| Sand bin top (about 45 ft) | 473 mm | 286 mm | 158 mm |

## Known (from photos)
- Fan-shaped roundhouse of about ten stalls on the west side of the turntable, a long shop building behind (1955 aerial, Dan Bolyard collection, milwelectric.org).
- Wood frame, drop siding painted light and weathered, tall door wall with a band of windows over the doors, swinging stall doors, small roof vents, roof falling toward the outer wall; small office annex with a big hinged door at one end (brownlg34 1976).
- Concrete pit with circle rail and a ladder recess; turntable bridge with triangulated steel side frames above the deck (Blair Kooistra 4 Sep 1978).
- Sand tower: cylindrical bin on a heavy steel portal straddling the service track, knee braces, two swinging spouts (brownlg34, unit 5604, 1976); a taller steel elevator frame beside it (PNR WWA-0398, about 1958). Plank sanding walkways on the service tracks (brownlg34 Aug 1980, taken from the sand tower).

## Estimates in the model (to check)
- Stall count (10) and angle (10 degrees); door wall 62 ft and outer wall 177 ft from the centre; wall heights 26 / 19 ft; doors 14 x 17 ft; window band 5 ft; windows, pits, vents; office annex 16 x 22 ft.
- Turntable length 100 ft, pit depth 5 ft, side frame height 7 ft, operator's cab.
- Sand bin 13 ft across and 18 ft tall, 24 ft above grade; portal columns 18 ft apart across the track; elevator 56 ft; sand house 20 x 40 ft; where the sand tower stands.
- All colours.
- The site: Google Earth (9 Dec 2026, Shops) shows the old yard between Roosevelt Ave and S Railroad Ave west of downtown, now partly a grain terminal, but the roundhouse foundations could not be picked out with confidence. Screenshots are in Reference / Roundhouse.

## Sources (roundhouse)
- Cascade Rail Foundation, Othello tour: https://www.milwelectric.org/?p=1423 (1955 aerial, about 1920 view WWAMP2455, about 1958 WWA-0398)
- Flickr, Blair Kooistra, "Roundhouse, Othello, Washington September 4, 1978": https://www.flickr.com/photos/120320833@N02/34279126352/
- Flickr, brownlg34: "OTHELLO,WA shops__1976" https://www.flickr.com/photos/milwest_vistas/5943348661/ ; albums "OTHELLO__Lineside buildings" https://www.flickr.com/photos/milwest_vistas/albums/72157627781029293 and "Milwaukee Road __OTHELLO,Wa." https://www.flickr.com/photos/milwest_vistas/albums/72157625635037186 ; "OTHELLO SHOPS from the sand tower_Aug 1980" https://www.flickr.com/photos/milwest_vistas/5619346526/
- Pacific Northwest Railroad Archive (Walt Ainsworth collection), "Milwaukee Road facilities at Othello, Washington circa 1920": https://atom.pnrarchive.org/index.php/milwaukee-road-facilities-at-othello-washington-circa-1920
- HistoryLink 22988 (roundhouse, wheel shop, fueling and sanding stations): https://historylink.org/file/22988
- wx4.org 1974 visit (sand tower with B-Boats): https://wx4.org/to/foam/big_rr/milw/othello/terminal.html
- MPL MilwRoad search 9 Dec 2026: no Othello drawings or photos of the engine terminal.

## Leads for exact sizes
- A Milwaukee Road track or right-of-way map of Othello (PNR Archive / GNRHS) for stall count, radius and turntable length.
- NRHS Bygone Roundhouse database (Washington rows) for stall count and dates.
- The 1955 aerial at full size (Dan Bolyard collection) to count stalls.
