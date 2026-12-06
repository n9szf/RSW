// RSW Amtrak - diaphragm/faceplate check (TDQ-AM-35, 1 Dec 2026). ONLY=true exports the diaphragm alone; BL=true = bi-level.
include <amtrak_common.scad>
SCALE="HO"; BL=false; ONLY=false;
L=ft(85+4/12,SCALE); W=ft(10.5,SCALE); Z0=ft(4,SCALE);
if (ONLY) amtrak_diaphragm(SCALE, dia_walk_z(BL));
else {
  translate([0,-W/2,Z0]) cube([L,W,(BL?ft(16+2/12,SCALE):ft(12+8/12,SCALE))-Z0]);
  translate([L,0,0]) amtrak_diaphragm(SCALE, dia_walk_z(BL));
  translate([0,0,0]) mirror([1,0,0]) amtrak_diaphragm(SCALE, dia_walk_z(BL), coupled=true);
  translate([L/2,0,0]) cube([2,2,inch(34.5,SCALE)*2],center=true); // coupler-height marker
}
