# Milwaukee Ski Bowl lodge and covered platform, Hyak, Wash.

The Milwaukee Road built a ski lodge and a covered train platform at Hyak, at the east end of the
Snoqualmie Tunnel, in the fall of 1937. Ski trains from Seattle and Tacoma ran there from
8 Jan 1938 (the "Snoqualmie Ski Bowl", later the "Milwaukee Ski Bowl"). The lodge was doubled for
1939 and the platform shed lengthened from about 100 ft to 400 ft. The lodge burned on
2 Dec 1949 and was not rebuilt. Item 12 of `Candidate_Structures_2.md`. Folder made 9 Dec 2026.

## What the model is
| Model | Status | Basis |
|---|---|---|
| Lodge 1939-1949 (ERA 2, default) | First shape; kit parts for HO, O and G | 24 x 94 ft first block (HistoryLink 10314), doubled 1939, "about 200 ft" (Wikipedia); MPL photos 8617, 8623, 8625, 8628, 8632 |
| Lodge 1938 (ERA 1) | First shape; walls, roof, stairs, details for HO, O and G | MPL photos 8616, 8619, 8621, 8626, 8631, 8634 |
| Covered platform shed, enclosed room, covered passage | First shape; 50 ft modules | HistoryLink 10060 (100 ft in 1938, 400 ft in 1939); MPL 8616, 8617, 8621, 8629 |

## Files
- `OpenSCAD/Milwaukee_Ski_Bowl_Lodge.scad`: the model, stand-alone (no libraries, no `_common`).
  SCALE 29 G (default), 48 O, 87 HO. ERA 1 or 2. PART "all" draws everything in colour; the kit
  parts and the TILE and PAINT settings are listed in the file header. Estimates are flagged there.
- `STL/HO`, `STL/O`, `STL/G`: 1939 kit; `STL/<scale>/1938`: the 1938 walls, roof, stairs, details.
  Big parts are cut into 240 mm tiles (`_tileIJ`). Made with `tools/make_stls.sh` in the cloud
  (OpenSCAD 2021.01).
- `Notes/Ski_Bowl_Lodge_Building_Instructions.md`: what to print, how many, how it goes together.
- `Notes/Ski_Bowl_Lodge_review.jpg`: OpenSCAD views of both eras.
- `Blender/render_ski_bowl.py` and `Blender/Render Ski Bowl.bat`: own render script (made from
  render_othello.py). Pictures go to `Renders/`. Snowy ground, trees, one main track.
- `Reference/Google_Earth_Jul2026_Hyak_Ski_Bowl_site.jpg`: the site today (Jul 2026 imagery).
- MPL photos used: `RSW/reference/Stations/Milwaukee Ski Bowl/` (20 photos, 8616-8635, with
  INDEX.txt and MPL metadata). MPL marks them in copyright: reference only, do not republish.

## Known (from sources)
- 1938 lodge: two storeys, 24 x 94 ft; first floor waxing room and ski racks; second floor
  recreation room with a fireplace and a 94 ft lunch counter. Skiers walked from the train
  "through a covered tunnel". (HistoryLink 10060, 10314)
- 1939: a new wing doubled the lodge; old lounge became a dining room; a new larger lounge and a
  verandah for watching the skiers; the concourse went from 100 to 400 ft so passengers could
  leave the train from any car (HistoryLink 10060; MPL 8617 caption).
- After the 1949 fire only the fireplace stood; the railroad would not spend about $125,000 to
  rebuild the lodge and train shed. About 1,000 people capacity, about 200 ft long (Wikipedia).
- From the photos: steep gable roof with the ridge along the track; wide horizontal lap siding;
  vertical boards in the gables; tall outside chimney on the east gable end; a ridge chimney near
  the west end of the 1938 block; front (slope-side) cross gable with an upper door and an outside
  stair; name board SNOQUALMIE SKI LODGE under the east cross gable; shutters on lower windows
  (1938). In 1939 a matching block was added to the WEST under one long ridge, with a second cross
  gable, the two stairs running outward, and a second-floor verandah with X railings between the
  gables; dark body with white trim. The platform shed: open track side on posts with knee braces,
  closed back and ends, low gable roof, light paint, an enclosed section near the lodge.
- Site: the flat at the foot of the bowl, south of the main line, east of the tunnel portal, across
  the track from Hyak Substation No. 25. Today the railroad grade is the Palouse to Cascades Trail;
  houses and the Summit East (old Hyak) base area cover the lodge flat (Google Earth Jul 2026).

## Estimates in the model (to check)
- Wall height 19 ft, second floor 10 ft, roof 12/12 (ridge 31 ft); cross gables 18 ft wide, ridge
  28 ft, centred 44 ft from each block's west end.
- 1939 block = the same 94 ft as the first, with a 6 ft link: 194 ft overall.
- Every window and door place and size; the verandah (81 x 8 ft, ten posts); stairs 4.5 ft wide.
- Platform shed 14 ft deep, eaves 9 ft, ridge 11.5 ft, posts 10 ft apart; enclosed room 20 ft;
  passage 16 x 20 ft; lodge 20 ft behind the shed, track 8 ft beyond the shed posts.
- Which way the 1938 stair ran (photo 8631 suggests down to the west) and the 1939 stairs.
- All colours.

## Leads
- MPL photos 8618/8627 (interior, dining) and 8633 (dancing) for the inside, if an interior is wanted.
- MOHAI PI26880 (ski train 1939) and PI26882 (lodge ca. 1939); John W. Lundin's map of the Ski Bowl
  (HistoryLink 10060) would fix the lodge's place against the track.
- Railroad drawings: any MPL drawing of the lodge or platform shed (not found online; candidate for
  the Greg queue).
- Flickr (9 Dec 2026): no photos of the lodge found; Hyak.Net has the c.1940 rope-tow engine.

## Sources
- HistoryLink 10060, Milwaukee Ski Bowl 1938-1950: https://historylink.org/file/10060
- HistoryLink 10314, Skiing in the Washington Cascades Part 2: https://www.historylink.org/file/10314
- Wikipedia, Milwaukee Ski Bowl: https://en.wikipedia.org/wiki/Milwaukee_Ski_Bowl
- Milwaukee Public Library, Milwaukee Road Archives, MilwRoad 8616-8635 (MRB_03524-03529),
  https://content.mpl.org/digital/collection/MilwRoad (in copyright, reference only)
- Hyak.Net on Flickr, rope tow engine: https://www.flickr.com/photos/hyak/9378656199/

## Interior (added 2026-12-16, nightly buildings backfill)
INTERIOR = true (default) in OpenSCAD / Milwaukee_Ski_Bowl_Lodge.scad, drawn in PART "all" only (kit parts unchanged). From HistoryLink 10060 / 10314: first floor waxing room with ski racks along the slope-side wall and waxing benches; second floor lunch counter (drawn 84 ft along the track wall) with stools, dining tables and a fireplace at the east end; ERA 2 adds the 1939 lounge in the west wing (tables, settees, fireplace at the west chimney) and link walls with doorways. Every place and size is ESTIMATE (MPL 8618/8627/8633 interior photos would fix them). DEPOT_ROOF = false leaves off the lodge roof to look in.
