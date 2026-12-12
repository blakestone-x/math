import sys,os,subprocess,json,zlib,base64
from pathlib import Path
m=7; sectors=["f1","f2"];mode="combined" if "--accelerated" in sys.argv else "pure"
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
inp=subprocess.check_output([sys.executable,"input.py",str(m)],text=True);print(inp,end="")
sr=json.loads(Path("receipt.json").read_text())
D=json.loads(subprocess.check_output([sys.executable,'audit-shard-input.py',str(m)],text=True)); di={(k,j):(n,u) for k,j,n,u in D}
for sec in []:
 secrow=[x for x in inp.splitlines() if x.startswith(sec+" ")];assert len(secrow)==1
 diam,relaxed,filtered=json.loads(secrow[0].split(" ",1)[1]);assert (diam,filtered)==tuple(sr["stat"][sec][1:3])
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
for k,reference in sorted(sr["raw"].items()):
 sec,j=k.split("-");j=int(j); assert sec in sectors
 R=reference.strip().splitlines();a=json.loads(R[0][7:]); K=a["K"]; assert tuple(a["stats"][sec][1:3])==di[(int(sec[1:]),j)]
 v=subprocess.check_output(["node",mode+".cjs",str(K),str(j),str(m)],env={**os.environ,"SECTOR":sec},text=True).strip().splitlines()
 assert json.loads(v[0][7:])==a and rows(v[1])==rows(R[1])
 rr=rows(v[1]);retries=sr["retry"].get(k,[]); assert len(rr)==len(retries)
 for x,r in zip(rr,retries):
  assert x==r["row"]
  a=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs",str(m)],input=json.dumps(x).encode()))
  assert a["chambers"]==r["chambers"] and a["leafCount"]==r["leafCount"] and all(q[0] for q in a["chambers"])
  if a["labels"]:
   g=json.loads(subprocess.check_output([sys.executable,"gram.py"],input=json.dumps(a).encode())); assert g==r["gram"] and a["labels"]==r["labels"]
   if g["notClosed"]:
    z=json.loads(subprocess.check_output([sys.executable,'saturated.py'],input=json.dumps(a).encode()));assert z==r["saturated"] and len(z)==len(a["labels"]) and all(v["closed"] for v in z)
print("Verified",m,sectors,sr["stat"])
