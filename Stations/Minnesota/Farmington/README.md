# Farmington, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad) from the 1919 Album of Depot Plans sheet 13, made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1894 (after the first depot burned 25 Feb 1894); album sheet 13 / MPL 6185 dated 1898. Modelled as built, about 1900.

## Still standing?
no - torn down 1984 (stood at 400 2nd St)

## History
Farmington's first depot burned on 25 February 1894, and the Chicago, Milwaukee & St. Paul built a larger one that year. The railroad liked the design well enough to draw it up as a standard plan: the 24 by 90 foot Farmington depot appears in its 1919 Album of Depot Plans. It had a flared hip roof with cresting, two waiting rooms on either side of the agent's office and its bay window, a baggage room and a long freight room. Farmington was on the Milwaukee's Hastings and Dakota line between Hastings and Shakopee, and the same plan was used at Rosemount. The Hastings to Shakopee line was abandoned in 1979, and the Farmington depot, which stood at 400 Second Street, was torn down in 1984. Today the old Lakeville depot, moved to Farmington in 1970, stands at the Dakota County Fairgrounds.

Town: A fire in 1879 destroyed much of Farmington's first business district; the brick Exchange Bank of 1880 was built to replace one of the lost frame buildings.

Dakota County Historical Society (Dakota County Tribune, 20 Dec 1962, 30 Jun 1977, 20 Apr 1978; photos about 1915-1972): the 1977 article gives the 1894 building as 24 by 100 feet and says the first depot, finished in November 1865, was lost in the town's great fire of 1879 (H. C. Wing sold tickets from the top of a lumber pile until it was finished). Agents: E. L. Brackett 1866-1906, W. J. Lieb to 1908, H. E. Wilson to 1910, B. G. McGinn 1910-1932, C. R. Anderson 1932-1960, S. B. (Red) McGinn 1960-1968, Sam Freeman 1968-about 1974, Russell Sherman, Norris Christian from 1976. Open 24 hours with three telegraph tricks in the early 1900s; the Milwaukee spent $20,000 on the Farmington yards and an automatic coal chute in 1917. By 1962 six trains a day passed and passenger use had fallen to almost nothing; in 1977 the depot was a freight station and storage, with its brick walkway still around it, and in 1978 the city's Housing and Redevelopment Authority set up a committee to study its future. Photos: a 'Union Depot' postcard of about 1915 shows dark walls; 1968-1972 views show light siding over a dark wainscot, a brownish shingle roof (1968 colour slide), no cresting, two chimneys and a train-order signal.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from plan (album sheet 13 room sizes)): freight room 0-36 ft, baggage and express 36-48 ft, women's waiting room 48-62 ft, agent's office 62-76 ft, waiting room 76-90 ft; x = 0 is the right-hand end seen from the track. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- 1919 Album of Depot Plans, sheet 13 (MPL 6185, 1898)
- MPL MilwRoad 9029 (Farmington and Rosemount depot, 1894/1906)
- CM&StP annual report 1886 (Farmington freight and passenger depot work)
- west2k - Minnesota stations, Dakota County
- AbandonedRails - Hastings to Shakopee
- Dakota County landmark report - Exchange Bank
- Dakota County Historical Society (email 16 Dec 2026, Rebecca J. Snyder): four photos (c.1915 postcard 2009.04.0013, 1968 slide 93.0.6.0025, c.1970 2000.01.0212, 1972 2000.01.0649) and Dakota County Tribune articles 20 Dec 1962, 30 Jun 1977, 20 Apr 1978. Photos: RSW / reference / Station photos web / Farmington; originals and articles: Research Library / RSW / Stations / Minnesota / Farmington / From Dakota County Historical Society.

## Historical society
Dakota County Historical Society - https://dakotahistory.org/contact-us/ - sent 16 Dec 2026; reply the same day from Rebecca J. Snyder, Director of Research & Publishing: photos and Tribune articles (see Sources). Model rebuild from the photos: TDQ-919 (night run).

## Files
- OpenSCAD / Farmington_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Farmington.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Farmington_Depot.glb, viewer picture Blender / Renders / Fleet / Farmington_Depot.png).

## Estimates in the model
Rev 2, 22 Dec 2026: windows, eaves, roof and the order of the openings measured off the full-size sheet (MPL 6185); the first version had them too low and read backwards. The photo details in TDQ-919 are not part of this.
ESTIMATE: town side, end windows, colours (RSW default gray); cresting left off (none in the photos).

## Open question
Farmington, MN: compare album sheet 13 / MPL 6185 (1898) with MPL 9029 (1894, 1906, Farmington and Rosemount) - was the 1894 depot built to sheet 13? Download 9029.
Size: album sheet 13 says 24 x 90; the 1977 Dakota County Tribune says 24 x 100; the 1972 photo looks shorter (perspective) - see TDQ-919.
