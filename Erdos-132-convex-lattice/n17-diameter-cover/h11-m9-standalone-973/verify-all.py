import json,zlib,base64,os,sys,subprocess,hashlib
from pathlib import Path as P
m="9";modes=["pure","combined"];mode=modes["--accelerated" in sys.argv];env=dict(os.environ);env.pop("SECTOR",None)
if mode=="combined":subprocess.run(["c++","-std=c++17","-O3","-shared","-fPIC","allfast.cpp","-o","allfast.node"],check=True)
inp=subprocess.check_output([sys.executable,"rank-input.py",m],text=True)
assert inp.strip()==P("rank-input9.out").read_text().strip()
rc=json.loads(P("receipt.json").read_text());seen=set();nterm=nfast=dmarks=nn=0
def rows(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
for j in range(16):
 raw=rc["raw"][str(j)].splitlines()
 live=subprocess.check_output(["node",mode+".cjs","16",str(j),m],text=True,env=env).splitlines()
 h=json.loads(raw[0][7:]);assert json.loads(live[0][7:])==h and rows(live[1])==rows(raw[1])
 nterm+=sum(x[0] for x in h["h"].values());nfast+=sum(x[1] for x in h["h"].values());nn+=sum(x[2] for x in h["h"].values());dmarks+=sum(x[2] for x in h["stats"].values())
 for row in rows(raw[1]):
  k=hashlib.sha256(json.dumps(row,sort_keys=True).encode()).hexdigest()[:16];assert k not in seen;seen.add(k)
  r=rc["retries"][k];z=json.loads(subprocess.check_output(["node","labels-"+mode+".cjs",m],input=json.dumps(row).encode(),env=env))
  assert all(q[0] for q in z["chambers"]) and all(z[x]==r["z"][x] for x in r["z"])
  if z["labels"]:
   g=json.loads(subprocess.check_output([sys.executable,"gram.py"],input=json.dumps(z).encode()));assert all(g[x]==r["g"][x] for x in r["g"])
   if g["notClosed"]:
    subprocess.run([sys.executable,"turn.py"],input=json.dumps({"labels":g["notClosed"]}).encode(),check=True)
assert len(seen)==145 and seen==set(rc["retries"]) and (dmarks,nterm,nfast,nn)==(151728,50164,50019,133985322)
print("all 151728 hull marks, 145 exact retries and 11 remaining rank strings verified; no surviving polygon")