import itertools as it
from collections import deque
def Eof(faces):return {tuple(sorted(e)) for f in faces for e in it.combinations(f,2)}
def canonical(faces):
 E=Eof(faces);deg=[sum(v in e for e in E) for v in range(8)]
 groups=[[i for i in range(8) if deg[i]==d] for d in sorted(set(deg))]
 best=None;lab=None
 for v in it.product(*[it.permutations(g) for g in groups]):
  u=sum((tuple(x) for x in v),())
  key=''.join('1' if tuple(sorted((u[i],u[j]))) in E else '0' for i in range(8) for j in range(i+1,8))
  if best is None or key<best:best=key;lab=u
 inv={v:i for i,v in enumerate(lab)}
 out=tuple(sorted(tuple(sorted(inv[i] for i in f)) for f in faces))
 return best,out,tuple(sorted(deg))
fs=tuple(sorted(tuple(sorted((p,i,(i+1)%6))) for p in (6,7) for i in range(6)))
key,rep,deg=canonical(fs);seen={key:(rep,deg)};queue=deque([rep]);flips=0
while queue:
 F=queue.popleft();E=Eof(F)
 for e in E:
  fs=[f for f in F if all(v in f for v in e)]
  if len(fs)!=2:raise Exception("not sphere")
  a,b=[next(v for v in f if v not in e) for f in fs];new=tuple(sorted((a,b)))
  if new in E:continue
  nf=tuple(sorted([f for f in F if f not in fs]+[tuple(sorted((a,b,e[0]))),tuple(sorted((a,b,e[1])))]));k,r,d=canonical(nf);flips+=1
  if k not in seen:seen[k]=(r,d);queue.append(r)
print('ENUM',len(seen),flips,flush=True)

import json
print(json.dumps([[k,F,d] for k,(F,d) in sorted(seen.items(),key=lambda p:(p[1][1],p[0]))]))