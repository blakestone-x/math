from pathlib import Path
from hashlib import sha256
from functools import lru_cache
from math import comb
import json,sys
D=Path(sys.argv[1]); R=D/'gate-rows.ndjson'; C=D/'census.txt'
H=lambda b:sha256(b).hexdigest()
assert H(R.read_bytes())=='4a0cebb1c0815f8af20ede22ff21b078bfacb85fcd126fae9095ea2c60a7736a'
assert H(C.read_bytes())=='8381ee338ef67ee6fdce549b5ebdf13e93fd013c53711a44ecefe34a92230a22'
E={int(l.split()[1]):[a for p in l.split()[3:] for a in map(int,p.split('-'))] for l in C.read_text().splitlines() if l.startswith('SEED ')}
R=list(map(json.loads,R.read_text().splitlines()));assert len(R)==454
def row_counts(F):
 @lru_cache(None)
 def go(a,k):
  if k==0:return 1
  if a.bit_count()<k:return 0
  j=max((j for j in range(27) if a>>j&1),key=lambda j:(F[j]&a).bit_count())
  if not F[j]&a:return comb(a.bit_count(),k)
  b=a^(1<<j)
  return go(b,k)+go(b&~F[j],k-1)
 return [go(((1<<j)-1)&~F[j],9) for j in range(27)] # maximum marked edge j
scope={'g5':[],'g6':[]}
for row in R:
 z,g,_,_,_,bad,F,_,want=row
 assert not bad
 v=row_counts(F);assert sum(v)==want
 parts=[]
 for j,m in enumerate(v):
  if not m:continue
  assert m<=4_700_000 # maximal coefficient is binomial(26,9)
  # cannot split equal maximum index by itself: partition additionally by second-largest
  if m<=850000:parts.append((j,0,j,m))
  else:
   @lru_cache(None)
   def k8(a,k):
    if k==0:return 1
    if a.bit_count()<k:return 0
    i=(a&-a).bit_length()-1
    if not any(F[z]&a for z in range(27) if a>>z&1):return comb(a.bit_count(),k)
    b=a^(1<<i)
    return k8(b,k)+k8(b&~F[i],k-1)
   sub=[]
   for h in range(j):
    if F[j]>>h&1:continue
    slots=k8(((1<<h)-1)&~(F[j]|F[h]),8)
    if not slots:continue
    # high two unrestricted grow too big at 25/26: split also by third-largest
    if slots>850000:
     for i in range(h):
      if (F[j]|F[h])>>i&1:continue
      slots3=k8(((1<<i)-1)&~(F[i]|F[h]|F[j]),7)
      if slots3:sub.append((j,h,i,slots3))
    else:sub.append((j,h,-1,slots))
   assert sum(p[-1] for p in sub)==m
   for j,h,i,k in sub:parts.append((j,h,i,k))
 # encoding mode0 max only; mode1 max and second; mode2 all three. j0 j1 j2 reflect a distinct fixed ordered prefix.
 for p in parts:
  if len(p)==4 and p[1]==0 and p[2]==p[0]:
   j,_,__,v=p;mode=1;j1=j2=-1
  else:
   j,j1,j2,v=p;mode=2 if j2<0 else 3
  assert v<=850000
  scope['g5' if g==5 else 'g6'].append([z,mode,j,j1,j2,v,F])
 assert sum(p[-1] for p in parts)==want
plan=[]
for g in ['g5','g6']:
 packs=[]
 for p in scope[g]:
  if not packs or len(packs[-1])>=300 or sum(x[5] for x in packs[-1])+p[5]>900000:packs.append([])
  packs[-1].append(p)
 for part in packs:
  j=len(plan)
  lines=''.join(' '.join(map(str,[i,z,k,h1,h2,h3,w,*F,*E[z]]))+'\n' for i,(z,k,h1,h2,h3,w,F) in enumerate(part)).encode()
  Path(f'scope-{j}.txt').write_bytes(lines)
  plan.append([j,g,len(part),sum(p[5] for p in part),H(lines)])
assert sum(p[3] for p in plan if p[1]=='g5')==6106448
assert sum(p[3] for p in plan if p[1]=='g6')==42181425
Q=(json.dumps(plan,separators=(',',':'))+'\n').encode();Path('plan.json').write_bytes(Q)
print(len(plan),H(Q),{g:sum(x[1]==g for x in plan) for g in ['g5','g6']})
