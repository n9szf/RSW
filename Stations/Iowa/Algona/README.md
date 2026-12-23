# Algona, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (evening run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a photograph.** The first version was a guess, 64 x 24 ft.
- Plan: none found; shape from the photograph.
- Size: about 72 x 24 ft. Walls: wood frame. Roof: gable.
- Estimates: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
- Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13558 (Iowa Heritage) https://www.iowaheritage.org/items/show/13558.
- The first version is kept as Notes / Algona_Depot_rev1.scad.

## Built
unknown (line reached Algona 1870; date of the depot in the 1971 photo unknown). Modelled as built. Plan: none found; shape from the photograph.

## Still standing?
unknown - unknown; the Milwaukee depot stood at a separate 'depot village' area apart from the old town centre (1913 county history)

## What is known
- Size and shape: see Rev 2 above.
- Other buildings: train-order signal on pole beside depot (1971 photo); freight house unknown
- Changes: unknown
- The railroad from McGregor reached Algona in 1870 and halted there for several years [History of Kossuth County, Iowa (1913), part 60 (web)]
- The Chicago, Milwaukee & St. Paul took over the land grant and extended the line west from Algona to Sheldon in 1878 [History of Kossuth County, Iowa (1913), part 60 (web)]
- Ambrose A. Call built the Algona House hotel at the Milwaukee depot soon after trains began running in 1870; it was moved uptown in 1884 as the 'depot village' declined [History of Kossuth County, Iowa (1913), part 71 (web)]
- W. L. Whitney was Milwaukee station agent at Algona in 1912 [History of Kossuth County, Iowa (1913), part 71 (web)]
- A 1971 photo shows a single-storey wooden depot with a signal on a pole and an Algona name sign [Vander Maas Railroadiana Collection, Univ. of Iowa, via Iowa Heritage Digital Collections (web)]
- Algona once had three depots, each on a different rail line; Kossuth County had 26 depots in all [KLGA Algona Radio, 11 Feb 2026 (web)]

## History
The railroad building west from McGregor reached Algona in 1870 and stopped there for several years, making the town the end of the line. In 1878 the Chicago, Milwaukee & St. Paul took the line over and pushed it on west to Sheldon. Algona later had the Chicago & North Western as well, and at one time three separate depots. The Milwaukee station sat a little apart from the old town centre, in a small 'depot village'. Ambrose Call, one of Algona's founders, built a hotel there when the trains arrived, but it was moved uptown in 1884 as business drifted away from the depot area. A 1971 photograph shows the Milwaukee depot as a single-storey wooden building with a train-order signal on a pole and an Algona name board.

A photograph in the University of Iowa's Vander Maas collection shows a long gabled wooden building with windows in the end. The model was shaped from it, so its measurements are estimates. What became of the building is not known.

Town: Algona, founded in 1854, takes its name from an Algonquian-based word meaning roughly 'Algonquin waters'; it is also home to Louis Sullivan's 1913 Henry Adams Building, one of his 'jewel box' designs. (Wikipedia, Algona, Iowa (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms ESTIMATE.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road Archives search 'Algona' (no depot items)
- History of Kossuth County, Iowa (1913), part 60 - https://ldsgenealogy.com/IA/books/History-of-Kossuth-County-Iowa-part-60.htm (web)
- History of Kossuth County, Iowa (1913), part 71 - https://ldsgenealogy.com/IA/books/History-of-Kossuth-County-Iowa-part-71.htm (web)
- Iowa Heritage Digital Collections, 'Algona, Iowa. MILW' - https://www.iowaheritage.org/items/show/13558 (web)
- KLGA Algona Radio, 'Kossuth Historical Society Seeking Railroad Photos', 11 Feb 2026 - https://algonaradio.com/2026/02/11/kossuth-historical-society-seeking-railroad-photos/ (web)
- Wikipedia, Algona, Iowa - https://en.wikipedia.org/wiki/Algona,_Iowa (web)
- State Historical Society of Iowa, agricultural history collections list 2022 - https://history.iowa.gov/media/312/download (web)
- Travel Iowa, Kossuth County Historical Society - https://www.traveliowa.com/places/kossuth-county-historical-society-/10058 (web)
- MPL item: No depot-related items found; hits were only name-index / personnel-by-address pages:
- MPL item: 5123 - Collection 01: Milwaukee Road Employee Magazine Name Index - Page 106
- MPL item: 5166 - Collection 01: Milwaukee Road Employee Magazine Name Index - Page 149
- MPL item: 4771 - Collection 03: CMStP&P Personnel by Address, 1985 - Page 9
- MPL item: 4805 - Collection 03: CMStP&P Personnel by Address, 1985 - Page 43
- MPL item: 4853 - Collection 03: CMStP&P Personnel by Address, 1985 - Page 91
- MPL item: 4862 - Collection 03: CMStP&P Personnel by Address, 1985 - Page 100
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13558 (Iowa Heritage) https://www.iowaheritage.org/items/show/13558

## Photos (not downloaded - links only)
- https://www.iowaheritage.org/items/show/13558 | 1971-06-10 | Univ. of Iowa Special Collections, Vander Maas collection (MSC0468, 44algona01.jpg); educational use only, no other permissions given

## Historical society
Kossuth County Historical Society (museum in 1867 schoolhouse / G.A.R. Hall, 122 S. Dodge St., Algona) - none found on own site or SHSI directory (https://www.facebook.com/kossuthhistorical/ (own page, listed by SHSI 2022 list https://history.iowa.gov/media/312/download; Facebook not readable)). Not emailed - no address published by the society itself.

## Files
- OpenSCAD / Algona_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Algona.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216c (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Algona_Depot.glb, viewer picture Blender / Renders / Fleet / Algona_Depot.png).
- Notes / Algona_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Open question
A plan or a measured size, and a photograph of the sides not seen yet.
