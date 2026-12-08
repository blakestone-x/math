# Cap profiles for isolated points outside all 676 event curves.
from pathlib import Path
from collections import defaultdict,Counter
from sympy.polys.rings import ring
from sympy import QQ,Symbol,Poly,RootOf
from functools import lru_cache
import json
from verify_six_guard_curves import R,orig,C,no_gcd,B,nofull,fkey,norm

def clique(edges,need):
 if need<=1:return True # safely allow an arbitrary one-rank-two palette
 E=defaultdict(int);S=0
 for i,j in edges:
  E[i]|=1<<j;E[j]|=1<<i;S|=(1<<i)|(1<<j)
 while S.bit_count()>=need:
  x=S;i0=-1
  # Pick a least-degree vertex for safe degeneracy pruning/full recursive search.
  best=len(E)+1
  while x:
   v=x&-x;x^=v;i=v.bit_length()-1;d=(E[i]&S).bit_count()
   if d<best:best=d;i0=i
   if best<need-1:break
  i=i0;S^=1<<i
  if best>=need-1 and deeper(E,E[i]&S,need-1):return True
 return False

def deeper(E,S,k):
 if k<=0:return True
 while S.bit_count()>=k:
  v=S&-S;S^=v;i=v.bit_length()-1
  if deeper(E,S&E[i],k-1):return True
 return False

old=defaultdict(set);pairs=defaultdict(set)
for mode in range(4):
 Q=json.loads(Path(f'isolated_six_{mode}.json').read_text())
 for k,v in Q['old']:old[tuple(k)].update(tuple(x) for x in v)
 for k,v in Q['pairs']:pairs[tuple(k)].update(tuple(x) for x in v)
roots=set(old)|set(pairs)
assert (len(roots),len(old),len(pairs))==(26634,238,26512)
keep=[]
for k in roots:
 if clique(pairs[k],7-len(old[k])):keep.append(k)
assert len(keep)==14
print('first',len(roots),238,26512,len(keep),flush=True)

# Each surviving u factor is refined over Q(u), retaining coincidences only at a common minimal v factor.
x=Symbol('x')
N0={I:(S[2],T[2]) for I,S,T in nofull if not any(S[:2]+T[:2])}
final={}
def F0(P,Q):
 if not P or not Q:return None
 H=P.gcd(Q)
 if H.is_ground:return P,Q
 return P.quo(H),Q.quo(H)

def refine(k):
 root=RootOf(Poly.from_list(k[::-1],x),0)
 if root.is_Rational:
  K=QQ; lv=QQ.convert(root)
 else:
  K=QQ.algebraic_field(root);lv=K.unit
 RV,V=ring('v',K)
 @lru_cache(None)
 def ev(key):
  A={}
  for (i,j),c in key:A[(j,)]=A.get((j,),K.zero)+K.convert(c)*(lv**i)
  return RV.from_dict({e:c for e,c in A.items() if c})
 
 def gcd_v(P,Q):
  z0=F0(P,Q)
  if z0 is None:return None
  p,q=map(lambda f:ev(fkey(f)),z0)
  assert p or q
  g=p.gcd(q)
  if g.is_ground:return None
  return g.sqf_part().monic()
 
 # Coprime partition of v projection polynomials, with labels of all pairs/old tuples using each factor.
 parts=[]
 def push(g,l):
  if g is None:return
  new=[]
  for h,M in parts:
   d=g.gcd(h)
   if d.is_ground:new.append((h,M));continue
   q=h.quo(d)
   if not q.is_ground:new.append((q,M))
   new.append((d,M+[l]))
   g=g.quo(d)
  if not g.is_ground:new.append((g,[l]))
  parts[:]=new
 
 for I in sorted(old[k]):push(gcd_v(*N0[I]),('o',I))
 for i,j in sorted(pairs[k]):
  ix,D,X,Y=orig[i];a,b,c,d=orig[j][0]
  def entry(r):return r[0]*X+r[1]*Y+r[2]*D
  push(gcd_v(entry(B[2,a,b,c]),entry(B[3,a,b,d])),('p',(i,j)))
 out=[]
 for z,L in parts:
  O=[I for t,I in L if t=='o'];E=[I for t,I in L if t=='p']
  if not clique(E,7-len(O)):continue
  z=z.monic()
  assert z.degree()==1
  c=z.get((0,),K.zero)
  if any(not ev(fkey(a-b)).rem(z) for i,a in enumerate(C) for b in C[:i]):
   why='known-coincidence'
  else:
   coeff=[c] if root.is_Rational else c.to_list()
   assert all(a>=0 for a in coeff)
   why='nonpositive-v'
  out.append(why)
 
 return out

for k in sorted(keep):
 q=refine(k)
 if q:final[k]=q
 print(k,len(old[k]),len(pairs[k]),q,flush=True)
S=Counter(i for v in final.values() for i in v)
assert sum(S.values())==30
print('last',S,flush=True)
