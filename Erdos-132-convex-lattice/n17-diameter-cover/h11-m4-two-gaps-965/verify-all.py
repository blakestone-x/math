import base64,json,zlib,subprocess,sys,hashlib,os
from pathlib import Path
os.environ["SECTOR"]="f4"
ref=Path("rank-shard-0.out").read_text().strip().splitlines()
mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
subprocess.run([sys.executable,"verify-gaps.py"],check=True)
out=subprocess.check_output(["node",mode+".cjs","4","0","4"],text=True).strip().splitlines()
assert json.loads(out[0][7:])==json.loads(ref[0][7:])
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
assert rows(out[1])==rows(ref[1])
rr=rows(out[1]);archive=[json.loads(s) for s in Path("retry.jsonl").read_text().splitlines()]
assert len(rr)==len(archive)==24
for row,s in zip(rr,archive):
 assert row==s["row"]
 q=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs","4"],input=json.dumps(row).encode()))
 assert s["chambers"]==q["chambers"] and all(v[0] for v in q["chambers"])
 assert q["leafCount"]==0 and q["labels"]==[]
print("two gap types: 21530 d marks; 6803 terminal; 24 exact retries; no labels")