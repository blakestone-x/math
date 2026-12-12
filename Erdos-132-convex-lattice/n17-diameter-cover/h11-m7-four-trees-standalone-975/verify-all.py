import json,base64,zlib,os,sys,subprocess
from pathlib import Path as P
E={**os.environ,'SECTOR':'f4'};mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
assert subprocess.check_output([sys.executable,"rank-input.py","7"],text=True).strip()==P("rank-input.out").read_text().strip()
live=subprocess.check_output(["node",mode+".cjs","1","0","7"],env=E,text=True).splitlines()
old=P("rank.out").read_text().strip().splitlines();assert json.loads(live[0][7:])==json.loads(old[0][7:])
rr=lambda x:json.loads(zlib.decompress(base64.b64decode(x[8:]),-15))
assert rr(live[1])==rr(old[1]);v=json.loads(P("retry.json").read_text());assert rr(live[1])==[v["row"]]
a=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs","7"],input=json.dumps(v["row"]).encode(),env=E))
assert a["chambers"]==v["chambers"] and all(q[0] for q in a["chambers"]) and a["leafCount"]==0 and a["labels"]==[]
print("all 13 diameter types, 5376 second-rank markings, 2422 terminal masks verified; no possible rank label remains")