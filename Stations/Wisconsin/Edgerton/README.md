# Edgerton, Wis. passenger depot

Milwaukee Road (C.M.&St.P.) depot, 1906-07. Stands at 20 S. Main St. (NRHP 98000283); now the Edgerton Depot - Chamber of Commerce information center and history museum.

## HAND-BUILT - do not regenerate
OpenSCAD\Edgerton_Depot.scad is hand-built (rev 7, 22 Dec 2026: rev 4 outside + best-guess 1907 interior + name boards and brickwork from the 20 Dec photos (rev 6), brackets turned out from the wall (rev 6a), and the rest of the 20 Dec photo notes (rev 7)). Do not overwrite it with the album generator.

## Sources
- Album sheet 58, drawing A-7532, Chicago June 19 1906, J. A. Lindstrand architect: track side elevation, pavilion end elevation, floor plan, half sections. Private reference (in copyright): Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919 (also in Research Library / RSW / Stations / Wisconsin / Edgerton / MPL drawings).
- NRHP nomination 98000283 (1997): materials and the 1939 alterations. Text + 1891 and 1909 Sanborn maps are in reference / Station photos web / Edgerton (file 01, really a PDF).
- Tom's photos IMG_8914-8924 (Sep 2026): Research Library / RSW / Stations / Wisconsin / Edgerton / Photos (private) - pavilion, soffits, brackets, bay brickwork, colours.
- Tom's photos IMG_1766-1797 (20 Dec 2026): Photos (private) / 2026-12-20 - name boards on both ends, brickwork close-ups, west end, steps, waiting room.
- Wikipedia photos 13 (track side) and 14 (town side), 3840 px.

## Model (rev 4)
- 128 ft overall: building 98 x 24 + pavilion 30. Rooms W to E: baggage 24, smoking 20, office 14 (with the track-side bay), general waiting 36'4.
- Roof from the sheet: one 1/4-pitch hip over the whole 128 ft (eave about 12.5 ft, overhang about 8 ft, ridge 22.5 ft) with a 1/2-pitch hip rising out of it over the smoking room, office and waiting room (ridge 27.7 ft). Flat gray beadboard soffit under the eaves; knee brackets with a long top arm on the piers between openings (Tom's photos).
- Office bay (track side): 14 ft, 3 ft out, cut corners, diamond sash in front and on both cut corners. Lavatory bay (town side): about 15 x 5 ft, under the eave.
- Pavilion: round tapered tan wooden columns on brick piers about 5 ft high (concrete base block, gray-painted moulded cap) - one at the building, a pair midway, three at each outer corner; beams on the post lines, flat beadboard ceiling, curved brackets out to the eave.
- Brick detail (rev 6, photos 20 Dec): pilaster piers 1 in proud between recessed window panels, panel edges toothed every 3 courses, a recessed band every ~5-6 courses; flared flat (fan) arches of upright bricks over the openings (paints arch + mortar); stone lug sills on the higher windows; continuous stone belt course; sloped stone water table; rusticated corner pilasters and bay corners; diamond upper sash in the bay windows. In the GLB the brick and chimney carry a mottled iron-spot brick picture (TEXTURES line; Blender/art/textures/brick_ironspot.jpg).
- Name boards (rev 6): one on each end - flat on the pavilion's east end beam, and hung under the soffit on the west end wall; none on the track side. About 7 x 1.8 ft (ESTIMATE).
- Rev 7 (22 Dec, photos 20 Dec): salmon-tan columns #C29A86; waiting-room door as slate double doors with glass uppers, two sunk panels below and a 4-light transom; three stone steps with rounded front corners, each narrower than the one below, at the track-side passenger doors; brick paver platform on grade (track side and under the pavilion) with a running-bond paver picture in the GLB (Blender/art/textures/brick_paver.jpg, made by paver_tex.py); chain-and-post fence at the track edge (modern; FENCE = false leaves it off).
- PRESENT = false gives 1907 as built (default, with the roof semaphore - NRHP, shape ESTIMATE); PRESENT = true gives the building after the 1939 remodel and the museum entrance.
- Colours (Tom's photos): brick #5B3A2E, concrete #B8AB94, gray paint (soffits, brackets, caps) #9A968C, columns #C29A86 (was #7E6247), sash and doors slate #4C5664, roof dark gray #5A5C5E.
- ESTIMATE: door leaf and step sizes (the sheet draws two steps, today there are three), paver colour, fence spacing, lavatory bay windows (sills now about 10 courses above the belt), west window size, name board size, sash detail, semaphore, 1907 colours.

## Interior (rev 5, best guess for 1907)
- INTERIOR = true (default) cuts the rooms out of the shell and opens every window and door through the walls; CUTAWAY = true leaves off the roofs and ceilings to look in.
- Room plan from sheet 58: baggage room (coal room and boiler in the NE corner, platform scale), smoking room, office with the track bay, passage behind the office open to both waiting rooms, men's and women's toilets in the town-side bay, general waiting room. Ceilings 12'6" (13'10" in the baggage room) from the half section.
- Fittings ESTIMATE (Milwaukee Road practice of the time): painted gray-green wainscot 3.5 ft high with a wood cap and a picture rail 1.5 ft below the ceiling (rev 7, as in the cafe today), wood casings at every opening, plaster walls, beadboard ceilings, maple floors, oak benches (back-to-back in the middle, singles on the walls), steam radiators (the sheet shows a boiler), brass pendant lamps, wall clocks, train board, ticket windows with brass grilles (to the waiting room and the passage), agent's telegraph table in the bay, roll-top desk, safe, ticket case; baggage scale, two baggage trucks, trunks; toilets with closets, urinal and basins.
- Interior paints: plaster, dado (painted wainscot), wainscot (wood: caps, rails, casings), floor, ceiling, oak, iron, brass, tile, board.
- Notes / Edgerton_Interior_review.png - cutaway and four room views (cloud test renders).

## Files
- OpenSCAD / Edgerton_Depot.scad - the model (shared builder Stations / _common / rsw_depot.scad). SCALE 29 G, 48 O, 87 HO. Not cut into print sections yet.
- Notes / Edgerton_Depot_review.png - sheet elevation vs model, 1907 and present views, pavilion and track side vs Tom's photos.
- Notes / Edgerton_Depot_firstshape.scad.txt - the generated first shape (24 Nov), kept for reference.
- Blender / GLB / stations / Edgerton_Depot.glb - the 3D file ('Make Edgerton GLB.bat' or 'Make station GLBs.bat' in Processed).

## Still to get
- The six 1997 NRHP photos (NPGallery asset c3f8e1a4-736e-47da-9ea0-d35b3bb9b0b7) - east end, waiting room, telegraph window.
- Road trip done Sep 2026 (photos above). Still useful: west end and town side square on, tape measurements, colour card.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
