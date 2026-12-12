import json
from sys import argv
from pathlib import Path
from hashlib import sha256
assert __debug__ and len(argv)==3
h=lambda x:sha256(x).hexdigest()
core_blob=Path(argv[1]).read_bytes();rows_blob=Path(argv[2]).read_bytes()
assert h(core_blob)=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
assert h(rows_blob)=="429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6"
core={int(l.split()[2]):l for l in core_blob.splitlines(keepends=True) if l.startswith(b'g4 core ')}
assert list(core)==list(range(5646))
R=[]
last=-1; lastg=-1
for l in rows_blob.splitlines(keepends=True):
 assert l.startswith(b'row ')
 i,ord,g,T,clean,pe=map(int,l.split()[1:])
 assert i==len(R) and last<ord<622497 and lastg<=g<5646 and T.bit_count()==2 and T < (1<<18) and 0<=clean<=7 and 0<=pe<=54264
 R.append((l,g,pe)); last=ord;lastg=g
assert len(R)==94149 and sum(r[2]>0 for r in R)==93149 and sum(r[2] for r in R)==542493561
def measure(a,b):
 s=R[a:b];cs=sorted({g for _,g,_ in s})
 return [b-a,sum(c>0 for _,_,c in s),sum(c for _,_,c in s),max(c for _,_,c in s),len(cs),h(b''.join(l for l,_,_ in s)),h(b''.join(core[g] for g in cs))]
B=[]; start=0;t=0
for i,(_,_,c) in enumerate(R):
 if i-start==96 or t+c>400000:
  B.append([len(B),start,i,*measure(start,i)])
  start=i;t=0
 t+=c
B.append([len(B),start,len(R),*measure(start,len(R))])
P=[];start=0;t=0;n=0
for j,r in enumerate(B):
 if j-start==8 or t+r[5]>2200000 or n+r[3]>384:
  a,e=B[start][1],B[j-1][2];P.append([len(P),start,j,a,e,*measure(a,e)])
  start=j;t=0;n=0
 t+=r[5];n+=r[3]
a,e=B[start][1],B[-1][2];P.append([len(P),start,len(B),a,e,*measure(a,e)])
assert B[0][1]==P[0][3]==0 and B[-1][2]==P[-1][4]==len(R)
assert all(B[i-1][2]==B[i][1] for i in range(1,len(B)))
assert all(P[i-1][4]==P[i][3] and P[i-1][2]==P[i][1] for i in range(1,len(P)))
assert sum(i[7] for i in P)==542493561 and sum(i[5] for i in P)==94149
assert sum(i[9] for i in P)<=len({g for _,g,_ in R})+len(P)-1
mB=[max(r[i] for r in B) for i in range(3,8)]
mP=[max(r[i] for r in P) for i in range(5,10)]
print(json.dumps({'schema':1,'scope':[94149,93149,542493561],'maxBlock':mB,'maxPack':mP,'blocks':B,'packs':P},separators=(',',':')))
