from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),2):
   s=tuple(5-i for i in reversed(e))
   if (r,e) != min((r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)):continue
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
   val.add(S.Poly(S.expand(z**4*w**2*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))

# Exact bipolynomials represented by (real, imaginary).
from functools import lru_cache
def mul(A,B):
 D={}
 for (i,j),(a,b) in A.items():
  for (k,l),(c,d) in B.items():
   e=(i+k,j+l); x,y=D.get(e,(0,0)); D[e]=(x+a*c-b*d,y+a*d+b*c)
 return D
one={(0,0):(1,0)}
# Independent exact angular supersets for the (4,2) chamber, i^2=-1.
def domain(L,H,D,cap): # x=tan(alpha/2) ranges over (L/D,H/D)
 Z={(0,0):(D,L),(1,0):(D,H)}
 if cap:
  return Z,{(0,0):(1000,0),(0,1):(1000,578)}
 # D' = D(1+u), X = L+Hu: A=D'^2+2D'X-X², B=D'^2-2D'X-X².
 T=(D*D,2*D*D,D*D);U=(2*D*L,2*D*(H+L),2*D*H);V=(L*L,2*L*H,H*H)
 A=tuple(a+b-c for a,b,c in zip(T,U,V));B=tuple(a-b-c for a,b,c in zip(T,U,V))
 return Z,{**{(j,0):(a,0) for j,a in enumerate(A)},**{(j,1):(a,b) for j,(a,b) in enumerate(zip(A,B))}}
DOM=[domain(0,5,12,False),domain(0,5,12,True),domain(0,2,15,True),domain(39,125,300,False)]
conj=lambda P:{k:(a,-b) for k,(a,b) in P.items()}
@lru_cache(None)
def basis(d,I,J,i,j):
 ZP,WP=DOM[d]
 P=one
 for k,n in [(ZP,i),(conj(ZP),I-i),(WP,j),(conj(WP),J-j)]:
  for _ in range(n):P=mul(P,k)
 return P
@lru_cache(None)
def transform(f,d):
 I,J=f.degree_list();D={}
 for (i,j),v in f.clear_denoms()[1].terms():
  v=int(v)
  for e,(a,b) in basis(d,I,J,i,j).items():
   x,y=D.get(e,(0,0));D[e]=(x+v*a,y+v*b)
 return D
from math import comb
from itertools import combinations
DEPTH=10; FULL=(1<<(2**DEPTH))-1
def definite(D):
 return any(min(C)>=0 and max(C)>0 or max(C)<=0 and min(C)<0 for C in zip(*D.values()))
@lru_cache(None)
def mask(f,d):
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
 return walk(transform(f,d),0,DEPTH,0)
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

from bisect import bisect_left
def score(items):
 rr=sorted(items,key=lambda e:e[0][1]);end=[];dp=[0]
 for (a,b),d in rr:
  dp.append(max(dp[-1],d+dp[bisect_left(end,a)]));end.append(b)
 return dp[-1]
def hullI(A,B):return min(A[0],B[0]),max(A[1],B[1])
def hullC(A,B):return hullI(A[0],B[0]),hullI(A[1],B[1])
def hidden(P,D,pal,word):
 H=7-len(pal)
 if H not in (1,2):return False
 na=1+word.count('L');aa=bb=0;edges={(aa,na+bb)}
 for step in word:
  if step=='L':aa+=1
  else:bb+=1
  edges.add((aa,na+bb))
 n=3+2*H
 core=[(D[i][j],1) for i in range(8) for j in range(i)]
 # Strong pair bound. At most TWO anchors can see exactly equal distances
 # to two distinct locations, by the no-three-collinear anchor property.
 def incompatible(E,F,ignore=None):
  A=[norm2(subC(E,q)) for q in P];B=[norm2(subC(F,q)) for q in P]
  mix=[i for i in range(8) if i!=ignore];ef=norm2(subC(E,F))
  if ef[0]>L:return True
  eps=max(hullI(A[i],B[i])[1]-hullI(A[i],B[i])[0] for i in mix)
  dis=[]
  for I in sorted(pal+[(L,L),ef],key=lambda t:t[1]):
   if not dis or I[0]>dis[-1][1]+2*eps:dis.append(I)
  if len(dis)>=7:return True
  base=core+[(x,1) for x in A]+[(B[i],1) for i in mix]+[(ef,1)]
  if ignore is not None:
   for j in mix:
    if tuple(sorted((j,ignore))) in edges:base.append((hullI(A[j],(L,L)),2))
  if score(base)>8:return True
  for ii,jj in combinations(mix,2):
   req=[(hullI(A[i],B[i]),2) for i in mix if i not in [ii,jj]]
   if score(base+req)<=8:return False
  return True
 cand=[]
 for i,j,k in combinations(range(n),3):
  u=subC(P[j],P[i]);v=subC(P[k],P[i]);det=times(subI(mulI(u[0],v[1]),mulI(v[0],u[1])),2)
  if det[0]<=0<=det[1]:return False
  uu=norm2(u);vv=norm2(v)
  for tup in [None]+list(product(pal,repeat=3)):
   if tup is None:R,T=uu,vv
   else:
    a,b,c=tup;R=addI(uu,subI(a,b));T=addI(vv,subI(a,c))
   x=divI(subI(mulI(R,v[1]),mulI(T,u[1])),det)
   y=divI(subI(mulI(T,u[0]),mulI(R,v[0])),det)
   if tup is not None and not compatible(norm2((x,y)),a):continue
   E=addC(P[i],(x,y));A=[norm2(subC(E,q)) for q in P]
   if any(a[0]>L for a in A) or score(core+[(a,1) for a in A])>8:continue
   cand.append(E)
 # Group nearby candidate enclosures without inferring equalities from overlap.
 bins={}
 for E in cand:
  key=tuple(((a+b)//2+2**16)//(2**17) for a,b in E)
  bins[key]=E if key not in bins else hullC(bins[key],E)
 boxes=[]
 for E in bins.values():
  if any(incompatible(E,F,i) for i,F in enumerate(P)):continue
  if not incompatible(E,E):return False # cannot assert at most one per box
  boxes.append(E)
 if len(boxes)<6:return True
 adj=[0]*len(boxes)
 for i,E in enumerate(boxes):
  for j in range(i):
   if not incompatible(E,boxes[j]):adj[i]|=1<<j;adj[j]|=1<<i
 return not clique(adj,6,(1<<len(boxes))-1)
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
 if len(pal)<7:return hidden(P,D,pal,word)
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
 _,i,j,k,u,v,det=tri;pts=[];cost=[]
 for a,b,c in product(range(8),repeat=3):
  if any(cert(i,h,a) and cert(j,h,b) and cert(k,h,c) for h in range(8)):continue
  # coordinates relative to P[i]
  R=addI(norm2(u),subI(full[a],full[b]));S0=addI(norm2(v),subI(full[a],full[c]))
  x=divI(subI(mulI(R,v[1]),mulI(S0,u[1])),times(det,2))
  y=divI(subI(mulI(S0,u[0]),mulI(R,v[0])),times(det,2))
  if not compatible(norm2((x,y)),full[a]):continue
  E=addC(P[i],(x,y))

  opts=[[t for t,r in enumerate(full) if compatible(norm2(subC(E,q)),r)] for q in P]
  if any(not op for op in opts):continue
  cost.append(sum(op==[7] for op in opts));pts.append(E)
 if len(pts)<9:return True
 adj=[0]*len(pts);units=[0]*len(pts)
 for j in range(len(pts)):
  for i in range(j):
   u0=norm2(subC(pts[i],pts[j]));op=[t for t,r in enumerate(full) if compatible(u0,r)]
   if not op:continue
   adj[i]|=1<<j;adj[j]|=1<<i
   if op==[7]:units[i]|=1<<j;units[j]|=1<<i
 def feasible(U,chosen,k,b):
  if not k:return True
  while U.bit_count()>=k:
   bit=U&-U;j=bit.bit_length()-1;U^=bit
   v=cost[j]+(chosen&units[j]).bit_count()
   if b>=v and feasible(U&adj[j],chosen|bit,k-1,b-v):return True
  return False
 return not feasible((1<<len(pts))-1,0,9,3)

@lru_cache(None)
def zzparams(X):
 tr=S.Poly.from_list(X[0],z,domain='QQ');m=tr.degree()
 h=S.Poly(S.cancel(z**m*tr.as_expr().subs(z,z+1/z)).expand(),z,domain='QQ').clear_denoms()[1].primitive()[1]
 C=list(map(int,h.all_coeffs()));A=abs(C[0]);R=1+max((abs(t)+A-1)//A for t in C[1:])
 return h.degree(),A,R
@lru_cache(None)
def precisionbox(X,n):

 import mpmath as mp
 Q=2**n;T=S.Poly.from_list(X[0],z,domain='QQ'); roots=[(a,b) for (a,b),_ in T.intervals(eps=S.Rational(1,L),inf=1,sup=2) if not (a==b and a in (1,2))]
 a,b=roots[X[1]]
 if a!=b:
  # Floating point only proposes a bracket. Both containment in the old
  # isolator and the two endpoint signs are checked by exact integer arithmetic.
  C=list(map(int,T.clear_denoms()[1].all_coeffs()));D=[v*(len(C)-1-i) for i,v in enumerate(C[:-1])]
  with mp.workprec(n+100):
   r=(mp.mpf(int(a.p))/int(a.q)+mp.mpf(int(b.p))/int(b.q))/2
   for _ in range(n.bit_length()+3):r-=mp.polyval(C,r)/mp.polyval(D,r)
   t=int(mp.floor(r*Q))
  l=t-2;u=t+3
  def sign(v):
   r=C[0];k=1
   for c in C[1:]:k*=Q;r=r*v+c*k
   return (r>0)-(r<0)
  assert S.Rational(l,Q)>=a and S.Rational(u,Q)<=b and sign(l)*sign(u)<0
  a,b=S.Rational(l,Q),S.Rational(u,Q)
 lo=int(S.floor(a*Q/2));hi=int(S.ceiling(b*Q/2))
 return ((lo+hi)//2,(isqrt(max(0,Q*Q-hi*hi))+isqrt(max(0,Q*Q-lo*lo)))//2,
         max(hi-lo+1,2+isqrt(max(0,Q*Q-lo*lo))-isqrt(max(0,Q*Q-hi*hi))))
@lru_cache(None)
def exactzero(P,X,Y):
 # Integer coefficient polynomial only. Algebraic norms separate nonzero values.
 P=P.clear_denoms()[1];I,J=P.degree_list();I=int(I);J=int(J)
 d,A,R=zzparams(X);e,B,S0=zzparams(Y);scale=A**I*B**J
 M=scale*sum(abs(int(c))*R**i*S0**j for (i,j),c in P.terms())
 assert M>=1;bits=scale.bit_length()+(d*e-1)*M.bit_length()
 n=1<<(bits+96).bit_length();Q=2**n;zv=precisionbox(X,n);wv=precisionbox(Y,n)
 # Complex centers (x,y)/Q and infinity-coordinate error t/Q.
 def prod(F,G):
  x,y,t=F;u,v,s=G
  err=((abs(x)+abs(y))*s+(abs(u)+abs(v))*t+2*t*s+Q-1)//Q+1
  return ((x*u-y*v)//Q,(x*v+y*u)//Q,err)
 zp=[(Q,0,0)];wp=[(Q,0,0)]
 for i in range(I):zp.append(prod(zp[-1],zv))
 for j in range(J):wp.append(prod(wp[-1],wv))
 x=y=t=0
 for (i,j),c in P.terms():
  u,v,r=prod(zp[i],wp[j]);c=int(c);x+=c*u;y+=c*v;t+=abs(c)*r
 return (max(abs(x),abs(y))+t).bit_length()+bits+2<n
def test(c,f,g,X,Y):
 if X[:2]==Y[:2]:return True
 Z=X[2:];W=Y[2:]
 prod=mulC(mulC(Z,Z),W)[0]
 if prod[1]<=0:return True
 if prod[0]<=0 and exactzero(S.Poly(z**4*w**2+1,z,w,domain='QQ'),X,Y):return True
 if disjC(ev(f,Z,W),zero) or disjC(ev(g,Z,W),zero):return True
 unit=S.Poly(z**4*w**2,z,w,domain='QQ')
 for P in c:
  if not disjC(ev(P,Z,W),zero) and exactzero(P,X,Y):return True
  if P!=unit and not disjC(ev(P,Z,W),ev(unit,Z,W)) and exactzero(P-unit,X,Y):return True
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

counts=Counter(); additions=[]; unresolved=[]
cnt=Counter()
for ix,(W,k) in enumerate(shapes()):
 WORD,INDS=W,k
 c=polys(W,k); unit=S.Poly(z**4*w**2,z,w,domain='QQ')
 fs={f for j in range(9) for i in range(j) for f in factors((c[j]-c[i]).monic()) if f.as_expr() not in {z,w,z-1,w-1,z+1,w+1,z-w}}
 def surviving(d):
  n=len(c);adjs=[[0]*n for _ in range(2**DEPTH)]
  for j in range(n):
   for i in range(j):
    M=0
    for f in factors((c[j]-c[i]).monic()):M|=mask(f,d)
    for b,adj in enumerate(adjs):
     if (M>>b)&1:continue
     adj[i]|=1<<j;adj[j]|=1<<i
  return sum(1<<b for b,adj in enumerate(adjs) if not clique(adj,9,(1<<n)-1))
 remain={d:surviving(d) for d in (2,3)}
 for f in fs:
  R={g:S.reduced(g,[f],order='lex')[1] for g in c}
  if any(r.is_zero for r in R.values()) or any(g!=unit and R[g]==R[unit] for g in c) or len(set(R.values()))<=8:continue
  counts['all']+=1
  if definite(transform(f,0)) or definite(transform(f,1)) or all(not (mask(f,d)&remain[d]) for d in (2,3)):cnt[W]+=1;counts['closed']+=1;continue
  n=len(c);ff={(j,i):factors((c[j]-c[i]).monic()) for j in range(n) for i in range(j)}
  row=(W,''.join(map(str,k)),str(f.as_expr()))
  if solve(c,ff,f):counts['additional']+=1;additions.append(row)
  else:unresolved.append(row)


for r in sorted(additions):print('NEW',*r,sep=' | ')
for r in sorted(unresolved):print('OPEN',*r,sep=' | ')
print('shape counts',sorted(cnt.items()))
print('total',dict(counts));assert counts['all']==2307 and counts['closed']==1603 and len(additions)+len(unresolved)==704
