import sys,os,subprocess,json,zlib,base64
from pathlib import Path
m=8; sectors=["f1","f2","f3"];mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
inp=subprocess.check_output([sys.executable,"input.py",str(m)],text=True);print(inp,end="")
sr=json.loads(Path("receipt.json").read_text())
for sec in sectors:
 secrow=[x for x in inp.splitlines() if x.startswith(sec+" ")];assert len(secrow)==1
 diam,relaxed,filtered=json.loads(secrow[0].split(" ",1)[1]);assert (diam,filtered)==tuple(sr["stat"][sec][1:3])
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
J=json.loads(subprocess.check_output([sys.executable,"audit-shard-input.py",str(m)]));assert J==json.loads(Path("audit-shard-replay.out").read_text())
for k,j,diam,marked in J:
 v=json.loads(sr["raw"][f"f{k}-{j}"].splitlines()[0][7:])["stats"][f"f{k}"];assert [diam,marked]==v[1:3]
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
   g2=json.loads(subprocess.check_output([sys.executable,"gram.py","1009","2026","2"],input=json.dumps(a).encode()));assert not g2["notClosed"] and g2==r["gramAudit"]
print("Verified",m,sectors,sr["stat"])
