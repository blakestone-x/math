import json
from hashlib import sha256
from pathlib import Path
from sys import argv
assert __debug__ and len(argv)==3
hx=lambda x:sha256(x).hexdigest()
cores=Path(argv[1]).read_bytes()
raw=Path(argv[2]).read_bytes()
assert hx(cores)=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
assert hx(raw)=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
core={}
for x in cores.splitlines(keepends=True):
 if x.startswith(b"g4 core "):
  i=int(x.split()[2]); assert i==len(core); core[i]=x
assert len(core)==5646
types=[0]*3
keep=[]
lid=0
for line in raw.splitlines(keepends=True):
 if not line.startswith(b"row "): continue
 v=tuple(map(int,line.split()[1:]))
 i,ord,gid,T,sq,k,marks,projected=v
 assert i==lid and sq==1 and gid in core and 0<=k<=2
 assert marks==(12376,11011,9724)[k] and 0<=projected<=marks
 lid+=1;types[k]+=1
 if k==2: keep.append((line,v))
assert types==[8412,120877,141607]
K=len(keep)
assert hx(b''.join(x[0] for x in keep))=="5dad895090a7ec7df73e8ad3faef1c5534d6a9a77c7523f708f17ab174fd4db4"
assert all(a[1][2]<=b[1][2] for a,b in zip(keep,keep[1:]))
def measure(a,b):
 sel=keep[a:b]; sc=sorted({v[2] for _,v in sel})
 values=[len(sel),sum(v[7]>0 for _,v in sel),sum(v[6] for _,v in sel),sum(v[7] for _,v in sel),max(v[7] for _,v in sel),len(sc)]
 return values+[hx(b''.join(l for l,_ in sel)),hx(b''.join(core[i] for i in sc))]
def partition(groups):
 return [[j,a,b,*measure(a,b)] for j in range(groups) for a,b in [(j*K//groups,(j+1)*K//groups)]]
B=partition(2048); P=partition(256)
assert all(p[1]==B[8*j][1] and p[2]==B[8*j+7][2] for j,p in enumerate(P))
assert all([sum(b[i] for b in B[8*j:8*j+8]) for i in range(3,7)]==p[3:7] for j,p in enumerate(P))
assert measure(0,K)[:6]==[141607,138574,1376986468,340969631,9724,5008]
assert sum(p[8] for p in P)<=5008+255
maxB=[max(b[i] for b in B) for i in range(3,9)]
maxP=[max(p[i] for p in P) for i in range(3,9)]
print(json.dumps({"schema":1,"counts":[141607,138574,340969631],"maxBlock":maxB,"maxPack":maxP,"blocks":B,"packs":P},separators=(',',':')))
