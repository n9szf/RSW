include <../OpenSCAD/Walls/walls.scad>
for (r = WALL_TABLE) echo(WROW = [r[0], ft(r[1]), w_len(r), w_off(r), ft(r[2]), r[3], r[6], r[7], r[8]]);
echo(COMMON = [SCALE, FLOOR_Z, MAIN_DEPTH, X_MAIN_E, LUNCH_Y0, LUNCH_Y1, X_BAG_W, X_BAG_E, BAG_Y0, BAG_Y1, ft(1)]);
