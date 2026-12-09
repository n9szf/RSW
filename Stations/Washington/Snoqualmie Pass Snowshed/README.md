# Snoqualmie Pass snowshed (Lake Keechelus), Wash. - Milwaukee Road Coast Division

Timber snowsheds on the Milwaukee Road's electrified Coast Division. They stood on the west shore of Lake Keechelus, about 2 miles east of the Snoqualmie Tunnel east portal at Hyak, below avalanche chutes that come down to the lake. Folder made 8 Dec 2026, item 13 on Tom's list of 15 Washington structures.

## What is known
| Fact | Source |
|---|---|
| Two sheds on the lake, **478 ft** and **1,501 ft** long | Cascade Rail Foundation, Palouse to Cascades Trail virtual tour day 2 (1979 photo caption) |
| The eastbound Olympian Hiawatha "ducks into a snowshed along Lake Keechelus", May 1961 | Pacific Northwest Railroad Archive, Ainsworth collection D0063-002-014-005 |
| All timber. Close-spaced square posts on sills on both sides. Plank wall with diagonal braces behind the uphill posts. Lake side open, with a guard timber low down and raking struts outside. Plank roof on cross beams, falling toward the lake so slides run over the track. The shed follows a curve. Trolley wire runs through it, and wood catenary poles stand on the lake side outside. | The Weed Route, Flickr album "The Milwaukee Road Abandoned Pacific Extension Trip", 7 photos "Snow Sheds on the East of Snoqualmie Pass", Aug 1980 |
| Sheds were removed after the 1980 abandonment. Nothing of them shows today. | milwelectric.org; Google Earth view of the shore, Dec 2026 |
| An "avalanche shed about milepost 2112" lost part of itself in a derailment (1979 testimony) | american-rails.com, Snoqualmie Pass page |

Not the same structure: the 1950-51 concrete **highway** snowshed on I-90 across the lake (removed 2014), and the Great Northern concrete-and-timber sheds on Stevens Pass (Iron Goat Trail).

## The model
One straight **module** of shed, built to be put end to end. Every dimension is an estimate (no drawing found yet). They are listed in the header of `OpenSCAD/Snoqualmie_Snowshed.scad`: bents at 5 ft, 12 x 12 posts and caps, 18 ft between post centres (17 ft clear), lake-side cap 20 ft above the ties, roof falling 2.4 in per ft toward the lake, 12 x 14 roof beams at each bent, 4 in roof plank, contact wire 19 ft up.

| Scale | Module (BAYS) | Module size L x W x H |
|---|---|---|
| HO 1:87 | 8 bents, 40 ft | 140 x 95 x 86 mm |
| O 1:48 | 6 bents, 30 ft | 191 x 171 x 156 mm |
| G 1:29 | 4 bents, 20 ft | 210 x 284 x 258 mm |

Twelve HO modules (480 ft, 1.68 m) make the short shed. The long shed would be 38 HO modules (5.3 m), so most layouts will model a selectively shortened shed.

## Files
- `OpenSCAD/Snoqualmie_Snowshed.scad`: the model. `SCALE` 87, 48 or 29. `PART` is `all`, `uphill`, `downhill`, `roof` or `braces`. `BAYS` sets the module length. `TRACK`, `HILL` and `WIRE` are display extras for renders. It uses `Stations/_common/rsw_depot.scad` for `ft()` and `paint()`.
- `STL/`: print parts for HO, O and G at the default module lengths (12 files). Every part fits a 256 mm bed.
- `Notes/Snowshed_Building_Instructions.md`: the build guide.
- `Notes/Snoqualmie_Snowshed_test_renders.jpg`: low-resolution cloud test renders (review only).
- Renders: `RSW/Blender/render_snowshed.py` + `Render Snoqualmie Snowshed.bat`. These write to `RSW/Blender/Renders/Snoqualmie Pass Snowshed` (4 stills, 120 ft of shed with the hillside, lake, main line and wood catenary poles).

## Open questions (TDQs to file)
1. A drawing or valuation sheet for the Keechelus sheds would replace every estimate (bent spacing, post size, height, roof pitch, uphill wall build). The Jay Lentzner Milwaukee Road Western Extension records (Archives West) and the Cascade Rail Foundation archive are the best leads. The MPL Milwaukee Road collection has no Keechelus shed item. Its only snow shed item is the Roland, Idaho turntable shed (MilwRoad/6692).
2. Date built. Probably with the 1914-15 tunnel line along the lake, but this is not confirmed.
3. Roof covering. In the 1980 photo from the trail the roof looks light, so it may be paper or sheet metal over the plank.
4. Paired or single posts on the lake side. One 1980 photo looks like pairs.
5. A curved module version, since the real sheds were on curves.

## Sources
- Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, day 2: https://www.milwelectric.org/palouse-to-cascades-trail-virtual-tour-day-2/
- Pacific Northwest Railroad Archive, "lake keechelus wash": https://atom.pnrarchive.org/index.php/lake-keechelus-wash
- The Weed Route (Flickr), Aug 1980 photos, e.g. https://www.flickr.com/photos/124078743@N08/14291910685/ and /14105279750/, /14105368857/, /14289935652/, /14312098043/, /14105262628/, /14312098163/ (all rights reserved: view only, not copied into RSW)
- American-Rails, Snoqualmie Pass: https://american-rails.com/snoqualmie.html
- MPL digital collections (Milwaukee Road): content.mpl.org, searched "snow shed", "Keechelus", "Hyak" on 8 Dec 2026
