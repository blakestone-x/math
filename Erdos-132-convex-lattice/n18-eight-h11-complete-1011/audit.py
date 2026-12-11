import subprocess,sys,json
import time
from pathlib import Path
from input import *
R=Path(__file__).resolve().parent
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (1,-1))
src=(R/'pure.cjs').read_text().split('const K=Number')[0]+"""
let S=[];for(const r of types().rows){
 if(seq(n).some(i=>seq(n).some(j=>j>i&&seq(n).some(l=>l>j&&seq(n).some(t=>t>l&&r.U.every(e=>e.includes(i)||e.includes(j)||e.includes(l)||e.includes(t)))))))continue;
 S.push([r.U,hull14(r).ds.length]);
}
console.log(JSON.stringify(S));
"""
for m in range(5,12):
 P={}
 for U in solve(m):
  c=canon(U); assert c not in P
  P[c]=masks(U,19-profilecaps(U))
 J=json.loads(subprocess.check_output(['node','-e',src,str(m)],text=True,cwd=R))
 assert len(J)==len(P)
 total=sum(P.values())
 for U,k in J:assert P.pop(canon(U))==k,(m,U,k)
 assert not P
 while not (R/f"m{m}.out").exists() or len((R/f"m{m}.out").read_text().splitlines())<2:time.sleep(2)
 results=json.loads((R/f'm{m}.out').read_text().splitlines()[0][7:])
 assert len(J)==sum(v[1] for v in results['stats'].values()) and total==sum(v[2] for v in results['stats'].values())
 print(m,len(J),total,flush=True)
