import sys, numpy as np, re
SPD=sys.argv[1]; P="/mnt/user-data/outputs/shops/track_data.scad"
old=open(P).read(); east=old[old.index("TRACKS_EAST = ["):]
T=[np.asarray(t,float) for t in np.load(SPD+"/tr11.npy",allow_pickle=True)]
def fmt(t): return "["+",".join(f"[{x:.1f},{y:.1f}]" for x,y in t)+"]"
hdr=old[:old.index("TRACKS_1944 = [")]
hdr=hdr.replace("//  TRACKS_EAST:","//  Rev 9b (11 Dec): track ends joined. Broken tracks were followed further along the plan's rails,\n//    then each loose end was joined to the track the plan shows it meeting, with a curve checked\n//    against the plan's rails (45% or more on the drawn rails) and the 180 ft limit. Every switch\n//    now leaves its parent tangentially; ends that could not be blended at 180 ft stop 20 ft short.\n//    Transfer-pit rails and building outlines picked up by mistake were removed.\n//  TRACKS_EAST:")
open(P,"w").write(hdr+"TRACKS_1944 = [\n"+",\n".join(fmt(t) for t in T)+"];\n"+east)
print(len(T),"tracks", round(sum(np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1)) for t in T)), "ft")
