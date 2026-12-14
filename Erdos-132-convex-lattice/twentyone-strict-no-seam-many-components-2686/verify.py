from fractions import Fraction as F
from itertools import combinations

def excess(i):
 E0=list(combinations(range(i),2)); best=0
 for mask in range(1<<len(E0)):
  E={e for x,e in enumerate(E0) if mask>>x&1}
  if i==4 and len(E)==6:continue
  if any(all(tuple(sorted((u,v))) in E for u in L for v in R)
         for L in combinations(range(i),2) for R in combinations(set(range(i))-set(L),3)):continue
  t=next(t for t in range(i+1) if any(all(set(e)&C for e in E)
         for C in (set(w) for w in combinations(range(i),t))))
  best=max(best,len(E)-t)
 return best
esc=[excess(i) for i in range(6)]
assert esc==[0,0,0,1,3,4]
assert 7770**2 < 279**2*903
assert F(24,25)<F(49,50)**2 and F(3,4)>F(43,50)**2
assert 12*F(3,25)+F(22,7)*F(11,10)==F(857,175)<5 and 25<32
S=[]
for h in range(3,11):
 for beta in range(1,h+1):
  f=h-beta; max_score=h+max(f-1,0)
  for a in range(max(9,2*h+beta+1),22):
   for i in range(6):
    b=21-a-i
    if b<2:continue
    for c in range(b+1):
     for r in range(h+1):
      if ((c==0)!=(r==0)) or c<2*r:continue
      for u in range(a-2*h-beta+1):
       for s in range(beta):
        if 1+beta+u+i>max_score:continue
        if 1+beta+u+i-r>min(b-c,2*(h-r)):continue
        if 2*a+beta-s+c-r>18+esc[i]:continue
        S.append((h,beta,f,a,i,c,r,u,s))
assert S==[(4,1,3,10,4,0,0,0,0)]
# The unique multiedge component has four active sites and is a
# nonstar, hence P4. Its four-vertex path has no suppressed leaves.
assert all(a-2*f==4 and a==2*h+2 for h,beta,f,a,*_ in S)
print('Maximum E−cover on 0..5 sites: '+','.join(str(x) for x in esc))
print('Exact four-chord angular guard and 12 normal-perimeter guard: pass.')
print('Abstract rows before P4 identification:',S)
print('Actual diameter type: P4 and three bare edges; 2157 excludes it.')
