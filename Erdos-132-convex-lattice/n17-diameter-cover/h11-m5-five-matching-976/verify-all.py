import json,base64,zlib,subprocess,sys,os
from pathlib import Path as P
rc=json.loads(P("receipt.json").read_text());mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
assert subprocess.check_output([sys.executable,"rank-input.py","5"],text=True).strip()==P("rank-input.out").read_text().strip()
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
for sec,half in [("f5","high"),("low-f5","low")]:
 live=subprocess.check_output(["node",mode+".cjs","1","0","5"],env={**os.environ,"D_HALF":half,"SECTOR":"f5"},text=True).splitlines();ref=rc[sec]["log"].strip().splitlines()
 assert json.loads(live[0][7:])==json.loads(ref[0][7:]) and rows(live[1])==rows(ref[1])
 r=rc[sec]["r"];assert rows(live[1])==[r["row"]];z=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs","5"],input=json.dumps(r["row"]).encode()))
 assert z["chambers"]==r["chambers"] and all(x[0] for x in z["chambers"]) and z["leafCount"]==0 and z["labels"]==[]
print("all 4096 second-rank markings (two disjoint halves) excluded")