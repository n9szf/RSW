# Tekoa Trestle (Milwaukee Road bridge EE-62), Tekoa, Whitman County, Wash. - representative section

Chicago, Milwaukee & St. Paul (Pacific Extension, later Idaho Division) steel deck-girder viaduct on steel towers, crossing Hangman Creek, the O.R.&N. / Union Pacific yard and today State Route 27 at the north edge of Tekoa. Steel was erected in 1908 with a "traveler" crane working out from the finished end; the line opened through here in 1909 and closed in 1980. Tekoa lies in the gap between the Rocky Mountain (Avery) and Coast (Othello) electrified districts, so **the bridge never carried catenary** and the model has none. Washington State Parks took off the ties and laid concrete deck panels with a steel railing (bid April 2021, about $1 million); it opened on the Palouse to Cascades State Park Trail in June 2022. Folder made 9 Dec 2026 (item 11 of the second Washington list).

## Model
| Model | Status | Basis |
|---|---|---|
| Steel tower viaduct, representative section (towers + 46 ft tower spans + 67 ft girder spans) | First shape | 976 ft, 17 spans, 115 ft over Hangman Creek; tower spacing about 113 ft (fits 17 spans and Google Earth shadows) |

- OpenSCAD / Tekoa_Trestle.scad: stand-alone kit file (no includes, no BOSL2), coloured through PAINTS. SCALE 29 = G, 48 = O, 87 = HO. `N_TOWERS`, `RAIL_H` and `ERA` ("railroad" or "trail") set the scene. Print pieces through PART (see the file header and Notes). Built from the Renslow Trestle file, with the catenary taken out and the span plan, girders and pedestals changed.
- STL / HO, O, G: every print piece already exported (87 files, all within a 250 mm bed). Deck pieces come in railroad (ties) and `_trail` (2022 concrete deck and railing) versions.
- Notes / Tekoa_Trestle_Building_Instructions.md: parts list, printing and assembly for G, O and HO.
- Notes / Tekoa_Trestle_review.jpg: OpenSCAD review views (three towers; one bent end-on; trail era).
- Blender / render_tekoa.py + "Render Tekoa trestle.bat" (own script). Stills go to `Renders`.
- Reference / Google Earth top view (Oct 2023 imagery) with the tower shadows.

## Model sizes (two towers, default RAIL_H 115 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Length (2 towers + 1 span) | 1671 mm | 1010 mm | 557 mm |
| Top of rail | 1209 mm | 730 mm | 403 mm |
| Tower base width | 492 mm | 297 mm | 164 mm |
| Each extra tower + span adds | 1188 mm | 718 mm | 396 mm |

Full height is tall for a layout: `RAIL_H = 60` gives a 3-panel tower (HO 210 mm to the rail).

## Estimates in the model (to check)
- **Span plan.** 17 spans in 976 ft is read as 8 towers (8 tower spans) and 9 girder spans (7 between towers and one at each abutment). 8 x 46 + 9 x 67 = 971 ft plus backwalls. Google Earth shadows put the towers about 100-110 ft apart, and the 1908 and 1978 side photos show the long spans about 1.3 to 1.5 times the tower spans. Tower and span lengths are parameters (`TS`, `GS`).
- Girder depths (5 ft and 7 ft), girder centres 7 ft, leg batter 1 in 6 across the track and plumb along it, 5 panels of about 20 ft, member sizes, the concrete pedestals (about 5 ft high).
- The real legs, struts and X-braces are latticed built-up members (clear in a 2017 Flickr close-up); the kit prints them as solid bars. Lacing could be added later for O and G.
- Deck: ties 8 x 8 x 10 ft at 14 in, 6 x 8 guard timbers. Trail deck and railing are simplified.

## Sources
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, Pandora to Tekoa (bridge EE-62, 976 ft, 17 spans; 1908 traveler and construction photos; c. 1940 view; Rob Leachman 27 Aug 1975 series): https://www.milwelectric.org/palouse-to-cascades-trail-virtual-tour-pandora-to-tekoa/ (photos viewed on Shops; reference only, not copied)
- Spokane Historical, "Milwaukee Road Bridge in Tekoa" (975 ft, 115 ft, 1909; Whitman County Rural Heritage photos 1908-10): https://spokanehistorical.org/items/show/426
- HistoryLink 20959, Tekoa thumbnail history (975 ft, 115 ft; photo 6 Sept 1908): https://www.historylink.org/file/20959
- Spokesman-Review, 30 May 2022, "Tekoa Trestle opens to nonmotorized use" (115 ft over SR 27 and Hangman Creek; deck and fencing): https://spokesman.com/stories/2022/may/30/getting-there-tekoa-trestle-opens-to-nonmotorized-
- Whitman County Gazette, 1 Apr 2021, "Tekoa trestle conversion to trail out to bid" (ties removed, concrete deck panels, steel railing): https://wcgazette.com/story/2021/04/01/news/tekoa-trestle-conversion-to-trail-out-to-bid/34893.html
- Flickr (viewed on Shops 9 Dec 2026): Robert Ashworth "Old Milwaukee Railroad trestle in Tekoa" (tower close-up, lattice members) https://www.flickr.com/photos/theslowlane/36887718012/ ; Center for Railroad Photography & Art, Victor Hand "MILW, Tekoa, Washington, 1978" (18 June 1978, eastbound freight on the bridge) https://www.flickr.com/photos/railphotoart/47791587151/ and "1979" https://www.flickr.com/photos/railphotoart/47002380664/ ; Shook Photos "Chicago, Milwaukee & St. Paul Bridge, circa 1910" https://www.flickr.com/photos/shookphotos/4281495402/
- Google Earth, Tekoa Trestle, 47.2267 N, 117.0796 W (imagery 9 Oct 2023, viewed on Shops 9 Dec 2026).
- Milwaukee Public Library digital collections: searched "Tekoa", "EE-62", "Hangman" on 9 Dec 2026, no drawing or photo of this bridge. Sister viaduct of the same years: Lind Viaduct EE194, 1907 photo, MPL item 6675 (MRB00036).

## Leads for exact dimensions
- ICC valuation records (1917-27) and Milwaukee Road bridge records for EE-62: the span list.
- Washington State Parks 2021 bid set for the Tekoa trestle deck (span lengths, tower spacing).
- Cascade Rail Foundation research archive (research.milwelectric.org), Milwaukee Road Historical Association.
- Bridgehunter record bh58014.
