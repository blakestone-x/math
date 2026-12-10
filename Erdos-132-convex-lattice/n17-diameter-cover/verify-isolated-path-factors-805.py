from collections import defaultdict
from itertools import product,combinations
import sympy as sp
z,w=sp.symbols("z w")
P=lambda t: sp.Poly(t,z,w,domain=sp.ZZ)
# Encode Laurent polynomials after multiplying palette by H=z^2 w^2.
H=P(z**2*w**2)
def lenp(s):
 d={}
 for (i,j,u),(k,l,v) in product(s,repeat=2):
  key=(2+i-k,2+j-l);d[key]=d.get(key,0)+u*v
 return sp.Poly.from_dict(d,(z,w),domain=sp.ZZ)
a=[(0,0,1),(1,0,-1),(1,1,1),(2,1,-1),(2,2,1)]
b=[(0,0,1),(0,1,-1),(1,1,1),(1,2,-1)] 
V=[lenp(s) for s in [[a[0]],a[:2],b[:2],a[:3],a[:4],b[:4],a[:5]]]
W=P(w); Z=P(z); one=P(1)
def key(f): return tuple(sorted(f.monic().terms()))
fac=lambda f:{key(g) for g,j in sp.factor_list(f)[1]}
bad=fac(Z*W*(Z**2-one)*(W**2-one))
for a,b in combinations(V,2): bad|=fac(a-b)
def triples(X):
 # 4 B H (1-h^2) X^2 = -B H (X^2-1)^2, h=(X+1/X)/2
 any0=set(); loci=defaultdict(set)
 for i,j,k in product(range(7),repeat=3):
  if i>k: continue
  A,B,C=V[i],V[j],V[k]; U=H+B-A; T=H+B-C
  F= -(X**2-one)**2*B*H-X**2*(U**2+T**2)+X*(X**2+one)*U*T
  loc= [None] if F.is_zero else fac(F)-bad
  for l in loc:
   dest=any0 if l is None else loci[l]
   dest.add((i,j,k));dest.add((k,j,i))
 return any0,loci
base,wtab=triples(W);base2,ztab=triples(Z)
def num(B,L):
 cand=[]
 for A,b,c in B:
  for d in range(7):
   if (b,c,d) in L:cand.append((A,b,c,d))
 return len(cand),len({i[:3] for i in cand})
print('identities',len(base),len(base2),num(base,base2))
hist=defaultdict(int);pots=[]
for f in set(wtab)|set(ztab):
 a=len(wtab[f]|base);b=len(ztab[f]|base2);n,t=num(wtab[f]|base,ztab[f]|base2)
 hist[t]+=1
 if t>=13:pots.append((f,t,n))
print('factor union',len(set(wtab)|set(ztab)),'histogram',sorted(hist.items()))
assert hist=={4:320,5:57,6:5,7:1,8:4,9:1} and num(base,base2)==(4,4)
for i in pots:print('potential',i)

F={f:sp.Poly.from_dict(dict(f),(z,w),domain=sp.QQ).clear_denoms(convert=True)[1] for f in set(wtab)|set(ztab)}
deg=[f.total_degree() for f in F.values()];print(len(F),sum(deg),sum(i*i for i in deg),max(deg),(sum(deg)**2-sum(i*i for i in deg))//2)
print("degree frequencies",sorted((v,deg.count(v)) for v in set(deg)))
assert len(F)==388 and sum(deg)==3516 and sum(i*i for i in deg)==38936
