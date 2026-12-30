import itertools as it,json,sys
from decimal import Decimal as D0
# Arguments: output of triangulation-enumerator.py, ten-cap JS, three-cap JS
from collections import defaultdict
F=json.loads(open(sys.argv[1]).read().splitlines()[1])
def ed(f):return set(tuple(sorted(e)) for t in f for e in it.combinations(t,2))
def canon(E):
 adj=[0]*8
 for x,y in E:adj[x]|=1<<y;adj[y]|=1<<x
 groups=defaultdict(list)
 for i,a in enumerate(adj):groups[a.bit_count()].append(i)
 best=None
 for P in it.product(*(it.permutations(groups[d]) for d in sorted(groups))):
  lab=sum(P,())
  k=''.join(str((adj[lab[i]]>>lab[j])&1) for i in range(8) for j in range(i+1,8))
  if best is None or k<best:best=k
 return best
def conn3(E):
 a=[0]*8
 for x,y in E:a[x]|=1<<y;a[y]|=1<<x
 if any(d.bit_count()<3 for d in a):return False
 for x,y in it.combinations(range(8),2):
  V=255^((1<<x)|(1<<y)); seen=V&-V
  while True:
   frontier=0
   for i in range(8):
    if seen>>i&1:frontier|=a[i]
   new=seen|(V&frontier)
   if seen==new:break
   seen=new
  if seen!=V:return False
 return True
surv={10,11,13};allkeys=defaultdict(set);cnt=0;good=0
for i,(_,f,_) in enumerate(F):
 E=ed(f);k=canon(E);assert k==F[i][0]
 for n in range(1,4):
  for rem in it.combinations(sorted(E),n):
   cnt+=1;K=E-set(rem)
   if not conn3(K):continue
   good+=1;allkeys[canon(K)].add(i)
A={k:sorted(g) for k,g in allkeys.items() if g<=surv}
print('All deletion subsets',cnt,'3-connected',good,'distinct',len(allkeys),'survivors',len(A))
print(json.dumps(A,sort_keys=True))
# independent match actual tangent graph keys and probe ranges
for fn in sys.argv[2:4]:
 s=open(fn).read();p=s.index('const data=')+len('const data=');D,_=json.JSONDecoder().raw_decode(s[p:])
 for d in D:
  E=set(tuple(e) for e in d['edges'])
  assert canon(E)==d['key'];assert len(E)==len(d['pts'])
  if 'f' in d:assert E==ed(d['f']) and d['key']==F[d['index']][0]
  for t,b in d['pts']:
   if t=='o':assert 0<=D0(b)<=1
   else:assert 0<D0(b)<D0(t)<D0('1.57')
 print('keys/probes verified',fn,len(D))
