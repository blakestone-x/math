"""Verify exact receipt coverage and totals, not a substitute for verify.py."""
from pathlib import Path
from collections import Counter
from importlib import import_module
import re,sys,json
P=Path(__file__).resolve().parent
family=sys.argv[1]
assert family in ('seven','sixstar','match')
D=P/family
sys.path.insert(0,str(D))
from generate import n,solve,edge
from contact import cap
seen=set()
stats=Counter()
sizes=[]
R=solve(4)
partition=Counter()
expected={}
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(n) for s in (-1,1))
for i,U in enumerate(R):
 A=set(sum(U,())); m=len(A)
 adj=sum((x+1)%n in A for x in A)
 d=max(sum(a in e for e in U) for a in A)
 partition[m]+=1
 if family=='seven' and m==7 and adj: expected[i]=min(cap(U)[0],8)
 if family=='match' and m==8: expected[i]=min(cap(U)[0],4+min(4,adj))
 if family=='sixstar' and m==6 and d==3: expected[i]=min(cap(U)[0],10)
 if family=='seven' and m==7 and not adj: print('Earlier separated:',i,U)
 if (family=='seven' and m==7 and adj) or (family=='sixstar' and m==6 and d==3) or (family=='match' and m==8): print('This batch:',i,U)
assert dict(partition)==({5:33,6:213,7:285,8:100} if n==15 else {5:88,6:386,7:364,8:94})
assert len(expected)=={'seven':281,'sixstar':71,'match':100}[family]
C={canon(r['U']):(r['off'],r['count']) for r in json.loads((D/'masks.json').read_text())}
assert set(C)=={canon(R[i]) for i in expected}
for f in sorted(D.glob('*.txt')):
 if f.name=='scope-count.txt' or f.name.endswith('-errors.txt'):continue
 s=f.read_text()
 X=re.findall(r'^PASS u(\d+): (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9$',s,re.M)
 F=re.findall(r'^PASS u(\d+) forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs$',s,re.M)
 Z=list(map(int,re.findall(r'^PASS u(\d+): zero masks',s,re.M)))
 assert len({a[0] for a in X})==len(X) and len({a[0] for a in F})==len(F)
 V={int(a[0]):list(map(int,a[1:])) for a in F}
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
omitted={630} if family=="match" and "--partial" in sys.argv else set(); assert seen==set(expected)-omitted,sorted(set(expected)-seen)
assert stats['raw']==sum(C[canon(R[i])][1] for i in seen)
print('PASS',family,sorted(partition.items()),sizes,dict(stats))
