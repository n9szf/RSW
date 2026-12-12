// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-25/26 Wood mill (1882) (detailed)
//  CD25-26_mill_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'carpentry and wood mill shop' 1-2: long brick building with a monitor roof.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  ESTIMATES (E): pilaster rhythm, window heads, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd25_26_mill_detail(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        poly_building([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, "monitor", "brick", part, interior, []);
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) dress_poly([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, "brick", part, interior);
        cut_ring([], 400) poly_trusses([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, 20, part, interior);
    }
}

bldg_cd25_26_mill_detail(PART, ERA, INTERIOR);
