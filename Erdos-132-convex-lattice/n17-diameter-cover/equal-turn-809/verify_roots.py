import sympy as sp
from itertools import combinations,permutations
from collections import defaultdict,Counter
from functools import lru_cache
x=sp.symbols('x');P=lambda v:sp.Poly(v,x,domain=sp.ZZ)
one=P(1);t=P(x);zero=P(0);arm=[(one,zero),(zero,one)]
for _ in range(4):
 a,b=arm[-1];c,d=arm[-2];arm.append((t*a-c,t*b-d))
C=[P(2),t]; 
for _ in range(4):C.append(t*C[-1]-C[-2])
V=[2*one-y for y in C[1:]]
bad={tuple(g.all_coeffs()) for i,j in combinations(range(5),2) for g,_ in sp.factor_list(V[i]-V[j])[1]}
for v in V:
 for g,_ in sp.factor_list(v)[1]:bad.add(tuple(g.all_coeffs()))
bad|={(1,-2),(1,2)}
@lru_cache(None)
def fac(c):
 n=sp.Poly.from_list(c,gens=x,domain=sp.ZZ)
 return [f for f,m in sp.factor_list(n)[1] if tuple(f.all_coeffs()) not in bad and f.count_roots(-2,-1)>0]
def factors(n):
 if n.is_zero:return []
 return fac(tuple(n.primitive()[1].all_coeffs()))
nseen=set();sections=Counter();found=defaultdict(dict);Id={}
def dd(i,j):return tuple(p-q for p,q in zip(arm[i],arm[j]))
def submit(u,v,L,w,h,M,k,A):
 D=u*h-v*w
 if D.is_zero:return
 T=L*h-M*v;S=u*M-w*L;K=A*D+arm[k][0]*T+arm[k][1]*S
 # remove scalar ambiguity and common divisors; key uses monic normalized denominator
 g=sp.gcd(sp.gcd(D,T),sp.gcd(S,K))
 if g.degree() or g.LC()!=1:D,T,S,K=[f.exquo(g) for f in (D,T,S,K)]
 if D.LC()<0:D,T,S,K=map(lambda a:-a,(D,T,S,K))
 key=tuple(tuple(f.all_coeffs()) for f in (D,T,S,K))
 if key in nseen:return
 nseen.add(key)
 Y=[K-a*T-b*S for a,b in arm];A=[v*D for v in V]
 if (K-2*D).is_zero or (Y[0]-Y[5]).is_zero:return
 N=(4*one-t*t)*(K-D)*D-(T*T+S*S-t*T*S)
 eqs=[y-a for y in Y for a in A]+[Y[i]-Y[j] for i,j in combinations(range(6),2)]
 unknown=set(tuple(y.all_coeffs()) for y in Y)-set(tuple(a.all_coeffs()) for a in A)
 if N.is_zero:
  assert len(unknown)>2
  fs={f for eq in eqs for f in factors(eq)}
  sections['identities']+=1
 else:fs=factors(N)
 for f in fs:
  if D.rem(f).is_zero or (K-2*D).rem(f).is_zero or (Y[0]-Y[5]).rem(f).is_zero:continue
  AA=[tuple(a.rem(f).all_coeffs()) for a in A];YY=[tuple(y.rem(f).all_coeffs()) for y in Y]
  if len(set(YY)-set(AA))>2:continue
  qq=tuple(f.all_coeffs());found[qq][key]=1
for i,j,k in combinations(range(6),3):
 for a,b,c in permutations(V,3):
  submit(*dd(j,i),a-b,*dd(k,i),a-c,i,a)
for i,j in combinations(range(6),2):
 for k,l in combinations(range(6),2):
  for a,b in permutations(V,2):
   submit(*dd(i,j),zero,*dd(l,k),a-b,k,a)
print('bad',sorted(bad));print('sections',len(nseen),sections,'factored',fac.cache_info());print('candidates',len(found))
for k,L in sorted(found.items(),key=lambda z:(len(z[0]),z[0])):
 print(k,len(L))

print("root counts in (-2,-1):",sorted(Counter(f.count_roots(-2,-1) for f in [sp.Poly.from_list(c,gens=x,domain=sp.ZZ) for c in found]).items()))
print("root counts in (-2,-9/5):",sorted(Counter(f.count_roots(-2,sp.Rational(-9,5)) for f in [sp.Poly.from_list(c,gens=x,domain=sp.ZZ) for c in found]).items()))
