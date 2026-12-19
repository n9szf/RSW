// =====================================================================
//  MILWAUKEE ROAD - TACOMA TIDEFLATS ("TACOMA SOUND TERMINAL") SHOP AND YARD BUILDINGS, 1916
//  Chicago, Milwaukee & St. Paul Ry. Pacific Coast terminal on the Tacoma tideflats.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL. Item 8 of Candidate_Structures_2.md.
//
//  KNOWN (ICC valuation photos, Valuation Section Washington 5A, 1916, Milwaukee Public Library
//  MRAC 14, item 9536; sizes, siding and roofing are lettered on each photo)
//   yardoffice  MPL 9523  Yard Office, 76 ft rt. of Sta. 995+60. 36'6" x 12', wall 9'6", ARCHED roof,
//               prepared roofing on 1x6 D&M, 1x10 shiplap, two 2'8"x6'8" 5-panel doors,
//               12-light sash (12x14 lights), 8-light end sash (10x16 lights), 1'x1' roof ventilator.
//   carinsp     MPL 9527  Car Inspectors Office, 40 ft rt. of Sta. 999+70. 33' x 16'6", wall 9',
//               gable, 1x6 D&M siding, 3'x7' 5-panel door, 2-light 18x24 and 12x24 / 16x24 sash,
//               1'x1' ventilator, plank deck in front.
//   weld        MPL 9505  Blacksmith Shop (Welding Shop), 320 ft rt. of Sta. 989+50. 30' x 20', wall 12',
//               gable, 1x6 drop siding, prepared roofing on 1x6 D&M, 6'x8' sliding door, pivot sash
//               10x14 lights, two round roof ventilators (26" x 10" and 26" x 8" heads on 16" pipes).
//               MPL 7937 (1977 colour slide "Welding Shed at Tideflats Yard"): light grey, white trim.
//   bbsmith     MPL 9511  Blacksmith Shop (B&B), 270 ft lt. of Sta. 995. 20' x 15', wall 10',
//               1x10 board and batten, 10x12 light sash, 2'6"x6' door, 14" x 9' smoke stack.
//   storesm     MPL 9488  Store House, 450 ft east of Sta. 975+60 (on the dock). 15' x 16', wall 6'6",
//               gable, 1x3 D&M, 3'x6' door, 10x12 light sliding sash, 4'6" open lean-to, 48"x30" bin.
//   storelg     MPL 9497  Store House, 510 ft rt. of Sta. 988. 86' x 24', wall 8', gable,
//               1x10 batten siding, prepared roofing on 1x10, 12x14 and 10x12 light sash, 4'x7' door.
//   carp        MPL 9525  Carpenter Shop, 226 ft lt. of Sta. 996+95. 90' x 24', wall 10'6", gable,
//               1x8 shiplap, prepared roofing on 1x8, 4-, 6-, 9- and 12-light sash, 2'4"x7' door,
//               double batten door; lower annex 24' x 24', wall 8'6", on the west end.
//   lunch       MPL 9533  "Milwaukee Lunch", 910 ft lt. of Sta. 1030+65. 12' x 30'6" (wall 9',
//               1x6 drop siding) + wood shed (6' + 10') + 24' wide x 28'6" (wall 9', 1x8 shiplap,
//               brick chimney); 6' privy (1x8 shiplap, 2'4"x5'6" batten door).
//   corr        MPL 9534  Blacksmith Shop, 980 ft lt. of Sta. 1030+90. 12' x 10', wall 7', corrugated
//               iron walls and roof, 6-light sash (6x18 lights).
//   Gone: Google Earth (Sept 2025 imagery) shows the old yard as Tacoma Rail tracks, container
//   and auto storage by Milwaukee Way; none of these buildings is left.
//  ESTIMATE (not lettered on the photos) - CHECK
//   - roof pitches, overhangs, arch rise (1'5"), every opening on the walls the photos do not show,
//     the place of every opening (scaled from the photos), sash light counts, sills,
//     ventilator / pipe / chimney places and heights, platform sizes, the lunch house layout
//     (wood shed and privy places, the 24' building set flush with the 12' one), the carpenter
//     shop annex place, the B&B shop shed roof (falls to the rear 1'6"), the yard scene layout.
//   - ALL colours. ERA 1 (1916) is a weathered grey-brown guess; ERA 2 (1977) follows MPL 7937.
//
//  INTERIOR (nightly buildings 2026-12-18, Interior backfill list C): the walls were already hollow with the
//   openings cut and a floor in each building. INTERIOR = true (PART "all") adds the fittings, all ESTIMATE
//   (no interior photo or plan): yard office - clerks' counter, desks, train-order table, stove; car
//   inspectors - lockers, benches, desk, stove; welding shop - work bench, gas cylinders, welding table;
//   B&B and corrugated-iron blacksmith shops - forge with hood, anvil, quench tub, bench; store houses -
//   shelving and a counter; carpenter shop - work benches, saw table, lumber rack, stove; Milwaukee Lunch
//   - lunch counter with stools and back bar, range, tables and chairs. DEPOT_ROOF = false leaves off the
//   roofs and roof-top ventilators, pipes and chimneys so the rooms can be seen from above (viewer 'inside').
//  Units feet. x along the building (long side), y = 0 front (photo side), track side -y.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  BLDG: "yardoffice", "carinsp", "weld", "bbsmith", "storesm", "storelg", "carp", "lunch", "corr",
//        or "yard" (all nine set out as a yard scene, PART "all" only).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//        "walls", "roof", "base" (floors, platforms), "details" (ventilators, pipes, chimney, bin).
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  PAINT: "" = everything; a paint name = only that paint (used by the Blender render script).
// =====================================================================
SCALE   = 87;
BLDG    = "yard";
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
PAINT   = "";
$fn     = 24;
INTERIOR   = true;    // fittings inside each building (18 Dec 2026), PART "all" only
DEPOT_ROOF = true;    // false = no roofs or roof-top extras, to look in from above

function mm(x) = x * SCALE / 304.8;          // model millimetres -> feet
T   = max(0.35, mm(1.6));                     // wall thickness
RT  = max(0.3,  mm(1.4));                     // roof board thickness
GW  = max(0.08, mm(0.3));  GD = max(0.04, mm(0.2));   // siding groove width, depth
TP  = max(0.06, mm(0.3));                     // trim proud of the siding
MW  = max(0.12, mm(0.45)); ST = max(0.1, mm(0.5));    // muntin width, sash thickness
MAXC = mm(BED - 10);                          // largest piece, feet
GAP  = mm(4);

// ---- colours ---------------------------------------------------------------------------
COLS1 = [["walls", "#8D8274"], ["trim", "#5A4E44"], ["sash", "#5A4E44"], ["doors", "#6A5C50"],
         ["roof", "#3E3C3A"]];
COLS2 = [["walls", "#C9CBC4"], ["trim", "#EEEDE6"], ["sash", "#EEEDE6"], ["doors", "#B9BBB4"],
         ["roof", "#4E4C49"]];
COLS0 = [["glass", "#3F5866"], ["foundation", "#7F7A70"], ["platform", "#7E7468"],
         ["chimney", "#8E4A36"], ["iron", "#2B2B2B"], ["galv", "#A9ADAD"]];
PAINTS = concat(ERA == 1 ? COLS1 : COLS2, COLS0);
function colr(n) = [for (p = PAINTS) if (p[0] == n) p[1]][0];
module paint(n) { if (PAINT == "" || PAINT == n) color(colr(n)) children(); }

// ---- building data ---------------------------------------------------------------------
// block: [x0, y0, L, W, H, roof, pitch, OV, RAKE, [siding, spacing], openings, roofing]
//   roof "gable" (pitch rise/run), "shed" (falls to the rear, pitch drop/run), "arch" (pitch = rise ft)
//   siding "lap" (drop, D&M, shiplap: horizontal grooves), "bb" (board and batten), "corr"
// opening: [side, u, width, height, sill, kind, lights across, lights up]
//   side 0 front (y = 0), 1 rear, 2 west end (x = 0), 3 east end; u = from the left seen from outside
//   kind "win", "door" (panel), "bdoor" (batten), "slide" (sliding door), "open" (open bay)
// extra: [type, block, x, y, p1, p2]  pipe/stack (dia, height above roof), rvent (head dia, head h),
//   cupola (size, height), chim (size, height above ridge), box (on the ground: [l, w, h])
// platform: [x0, y0, l, w, h]
function W12(u, s = 0, sill = 3) = [s, u, 3.2, 4.6, sill, "win", 3, 4];      // 12-light sash
function bdata(n) =
 n == "yardoffice" ? ["Yard Office", [
    [0, 0, 36.5, 12, 9.5, "arch", 1.4, 1.0, 0.8, ["lap", 10/12], [
      [0, 3.6, 2.67, 6.67, 0.9, "door"], [0, 11.6, 2.67, 6.67, 0.9, "door"], [0, 25.5, 3.1, 4.4, 3.4, "win", 3, 4],
      [3, 7.3, 2.0, 5.2, 3.0, "win", 2, 4],
      [1, 9, 3.1, 4.4, 3.4, "win", 3, 4], [1, 26, 3.1, 4.4, 3.4, "win", 3, 4],
      [2, 6, 2.0, 5.2, 3.0, "win", 2, 4]], "roll"]],
    [["cupola", 0, 25, 6, 1.0, 1.4], ["pipe", 0, 17, 4, 0.6, 1.6]], []] :
 n == "carinsp" ? ["Car Inspectors Office", [
    [0, 0, 33, 16.5, 9, "gable", 0.5, 1.5, 1.0, ["lap", 5/12], [
      [0, 5, 3.2, 4.4, 3.0, "win", 2, 1], [0, 12, 3, 7, 0.4, "door"], [0, 19.5, 3.2, 4.4, 3.0, "win", 2, 1],
      [0, 27, 3, 7, 0.4, "door"],
      [3, 4.3, 1.4, 4.4, 3.2, "win", 1, 2], [3, 8.25, 1.7, 4.4, 3.2, "win", 1, 2], [3, 12.2, 1.4, 4.4, 3.2, "win", 1, 2],
      [1, 9, 3.2, 4.4, 3.0, "win", 2, 1], [1, 24, 3.2, 4.4, 3.0, "win", 2, 1],
      [2, 8.25, 1.7, 4.4, 3.2, "win", 1, 2]], "roll"]],
    [["cupola", 0, 23, 8.25, 1.0, 2.2], ["pipe", 0, 12, 5, 0.6, 2.5]],
    [[-6, -10, 45, 10, 0.6]]] :
 n == "weld" ? ["Blacksmith Shop (Welding Shop)", [
    [0, 0, 30, 20, 12, "gable", 0.42, 1.5, 1.0, ["lap", 5/12], [
      [0, 5, 2.9, 5.2, 3.2, "win", 3, 4], [0, 17, 6, 8, 0, "slide"], [0, 26, 2.6, 4.6, 3.6, "win", 2, 4],
      [2, 10, 3.0, 7.2, 3.0, "win", 3, 8],
      [1, 8, 2.9, 5.2, 3.2, "win", 3, 4], [1, 22, 2.9, 5.2, 3.2, "win", 3, 4],
      [3, 10, 3.0, 7.2, 3.0, "win", 3, 8]], "roll"]],
    [["rvent", 0, 10, 10, 2.17, 0.83], ["rvent", 0, 21, 10, 2.17, 0.67]], []] :
 n == "bbsmith" ? ["Blacksmith Shop (B&B)", [
    [0, 0, 20, 15, 10, "shed", 0.1, 1.0, 0.8, ["bb", 10/12], [
      [0, 1.8, 2.6, 6.5, 0.3, "bdoor"],
      [0, 6.6, 2.6, 2.6, 4.6, "win", 3, 2], [0, 9.3, 2.6, 2.6, 4.6, "win", 3, 2],
      [0, 12.0, 2.6, 2.6, 4.6, "win", 3, 2], [0, 14.7, 2.6, 2.6, 4.6, "win", 3, 2],
      [3, 4, 2.5, 6, 0.3, "bdoor"], [3, 12, 1.4, 2.6, 4.6, "win", 1, 2],
      [1, 10, 2.6, 2.6, 4.6, "win", 3, 2]], "roll"]],
    [["stack", 0, 11, 6, 1.17, 6.0]], []] :
 n == "storesm" ? ["Store House (dock)", [
    [0, 0, 16, 15, 6.5, "gable", 0.75, 1.0, 0.8, ["lap", 2.5/12], [
      [3, 6, 3, 6, 0.2, "bdoor"], [3, 11.6, 1.8, 2.0, 3.5, "win", 2, 1],
      [1, 8, 1.8, 2.0, 3.5, "win", 2, 1]], "roll"],
    [3, 15, 12, 4.5, 6.0, "shed", 0.15, 0.6, 0.5, ["lap", 2.5/12], [
      [3, 2.25, 3.9, 5.2, 0, "open"]], "roll"]],
    [["pipe", 0, 4, 4, 0.5, 1.8], ["box", 0, 5.5, -1.25, [4, 2.5, 2.5]]], []] :
 n == "storelg" ? ["Store House", [
    [0, 0, 86, 24, 8, "gable", 0.45, 1.5, 1.0, ["bb", 10/12], [
      [0, 4, 2.4, 2.8, 3.8, "win", 2, 2], [0, 12, 6, 7, 0, "slide"], [0, 24, 2.4, 2.8, 3.8, "win", 2, 2],
      [0, 36, 2.4, 2.8, 3.8, "win", 2, 2], [0, 44, 6, 7, 0, "slide"], [0, 56, 2.4, 2.8, 3.8, "win", 2, 2],
      [0, 68, 6, 7, 0, "slide"], [0, 80, 2.4, 2.8, 3.8, "win", 2, 2],
      [3, 8, 4, 7, 0, "bdoor"], [3, 14.5, 1.8, 3.0, 3.8, "win", 2, 3], [3, 19, 1.8, 3.0, 3.8, "win", 2, 3],
      [1, 10, 2.4, 2.8, 3.8, "win", 2, 2], [1, 30, 2.4, 2.8, 3.8, "win", 2, 2],
      [1, 56, 2.4, 2.8, 3.8, "win", 2, 2], [1, 76, 2.4, 2.8, 3.8, "win", 2, 2],
      [2, 12, 6, 7, 0, "slide"]], "roll"]],
    [["pipe", 0, 78, 8, 0.6, 2.0]], [[-4, -8, 94, 8, 1.0]]] :
 n == "carp" ? ["Carpenter Shop", [
    [0, 0, 90, 24, 10.5, "gable", 0.42, 1.5, 1.0, ["lap", 7/12], [
      [0, 3, 2.4, 2.6, 4.4, "win", 2, 2], [0, 8, 2.33, 7, 0.4, "door"], [0, 19, 2.7, 3.0, 4.0, "win", 3, 2],
      [0, 31, 5.7, 7, 0.4, "bdoor"], [0, 44, 2.7, 4.4, 3.4, "win", 3, 4], [0, 54, 2.7, 4.4, 3.4, "win", 3, 4],
      [0, 63, 2.33, 7, 0.4, "door"], [0, 72, 2.7, 4.4, 3.4, "win", 3, 4], [0, 82, 2.7, 4.4, 3.4, "win", 3, 4],
      [3, 7, 2.7, 4.4, 3.4, "win", 3, 4], [3, 15.5, 3.8, 4.6, 3.2, "win", 3, 3],
      for (u = [8, 22, 36, 50, 64, 78]) [1, u, 2.7, 4.4, 3.4, "win", 3, 4]], "roll"],
    [-24, 0, 24, 24, 8.5, "gable", 0.42, 1.5, 1.0, ["lap", 7/12], [
      [0, 6, 2.4, 2.6, 4.0, "win", 2, 2], [0, 15, 2.33, 7, 0.4, "door"],
      [2, 12, 2.4, 2.6, 4.0, "win", 2, 2], [1, 12, 2.4, 2.6, 4.0, "win", 2, 2]], "roll"]],
    [["pipe", 0, 58, 8, 0.6, 2.2], ["pipe", 1, -12, 8, 0.5, 1.8]], []] :
 n == "lunch" ? ["Milwaukee Lunch", [
    [0, 0, 30.5, 12, 9, "gable", 0.5, 1.0, 0.8, ["lap", 5/12], [
      [0, 3.2, 2.3, 2.7, 4.0, "win", 2, 2], [0, 10, 2.3, 2.7, 4.0, "win", 2, 2],
      [0, 16.5, 1.9, 4.4, 3.0, "win", 2, 4], [0, 21, 2.5, 6.5, 0.4, "door"], [0, 27, 2.3, 2.7, 4.0, "win", 2, 2],
      [2, 6, 2.3, 2.7, 4.0, "win", 2, 2], [1, 8, 2.3, 2.7, 4.0, "win", 2, 2], [1, 22, 2.3, 2.7, 4.0, "win", 2, 2]], "roll"],
    [30.5, 0, 16, 12, 8, "shed", 0.12, 1.0, 0.3, ["bb", 1.0], [
      [0, 3, 5.2, 7, 0, "open"]], "roll"],
    [46.5, 0, 28.5, 24, 9, "gable", 0.5, 1.0, 0.8, ["lap", 7/12], [
      [0, 5, 1.9, 4.4, 3.0, "win", 2, 4], [0, 14, 2.5, 6.5, 0.4, "door"], [0, 22, 1.9, 4.4, 3.0, "win", 2, 4],
      [3, 7, 1.9, 4.4, 3.0, "win", 2, 4], [3, 17, 1.9, 4.4, 3.0, "win", 2, 4],
      [1, 8, 1.9, 4.4, 3.0, "win", 2, 4], [1, 20, 1.9, 4.4, 3.0, "win", 2, 4]], "roll"],
    [-16, 3, 6, 5, 6.5, "shed", 0.2, 0.5, 0.4, ["lap", 7/12], [
      [0, 3, 2.33, 5.5, 0.3, "bdoor"]], "roll"]],
    [["chim", 2, 68, 12, 2.0, 2.5], ["pipe", 0, 8, 6, 0.5, 1.8], ["pipe", 0, 24, 6, 0.5, 1.8]], []] :
 n == "corr" ? ["Blacksmith Shop (corrugated iron)", [
    [0, 0, 12, 10, 7, "shed", 0.08, 0.8, 0.5, ["corr", 0.22], [
      [0, 4, 1.4, 4.2, 2.6, "win", 2, 3], [3, 5, 1.4, 4.2, 2.6, "win", 2, 3],
      [1, 6, 3, 6.5, 0.2, "bdoor"]], "corr"]],
    [["pipe", 0, 4, 6, 0.6, 2.5]], []] : undef;

NAMES = ["yardoffice", "carinsp", "weld", "bbsmith", "storesm", "storelg", "carp", "lunch", "corr"];
// yard scene: [building, x, y]; main track along y = -20, shop track along y = 42 (ESTIMATE layout)
SCENE = [["yardoffice", 0, 0], ["carinsp", 52, 0], ["storelg", 104, 0], ["storesm", 212, 2],
         ["carp", -20, 50], ["weld", 92, 50], ["bbsmith", 136, 50], ["corr", 170, 50], ["lunch", 205, 50]];

// ---- geometry helpers -------------------------------------------------------------------
function ang(b) = b[5] == "arch" ? 0 : atan(b[6]);
function archR(b) = (b[3] * b[3] / 4 + b[6] * b[6]) / (2 * b[6]);
function archZ0(b) = b[4] + b[6] - archR(b);
function ru(b, y) =                                      // roof underside at local y
    b[5] == "gable" ? b[4] + b[6] * min(y, b[3] - y) :
    b[5] == "shed"  ? b[4] - b[6] * y :
    archZ0(b) + sqrt(max(0, pow(archR(b), 2) - pow(y - b[3] / 2, 2)));
function rtop(b, y) = ru(b, y) + (b[5] == "arch" ? RT : RT / cos(ang(b)));
function sid(b) = b[9][0] == "corr" ? "galv" : "walls";
function wlen(b, s) = s < 2 ? b[2] : b[3] - 2 * T;
function wu0(b, s) = s < 2 ? 0 : T;
function wtop(b, s) = s < 2 ? ru(b, s == 0 ? 0 : b[3]) : max([for (k = [0:24]) ru(b, b[3] * k / 24)]);
NS = 24;
function wall_ol(b, s) = s < 2 ? [[0, 0], [b[2], 0], [b[2], wtop(b, s)], [0, wtop(b, s)]] :
    concat([[b[3] - T, 0], [T, 0]],
           [for (k = [0:NS]) let(u = T + (b[3] - 2 * T) * k / NS) [u, ru(b, s == 2 ? b[3] - u : u)]]);
function opens(b, s) = [for (o = b[10]) if (o[0] == s) o];

// ---- walls (local frame: u along, v up, z = thickness, outer face at z = T) ----------------
module wall_body(b, s) {
    ol = wall_ol(b, s); sd = b[9]; L = wlen(b, s) + wu0(b, s); hh = wtop(b, s) + 1;
    bw = max(0.2, mm(0.6)); bh = max(0.06, mm(0.35));
    difference() {
        union() {
            linear_extrude(T) polygon(ol);
            if (sd[0] == "bb" || sd[0] == "corr")
                intersection() {
                    linear_extrude(T + 1) polygon(ol);
                    for (u = [sd[1] / 2 : sd[1] : L])
                        translate([u - (sd[0] == "bb" ? bw : sd[1] / 2) / 2, -1, T - 0.01])
                            cube([sd[0] == "bb" ? bw : sd[1] / 2, hh + 2, (sd[0] == "bb" ? bh : GD) + 0.01]);
                }
        }
        if (sd[0] == "lap")
            for (v = [sd[1] : sd[1] : hh]) translate([-1, v - GW / 2, T - GD]) cube([L + 2, GW, 1]);
        for (o = opens(b, s)) if (o[5] != "slide")
            translate([o[1] - o[2] / 2, o[4], -1]) cube([o[2], o[3], T + 2]);
    }
}
module wall_trim(b, s) {
    sd = b[9]; tw = 0.35; up = TP + (sd[0] == "bb" ? max(0.06, mm(0.35)) : 0);
    if (sd[0] != "corr") {
        for (o = opens(b, s)) if (o[5] != "slide" && o[5] != "open") {
            win = o[5] == "win";
            difference() {
                translate([o[1] - o[2] / 2 - tw, o[4] - (win ? tw : 0), T - 0.01])
                    cube([o[2] + 2 * tw, o[3] + tw + (win ? tw : 0), up + 0.01]);
                translate([o[1] - o[2] / 2, o[4], -1]) cube([o[2], o[3], T + 2]);
            }
        }
        if (s < 2 && sd[0] == "lap")
            for (u = [0, b[2] - 0.4]) translate([u, 0, T - 0.01]) cube([0.4, wtop(b, s) - 0.1, up + 0.01]);
    }
    for (o = opens(b, s)) if (o[5] == "slide")                 // sliding door track
        translate([o[1] - o[2] / 2 - 0.3, o[4] + o[3], T]) cube([min(o[2] * 2, wlen(b, s) - o[1] + o[2] / 2), 0.35, 0.3]);
}
module wall_sash(b, s) {
    for (o = opens(b, s)) if (o[5] == "win") {
        z0 = max(0, T - 0.2 - ST); nx = o[6]; ny = o[7];
        lw = (o[2] - MW) / nx; lh = (o[3] - MW) / ny;
        translate([o[1] - o[2] / 2, o[4], z0]) difference() {
            cube([o[2], o[3], ST]);
            for (i = [0:nx - 1], j = [0:ny - 1])
                translate([MW + i * lw, MW + j * lh, -1]) cube([lw - MW, lh - MW, ST + 2]);
        }
    }
}
module wall_doors(b, s) {
    dz = max(0.12, mm(0.4)); pd = max(0.05, mm(0.2));
    for (o = opens(b, s)) {
        x0 = o[1] - o[2] / 2;
        if (o[5] == "door" || o[5] == "bdoor")
            translate([x0, o[4], 0]) difference() {
                cube([o[2], o[3], T - dz]);
                if (o[5] == "bdoor")
                    for (u = [0.5 : 0.5 : o[2] - 0.2]) translate([u - GW / 2, -1, T - dz - pd]) cube([GW, o[3] + 2, 1]);
                else
                    for (k = [0:4]) translate([0.45, 0.45 + k * (o[3] - 0.45) / 5, T - dz - pd])
                        cube([o[2] - 0.9, (o[3] - 0.45) / 5 - 0.45, 1]);
            }
        if (o[5] == "slide")
            translate([x0, o[4], T - 0.01]) difference() {
                cube([o[2], o[3], max(0.15, mm(0.5)) + TP]);
                for (u = [0.5 : 0.5 : o[2] - 0.2]) translate([u - GW / 2, -1, max(0.15, mm(0.5)) + TP - GD]) cube([GW, o[3] + 2, 1]);
            }
    }
}
module wall_glass(b, s) {
    for (o = opens(b, s)) if (o[5] == "win")
        translate([o[1] - o[2] / 2, o[4], max(0, T - 0.2 - ST) - 0.06]) cube([o[2], o[3], 0.05]);
}
module wall_local(b, s) {
    paint(sid(b)) wall_body(b, s);
    paint("trim") wall_trim(b, s);
    paint("sash") wall_sash(b, s);
    paint("doors") wall_doors(b, s);
    if (PART == "all") paint("glass") wall_glass(b, s);
}
module wall_place(b, s) {
    L = b[2]; W = b[3];
    M = s == 0 ? [[1, 0, 0, 0], [0, 0, -1, T], [0, 1, 0, 0]] :
        s == 1 ? [[-1, 0, 0, L], [0, 0, 1, W - T], [0, 1, 0, 0]] :
        s == 2 ? [[0, 0, -1, T], [-1, 0, 0, W], [0, 1, 0, 0]] :
                 [[0, 0, 1, L - T], [1, 0, 0, 0], [0, 1, 0, 0]];
    multmatrix(concat(M, [[0, 0, 0, 1]])) children();
}

// ---- roofs ------------------------------------------------------------------------------
function slabw(b) = b[5] == "gable" ? (b[3] / 2 + b[7]) / cos(ang(b)) : (b[3] + 2 * b[7]) / cos(ang(b));
module roof_flat(b) {                       // one roof slab, flat, outer face up
    Lr = b[2] + 2 * b[8]; w = slabw(b);
    difference() {
        cube([Lr, w, RT]);
        if (b[11] == "roll") for (v = [3 : 3 : w - 0.5]) translate([-1, v - GW / 2, RT - GD]) cube([Lr + 2, GW, 1]);
    }
    if (b[11] == "corr") intersection() {
        cube([Lr, w, RT + 1]);
        for (u = [0.11 : 0.22 : Lr]) translate([u - 0.055, -1, RT - 0.01]) cube([0.11, w + 2, GD + 0.01]);
    }
}
module arch_profile(b) {
    R = archR(b); z0 = archZ0(b); W = b[3]; OV = b[7];
    intersection() {
        translate([W / 2, z0]) difference() { circle(r = R + RT, $fn = 180); circle(r = R, $fn = 180); }
        translate([-OV, z0]) square([W + 2 * OV, 2 * R + 2 * RT]);
    }
}
function arch_zmin(b) = ru(b, -b[7]);
module roof_place(b) {
    L = b[2]; W = b[3]; H = b[4]; A = ang(b); OV = b[7]; RK = b[8];
    pr = b[11] == "corr" ? "galv" : "roof";
    if (b[5] == "gable") {
        for (m = [0, 1]) paint(pr) translate([0, m * W, 0]) mirror([0, m, 0])
            translate([-RK, 0, H]) rotate([A, 0, 0]) translate([0, -OV / cos(A), 0]) roof_flat(b);
        paint(pr) translate([-RK, W / 2 - 0.45, ru(b, W / 2) + RT / cos(A) - 0.1]) cube([L + 2 * RK, 0.9, max(0.12, mm(0.6))]);
    }
    if (b[5] == "shed")
        paint(pr) translate([-RK, 0, H]) rotate([-A, 0, 0]) translate([0, -OV / cos(A), 0]) roof_flat(b);
    if (b[5] == "arch")
        paint(pr) translate([-RK, 0, 0]) rotate([90, 0, 90]) linear_extrude(L + 2 * RK) arch_profile(b);
}

// ---- extras, floors, platforms --------------------------------------------------------
module extra_shape(e) {                     // origin at the roof (or ground) point, z up; 1 ft sink
    t = e[0];
    if (t == "pipe") paint("iron") translate([0, 0, -1]) cylinder(d = e[4], h = e[5] + 1);
    if (t == "stack") paint("iron") translate([0, 0, -1]) {
        cylinder(d = e[4], h = e[5] + 1); translate([0, 0, e[5] + 0.7]) cylinder(d = e[4] + 0.3, h = 0.3); }
    if (t == "rvent") paint("galv") translate([0, 0, -1]) {
        cylinder(d = 1.33, h = 2.2); translate([0, 0, 2.2]) cylinder(d = e[4], h = e[5]);
        translate([0, 0, 2.2 + e[5]]) cylinder(d1 = e[4] + 0.2, d2 = 0.3, h = 0.6); }
    if (t == "cupola") paint("trim") translate([0, 0, -1]) {
        translate([-e[4] / 2, -e[4] / 2, 0]) cube([e[4], e[4], e[5] + 1]);
        translate([0, 0, e[5] + 1]) rotate(45) cylinder(d1 = e[4] * 1.414 + 0.6, d2 = 0.1, h = 0.6, $fn = 4); }
    if (t == "chim") paint("chimney") translate([-e[4] / 2, -e[4] / 2, -1]) cube([e[4], e[4], e[5] + 1]);
    if (t == "box") paint(PAINT == "" ? "walls" : "walls") translate([-e[4][0] / 2, -e[4][1] / 2, 0]) cube(e[4]);
}
function xsize(e) = e[0] == "box" ? max(e[4][0], e[4][1]) : e[0] == "rvent" ? e[4] + 0.3 :
                    e[0] == "cupola" ? e[4] * 1.414 + 0.7 : e[0] == "stack" ? e[4] + 0.4 : e[4] + 0.1;
module floor_flat(b) cube([b[2] - 2 * T, b[3] - 2 * T, 0.4]);
module platform_flat(p) difference() {
    cube([p[2], p[3], p[4]]);
    for (x = [0.67 : 0.67 : p[2]]) translate([x - GW / 2, -1, p[4] - GD]) cube([GW, p[3] + 2, 1]);
}

// ---- assembled building ------------------------------------------------------------------
module building(n) {
    d = bdata(n); B = d[1];
    for (b = B) translate([b[0], b[1], 0]) {
        paint("foundation") translate([T, T, 0]) floor_flat(b);
        for (s = [0:3]) wall_place(b, s) translate([-wu0(b, s) + wu0(b, s), 0, 0]) wall_local(b, s);
        if (DEPOT_ROOF) roof_place(b);
    }
    if (INTERIOR && PART == "all") inside(n);
    for (e = d[2]) if (DEPOT_ROOF || e[0] == "box") let(b = B[e[1]])
        translate([e[2], e[3], e[0] == "box" ? 0 : (e[0] == "chim" ? ru(b, b[3] / 2) + RT : rtop(b, e[3] - b[1]))])
            extra_shape(e);
    for (p = d[3]) paint("platform") translate([p[0], p[1], 0]) platform_flat(p);
}

// ---- interior fittings (18 Dec 2026, every size and place ESTIMATE) -------------------------
module fb(x, y, z, l, w, h) translate([x, y, z]) cube([l, w, h]);
FZ = 0.4;                                             // floor top
module stove(x, y) paint("iron") { translate([x, y, FZ]) cylinder(d = 1.6, h = 2.8); translate([x, y, FZ]) cylinder(d = 0.5, h = 8); }
module desk(x, y, r = 0) translate([x, y, 0]) rotate(r) paint("doors") { fb(0, 0, FZ + 2.4, 4.5, 2.5, 0.2); fb(0, 0, FZ, 1.2, 2.5, 2.4); fb(3.3, 0, FZ, 1.2, 2.5, 2.4); }
module chair(x, y) paint("doors") { fb(x, y, FZ + 1.5, 1.4, 1.4, 0.15); fb(x, y + 1.25, FZ + 1.5, 1.4, 0.15, 1.5); for (a = [0, 1.25], c = [0, 1.25]) fb(x + a, y + c, FZ, 0.15, 0.15, 1.5); }
module bench_w(x, y, l) paint("doors") { fb(x, y, FZ + 2.7, l, 2.5, 0.25); for (k = [0.2, l - 0.5]) fb(x + k, y, FZ, 0.3, 2.5, 2.7); }
module shelves(x, y, l, h = 6) paint("doors") { for (z = [0.3 : 1.6 : h]) fb(x, y, FZ + z, l, 1.5, 0.12); for (k = [0, l - 0.15]) fb(x + k, y, FZ, 0.15, 1.5, h); }
module forge(x, y) { paint("chimney") fb(x, y, FZ, 3.5, 3.5, 2.6); paint("iron") { fb(x + 0.3, y + 0.3, FZ + 2.6, 2.9, 2.9, 0.3); translate([x + 1.75, y + 1.75, FZ + 4.5]) cylinder(d1 = 3.4, d2 = 1.2, h = 1.6); translate([x + 1.75, y + 1.75, FZ + 6]) cylinder(d = 1.17, h = 4); } }
module anvil(x, y) paint("iron") { fb(x, y, FZ, 1.2, 1.2, 1.8); fb(x - 0.5, y + 0.3, FZ + 1.8, 2.4, 0.6, 0.6); }
module tub(x, y) paint("doors") difference() { translate([x, y, FZ]) cylinder(d = 2.2, h = 1.8); translate([x, y, FZ + 0.3]) cylinder(d = 1.8, h = 2); }
module inside(n) {
    if (n == "yardoffice") { paint("doors") fb(14, 5, FZ, 1.3, 6.5, 3.4); desk(2, 8.5); desk(20, 8.5); desk(28, 8.5);
        chair(3.5, 6.5); chair(21.5, 6.5); chair(29.5, 6.5); paint("doors") fb(30, 1.2, FZ + 2.6, 5, 2.4, 0.2); stove(17, 3); }
    if (n == "carinsp") { for (k = [0 : 5]) paint("galv") fb(2 + k * 1.6, 14.2, FZ, 1.5, 1.5, 6);
        bench_w(14, 13.5, 10); paint("doors") fb(4, 6, FZ + 1.4, 8, 1.2, 0.2); desk(24, 12.5); chair(25.5, 10.5); stove(17, 7); }
    if (n == "weld") { bench_w(3, 16.5, 12); paint("iron") { fb(18, 8, FZ, 5, 4, 2.6); for (k = [0 : 3]) translate([26 + (k % 2) * 1.1, 13 + floor(k / 2) * 1.1, FZ]) cylinder(d = 0.8, h = 4.8); } anvil(10, 8); }
    if (n == "bbsmith") { forge(14, 9); anvil(10, 8); tub(8, 11); bench_w(1.5, 1, 4); }
    if (n == "corr") { forge(1, 5.5); anvil(6.5, 4); tub(9.5, 7.5); }
    if (n == "storesm") { shelves(1, 13, 13, 4.8); paint("doors") fb(4, 6, FZ, 6, 2, 3.2); }
    if (n == "storelg") { for (x = [4 : 14 : 70]) { shelves(x, 21.5, 11); shelves(x, 8, 11); shelves(x, 9.6, 11); } paint("doors") fb(76, 4, FZ, 2, 12, 3.4); stove(80, 12); }
    if (n == "carp") { for (x = [10, 38, 66]) bench_w(x, 20.5, 14); paint("doors") { fb(48, 9, FZ, 5, 3, 2.8); for (z = [1, 3.5, 6]) fb(2, 21.3, FZ + z, 6, 2, 0.3); }
        paint("galv") translate([50.5, 10.5, FZ + 2.8]) cylinder(d = 2.4, h = 0.08); stove(30, 12); }
    if (n == "lunch") { paint("doors") { fb(3, 6.5, FZ, 20, 1.6, 3.4); fb(3, 9.7, FZ, 20, 1.6, 6); }
        paint("iron") for (x = [4 : 2.5 : 22]) { translate([x, 4.8, FZ]) cylinder(d = 0.25, h = 2.2); translate([x, 4.8, FZ + 2.2]) cylinder(d = 1.1, h = 0.2); }
        paint("iron") fb(26, 9.6, FZ, 4, 2.2, 2.8); stove(28, 3);
        for (x = [52, 62], y = [5, 14]) { paint("doors") { translate([x, y, FZ]) cylinder(d = 0.4, h = 2.4); translate([x, y, FZ + 2.4]) cylinder(d = 3.2, h = 0.15); } chair(x - 3, y - 0.7); chair(x + 1.7, y - 0.7); }
        stove(70, 18); }
}

// ---- kit pieces --------------------------------------------------------------------------
function cells(du, dv) = let(ni = ceil(du / MAXC), nj = ceil(dv / MAXC))
    [for (i = [0:ni - 1], j = [0:nj - 1]) [i, j, du / ni, dv / nj]];
function pieces(n, part) = let(d = bdata(n), B = d[1])
    part == "walls" ? [for (bi = [0:1:len(B) - 1], s = [0:3]) let(b = B[bi])
                         for (c = cells(wlen(b, s), wtop(b, s) + 0.6)) ["wall", bi, s, c[0], c[1], c[2], c[3]]] :
    part == "roof" ? [for (bi = [0:1:len(B) - 1]) let(b = B[bi])
                        each (b[5] == "arch" ?
                            [for (k = [0:ceil((b[2] + 2 * b[8]) / MAXC) - 1])
                                ["arch", bi, ceil((b[2] + 2 * b[8]) / MAXC), k, 0, b[3] + 2 * b[7] + 2 * RT,
                                 b[6] + RT + b[4] - arch_zmin(b) + RT]] :
                            concat([for (h = [0:(b[5] == "gable" ? 1 : 0)]) for (c = cells(b[2] + 2 * b[8], slabw(b)))
                                        ["roof", bi, h, c[0], c[1], c[2], c[3]]],
                                   b[5] == "gable" ? [for (c = cells(b[2] + 2 * b[8], 0.9)) ["ridge", bi, 0, c[0], c[1], c[2], c[3]]] : []))] :
    part == "base" ? concat([for (bi = [0:1:len(B) - 1]) let(b = B[bi]) for (c = cells(b[2] - 2 * T, b[3] - 2 * T))
                                ["floor", bi, 0, c[0], c[1], c[2], c[3]]],
                            [for (pi = [0:1:len(d[3]) - 1]) let(p = d[3][pi]) for (c = cells(p[2], p[3]))
                                ["plat", pi, 0, c[0], c[1], c[2], c[3]]]) :
    part == "details" ? [for (k = [0:1:len(d[2]) - 1]) ["x", k, 0, 0, 0, xsize(d[2][k]), xsize(d[2][k])]] : [];
function offs(P, k) = k <= 0 ? 0 : offs(P, k - 1) + P[k - 1][6] + GAP;
module cell(p) translate([-p[3] * p[5], -p[4] * p[6], 0]) intersection() {
    children(); translate([p[3] * p[5], p[4] * p[6], -1]) cube([p[5], p[6], 100]); }
module piece(n, p) {
    d = bdata(n); B = d[1];
    if (p[0] == "wall") let(b = B[p[1]]) cell(p) translate([-wu0(b, p[2]), 0, 0]) wall_local(b, p[2]);
    if (p[0] == "roof") cell(p) roof_flat(B[p[1]]);
    if (p[0] == "ridge") let(b = B[p[1]]) cell(p) cube([b[2] + 2 * b[8], 0.9, max(0.12, mm(0.6))]);
    if (p[0] == "arch") let(b = B[p[1]], hs = (b[2] + 2 * b[8]) / p[2])
        translate([b[7] + RT, -(arch_zmin(b) - RT), -p[3] * hs]) intersection() {
            linear_extrude(b[2] + 2 * b[8]) arch_profile(b);
            translate([-100, -100, p[3] * hs]) cube([300, 300, hs]);
        }
    if (p[0] == "floor") cell(p) floor_flat(B[p[1]]);
    if (p[0] == "plat") cell(p) platform_flat(d[3][p[1]]);
    if (p[0] == "x") let(e = d[2][p[1]]) translate([p[5] / 2, p[6] / 2, e[0] == "box" ? 0 : 1]) extra_shape(e);
}

// ---- output -----------------------------------------------------------------------------
scale(304.8 / SCALE) {
    if (PART == "all") {
        if (BLDG == "yard") for (s = SCENE) translate([s[1], s[2], 0]) building(s[0]);
        else building(BLDG);
    } else {
        P = pieces(BLDG, PART);
        if (SECTION > 0) piece(BLDG, P[SECTION - 1]);
        else for (k = [0:1:len(P) - 1]) translate([0, offs(P, k), 0]) piece(BLDG, P[k]);
    }
}
// pieces in this part (shown in the console)
echo(str(BLDG, " ", PART, ": ", PART == "all" ? 0 : len(pieces(BLDG, PART)), " pieces"));
