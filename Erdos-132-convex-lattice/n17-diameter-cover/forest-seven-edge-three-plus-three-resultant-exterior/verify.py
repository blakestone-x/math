from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),3):
   s=tuple(5-i for i in reversed(e))
   co=lambda a:tuple(j for j in range(6) if j not in a)
   forms=[(v,t) for v,l in [(r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)] for t in (l,co(l))]
   if (r,e)!=min(forms):continue
   yield r,e
def polys(word,q):
 A=[0];B=[1]; V=1
 for j,c in enumerate(word):
  U=V;V=V*(w if j in q else z)
  if c=='L':A.append(S.expand(A[-1]+U-V))
  else:B.append(S.expand(B[-1]+V-U))
 X=A+B
 val=set()
 for j,p in enumerate(X):
  for q in X[j+1:]:
   d=S.sympify(p-q)
   val.add(S.Poly(S.expand(z**3*w**3*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))



# Exact bipolynomials represented by (real, imaginary/sqrt(3)).
from functools import lru_cache
def mul(A,B):
 D={}
 for (i,j),(a,b) in A.items():
  for (k,l),(c,d) in B.items():
   e=(i+k,j+l); x,y=D.get(e,(0,0)); D[e]=(x+a*c-3*b*d,y+a*d+b*c)
 return D
one={(0,0):(1,0)}
ZP={(0,0):(3,0),(1,0):(3,1)}
WP={(0,0):(3,0),(1,0):(4,0),(0,1):(3,1),(1,1):(4,0)}
conj=lambda P:{k:(a,-b) for k,(a,b) in P.items()}
@lru_cache(None)
def basis(I,J,i,j):
 P=one
 for k,n in [(ZP,i),(conj(ZP),I-i),(WP,j),(conj(WP),J-j)]:
  for _ in range(n):P=mul(P,k)
 return P
@lru_cache(None)
def transform(f):
 I,J=f.degree_list();D={}
 for (i,j),v in f.clear_denoms()[1].terms():
  v=int(v)
  for e,(a,b) in basis(I,J,i,j).items():
   x,y=D.get(e,(0,0));D[e]=(x+v*a,y+v*b)
 return D

from math import comb
from itertools import combinations
DEPTH=10; FULL=(1<<(2**DEPTH))-1
def definite(D):
 return any(min(C)>=0 and max(C)>0 or max(C)<=0 and min(C)<0 for C in zip(*D.values()))
@lru_cache(None)
def mask(f):
 if f.as_expr() in {z,w,z-1,w-1,z+1,w+1,z-w}:return 0
 def walk(D,axis,depth,index):
  if definite(D):return 0
  if depth==0:return 1<<index
  deg=max(e[axis] for e in D); val=0
  for high in (0,1):
   E={}
   for e,(a,b) in D.items():
    j=e[axis]
    for i in (range(j+1) if high else range(j,deg+1)):
     v=comb(j,i)*49**(j-i)*100**i*51**(deg-j) if high else 51**j*comb(deg-j,i-j)*100**(deg-i)*49**(i-j)
     h=list(e); h[axis]=i; h=tuple(h)
     x,y=E.get(h,(0,0));E[h]=(x+a*v,y+b*v)
   val|=walk(E,1-axis,depth-1,2*index+high)
  return val
 return walk(transform(f),0,DEPTH,0)
@lru_cache(None)
def factors(g):return tuple(f.monic() for f,m in S.factor_list(g)[1])
def clique(adj,need,V):
 if not need:return True
 while V.bit_count()>=need:
  bit=V & -V; i=bit.bit_length()-1;V^=bit
  if clique(adj,need-1,V&adj[i]):return True
 return False
@lru_cache(None)
def proj(f,g,axis):
 if f==g:return None
 x,y=(z,w) if axis==0 else (w,z)
 H=S.Poly(S.resultant(f.as_expr(),g.as_expr(),y),x,domain='QQ')
 assert H
 return tuple(h.monic() for h,m in H.factor_list()[1] if physical(h))
@lru_cache(None)
def physical(h):
 x=h.gens[0]; d=h.degree()
 if d==1:return False # no nonreal rational z or w on the physical arc
 C=h.all_coeffs()
 if C!=C[::-1]:return False # a nonreal unit-circle root forces reciprocality
 if d%2:return False # irreducible reciprocal odd degree is linear
 # reduce reciprocal h to polynomial in s=x+1/x, exact Sturm on (1,2)
 n=d//2; T=S.Poly(0,x,domain='QQ');T0=S.Poly(2,x,domain='QQ');T1=S.Poly(x,x,domain='QQ')
 T+=C[n]
 for j in range(1,n+1):
  T+=C[n-j]*T1
  T0,T1=T1,S.Poly(x,x,domain='QQ')*T1-T0
 return T.count_roots(1,2)>0



from math import isqrt
L=2**36
def mulI(X,Y):
 k=[a*b for a in X for b in Y];return (min(k)//L,-((-max(k))//L))
def addI(X,Y):return X[0]+Y[0],X[1]+Y[1]
def negI(X):return -X[1],-X[0]
def mulC(X,Y):
 a,b=X;c,d=Y;return addI(mulI(a,c),negI(mulI(b,d))),addI(mulI(a,d),mulI(b,c))
def disjI(X,Y):return X[1]<Y[0] or Y[1]<X[0]
def disjC(X,Y):return disjI(X[0],Y[0]) or disjI(X[1],Y[1])
zero=((0,0),(0,0));oneC=((L,L),(0,0))
@lru_cache(None)
def phases(h):
 x=h.gens[0]; C=h.all_coeffs();n=h.degree()//2
 T=S.Poly(C[n],x,domain='QQ');T0=S.Poly(2,x,domain='QQ');T1=S.Poly(x,x,domain='QQ')
 for j in range(1,n+1):
  T+=C[n-j]*T1;T0,T1=T1,S.Poly(x,x,domain='QQ')*T1-T0
 out=[]
 for (lo,hi),m in T.intervals(eps=S.Rational(1,L),inf=1,sup=2):
  if lo==hi and lo in [1,2]:continue
  re=(int(S.floor(L*lo/2)),int(S.ceiling(L*hi/2)))
  im=(isqrt(max(0,L*L-re[1]**2)),1+isqrt(max(0,L*L-re[0]**2)))
  out.append((tuple(T.monic().all_coeffs()),len(out),re,im))
 return tuple(out)
@lru_cache(None)
def pows(Z,n):
 if n==0:return oneC
 return mulC(Z,pows(Z,n-1))
@lru_cache(None)
def ev(P,Z,W):
 u=v=(0,0)
 for (i,j),k in P.clear_denoms()[1].terms():
  k=int(k);A,B=mulC(pows(Z,i),pows(W,j))
  U=tuple(sorted((k*A[0],k*A[1])));V=tuple(sorted((k*B[0],k*B[1])))
  u=addI(u,U);v=addI(v,V)
 return u,v

def subI(a,b):return addI(a,negI(b))
def subC(a,b):return subI(a[0],b[0]),subI(a[1],b[1])
def addC(a,b):return addI(a[0],b[0]),addI(a[1],b[1])
def norm2(a):return addI(mulI(a[0],a[0]),mulI(a[1],a[1]))
def divI(a,b):
 if b[0]<=0<=b[1]:raise ValueError
 return (min((v*L)//r for v in a for r in b),max(-((-v*L)//r) for v in a for r in b))
def times(a,k):return (k*a[0],k*a[1])
def compatible(a,b):return not disjI(a,b)
@lru_cache(None)
def outside(word,inds,Z,W):
 V=oneC;A=[zero];B=[oneC]
 for j,c in enumerate(word):
  U=V;V=mulC(V,W if j in inds else Z)
  if c=='L':A.append(addC(A[-1],subC(U,V)))
  else:B.append(addC(B[-1],subC(V,U)))
 P=A+B
 D=[[norm2(subC(p,q)) for q in P] for p in P]
 if any(v[0]>L for row in D for v in row):return True
 # Greedy maximum disjoint interval family on a line (include fixed unit exactly).
 pool=[D[i][j] for j in range(8) for i in range(j) if D[i][j][1]<L]
 pal=[]
 for I in sorted(pool,key=lambda x:x[1]):
  if not pal or I[0]>pal[-1][1]:pal.append(I)
 if len(pal)>7:return True
 if len(pal)<7:return False
 full=pal+[(L,L)]
 if any(not any(compatible(D[i][j],s) for s in full) for i in range(8) for j in range(i)):return True
 def cert(i,j,k):
  if i==j:return False
  return [t for t,s in enumerate(full) if compatible(D[i][j],s)]==[k]
 # Use a fixed large-area triple for reliable interval division.
 tri=None
 for i,j,k in combinations(range(8),3):
  u=subC(P[j],P[i]);v=subC(P[k],P[i]);det=subI(mulI(u[0],v[1]),mulI(v[0],u[1]))
  if 0<det[0] or det[1]<0:
   score=min(abs(x) for x in det)
   if tri is None or score>tri[0]:tri=(score,i,j,k,u,v,det)
 if tri is None:return False
 _,i,j,k,u,v,det=tri;count=0
 for a,b,c in product(range(7),repeat=3):
  if any(cert(i,h,a) and cert(j,h,b) and cert(k,h,c) for h in range(8)):continue
  # coordinates relative to P[i]
  R=addI(norm2(u),subI(pal[a],pal[b]));S0=addI(norm2(v),subI(pal[a],pal[c]))
  x=divI(subI(mulI(R,v[1]),mulI(S0,u[1])),times(det,2))
  y=divI(subI(mulI(S0,u[0]),mulI(R,v[0])),times(det,2))
  if not compatible(norm2((x,y)),pal[a]):continue
  E=addC(P[i],(x,y))
  if any(not any(compatible(norm2(subC(E,q)),r) for r in pal) for q in P):continue
  count+=1
  if count>=6:return False
 return True
def test(c,f,g,X,Y):
 if X[:2]==Y[:2]:return True
 Z=X[2:];W=Y[2:]
 if mulC(Z,W)[0][1]<=L//2:return True
 if disjC(ev(f,Z,W),zero) or disjC(ev(g,Z,W),zero):return True
 vals=[ev(P,Z,W) for P in c];n=len(vals);adj=[0]*n
 for j in range(n):
  for i in range(j):
   if disjC(vals[j],vals[i]):adj[j]|=1<<i;adj[i]|=1<<j
 return clique(adj,9,(1<<n)-1) or outside(WORD,INDS,Z,W)
def solve(c,ff,f):
 assert all(P.clear_denoms()[0]==1 for P in c)
 labels={}
 for j,g in enumerate(c):labels.setdefault(S.reduced(g,[f],order='lex')[1],j)
 nine=list(labels.values())[:9]
 gs={g for j,i in combinations(nine,2) for g in ff[max(i,j),min(i,j)]}
 for g in sorted(gs,key=lambda p:p.terms()):
  H=proj(f,g,0)
  if not H:continue
  V=proj(f,g,1)
  for h in H:
   for v in V:
    for X in phases(h):
     for Y in phases(v):
      if not test(c,f,g,X,Y):return False
 return True
counts=Counter()
new=Counter(); additions=[]; unresolved=[]
cnt=Counter()
for ix,(W,k) in enumerate(shapes()):
 WORD,INDS=W,k
 c=polys(W,k); unit=S.Poly(z**3*w**3,z,w,domain='QQ')
 fs={f for j in range(9) for i in range(j) for f in factors((c[j]-c[i]).monic()) if min(f.degree_list())>=2}
 n=len(c);adjs=[[0]*n for _ in range(2**DEPTH)]
 for j in range(n):
  for i in range(j):
   M=0
   for f in factors((c[j]-c[i]).monic()):M|=mask(f)
   for b,adj in enumerate(adjs):
    if (M>>b)&1:continue
    adj[i]|=1<<j;adj[j]|=1<<i
 remain=sum(1<<b for b,adj in enumerate(adjs) if not clique(adj,9,(1<<n)-1))
 for f in fs:
  R={g:S.reduced(g,[f],order='lex')[1] for g in c}
  if any(r.is_zero for r in R.values()) or any(g!=unit and R[g]==R[unit] for g in c) or len(set(R.values()))<=8:continue
  counts['all']+=1
  if not mask(f)&remain:cnt[W]+=1;counts['closed']+=1;continue
  ff={(j,i):factors((c[j]-c[i]).monic()) for j in range(n) for i in range(j)}
  key=(W,''.join(map(str,k)),str(f.as_expr()))
  if solve(c,ff,f):counts['additional']+=1;new[W]+=1;additions.append(key)
  else:unresolved.append(key)

print('baseline by word',sorted(cnt.items()));print('additional by word',sorted(new.items()))
for row in sorted(additions):print('NEW',*row,sep=' | ')
for row in sorted(unresolved):print('OPEN',*row,sep=' | ')
print('total',dict(counts));assert counts['all']==1103 and counts['closed']==850
