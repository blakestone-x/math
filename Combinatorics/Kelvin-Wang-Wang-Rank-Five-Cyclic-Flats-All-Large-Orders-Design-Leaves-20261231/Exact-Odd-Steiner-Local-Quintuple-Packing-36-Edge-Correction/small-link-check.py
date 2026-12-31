import itertools as it
from collections import Counter
def run(f):
 cases=0;solutions=[]
 for ell in range(f//3+1):
  for h in range(3,(3*f-3*ell)//6+1):
   T=list(it.combinations(range(h),3)); nF=f-3*ell
   if nF>len(T):continue
   for B in it.combinations_with_replacement(T,ell):
    Bset=set(B)
    for F in it.combinations(T,nF):
     if Bset&set(F):continue
     cases+=1
     pc=Counter(s for t in F for s in it.combinations(t,2))
     for t in B:pc.update(it.combinations(t,2))
     if any(v%2 for v in pc.values()):continue
     vc=Counter(v for t in F for v in t)
     for t in B:
      for v in t:vc[v]+=2
     if any(vc[v]<6 or vc[v]%3 for v in range(h)):continue
     if any(all(x in F for x in it.combinations(q,3)) for q in it.combinations(range(h),4)):continue
     solutions.append((ell,h,B,F))
 return cases,solutions
for f in (4,8,12):
 cases,sols=run(f)
 assert len(sols)==(1 if f==12 else 0)
 if f==12:
  ell,h,B,F=sols[0]
  assert (ell,h)==(4,4) and tuple(it.combinations(range(4),3))==B and not F
 print('f',f,'candidates',cases,'solutions',len(sols))
