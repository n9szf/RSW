// =====================================================================
// Rib Side Works - Milwaukee Road Terminal (Transfer) Caboose
// Prototype: MILW 01738 (now at East Troy Railroad Museum)
//   built 1956 by the Milwaukee Road on an L-3 (USRA heavy 2-8-2)
//   tender frame, reusing the tender's Andrews trucks.
// Series 01731-01740.
//
// v3 (11/17/2026): proportions from Tom's ETRM photos of 01738 and the Walthers HO
//   model of 01731 (same series; BLT 8-57, LT WT 45700); details from Kehoe
//   "Milwaukee Road's Steel Cabooses" ch.3 and a ctcpix close-up of the end and steps.
//   Not yet checked against a drawing.
// v7 (12/15/2026): curved hand rail now sweeps from the post back toward the cab, down to the side
//   sill (photos, Walthers 01731); flatter roof with a thin edge (TDQ-870); short vent pipe beside
//   the stack, SMALL_SIDE_WIN option (2010 photo, TDQ-871); as-built option ETRM_TODAY = false adds
//   poling pockets and marker lamp brackets on the end sills, a T roof walk with signal stands and one
//   end ladder (TDQ-872 / TDQ-544); interior from the 1966 plan, part "interior" (TDQ-873).
// v6 (12/15/2026): frame reworked to the 1966 Car and Locomotive Cyclopedia floor plan of the
//   MILW terminal caboose (TDQ-869): 30 ft 0 3/4 in over end sills, deck plates 8 ft 6 1/2 in,
//   end sills 9 ft 7 in (A end) and 8 ft 11 in (B end), truck centres 14 ft 4 1/2 in, platforms
//   9 ft 2 1/4 in (A) and 8 ft 10 1/2 in (B), stairs 2 ft 5 7/8 in, end doors 2 ft 3 1/4 in.
//   Frame built of C channel (Tom): side sills are channels with the flanges facing out, centre
//   sill two channels back to back, channel crossbearers.  A end = -X, B end = +X.
// v5 (12/15/2026): trucks are the printed Andrews truck from the shared truck library
//   (RSW / export / Trucks / Freight Andrews 5 ft 6 in (transfer caboose)), G and O; HO uses
//   bought trucks. Body bolster made shallower to clear the sideframe tops, with a centre pad
//   down to the truck centre plate (22 mm above rail in G) and a pilot hole for the pivot screw.
// v4 (11/21/2026): Tom - no raised lettering; THE MILWAUKEE ROAD, the road numbers and the
//   sill stencils will be decals. LETTERING = "decal" (default) leaves them off the model and
//   the print parts; "raised" puts the old raised letters back.
//   Verify against Kehoe "Milwaukee Road's Steel Cabooses" (MRHA) and the
//   5/2/1967 drawing "Terminal Caboose 01731-01740", or measure 01738.
//
// Stand-alone kit file: no libraries needed.  OpenSCAD 2021+.
// Contact: ribsideworks@gmail.com
// =====================================================================

/* [Scale and part] */
SCALE = "G";        // [G:G 1:29, O:O 1:48, HO:HO 1:87]
PART  = "assembled"; // [assembled, deck, cab, roof, railings, truck, brake_wheel, lettering]

/* [Options] */
ETRM_TODAY   = true;   // true = as at East Troy now: no roof walk or roof handles
WINDOWS_PLATED = false; // true = later FRA-era plated-over side windows
SMALL_SIDE_WIN = false; // true = small extra window near the A end of the -Y side (2010 photo; check at ETRM - TDQ-871)
SHOW_INTERIOR  = true;  // interior from the 1966 plan in the assembled view
SHOW_TRUCKS  = true;    // stand-in trucks in the assembled view
ROAD_NO      = "01738";  // road number on the cab sides (decal; drawn only when LETTERING = "raised")
LETTERING    = "decal";  // [decal:Decals - plain sides, raised:Raised printed letters]

/* [Print] */
MIN_WALL = 0.8;     // mm, smallest printable feature

$fn = 32;

// ---------------- scale ----------------
RATIO = SCALE=="G" ? 29 : SCALE=="O" ? 48 : 87.1;
function mm(inch)  = inch*25.4/RATIO;           // prototype inches -> model mm
function mmt(inch) = max(mm(inch), MIN_WALL);   // thin parts never below MIN_WALL
function ft(f, i=0) = f*12 + i;                  // feet + inches -> inches

// ---------------- prototype dimensions (inches) - BEST GUESS ----------------
PLAT_A     = ft(9,2.25);    // A end (-X): cab end sheet to end sill face   (1966 Cyclopedia plan)
PLAT_B     = ft(8,10.5);    // B end (+X)                                    (plan)
DECK_L     = ft(12) + PLAT_A + PLAT_B;   // over end sills: 30 ft 0 3/4 in   (plan)
DECK_W     = ft(8,6.5);     // over deck plates                              (plan)
END_W_A    = ft(9,7);       // end sill width, A end                         (plan)
END_W_B    = ft(8,11);      // end sill width, B end                         (plan)
END_T_A    = 10;            // end sill thickness (along the car), A end     (plan: 10 in to the stair)
END_T_B    = 6.25;          // B end                                         (plan: 8'10-1/2" less stair and platform)
PLATE_T    = 2.5;           // deck plate (shown thicker than the 3/8 in prototype, for printing)
SILL_D     = 12;            // side sill channel depth (web)                 ESTIMATE from photos
FLANGE_W   = 3.5;           // channel flange width                          ESTIMATE
CHAN_T     = 0.6;           // channel web / flange thickness (MIN_WALL applies)
function end_w(e) = e < 0 ? END_W_A : END_W_B;
function end_t(e) = e < 0 ? END_T_A : END_T_B;
DECK_TOP   = ft(4);         // top of deck above rail (photos)
TRUCK_CTR  = ft(14,4.5);    // truck centres (1966 Cyclopedia plan; TDQ-537 closed)
WHEEL_D    = 33;            // wheel diameter
WHEELBASE  = ft(5,6);       // Andrews tender truck
TRUCK_PLATE_IN = 22*29/25.4;  // truck centre plate top above rail (library: 22 mm in G, same prototype height in O)
PILOT_D    = SCALE=="G" ? 2.5 : SCALE=="O" ? 1.6 : 1.8;   // pilot hole: M3 (G), M2 (O), 2-56 (HO bought trucks)

CAB_L      = ft(12);        // cab length (forum, MRHA plans; photos agree)
CAB_X      = (PLAT_A - PLAT_B)/2;   // cab centre from deck centre: 1 7/8 in toward the B end (plan)
CAB_W      = ft(8,8);       // cab width
CAB_WALL_H = ft(6,10);      // deck to eave (photo ratios)
ROOF_RISE  = 2;             // eave to roof centre: nearly flat (photos, TDQ-870)
ROOF_OVER  = 1.5;           // roof overhang past the walls (photos)
WALL_T     = 2.5;           // steel sheet + framing, shown thick for printing
OVERALL_H  = ft(14);        // rail to top of signal stands (ETRM page)

DOOR_W = 27.25; DOOR_H = ft(6,6);  DOOR_WIN_W = 18; DOOR_WIN_H = 18; DOOR_WIN_SILL = 52;   // closed door with window (photos)
END_WIN_W = 24; END_WIN_H = 26; END_WIN_SILL = 38;
SIDE_WIN_W = 27; SIDE_WIN_H = 25; SIDE_WIN_SILL = 32;   // one two-pane window per side (photo)
SIDE_WIN_X = [0];                  // window centred on the side

RAIL_H   = 36;     // platform railing height above deck (Walthers)
RAIL_D   = 1.5;    // pipe railing diameter
STEP_W   = 29.875; STEP_RISE = 12; STEPS = 3; STEP_D = 11;   // corner stair 2 ft 5 7/8 in (plan), 3 grating treads (C1 photo = 01738)

WALK_L = CAB_L - 6; WALK_W = 20; WALK_T = 2;
STAND_H = OVERALL_H - (DECK_TOP + CAB_WALL_H + ROOF_RISE);  // signal stand height above roof

// =====================================================================
// helpers
module box(l,w,h) { translate([-l/2,-w/2,0]) cube([l,w,h]); }
module pipe(p1, p2, d) {   // pipe between two points (mm)
    hull() { translate(p1) sphere(d=d, $fn=12); translate(p2) sphere(d=d, $fn=12); }
}

// =====================================================================
// DECK (tender frame, C channel) - origin: deck top center at z = 0
module channel(len, depth, flange, dir) {   // along X; web in the YZ plane at y = 0, flanges toward +dir*Y; top at z = 0
    t = mmt(CHAN_T);
    translate([-len/2, dir > 0 ? 0 : -t, -depth]) cube([len, t, depth]);                 // web
    for (z = [-depth, -t]) translate([-len/2, dir > 0 ? 0 : -flange, z]) cube([len, flange, t]);   // flanges
}
module deck() {
    L = mm(DECK_L); W = mm(DECK_W); pt = mmt(PLATE_T); sd = mm(SILL_D); fw = mm(FLANGE_W);
    yw = W/2 - fw;                           // side sill web, flanges reach the deck edge
    difference() {
        union() {
            // deck plates
            translate([0,0,-pt]) box(L, W, pt);
            // side sills: C channel, flanges facing out
            for (s=[-1,1]) translate([0, s*yw, -pt]) channel(L - 2*mm(6), sd, fw, s);
            // centre sill: two channels back to back
            for (s=[-1,1]) translate([0, s*mm(6.5), -pt]) channel(L - 2*mm(6), sd + mm(2), mm(3), s);
            // crossbearers (channel) between centre sill and side sills
            for (x=[-mm(CAB_L)/2 + mm(CAB_X), mm(CAB_L)/2 + mm(CAB_X), -mm(110), mm(110)])
                for (s=[-1,1]) translate([x, s*(mm(6.5) + yw)/2, -pt]) rotate([0,0,90])
                    channel(yw - mm(6.5) - 0.2, mm(8), mm(3), 1);
            // end sills: deep tender castings, wider than the deck, ends tapered underneath
            for (e=[-1,1]) translate([e*(L/2 - mm(end_t(e))/2), 0, 0])
                hull() {
                    translate([0,0,-pt]) box(mm(end_t(e)), mm(end_w(e)), pt);
                    translate([0,0,-pt - sd - mm(6)]) box(mm(end_t(e)), mm(end_w(e)) - mm(16), sd + mm(6));
                }
            // body bolsters: shallow enough to clear the truck sideframe tops (32 in above rail),
            // with a centre pad down to the truck centre plate
            for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,-pt - sd])
                box(mm(14), 2*yw, sd);
            for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,-mm(DECK_TOP - TRUCK_PLATE_IN)])
                box(mm(14), mm(40), mm(DECK_TOP - TRUCK_PLATE_IN));
            // tread-plate texture (raised strips) on the open platforms
            for (e=[-1,1]) let(x0 = CAB_X + e*CAB_L/2, x1 = e*(DECK_L/2 - end_t(e)))
                for (i=[0:5]) translate([mm(x0 + (i+0.5)*(x1-x0)/6), 0, 0])
                    box(mmt(1), W - mm(8), mmt(0.5));
        }
        // coupler pocket openings in the end sills
        for (e=[-1,1]) translate([e*L/2, 0, -pt - sd])
            box(mm(2*end_t(e)) + 1, mm(10), mm(8));
        // stair notches: side sill cut away over each corner stair, deck plate kept (990025 / C1 photos)
        for (e=[-1,1]) for (s=[-1,1]) let(xo = step_x(e)[0], xi = step_x(e)[1])
            translate([(xo+xi)/2, s*(W/2 - mm(STEP_D)/2 + mm(1)), -pt - sd - mm(8)])
                box(abs(xo-xi) - 2*mmt(1.2), mm(STEP_D) + mm(2), sd + mm(8) - 0.01);
        // truck pivot screw pilot holes (into the centre pad)
        for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,-mm(DECK_TOP - TRUCK_PLATE_IN) - 1]) cylinder(d=PILOT_D, h=mm(DECK_TOP - TRUCK_PLATE_IN - 4), $fn=16);
    }
    corner_steps();
}

// Corner stairs (photos of C1, 01738 and the ctcpix close-up): at each deck corner, flush
// with the car side, two solid black side plates hang from the deck down to the bottom
// tread; the end-side plate tapers in toward the bottom. Three open-grating treads
// (light galvanised in the photos) sit between them; the front is open.
function step_x(e) = [e*(mm(DECK_L)/2 - mm(end_t(e))), e*(mm(DECK_L)/2 - mm(end_t(e)) - mm(STEP_W))];  // [end plate, inner plate]: stair starts at the end sill
module corner_steps() {          // black side plates and back
    pl = mmt(1.2);
    for (e=[-1,1]) for (s=[-1,1]) {
        xo = step_x(e)[0]; xi = step_x(e)[1];
        yf = s*(mm(DECK_W)/2);                   // front (car side)
        yb = yf - s*mm(STEP_D);                  // back
        bot = -STEPS*mm(STEP_RISE) - mmt(1.5);
        // inner plate: full depth, deck to bottom tread
        translate([xi, (yf+yb)/2, bot]) box(pl, mm(STEP_D), -bot);
        // end plate: full depth at the top, tapering in toward the bottom
        hull() {
            translate([xo, (yf+yb)/2, -0.01]) box(pl, mm(STEP_D), 0.01);
            translate([xo - e*mm(6), (yf+yb)/2, bot]) box(pl, mm(STEP_D), mmt(1.5));
        }
        // back plate behind the lower treads
        translate([(xo+xi)/2, yb + s*pl/2, bot]) box(abs(xo-xi), pl, -bot - mm(SILL_D));
        // tread supports (angles on the side plates)
        for (k=[1:STEPS]) for (x=[xi + e*pl, xo - e*mm(6)*k/STEPS - e*pl])
            translate([x, (yf+yb)/2, -k*mm(STEP_RISE) - mmt(1.5)]) box(pl, mm(STEP_D), mmt(1.5));
    }
}
module corner_treads() {         // open grating treads (render colour: galvanised)
    for (e=[-1,1]) for (s=[-1,1]) {
        xo = step_x(e)[0]; xi = step_x(e)[1];
        yf = s*(mm(DECK_W)/2);
        for (k=[1:STEPS]) {
            x0 = xi + e*mmt(1.2); x1 = xo - e*mm(6)*k/STEPS - e*mmt(1.2);
            translate([(x0+x1)/2, yf - s*mm(STEP_D)/2, -k*mm(STEP_RISE)])
            difference() {
                box(abs(x1-x0), mm(STEP_D), mmt(1.5));
                // grating slots
                for (n=[-3:3]) translate([n*abs(x1-x0)/8, 0, -0.1]) box(mmt(1), mm(STEP_D) - mmt(2.5), mmt(1.5) + 0.2);
            }
        }
    }
}

// =====================================================================
// CAB - sits on deck at z = 0
module cab_shell() {
    h = mm(CAB_WALL_H);
    t = mmt(WALL_T);
    difference() {
        box(mm(CAB_L), mm(CAB_W), h);
        translate([0,0,-0.1]) box(mm(CAB_L)-2*t, mm(CAB_W)-2*t, h+0.2);
        // end doors (offset toward the left side as seen from the platform) and end windows
        for (e=[-1,1]) {
            translate([e*mm(CAB_L)/2, e*mm(16), mm(DOOR_WIN_SILL)]) box(4*t, mm(DOOR_WIN_W), mm(DOOR_WIN_H));
            translate([e*mm(CAB_L)/2, -e*mm(22), mm(END_WIN_SILL)]) box(4*t, mm(END_WIN_W), mm(END_WIN_H));
        }
        // small extra side window near the A end, -Y side (2010 photo)
        if (SMALL_SIDE_WIN) translate([-mm(CAB_L)/2 + mm(14), -mm(CAB_W)/2, mm(44)]) box(mm(12), 4*t, mm(14));
        // side windows
        if (!WINDOWS_PLATED)
            for (s=[-1,1]) for (x=SIDE_WIN_X)
                translate([x, s*mm(CAB_W)/2, mm(SIDE_WIN_SILL)]) box(mm(SIDE_WIN_W), 4*t, mm(SIDE_WIN_H));
    }
    // window frames / plates
    for (s=[-1,1]) for (x=SIDE_WIN_X)
        translate([x, s*(mm(CAB_W)/2), mm(SIDE_WIN_SILL)-mmt(1.5)])
            difference() {
                box(mm(SIDE_WIN_W)+2*mmt(1.5), mmt(0.8)*2, mm(SIDE_WIN_H)+2*mmt(1.5));
                if (!WINDOWS_PLATED) translate([0,0,mmt(1.5)]) box(mm(SIDE_WIN_W), mmt(0.8)*4, mm(SIDE_WIN_H));
            }
    // drip header over the side window
    for (s=[-1,1]) for (x=SIDE_WIN_X)
        translate([mm(x), s*(mm(CAB_W)/2 + mmt(1)/2), mm(SIDE_WIN_SILL + SIDE_WIN_H + 3)]) box(mm(SIDE_WIN_W + 10), mmt(1)*2, mmt(1.5));
    // centre mullion: two-pane sash
    if (!WINDOWS_PLATED) for (s=[-1,1]) for (x=SIDE_WIN_X)
        translate([x*25.4/RATIO, s*(mm(CAB_W)/2 - mmt(WALL_T)/2), mm(SIDE_WIN_SILL)]) box(mmt(2), mmt(WALL_T), mm(SIDE_WIN_H));
    // door frames
    for (e=[-1,1]) translate([e*mm(CAB_L)/2, e*mm(16), 0])
        difference() {   // door outline (raised frame) with its window left open
            box(mmt(0.8)*2, mm(DOOR_W)+2*mmt(1.5), mm(DOOR_H)+mmt(1.5));
            translate([0,0,-0.1]) box(mmt(0.8)*4, mm(DOOR_W), mm(DOOR_H));
        }
    for (e=[-1,1]) translate([e*(mm(CAB_L)/2 + mmt(0.6)), e*mm(16), mm(DOOR_H)/2])
        box(mmt(0.6), mmt(1.5), mmt(1.5)*2);   // door knob
    // vertical corner posts (angle iron)
    for (e=[-1,1]) for (s=[-1,1])
        translate([e*(mm(CAB_L)/2), s*(mm(CAB_W)/2), 0]) box(mmt(2), mmt(2), h);
    // ladders on each end (right side of door)
    if (!ETRM_TODAY) cab_ladder(-1);    // one end ladder, A end (HO 990025)
    // grab irons beside doors
    for (e=[-1,1]) for (k=[-1,1])
        translate([e*(mm(CAB_L)/2 + mmt(2)), e*mm(16) + k*(mm(DOOR_W)/2 + mm(4)), mm(30)])
            box(mmt(RAIL_D), mmt(RAIL_D), mm(36));
}

module cab_ladder(e) {
    y = e*mm(26);
    x = e*(mm(CAB_L)/2 + mm(5));
    top = mm(CAB_WALL_H + ROOF_RISE) + mm(4);
    for (k=[-1,1]) translate([x, y + k*mm(8), 0]) box(mmt(1.5), mmt(1.5), top);
    for (z=[mm(16): mm(16): top-0.1]) translate([x, y, z]) box(mmt(1.2), mm(18), mmt(1.2));
    for (k=[-1,1]) translate([e*(mm(CAB_L)/2 + mm(2.5)), y + k*mm(8), mm(12)]) box(mm(5), mmt(1.2), mmt(1.2));
}

// ---------------- interior (1966 Cyclopedia floor plan) ----------------
// Inside 11 ft 4 1/4 in x 8 ft 0 1/4 in. Plan left = A end (-X), plan top = +Y.  Origin: cab centre, floor.
module interior() {
    IL = 136.25; IW = 96.25; x0 = -IL/2; y0 = -IW/2;
    function P(x, y) = [mm(x0 + x), mm(y0 + y)];   // inches from the A-end wall and the -Y wall
    translate([0,0,0]) box(mm(IL), mm(IW), mmt(1));                                        // floor
    translate(concat(P(32, 70), [0])) box(mm(24), mm(16), mm(28));                          // oil stove
    translate(concat(P(32, 70), [mm(28)])) cylinder(d=mm(6), h=mm(CAB_WALL_H - 28), $fn=16); //   stove pipe
    translate(concat(P(16, 16), [0])) box(mm(30), mm(28), mm(16));                          // dry hopper
    translate(concat(P(16, 16), [mm(16)])) cylinder(d=mm(14), h=mm(2), $fn=24);             //   seat ring
    for (seat = [[P(64, 76), 45], [P(64, 13), 26]])                                       // reversible seats
        translate(concat(seat[0], [0])) { box(mm(20), mm(seat[1]), mm(17)); translate([mm(8), 0, 0]) box(mm(4), mm(seat[1]), mm(34)); }
    translate(concat(P(100, 14), [0])) { box(mm(26), mm(26), mm(29)); translate([0,0,mm(29)]) cylinder(d1=mm(8), d2=mm(4), h=mm(12), $fn=16); } // table + lamp
    translate(concat(P(126, 8), [0])) box(mm(18), mm(14), mm(40));                          // fusee box
    translate(concat(P(124, 82), [0])) box(mm(22), mm(24), mm(36));                         // 60 gal fuel oil tank
    translate(concat(P(124, 86), [mm(36)])) cylinder(d=mm(14), h=mm(20), $fn=24);           // water cooler above
    translate(concat(P(110, 90), [0])) cylinder(d=mm(7), h=mm(26), $fn=16);                 // fire extinguisher
    for (r = [P(42, 60), P(70, 52), P(70, 34)])                                            // 1 in pipe safety rods
        translate(concat(r, [0])) cylinder(d=mmt(1.2), h=mm(CAB_WALL_H), $fn=12);
    translate(concat(P(130, 56), [0])) box(mm(10), mm(26), mm(32));                         // conductor's desk
}

// ---------------- roof (separate print) ----------------
module roof() {
    over = mm(ROOF_OVER);
    L = mm(CAB_L) + 2*over; W = mm(CAB_W) + 2*over;
    rise = mm(ROOF_RISE); t = mmt(1.5);
    // shallow arched roof from a scaled cylinder segment
    r = (pow(W/2,2) + rise*rise)/(2*rise);
    intersection() {
        translate([0,0,-(r-rise)]) rotate([0,90,0]) difference() {
            cylinder(r=r, h=L, center=true, $fn=180);
            cylinder(r=r-t, h=L+1, center=true, $fn=180);
        }
        translate([0,0,-t]) box(L, W, rise + 2*t);
    }
    // drip edge along the eaves
    for (s=[-1,1]) translate([0, s*(W/2 - mmt(1)/2), -t]) box(L, mmt(1), t + mmt(1));
    // roof walk on stand-offs, T-shaped: a cross walk at the ladder (A) end (HO 990025) - gone at ETRM today
    if (!ETRM_TODAY) {
        translate([0,0,rise + mm(3)]) box(mm(WALK_L), mm(WALK_W), mmt(WALK_T));
        translate([-mm(WALK_L)/2 + mm(WALK_W)/2, 0, rise + mm(3)]) box(mm(WALK_W), mm(CAB_W) - mm(8), mmt(WALK_T));
        for (x=[-1,0,1]) translate([x*mm(WALK_L)/2.4, 0, rise - t]) box(mmt(3), mm(WALK_W)-mm(4), mm(3)+t);
        for (y=[-1,1]) translate([-mm(WALK_L)/2 + mm(WALK_W)/2, y*(mm(CAB_W)/2 - mm(14)), rise - t]) box(mm(WALK_W)-mm(4), mmt(3), mm(3)+t);
    }
    // smoke jack (stove stack), offset to one side
    stack_h = OVERALL_H - (DECK_TOP + CAB_WALL_H + ROOF_RISE) - 9;
    translate([mm(CAB_L)/2 - mm(16), -mm(CAB_W)/4, rise - mm(2)]) {
        cylinder(d=mm(8), h=mm(stack_h));
        translate([0,0,mm(stack_h)]) cylinder(d1=mm(8), d2=mm(13), h=mm(5));
        translate([0,0,mm(stack_h+5)]) cylinder(d=mm(13), h=mm(4));
    }
    // short vent pipe beside the stack (2010 photo)
    translate([mm(CAB_L)/2 - mm(30), -mm(CAB_W)/4, rise - mm(2)]) {
        cylinder(d=mmt(3.5), h=mm(14));
        translate([0,0,mm(14)]) cylinder(d=mmt(5), h=mmt(1.5));
    }
    // signal stands at each end of the roof walk + loop handles
    if (!ETRM_TODAY) for (e=[-1,1]) {
        sx = e*(mm(WALK_L)/2 - mm(2));
        for (k=[-1,1]) translate([sx, k*mm(WALK_W)/2, rise + mm(3)])
            cylinder(d=mmt(RAIL_D), h=mm(STAND_H) - mm(3));
        translate([sx, 0, rise + mm(STAND_H) - mmt(RAIL_D)/2])
            rotate([90,0,0]) cylinder(d=mmt(RAIL_D), h=mm(WALK_W), center=true);
        for (k=[-1,1]) translate([sx - e*mm(18), k*(mm(WALK_W)/2 + mm(4)), rise + mm(3)]) {
                cylinder(d=mmt(RAIL_D), h=mm(16));
                translate([e*mm(9),0,mm(16)]) rotate([0,90,0]) cylinder(d=mmt(RAIL_D), h=mm(18), center=true);
                translate([e*mm(18),0,0]) cylinder(d=mmt(RAIL_D), h=mm(16));
            }
    }
}

// =====================================================================
// PLATFORM RAILINGS - around the open deck at each end
module railings() {   // white pipe rails; the posts are black (rail_posts)
    d = mmt(RAIL_D);
    function xc(e) = mm(CAB_X) + e*mm(CAB_L)/2;   // cab face toward end e
    xe = mm(DECK_L)/2 - mm(5);                 // end frame
    ys = mm(DECK_W)/2 - mm(3);                 // near deck side
    gap = mm(STEP_W) + mm(6);                  // opening over corner steps
    h1 = mm(RAIL_H); h2 = mm(RAIL_H*0.45);
    for (e=[-1,1]) for (s=[-1,1]) {
        // rails stop at the post beside the step opening - the corner is open to step onto the deck
        xh = e*(xe - gap);
        pipe([xc(e), s*ys, h1], [xh, s*ys, h1], d);
        pipe([xc(e), s*ys, h2], [xh, s*ys, h2], d);
        // hand-hold: from the top of the post it sweeps back toward the cab and curves down past the
        // deck edge to the side sill, just outside the side rails (ETRM photos, Walthers 01731)
        R  = mm(30);                                   // reach back toward the cab
        zt = h1; zb = -mm(PLATE_T + SILL_D*0.6);       // from post top to the side sill web
        yo = mm(2.5);                                  // stands just outside the side rails
        for (a=[0:10:80]) pipe([xh - e*R*sin(a),    s*(ys + yo*min(1, a/30)),      zb + (zt-zb)*cos(a)],
                               [xh - e*R*sin(a+10), s*(ys + yo*min(1, (a+10)/30)), zb + (zt-zb)*cos(a+10)], d);
        pipe([xh - e*R, s*(ys + yo), zb], [xh - e*R, s*(mm(DECK_W)/2 - mm(FLANGE_W) + mmt(CHAN_T)), zb], d);   // foot into the sill
        // vertical grab on the end-frame side of the opening
        pipe([e*(xe - mm(4)), s*(ys + mm(1)), mm(4)], [e*(xe - mm(4)), s*(ys + mm(1)), h1], d);
        // grab beside each cab corner
        pipe([xc(e) + e*mm(3), s*(ys - mm(2)), mm(10)], [xc(e) + e*mm(3), s*(ys - mm(2)), h1], d);
    }
    // end rail between the end-frame posts
    for (e=[-1,1]) pipe([e*xe, -(ys - mm(4)), h1*0.7], [e*xe, ys - mm(4), h1*0.7], d);
}

module rail_posts() {   // black square posts carrying the white rails
    ys = mm(DECK_W)/2 - mm(3); gap = mm(STEP_W) + mm(6); xe = mm(DECK_L)/2 - mm(5);
    for (e=[-1,1]) for (s=[-1,1]) for (x=[mm(CAB_L)/2 + mm(14), xe - gap])
        translate([e*x, s*ys, 0]) box(mmt(2.5), mmt(2.5), mm(RAIL_H) + mm(2));
}

module end_sill_details() {   // as built: poling pockets and side marker lamp brackets on the end sill ends (torched off at ETRM after 2016)
    for (e=[-1,1]) for (s=[-1,1]) translate([e*(mm(DECK_L)/2 - mm(end_t(e))/2), s*(mm(end_w(e))/2 - mm(5)), -mm(PLATE_T) - mm(8)]) {
        difference() {   // poling pocket: a cup on the end sill face
            translate([e*mm(end_t(e))/2, 0, 0]) rotate([0, 90, 0]) cylinder(d=mm(9), h=mm(3), center=true, $fn=24);
            translate([e*(mm(end_t(e))/2 + mm(1)), 0, 0]) rotate([0, 90, 0]) cylinder(d=mm(6), h=mm(3), center=true, $fn=24);
        }
        translate([0, s*mm(6), mm(4)]) box(mm(4), mm(5), mm(2));          // marker lamp bracket
        translate([0, s*mm(8), mm(6)]) box(mm(4), mmt(1), mm(6));
    }
}

module brake_gear() {   // tall black end frames, rail posts, and an upright brake wheel on each end frame
    xe = mm(DECK_L)/2 - mm(5); ys = mm(DECK_W)/2 - mm(5);
    fh = mm(RAIL_H + 12);                     // end frame height
    for (e=[-1,1]) {
        for (s=[-1,1]) translate([e*xe, s*ys, 0]) box(mm(6), mm(8), fh);         // corner uprights
        translate([e*xe, 0, fh - mm(4)]) box(mm(4), 2*ys + mm(8), mm(4));         // top bar
        translate([e*xe, ys*0.45, 0]) box(mm(3), mm(3), fh);                      // brake post
        // brake wheel, upright, facing outboard
        translate([e*(xe + mm(4)), ys*0.45, fh - mm(14)]) rotate([0,90,0]) brake_wheel();
        translate([e*(xe + mm(2)), ys*0.45, fh - mm(14)]) rotate([0,90,0]) cylinder(d=mmt(1.5), h=mm(6), center=true);
    }
    rail_posts();
    if (!ETRM_TODAY) end_sill_details();
}

module brake_wheel() {
    rotate_extrude($fn=36) translate([mm(8),0]) circle(d=mmt(1.5), $fn=10);
    for (a=[0:60:300]) rotate([0,0,a]) translate([mm(4),0,0]) box(mm(8), mmt(1), mmt(1));
    cylinder(d=mmt(3), h=mmt(1.5), center=true);
}

// =====================================================================
// STAND-IN ANDREWS TRUCK (display only - print the Andrews truck kit from the RSW truck library,
// or bought trucks in HO: Kadee / Tichy Andrews, Cal Scale brass)
module truck() {
    wr = mm(WHEEL_D)/2;
    gauge = SCALE=="G" ? 45 : SCALE=="O" ? 31.75 : 16.5;
    for (x=[-1,1]) translate([x*mm(WHEELBASE)/2,0,wr]) rotate([90,0,0]) {
        for (s=[-1,1]) translate([0,0,s*gauge/2]) cylinder(r=wr, h=mmt(5), center=true, $fn=48);
        cylinder(d=mmt(5), h=gauge+mm(8), center=true);
    }
    // side frames (Andrews: straight top bar, arched bottom bar, journal boxes)
    for (s=[-1,1]) translate([0, s*(gauge/2 + mm(6)), 0]) {
        translate([0,0,wr + mm(6)]) box(mm(WHEELBASE)+mm(20), mmt(4), mm(5));
        hull() { translate([-mm(WHEELBASE)/2,0,wr]) box(mm(6),mmt(4),mm(4));
                 translate([0,0,wr-mm(8)]) box(mm(20),mmt(4),mm(4)); }
        hull() { translate([ mm(WHEELBASE)/2,0,wr]) box(mm(6),mmt(4),mm(4));
                 translate([0,0,wr-mm(8)]) box(mm(20),mmt(4),mm(4)); }
        for (x=[-1,1]) translate([x*mm(WHEELBASE)/2,0,wr-mm(5)]) box(mm(12),mmt(6),mm(11));
        translate([0,0,wr-mm(8)]) box(mm(16),mmt(4),mm(16));   // spring nest (3 springs)
    }
    translate([0,0,wr + mm(4)]) box(mm(12), gauge + mm(10), mm(6)); // bolster
}

// =====================================================================
// LAYOUT
module assembled() {
    deck_z = mm(DECK_TOP);
    translate([0,0,deck_z]) {
        color("Black") deck();
        color("Silver") corner_treads();
        translate([mm(CAB_X),0,0]) color("DarkOrange") cab_shell();
        if (SHOW_INTERIOR) translate([mm(CAB_X),0,0]) color("SlateGray") interior();
        if (LETTERING == "raised") color("DarkRed") lettering();
        color("Black") translate([mm(CAB_X),0,mm(CAB_WALL_H)]) roof();
        color("WhiteSmoke") { railings(); if (LETTERING == "raised") stencils(); }
        color("Black") brake_gear();
    }
    if (SHOW_TRUCKS) color("DimGray") for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
}

if      (PART=="assembled")   assembled();
else if (PART=="deck")        translate([0,0,mm(STEPS*STEP_RISE) + mmt(1.5)]) { deck(); corner_treads(); }   // stands on the bottom stair treads; support the bolster pads
else if (PART=="cab")         cab_shell();
else if (PART=="roof")        roof();
else if (PART=="railings")    railings();
else if (PART=="brake_gear")  brake_gear();
else if (PART=="truck")       truck();
else if (PART=="lettering")   { if (LETTERING == "raised") lettering(); else echo("LETTERING is decal: no lettering part"); }
else if (PART=="brake_wheel") brake_wheel();
// render groups (assembled position, one colour each) - used by the Blender job
else if (PART=="r_orange")    translate([mm(CAB_X),0,mm(DECK_TOP)]) cab_shell();
else if (PART=="r_black")     translate([0,0,mm(DECK_TOP)]) { deck(); brake_gear(); }
else if (PART=="r_tread")     translate([0,0,mm(DECK_TOP)]) corner_treads();
else if (PART=="interior")    interior();
else if (PART=="r_int")       translate([mm(CAB_X),0,mm(DECK_TOP)]) interior();
else if (PART=="r_roof")      translate([mm(CAB_X),0,mm(DECK_TOP + CAB_WALL_H)]) roof();
else if (PART=="r_rail")      translate([0,0,mm(DECK_TOP)]) { railings(); if (LETTERING == "raised") stencils(); }
else if (PART=="r_trucks")    for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
else if (PART=="r_white")     { if (LETTERING == "raised") translate([0,0,mm(DECK_TOP)]) lettering(); }

// road number on both cab sides, below the windows
module lettering() {   // 01731 (Walthers) / 01738 (ETRM): THE / MILWAUKEE / ROAD stepped across the top,
                       // all one letter size; number under the window; small number above each end door
    F = "Liberation Serif";
    cap = 6;           // letter height, inches
    for (s=[-1,1]) translate([mm(CAB_X), s*(mm(CAB_W)/2 + mmt(0.4)/2), 0])
        rotate([90,0,s>0?180:0]) linear_extrude(mmt(0.4), center=true) {
            translate([-mm(63), mm(70)]) resize([mm(29), mm(cap)]) text("THE", size=10, spacing=1.2, font=F);
            translate([-mm(47), mm(61)]) resize([mm(99), mm(cap)]) text("MILWAUKEE", size=10, spacing=1.2, font=F);
            translate([ mm(26), mm(53)]) resize([mm(38), mm(cap)]) text("ROAD", size=10, spacing=1.2, font=F);
            translate([-mm(17), mm(12)]) resize([mm(34), mm(7)]) text(ROAD_NO, size=10, font=F);
        }
    for (e=[-1,1]) translate([mm(CAB_X) + e*(mm(CAB_L)/2 + mmt(0.4)/2), e*mm(16), mm(DOOR_H) + mm(4)])
        rotate([90,0,e>0?90:-90]) linear_extrude(mmt(0.4), center=true)
            resize([mm(16), mm(3.5)]) text(ROAD_NO, size=10, halign="center", font=F);
}

module stencils() {   // white side-sill stencils (Walthers 01731)
    F = "Liberation Sans";
    for (s=[-1,1]) translate([0, s*(mm(DECK_W)/2 - mm(FLANGE_W) + mmt(CHAN_T) + mmt(0.4)/2), -mm(PLATE_T + SILL_D/2 + 1)])
        rotate([90,0,s>0?180:0]) linear_extrude(mmt(0.4), center=true) {
            translate([-mm(88), 0]) resize([mm(22), mm(2.5)]) text("BLT 8-57", size=10, font=F);
            translate([-mm(12), 0]) resize([mm(30), mm(2.5)]) text("LT WT 45700", size=10, font=F);
        }
}

echo(str("RSW transfer caboose 01738 - ", SCALE, " 1:", RATIO,
         "  deck ", mm(DECK_L), " x ", mm(DECK_W), " mm, overall height ",
         mm(OVERALL_H), " mm"));
