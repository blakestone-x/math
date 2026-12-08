"""Exact attachments to eleven or more vertices of regular m-gons, m<=17."""
from collections import Counter
from itertools import combinations, permutations
from sympy import ZZ,Symbol,Poly,cyclotomic_poly
from sympy.polys.rings import ring
R,s=ring("s",ZZ)
O=R.one
raw=[2*O,s]
for j in range(2,36):raw.append(s*raw[-1]-raw[-2])

def mod_poly(m):
 x=Symbol('z');cy=Poly(cyclotomic_poly(2*m,x),x,domain=ZZ);d=cy.degree()//2
 F=cy.nth(d)*O+sum(cy.nth(d+j)*raw[j] for j in range(1,d+1))
 assert F.degree()==d and F.factor_list()[1]==[(F,1)]
 return F
 
def run(m,k,n):
 F=mod_poly(m)
 C=[x.rem(F) for x in raw]
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 add=8-len(D)
 S=Counter(C[abs(2*j-k)] for j in range(m))
 assert n-2*add>=5
 counts=Counter();hits=Counter();bad=0
 for a,b in combinations(S.keys(),2):
  Q=b-a;assert Q
  Q2=(Q*Q).rem(F)
  colors={(r*Q2).rem(F) for r in D}
  for d,e in permutations(D,2):
   P=d-e;P2=(P*P).rem(F);PQ=(P*Q).rem(F)
   R0=P2+Q2
   levels=[(c,w) for c,w in S.items() if (R0-PQ*c).rem(F) in colors]
   nv=sum(w for c,w in levels)
   counts[nv]+=1
   if nv>=n-2*add:
    if P==Q:hits['+1']+=1
    elif P==-Q:hits['-1']+=1
    else:bad+=1
 print(m,k,len(S),sum(counts.values()),sorted(counts.items()),dict(hits),bad,flush=True)
 return sum(counts.values()),dict(hits),bad

expected=[
 (11,0,300,{'+1':10}),
 (12,0,630,{'+1':37,'-1':37}),
 (12,1,450,{}),
 (13,0,630,{'+1':15}),
 (14,0,1176,{'+1':39,'-1':39}),
 (14,1,882,{}),
 (15,0,1176,{'+1':21}),
 (16,0,2016,{'+1':53,'-1':53}),
 (16,1,1568,{}),
 (17,0,2016,{'+1':28}),
]
for m,k,n,res in expected:
 assert run(m,k,11)==(n,res,0)
assert sum(n for m,k,n,res in expected)==10844
print("all 10844 choices verified; only regular-polygon vertices survive")
