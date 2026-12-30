"""Finite exact diagnostic for the characteristic-two quadratic-set obstruction."""
from collections import Counter
class Field:
 def __init__(self,h,poly):
  self.h=h; self.q=1<<h; self.poly=poly
  self.M=[[self.raw(a,b) for b in range(self.q)] for a in range(self.q)]
  self.sq=[self.M[a][a] for a in range(self.q)]
  self.cube=[self.M[self.sq[a]][a] for a in range(self.q)]
  self.tr=[self.trace(a) for a in range(self.q)]
  assert len(set(self.cube))==self.q
  assert all(1 in self.M[a] for a in range(1,self.q))
 def raw(self,a,b):
  s=0
  while b:
   if b&1:s^=a
   b>>=1;a<<=1
   if a&self.q:a^=self.poly
  return s
 def trace(self,x):
  t=0
  for _ in range(self.h):
   t^=x;x=self.sq[x]
  assert t in (0,1)
  return t
 def root(self,x):
  for _ in range(self.h-1):x=self.sq[x]
  return x
def run(h,poly,check_all_quadratics):
 f=Field(h,poly);q=f.q;M=f.M;sq=f.sq;cube=f.cube;tr=f.tr
 H={x for x in range(q) if tr[x]==0}
 cs=[c for c in range(1,q) if all(cube[x]^M[c][x]^1 for x in range(q))]
 assert len(cs)==(q+1)//3
 union=set();covers=Counter();masks=[]
 for c in cs:
  T={};vals=set();W=[]
  for t in range(q):
   Ct=M[c][sq[t]]
   s=0
   for v in range(q):
    s+=1-2*tr[cube[v]^M[Ct][v]^cube[t]]
    if sq[sq[v]]^v^sq[Ct]:continue
    l=f.root(sq[sq[t]]^t^M[c][v])
    assert l not in T;T[l]=t
    vals.add(M[l][t])
   W.append(s)
  assert len(T)==q and set(l for l,t in T.items() if t==0)=={0,f.root(c)}
  assert vals<=H and sum(W)==-q and W[0]==0
  union |= vals
  for b in vals:covers[b]+=1
  for a in range(1,q):
   pos=neg=0
   for t in range(q):
    w=W[M[a][t]]
    assert w in (0,1<<((h+1)//2),-(1<<((h+1)//2)))
    if w>0:pos|=1<<t
    if w<0:neg|=1<<t
   masks.append((pos,neg,pos.bit_count()-neg.bit_count()))
 assert union==H
 print(f"h={h} irreducible_c={len(cs)} cover={len(union)}/{len(H)} min_cover_nonzero={min(covers[b] for b in H-{0})} mask_tests={len(masks)}",flush=True)
 if check_all_quadratics:
  features=[(1<<q)-1]
  for i in range(h):features.append(sum(1<<t for t in range(q) if t>>i&1))
  for i in range(h):
   for j in range(i+1,h):features.append(features[i+1]&features[j+1])
  masksP=[0]
  for feature in features:masksP += [v^feature for v in masksP]
  admissible=checks=0
  target=q//(1<<((h+1)//2))
  for idx,pm in enumerate(masksP):
   yes=True
   for pos,neg,base in masks:
    checks+=1
    v=base-2*((pos&pm).bit_count()-(neg&pm).bit_count())
    if abs(v)!=target:yes=False;break
   affine=idx<(1<<(h+1))
   assert yes==affine,(h,idx,yes)
   admissible+=yes
  print(f"h={h} Boolean_quadratics={len(masksP)} admissible={admissible} exact_Walsh_checks={checks}",flush=True)
for h,poly,allq in [(3,0b1011,True),(5,0b100101,True),(7,0b10000011,False)]:
 run(h,poly,allq)
