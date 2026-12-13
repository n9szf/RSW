# Track tracing tools (rev 9)

These scripts turned the 1944 Battey & Childs plot plan into `../../track_data.scad`.
Run them in order with Python 3 (numpy, scipy, Pillow). Each one takes the working folder as its
first argument. `fit.py` holds the plan-to-site fit (0.603 ft a pixel, 0.48 deg) and the plan's path.

1. `trace2.py` - the plan draws both rails of every track. It finds rail pairs (5 ft apart)
   along scan lines every 40 ft, then follows each pair along the drawing.
2. `clean.py` - drops traces inside buildings, the title block, and wiggly ones (lettering).
3. `smooth.py` - smooths each centre line and limits curvature (180 ft radius), removes
   duplicates, and joins pieces of the same track broken by a gap.
4. `join.py` - where a track ends at another track (a switch), replaces its last stretch with
   a smooth curve that leaves the parent track tangentially, checked against the 180 ft limit.
5. `final.py` - resamples to 4 ft and relaxes any point still sharper than 180 ft. It reports
   the largest angle between 4 ft chords (1.27 deg = 180 ft radius).
6. `emit.py` - drops parallel duplicates closer than 10.5 ft, carries the main-line tracks
   east to the site edge, smooths the Davies/Lapham fan (estimate), and writes `track_data.scad`.
`ov.py` draws any stage over the plan for checking.

Known gaps: about 80-85% of the plan's track was picked up; some yard tracks are missing or
broken where rails cross at frogs. Track east of x = 430 (beyond the plan) is an estimate.

Later steps (rev 9b-9e), run after `emit.py` in this order:
7. `extend.py`, `connect.py`/`connect2.py`, `fixsw.py`, `connect3.py`, `fixsw2.py` - carry dead ends on to the
   track they were heading for (avoiding buildings), and make every switch leave its parent tangentially.
8. `bldgclip.py` - cuts the track where buildings stand, era by era (TRACKS_1944 with year ranges).
9. `doors.py` - finds where tracks meet building walls, writes TRACK_DOORS (14 x 18 ft doors) and the inside runs TRACKS_INSIDE.
10. `furn.py` - bumpers at stub ends, switch stands, and TRACK_SWITCHES (points, frog and guard rail places).
