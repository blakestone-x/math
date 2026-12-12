import sys
from pathlib import Path
ENGINE=Path(__file__).resolve().parent.parent/"h11-seven-diameters-complete-986"
sys.path.insert(0,str(ENGINE))
from input import *
from pathlib import Path
from subprocess import check_output
import json,sys
m=int(sys.argv[1])
def canon(u):
 return min(tuple(sorted(edge(sign*a+s,sign*b+s) for a,b in u)) for sign in [-1,1] for s in range(11))
I={}
for u in solve(m):
 f={i:i for i in range(n)}
 def find(a):
  while a!=f[a]:a=f[a]
  return a
 cyc=False
 for a,b in u:
  x,y=find(a),find(b)
  if x==y:cyc=True
  else:f[x]=y
 if cyc:continue
 k=len({x for e in u for x in e})-m;c=canon(u);assert c not in I
 C=profilecaps(u);assert C==12
 I[c]=(k,masks(u,6))
src=(ENGINE/'pure.cjs').read_text().split('const K=Number')[0]+"console.log(JSON.stringify(types().rows.map((r,i)=>[i,r.cyclic,r.k,r.U]).filter(x=>!x[1]&&!seq(n).some(i=>seq(n).some(j=>j>i&&seq(n).some(l=>l>j&&x[3].every(e=>e.includes(i)||e.includes(j)||e.includes(l))))))))"
J=json.loads(check_output(['node','-e',src,str(m)]))
H={}
for i,cyc,k,u in J:
 c=canon(u);kk,ds=I.pop(c);assert k==kk and not cyc
 K=int(sys.argv[2]);x=H.setdefault((k,i%K),[0,0]);x[0]+=1;x[1]+=ds
assert not I
print(json.dumps([[k,j,*r] for (k,j),r in sorted(H.items())]))
