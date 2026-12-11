"""Verify exact receipt coverage and totals, not a substitute for verify.py."""
from pathlib import Path
from collections import Counter
from importlib import import_module
import re,sys,json
P=Path(__file__).resolve().parent
D=P
family="h15-five-diameter"
from generate import n,solve,edge
from contact import cap
import subprocess
seen=set()
stats=Counter()
sizes=[]
orphan=set()
R=solve(5)
assert len(R)==2416 and n==15
partition=Counter()
expected={}
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
for i,U in enumerate(R):
 A=set(sum(U,())); m=len(A)
 adj=sum((x+1)%n in A for x in A)
 d=max(sum(a in e for e in U) for a in A)
 partition[m]+=1
 if m==7 and d==2:
  expected[i]=min(cap(U)[0],8)
  print(i,U,m,d)
assert dict(partition)=={5:1,6:105,7:664,8:1064,9:509,10:73}
assert len(expected)==413
assert Counter(max(sum(x in e for e in U) for x in set(sum(U,()))) for U in R if len(set(sum(U,())))==7)=={2:413,3:243,4:8}
J=json.loads(subprocess.check_output(["node",str(P/"independent.cjs"),"--types","5"],text=True))
assert len(J)==len(R) and {canon(U) for U in R}=={canon(U) for U in J}
C={canon(r['U']):(r['off'],r['count']) for r in json.loads((D/'masks.json').read_text())}
assert set(C)=={canon(R[i]) for i in expected}
for f in sorted(D.glob('*.txt')):
 if f.name in ('scope-count.txt','scope.txt') or f.name.endswith('-errors.txt'):continue
 s=f.read_text()
 X=re.findall(r'^PASS u(\d+): (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9$',s,re.M)
 F=re.findall(r'^PASS u(\d+) forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs$',s,re.M)
 Z=list(map(int,re.findall(r'^PASS u(\d+): zero masks',s,re.M)))
 assert len({a[0] for a in X})==len(X) and len({a[0] for a in F})==len(F)
 V={int(a[0]):list(map(int,a[1:])) for a in F}
 left={int(a[0]) for a in X}-set(V)
 if left:
  assert f.name=="small.txt" and len(left)==1 and int(X[-1][0]) in left
  orphan |= left
  X=X[:-1]
 assert set(V)=={int(a[0]) for a in X}
 assert len(set(Z))==len(Z) and not set(Z)&set(V) and not (set(Z)|set(V))&seen
 seen|=set(Z)|set(V)
 for i in Z: assert C[canon(R[i])]==(expected[i],0)
 for i,raw,g,rows,term,cy in (map(int,a)for a in X):
  assert C[canon(R[i])]==(expected[i],raw)
  first,v1,retry,v2=V[i]
  assert first+cy==term and retry<=first
  stats.update(dict(raw=raw,group=g,rows=rows,terminal=term,C9=cy,first=first,visits=v1,retries=retry,retry_visits=v2))
 sizes.append((f.name,len(V)+len(Z)))
assert orphan<=seen
assert seen==set(expected),sorted(set(expected)-seen)
assert stats['raw']==sum(C[canon(R[i])][1] for i in seen)
print('PASS',family,sorted(partition.items()),sizes,dict(stats))
