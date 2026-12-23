// =====================================================================
//  MILWAUKEE ROAD - MAYVILLE, WIS. PASSENGER AND FREIGHT DEPOT (1897)
//  Rib Side Works, 10 Dec 2026; rev 2 22 Dec 2026 (spindle frieze, corner braces); rev 3 23 Dec 2026
//  (all heights, roof pitch, eave and gable overhangs re-measured at the sheet's true scale).
//  HAND-BUILT model from the album sheet - not cut into print sections.  Not in the generator
//  (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 140, drawing 7418, "24 x 100
//   passenger and freight depot as built at Mayville", Bridge and Building Dept., Chicago,
//   July 23 1897, J. U. Nettenstrom architect, C. F. Loweth engineer.
//  KNOWN (from the sheet): 100 ft frame depot, built 20 ft wide at Mayville (note on the
//   sheet: "Mayville depot only 20 ft wide"); freight room with a baggage room at its end
//   (left on the track side), smoking room 9 x 20 and office 14 x 20 with an 11 ft bay to
//   the track, waiting room 23 x 24 (right); lap siding with a belt, gable roof with deep
//   eaves, board-and-batten gables, one chimney.
//   Measured off the elevations (rev 3; scale 11.5 px per ft on the full-size scan, checked
//   against the plan's 100 ft dimension - rev 2 used 14.2 by mistake): eave edge about 14.0 ft
//   above grade, side eaves about 4.5 ft out, roof about 6 in 12, the roof runs about 6 ft past
//   each end wall (GABLE_OUT); a SPINDLE FRIEZE on the wall face under the soffit, all round the
//   building (the "valance") - head rail, spindles about 7 in apart ending in drops, stiles about
//   9.6 ft apart - from about 11.2 ft up to the soffit; window sills about 3.7 ft, sash about
//   6.3 ft tall, doors about 7.6 ft with a transom, wainscot to the sills; knee braces only at
//   the corners (no brackets along the eaves); board-and-batten on the ends from the frieze up.
//  ESTIMATE: the sheet draws the depot 24 ft wide; built 20 ft wide, the eave height and pitch
//   are kept, so the ridge (about 21.1 ft) is lower than drawn (22.8 ft); spindle size and
//   the long / short drop pattern (drawn alternating), town-side openings (side not drawn),
//   window widths, the frieze on the bay (drawn round its three faces), colours (RSW default:
//   light gray body, dark gray trim, dark roof - no colour evidence).
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

FLOOR = 1.0;
WAIN  = 2.7;          // wainscot / belt up to the window sills
GABLE_OUT = 6.0;      // roof past the end walls (sheet: about 6 ft)
DEPOT_BRACKETS = false;     // the sheet shows knee braces at the corners only - drawn below
L = 100;  W = 20;
PLATE = 16.2;  RISE = 0.49;  OV = 4.5;   // eave edge = PLATE - OV * RISE = 14.0 ft

BLKS  = [[0, L, 0, W, PLATE, RISE, 1, OV, 0]];
PAVS  = [];
WINS  = [[67.4, 1, 2.8, 6.3, 3.7], [84.3, 1, 2.8, 6.3, 3.7], [58, 0, 2.8, 6.3, 3.7], [70, 0, 2.8, 6.3, 3.7], [80, 0, 2.8, 6.3, 3.7], [92, 0, 2.8, 6.3, 3.7], [4.8, 3, 2.8, 6.3, 3.7], [14.4, 3, 2.8, 6.3, 3.7]];
DOORS = [[7.0, 1, 3.6, 7.6, 0], [75.1, 1, 3.0, 7.6, 0], [9.7, 3, 3.0, 7.6, 0], [25, 0, 6.0, 8.0, 2]];
BAYS  = [[56.3, 1, 10.5, 3]];
CHIMS = [[69.9, 10, 27.6]];
POSTS = [];   // [x, y, height] free-standing posts under roofs
ROOFS = [];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

// ---- spindle frieze (rev 2) ----------------------------------------------------------
FZ_TOP = PLATE - OV * RISE - 0.6;    // underside of the boxed eave (soffit), 13.4 ft
FZ_BOT = 11.2;                       // tips of the long drops
FZ_PITCH = 0.6;                      // spindle spacing, ft
FZ_STILE = 9.6;                      // stile spacing, ft
// one straight run of frieze from p0 to p1 (plan, ft); the outside is on the LEFT going p0 -> p1
module frieze_run(p0, p1, bot = FZ_BOT) let (v = p1 - p0, l = norm(v), a = atan2(v[1], v[0]),
        n = max(1, round(l / FZ_PITCH)), ns = max(1, round(l / FZ_STILE)), rail = FZ_TOP - 0.3)
    translate([ft(p0[0]), ft(p0[1]), 0]) rotate([0, 0, a]) mirror([0, 1, 0]) paint("trim") {
        fbox(0, -0.16, rail, l, 0.16, 0.3);                                         // head rail on the wall
        for (i = [0 : n - 1]) let (x = (i + 0.5) * l / n, zb = i % 2 == 0 ? bot + 0.15 : bot + 0.55) {
            fbox(x - 0.05, -0.13, zb, 0.1, 0.1, rail - zb);                         // spindle
            translate([ft(x), -ft(0.08), ft(zb)]) scale([1, 1, 1.6]) sphere(r = ft(0.09), $fn = 8);   // drop
        }
        for (j = [0 : ns]) fbox(j * l / ns - 0.12, -0.2, bot + 0.3, 0.24, 0.2, rail - bot - 0.3);  // stiles
    }
BAY_F = 10.5 - 1.4 * 3;              // bay front width (as the builder draws it)
BAY_P = [[56.3 - 5.25, W], [56.3 - BAY_F / 2, W + 3], [56.3 + BAY_F / 2, W + 3], [56.3 + 5.25, W]];
module frieze() {
    frieze_run([L, 0], [0, 0]);                                                     // town side
    frieze_run([0, 0], [0, W]);  frieze_run([L, W], [L, 0]);                        // ends
    frieze_run([0, W], BAY_P[0]);  frieze_run(BAY_P[3], [L, W]);                    // track side either side of the bay
    for (k = [0 : 2]) frieze_run(BAY_P[k], BAY_P[k + 1]);                            // round the bay
}
// knee braces at the four corners, under the eave overhang (end elevation)
module corner_braces() paint("trim") for (x = [0.4, L - 0.4], s = [0, 1])
    translate([ft(x), s ? ft(W) : 0, ft(FZ_TOP - 2.2)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.8, 2.2);

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 112, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
    frieze();
    corner_braces();
    // board-and-batten on the ends, from the frieze up into the gable
    paint("trim") for (x = [-0.12, L], y = [1 : 1.2 : 19]) let (top = PLATE + RISE * (y < W / 2 ? y : W - y)) fbox(x, y, FZ_TOP, 0.12, 0.15, top - FZ_TOP - 0.3);
}
