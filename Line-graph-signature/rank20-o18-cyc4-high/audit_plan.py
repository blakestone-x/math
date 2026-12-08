from pathlib import Path
from hashlib import sha256
from functools import lru_cache
from math import comb
import json,sys
H=lambda b:sha256(b).hexdigest()
assert len(sys.argv)==2
Q=Path(sys.argv[1]);P=Path('plan.json').read_bytes()
assert H(P)=='4c208cdd1c8093c208141af0ae7f93f0fe32a902b9820aac7bbe5c72ccd0ca70'
B=(Q/'gate-rows.ndjson').read_bytes();C=(Q/'census.txt').read_bytes()
assert H(B)=='4a0cebb1c0815f8af20ede22ff21b078bfacb85fcd126fae9095ea2c60a7736a'
assert H(C)=='8381ee338ef67ee6fdce549b5ebdf13e93fd013c53711a44ecefe34a92230a22'
R={r[0]:r for r in map(json.loads,B.splitlines())}
E={int(l.split()[1]):[a for p in l.split()[3:] for a in map(int,p.split('-'))] for l in C.decode().splitlines() if l.startswith('SEED ')}
assert len(R)==len(E)==454 and set(R)==set(E)
@lru_cache(None)
def count(F,mask,k):
 if k==0:return 1
 if mask.bit_count()<k:return 0
 if all(not (F[i]&mask) for i in range(27) if mask>>i&1):return comb(mask.bit_count(),k)
 m=mask&-mask;b=m.bit_length()-1;a=mask^m
 return count(F,a,k)+count(F,a&~F[b],k-1)
seen={i:{} for i in E}
groups={'g5':0,'g6':0}
for block,g,n,quota,pin in json.loads(P):
 raw=Path(f'scope-{block}.txt').read_bytes()
 assert H(raw)==pin
 l=raw.splitlines(); assert len(l)==n and quota<=900000
 total=0
 for w,line in enumerate(l):
  idx,s,k,a,b,c,q,*rest=map(int,line.split())
  assert idx==w and k in (1,2,3) and q>0 and s in R and len(rest)==27+54
  assert g==('g5' if R[s][1]==5 else 'g6')
  F=tuple(rest[:27]);assert F==tuple(R[s][6]) and rest[27:]==E[s] and R[s][5]==0
  prefix=(a,b,c)[:k];assert all(i==-1 for i in (a,b,c)[k:]) and tuple(sorted(set(prefix),reverse=True))==prefix
  assert min(prefix)>=0 and max(prefix)<27
  used=sum(1<<i for i in prefix);avail=(1<<min(prefix))-1
  for i in prefix:
   assert F[i]&used==0
   avail&=~F[i]
  assert count(F,avail,10-k)==q
  assert all(not (p[:k]==prefix or prefix[:len(p)]==p) for p in seen[s]),(s,prefix)
  seen[s][prefix]=q
  total+=q
 assert quota==total
 groups[g]+=total
for s,r in R.items():
 assert sum(seen[s].values())==r[8]
assert groups=={'g5':6106448,'g6':42181425}
print('454 exact seeds; disjoint prefix selectors exhaust 6106448 g5 and 42181425 g>=6 masks.')
