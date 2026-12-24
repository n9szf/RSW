# Chilton, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Chilton 1948 (looked at on the web, not copied).
They show: hip-roofed depot with an open porch on columns at one end, three chimneys and roof ventilators.
- Size about 70 x 26 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Chilton_Depot_rev1.scad.

## Built
about 1912 (second depot, built between 1904 and 1914); first Milwaukee & Northern depot about 1872, line opened 1872. Plan: none found (MPL items listed in README not seen). Modelled as built.

## Still standing?
no - the c.1912 depot site is now occupied by Reinl Accounting (demolition date unknown); the original depot/freight house collapsed 12 July 2025

## What is known
- Plan / builder: unknown (probably a CM&StP standard plan; not confirmed). Material: frame (probably - not confirmed). Colour: unknown (default gray).
- Wings: unknown. Changes: The first M&N depot (about 1872, northeast side of the main line at Grand/Adams/Main streets) was moved about 600 ft southeast and made into a freight house when a larger depot was built on the southwest side of the line about 1912. The old freight house stood abandoned and collapsed on 12 July 2025. Line became the CM&StP Superior Division in 1893; now CN.
- Interior found: none found
- MPL drawings are private (in copyright) - modelling only.

## History
Chilton was reached by the Milwaukee & Northern Railroad in 1872, when the line was built north from Cedarburg toward Hilbert Junction and Menasha. The first depot stood on the northeast side of the main line near Grand, Adams and Main streets and may date from the opening of the line; it certainly stood by 1892. The M&N was taken into the Chicago, Milwaukee & St. Paul in 1893 as its Superior Division. Between 1904 and 1914, probably about 1912, the railroad built a larger passenger depot on the southwest side of the tracks. The old depot was moved about 600 feet southeast and served as the freight house for many decades. The second depot was photographed by the Wisconsin State Historic Preservation Office about 1977 but has since gone; its site is now an accounting office. The abandoned freight house, possibly the 1872 depot, collapsed in July 2025.

Town: The village was first called Stantonville after founder Moses Stanton; John Marygold bought the land in 1852 and renamed it Chilington after his English home town, and a slip at the county seat dropped the middle syllable, giving Chilton. (rrpicturearchives.net caption by T. P. Bruss, photo id 4277791 (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search 'Chilton' - only Magazine name index pages 5101, 5312; no depot drawings found
- Milwaukee & Northern Railroad Historical Society - The M&N Main Line, Schwartzburg Junction to Hilbert Junction, https://www.mnrhs.org/the-railroad/historic-mn/ml-schwartzburg-hilbert/ (web)
- rrpicturearchives.net - MILW Chilton, WI Freight House, T. P. Bruss, 26 Jul 2015, https://stormhawk1070.rrpicturearchives.net/showPicture.aspx?id=4277791 (web)

## Photos (not downloaded - links only)
- c.1912 MILW depot looking north (about July 1977; courtesy Wisconsin Historical Society SHPO, via MNRHS - ask permission): https://www.mnrhs.org/wp-content/uploads/2025/12/depot-Chilton-second3ws.jpg
- former depot / freight house, NE and SE walls (2015-07-26; photographer T. P. Bruss - ask permission): https://stormhawk1070.rrpicturearchives.net/showPicture.aspx?id=4277791
- freight house with IC 3137 (2015; T. P. Bruss - ask permission): https://stormhawk1070.rrpicturearchives.net/showPicture.aspx?id=4277794

## Historical society
Calumet County Historical Society - info@CalumetCountyHistoricalSociety.org (printed in its own newsletter). Status: emailed 2026-12-19.

## Files
- OpenSCAD / Chilton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Chilton.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Chilton_Depot.glb, viewer picture Blender / Renders / Fleet / Chilton_Depot.png).

## Open question
Any photo or plan of the c.1912 depot showing size, roof and layout - WHS SHPO survey file from 1977 is the best lead.
