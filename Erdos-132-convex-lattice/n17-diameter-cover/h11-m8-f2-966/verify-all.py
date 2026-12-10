import sys,os,subprocess,json,zlib,base64
from pathlib import Path
m=8; sectors=["f2"];mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
subprocess.run([sys.executable,"input.py",str(m)],check=True)
sr=json.loads(Path("receipt.json").read_text())
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
for k,reference in sorted(sr["raw"].items()):
 sec,j=k.split("-");j=int(j); assert sec in sectors
 R=reference.strip().splitlines();a=json.loads(R[0][7:]); K=a["K"]
 v=subprocess.check_output(["node",mode+".cjs",str(K),str(j),str(m)],env={**os.environ,"SECTOR":sec},text=True).strip().splitlines()
 assert json.loads(v[0][7:])==a and rows(v[1])==rows(R[1])
 rr=rows(v[1]);retries=sr["retry"].get(k,[]); assert len(rr)==len(retries)
 for x,r in zip(rr,retries):
  assert x==r["row"]
  a=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs",str(m)],input=json.dumps(x).encode()))
  assert a["chambers"]==r["chambers"] and a["leafCount"]==r["leafCount"] and all(q[0] for q in a["chambers"])
  if a["labels"]:
   g=json.loads(subprocess.check_output([sys.executable,"gram.py"],input=json.dumps(a).encode())); assert g["notClosed"]==[] and g==r["gram"]
print("Verified",m,sectors,sr["stat"])
