// =====================================================================
// Rib Side Works - Amtrak shared library  (AM-00, 1 Dec 2026)
// RSW\export\Passenger cars\Amtrak\common\amtrak_common.scad
//
// Shared code for every Amtrak car kit (AM-01 .. AM-10).
// Kits must stay stand-alone single files: at release, paste this file's
// text into the kit (as scad_common.py does for the MILW fleet) instead
// of using include<>. While designing, include<> is fine.
//
// Decisions (Tom, 1 Dec 2026):
//   - Amtrak cars live in their own folder: export\Passenger cars\Amtrak
//   - Default paint: Phase VII
//   - Printer: Bambu P1S (256 x 256 x 256 mm). Every scale is cut into
//     sections that fit the bed (section_plan): an 85 ft car is about
//     G 4-5 pieces, O 3 pieces, HO 2 pieces. Joints snap to window piers.
//
// Anything marked ESTIMATE is a best guess until a drawing or photo says
// otherwise.
// =====================================================================

// ---------- scale ----------------------------------------------------
// SCALE is set by the kit: "G" (1:29), "O" (1:48), "HO" (1:87)
function scale_ratio(s) = s == "G" ? 29 : s == "O" ? 48 : 87;
function ft(x, s)   = x * 304.8 / scale_ratio(s);   // prototype feet -> mm
function inch(x, s) = x * 25.4  / scale_ratio(s);   // prototype inches -> mm

// ---------- printer bed (Bambu P1S) ----------------------------------
BED_X = 256; BED_Y = 256; BED_Z = 256;
BED_MARGIN = 10;                       // keep clear of the bed edge
function bed_usable() = BED_X - 2 * BED_MARGIN;          // 236 mm
// a long thin part laid corner to corner
function fits_diagonal(len, w) = (len + w) / sqrt(2) <= bed_usable();

// number of sections a body of length L (mm) needs on the P1S
function sections_needed(L) = ceil(L / bed_usable());

// Split points: start from an even split, then move each joint to the
// nearest window pier (pier list in mm from the A end) so the cut never
// goes through a window. piers = [] keeps the even split.
function _nearest(x, list) =
    len(list) == 0 ? x :
    let(d = [for (p = list) abs(p - x)], m = min(d))
    [for (i = [0:len(list)-1]) if (d[i] == m) list[i]][0];
function section_joints(L, n, piers = []) =
    [for (i = [1:n-1]) _nearest(L * i / n, piers)];
function _longest(L, j) = max([for (i = [0:len(j)]) (i == len(j) ? L : j[i]) - (i == 0 ? 0 : j[i-1])]);
// Joints for the P1S: fewest sections whose pieces all fit the bed after
// snapping to piers. Use this one in kits.
function section_plan(L, piers = [], n = 0) =
    let(nn = n == 0 ? sections_needed(L) : n,
        j = section_joints(L, nn, piers))
    (_longest(L, j) <= bed_usable() || nn > 12) ? j : section_plan(L, piers, nn + 1);

// Keep only section i (0 based) of a body that runs along X from 0 to L.
// joints = section_joints(...). Body must be centred on Y = 0, Z >= 0.
module keep_section(i, joints, L, big = 2000) {
    x0 = i == 0 ? -big : joints[i-1];
    x1 = i == len(joints) ? L + big : joints[i];
    intersection() {
        children();
        translate([x0, -big/2, -big/2]) cube([x1 - x0, big, big]);
    }
}

// Alignment pin holes on a joint face (cut them from both sections; print
// two pins from PIN_D filament or 1.75 mm brass rod in HO).
// y_list / z_list: where on the joint face the pins go.
PIN_D_BY_SCALE = [["G", 3.0], ["O", 2.0], ["HO", 1.8]];
function pin_d(s) = [for (p = PIN_D_BY_SCALE) if (p[0] == s) p[1]][0];
module joint_pin_holes(x, y_list, z_list, s, depth = 8) {
    for (y = y_list, z = z_list)
        translate([x, y, z]) rotate([0, 90, 0])
            cylinder(d = pin_d(s) + 0.2, h = 2 * depth, center = true, $fn = 24);
}

// ---------- fluted stainless side ------------------------------------
// Budd-style fluting (Amfleet, Viewliner, Heritage cars). Horizon cars are
// aluminium with flat sides: use FLUTES = false.
// ESTIMATE: flute pitch 2 in, depth 0.25 in, flat width 1 in.
FLUTE_PITCH_IN = 2.0;
FLUTE_DEPTH_IN = 0.25;
FLUTE_FLAT_IN  = 1.0;
MIN_FEATURE_MM = 0.25;   // smallest raised detail a 0.4 mm nozzle shows
// Flutes are skipped in a scale where they would be too fine to print.
function flutes_printable(s) = inch(FLUTE_DEPTH_IN, s) >= MIN_FEATURE_MM * 0.6;

// A panel of horizontal flutes, length L (mm, along X), height H (mm, Z).
// Raised ribs stand out by the flute depth on the +Y face.
module fluted_panel(L, H, s, flutes = true) {
    p = inch(FLUTE_PITCH_IN, s);
    d = max(inch(FLUTE_DEPTH_IN, s), MIN_FEATURE_MM);
    w = inch(FLUTE_FLAT_IN, s);
    if (flutes && flutes_printable(s)) {
        n = floor(H / p);
        for (k = [0 : n - 1])
            translate([0, 0, k * p + (p - w) / 2]) cube([L, d, w]);
    }
}

// ---------- coupler pad (Kadee) --------------------------------------
// Box pad under the end sill with a screw hole. ESTIMATE sizes per scale:
//   G  : Kadee #1 G-scale (pad 16 x 12, M2.5 screw)
//   O  : Kadee #740/#805 (pad 10 x 8, 2-56 screw)
//   HO : Kadee #5 / #148 box (pad 7 x 6, 2-56 screw)
KADEE = [["G", [16, 12, 4.0, 2.2]], ["O", [10, 8, 3.0, 1.8]], ["HO", [7, 6, 2.0, 1.8]]];
function kadee(s) = [for (k = KADEE) if (k[0] == s) k[1]][0];
module coupler_pad(s) {
    k = kadee(s);
    difference() {
        translate([-k[0]/2, -k[1]/2, -k[2]]) cube([k[0], k[1], k[2]]);
        cylinder(d = k[3], h = 3 * k[2], center = true, $fn = 20);
    }
}

// ---------- paint phases ---------------------------------------------
// Colours are for OpenSCAD preview and the Blender material step
// (same table in amtrak_phases.json). Hex values are ESTIMATES until
// matched to photos.
// [name, body, band_top, band_mid, band_bottom, note]
PHASES = [
  ["RAINBOW", "#B0B4B8", "#B0B4B8", "#B0B4B8", "#B0B4B8", "predecessor paint - set per car (MILW orange/maroon, UP yellow/grey)"],
  ["I",   "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "1972: red/blue window band, inverted-arrow logo"],
  ["II",  "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "1975: wide red over wide blue, no arrow"],
  ["III", "#B0B4B8", "#C8102E", "#FFFFFF", "#0033A0", "about 1979: three equal red/white/blue stripes"],
  ["IIIB","#B0B4B8", "#A6192E", "#FFFFFF", "#1F3D7A", "2013 on: Viewliner II variant of Phase III"],
  ["IV",  "#B0B4B8", "#A6192E", "#1F3D7A", "#A6192E", "1993: thick deep blue with two thin red stripes"],
  ["VI",  "#B0B4B8", "#A6192E", "#1F3D7A", "#A6192E", "2002 on (IVb): Phase IV stripes, new logo"],
  ["VII", "#B0B4B8", "#14213D", "#FFFFFF", "#C8102E", "2022 on: midnight blue and red separated by white arcs; door accent colour by class"],
  ["MIDWEST", "#E6E8EA", "#C8102E", "#C8102E", "#C8102E", "Amtrak Midwest Venture: white body, red lower stripe, midnight blue end blocks with dot fade (blocks not modelled)"]
];
// Phase VII door accent colours by class (ESTIMATE hex)
CLASS_ACCENT = [["COACH", "#2E9E4F"], ["BUSINESS", "#6CB4E4"], ["FIRST", "#C8102E"]];

function phase_row(name) = [for (p = PHASES) if (p[0] == name) p][0];
function phase_body(name) = phase_row(name)[1];
function phase_bands(name) = [phase_row(name)[2], phase_row(name)[3], phase_row(name)[4]];
function class_accent(c) = [for (a = CLASS_ACCENT) if (a[0] == c) a[1]][0];

// Paints a window band in preview: three stripes of equal height between
// z0 and z1 on the +Y face. (For printing, colour comes from the AMS or
// paint; this is a preview / Blender guide only.)
module phase_band(L, z0, z1, phase, y = 0, t = 0.05) {
    b = phase_bands(phase);
    h = (z1 - z0) / 3;
    for (k = [0:2])
        color(b[2 - k]) translate([0, y, z0 + k * h]) cube([L, t, h]);
}

// ---------- print report ---------------------------------------------
module amtrak_print_report(name, L_mm, W_mm, H_mm, s, diag_ok = true, joints = undef) {
    n = joints == undef ? sections_needed(L_mm) : len(joints) + 1;
    echo(str("RSW Amtrak | ", name, " | ", s, " 1:", scale_ratio(s),
             " | body ", round(L_mm), " x ", round(W_mm), " x ", round(H_mm), " mm",
             " | P1S sections: ", n,
             (s == "HO" && diag_ok && fits_diagonal(L_mm, W_mm)) ? " (or 1 piece diagonal)" : "",
             H_mm > BED_Z ? " | WARNING: taller than the bed" : ""));
}

// ---- Diaphragm and faceplate: Amtrak D-00-2031 Rev I (Spec 332 Rev 4) ----
// Common to Amfleet, Viewliner I/II, Horizon, Superliner. Read from the drawing 12/01/26 (TDQ-AM-32).
// Faceplate 45.00 w x 89.62 h; opening 38.63 x 75.63 (6.25 top border, 7.75 below opening).
// Bottom of opening = top of walkplate. Walkplate 34.25 wide. Faceplate 10.00 +/-.25 out from the
// inner mounting plate uncoupled, 8.19 coupled. Inner mounting plate 51.88 wide, bolts 8 x 8.00 = 64.00.
// TS 1139 6.7: foot plate 53 +/-0.5 in ATOR (single level); faceplate ~2 in beyond coupler pulling face.
// Thickness of faceplate/covering not dimensioned: ESTIMATE.
DIA_FP_W = 45.00;  DIA_FP_H = 89.62;
DIA_OPEN_W = 38.63; DIA_OPEN_H = 75.63; DIA_OPEN_BOT = 7.75;
DIA_WALK_W = 34.25; DIA_WALK_SL = 53.0;          // single-level foot plate, in ATOR
DIA_WALK_BL = 104.5;   // bi-level: end door on the upper floor, PRIIA 305-001 1.4.3.1 (new car; ESTIMATE for Superliner I/II)
function dia_walk_z(bilevel = false) = bilevel ? DIA_WALK_BL : DIA_WALK_SL;
DIA_OUT_UNCPL = 10.00; DIA_OUT_CPL = 8.19;
DIA_MTG_W = 51.88;
DIA_FP_T = 1.0;    // ESTIMATE
DIA_WALL = 2.0;    // ESTIMATE, bellows wall for printing
// Local frame: x out from the end sheet (x=0), y across the car (centred), z above top of rail.
module amtrak_diaphragm(s, walk_z = DIA_WALK_SL, coupled = false, walkplate = true) {
    out = coupled ? DIA_OUT_CPL : DIA_OUT_UNCPL;
    z0 = walk_z - DIA_OPEN_BOT;                 // bottom of faceplate
    // faceplate frame
    translate([inch(out - DIA_FP_T, s), -inch(DIA_FP_W / 2, s), inch(z0, s)])
        difference() {
            cube([inch(DIA_FP_T, s), inch(DIA_FP_W, s), inch(DIA_FP_H, s)]);
            translate([-1, inch((DIA_FP_W - DIA_OPEN_W) / 2, s), inch(DIA_OPEN_BOT, s)])
                cube([inch(DIA_FP_T, s) + 2, inch(DIA_OPEN_W, s), inch(DIA_OPEN_H, s)]);
        }
    // flexible covering (plain hollow box; real part is a black neoprene bellows)
    translate([0, -inch(DIA_FP_W / 2, s), inch(z0, s)])
        difference() {
            cube([inch(out - DIA_FP_T, s), inch(DIA_FP_W, s), inch(DIA_FP_H, s)]);
            translate([-1, inch(DIA_WALL, s), inch(DIA_WALL, s)])
                cube([inch(out, s) + 2, inch(DIA_FP_W - 2 * DIA_WALL, s), inch(DIA_FP_H - 2 * DIA_WALL, s)]);
        }
    // walkplate, top at walk_z
    if (walkplate)
        translate([0, -inch(DIA_WALK_W / 2, s), inch(walk_z - 0.5, s)])
            cube([inch(out, s), inch(DIA_WALK_W, s), inch(0.5, s)]);
}
