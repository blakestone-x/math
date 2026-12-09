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



from functools import lru_cache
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
def boundary(X,Y):
 # If lambda=2Re(z) and mu=2Re(w), the 60 degree boundary polynomial is
 # mu²−lambda*mu+lambda²−3. Its large root equals 2cos(pi/3-alpha).
 A=S.Poly.from_list(X[0],z,domain='QQ');B=S.Poly.from_list(Y[0],w,domain='QQ')
 C=w*w-z*w+z*z-3
 T=S.Poly(S.resultant(B.as_expr(),C,w),z,domain='QQ')
 if not T.rem(A).is_zero:return False
 sq=isqrt(3*L*L);ss=mulI((sq,sq+1),X[3])
 plus=addI(X[2],ss);minus=subI(X[2],ss)
 # If both roots of the quadratic are roots, the exact remainder vanishes.
 rem=S.rem(B.as_expr(),C,w)
 both=all(S.Poly(t,z,domain='QQ').rem(A).is_zero for t in S.Poly(rem,w).all_coeffs())
 if not both:
  D=(0,0)
  for t in B.clear_denoms()[1].all_coeffs():
   D=addI(mulI(D,minus),(int(t)*L,int(t)*L))
  if D[0]<=0<=D[1]:return False
 # plus lies strictly in (1,2). Its root interval is unique.
 idx=[]
 for (lo,hi),m in B.intervals(eps=S.Rational(1,L),inf=1,sup=2):
  if lo==hi and lo in [1,2]:continue
  idx.append(compatible(plus,(int(S.floor(L*lo)),int(S.ceiling(L*hi)))))
 return [i for i,a in enumerate(idx) if a]==[Y[1]]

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
 if X[:2]==Y[:2] or boundary(X,Y):return True
 Z=X[2:];W=Y[2:]
 if mulC(Z,W)[0][1]<=L//2:return True
 if disjC(ev(f,Z,W),zero) or disjC(ev(g,Z,W),zero):return True
 unit=S.Poly(z**3*w**3,z,w,domain='QQ')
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

# Exactly the OPEN rows of the immediately preceding 253-row isolation certificate.
# Baseline transcript SHA256: 6b04a7d699bb7397fbdb11dcb64b7afede30d9ce102a24e1344f20c6b4c651d7
targets={
 ("LLRLRL","015","w**2*z**4 - w*z**4 + w*z**3 - w*z**2 + w*z - w + 1"),
 ("LLRLRL","015","w**4*z**2 + w**2*z**4 - 2*w**2*z**3 + w**2*z**2 - 2*w**2*z + w**2 + z**2"),
 ("LLRLRL","015","w**4*z**2 - w**4*z + w**2*z - z + 1"),
 ("LLRLRL","015","w**4*z**4 - w**4*z**3 + w**2*z**6 - 2*w**2*z**5 + 2*w**2*z**4 - w**2*z**3 + 2*w**2*z**2 - 2*w**2*z + w**2 - z**3 + z**2"),
 ("LLRLRL","024","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LLRLRL","024","w**4*z**2 - 3*w**3*z**2/2 + w**3*z/2 + w**2*z**2/2 - w**2*z/2 + w**2/2 + w*z/2 - 3*w/2 + 1"),
 ("LLRLRL","024","w**4*z**2 - w**3*z**2 + w**2*z - w + 1"),
 ("LLRLRL","024","w**4*z**3 + w**3*z**4 - 3*w**3*z**3 + 2*w**2*z**3 - w**2*z**2 + 2*w**2*z - 3*w*z + w + z"),
 ("LLRLRL","024","w**4*z**4 - w**4*z**3 + w**3*z**3 - w**2*z**2 + w*z - z + 1"),
 ("LLRLRL","035","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LLRLRL","035","w**2*z**4 - w**2*z**3 + w*z**2 - z + 1"),
 ("LLRLRL","035","w**4*z**3 + w**3*z**4 - 3*w**3*z**3 + 2*w**3*z**2 - w**2*z**2 + 2*w*z**2 - 3*w*z + w + z"),
 ("LLRRLL","025","-w**4*z**3 + w**3*z**3 + w**3*z**2 + w**2*z**4 - 2*w**2*z**3 - 2*w**2*z + w**2 + w*z**2 + w*z - z"),
 ("LLRRLL","034","-w**4*z**2 + w**3*z**4 - w**3*z**3 + 2*w**3*z**2 - w**2*z**3 - w**2*z + 2*w*z**2 - w*z + w - z**2"),
 ("LLRRLL","034","-w**4*z**3 + w**3*z**3 + w**3*z**2 + w**2*z**4 - 2*w**2*z**3 - 2*w**2*z + w**2 + w*z**2 + w*z - z"),
 ("LLRRLR","024","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LLRRLR","024","w**4*z**3 + w**3*z**4 - 3*w**3*z**3 + 2*w**2*z**3 - w**2*z**2 + 2*w**2*z - 3*w*z + w + z"),
 ("LLRRLR","024","w**4*z**4 - 2*w**3*z**3 + w**2*z**3 + w**2*z**2 + w**2*z - 2*w*z + 1"),
 ("LLRRLR","025","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LLRRLR","025","w**4*z**3 + w**3*z**4 - 2*w**3*z**3 - w**2*z**4 + 2*w**2*z**3 - w**2*z**2 + 2*w**2*z - w**2 - 2*w*z + w + z"),
 ("LLRRLR","035","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LLRRLR","035","w**4*z**3 + w**3*z**4 - 3*w**3*z**3 + 2*w**3*z**2 - w**2*z**2 + 2*w*z**2 - 3*w*z + w + z"),
 ("LLRRLR","035","w**4*z**4 - 2*w**3*z**3 + w**3*z**2 + w**2*z**2 + w*z**2 - 2*w*z + 1"),
 ("LRLLRL","014","w**2*z**4 - w*z**4 + w*z**2 - w + 1"),
 ("LRLLRL","014","w**4*z**2 - 2*w**3*z**2 + w**2*z**4 + w**2*z**2 + w**2 - 2*w*z**2 + z**2"),
 ("LRLLRL","014","w**4*z**2 - w**4*z + w**3*z - w**2*z + w*z - z + 1"),
 ("LRLLRL","025","w**2*z**4 - w**2*z**3 + w**2*z**2/2 - w*z**4/2 + w*z**3/2 - w*z**2/2 + w*z/2 - w/2 + z**2/2 - z + 1"),
 ("LRLRLR","024","w**2*z**3 - 2*w**2*z**2 + 2*w*z**2 - 2*w*z + 2*z - 1"),
 ("LRLRLR","024","w**3*z**2 - 2*w**2*z**2 + 2*w**2*z - 2*w*z + 2*w - 1"),
 ("LRLRLR","024","w**4*z**6 - 2*w**4*z**5 + w**4*z**4 + 2*w**3*z**5 - 3*w**3*z**4 + w**3*z**3 + 2*w**2*z**4 - 3*w**2*z**3 + 2*w**2*z**2 + w*z**3 - 3*w*z**2 + 2*w*z + z**2 - 2*z + 1"),
 ("LRLRLR","024","w**6*z**4 - 2*w**5*z**4 + 2*w**5*z**3 + w**4*z**4 - 3*w**4*z**3 + 2*w**4*z**2 + w**3*z**3 - 3*w**3*z**2 + w**3*z + 2*w**2*z**2 - 3*w**2*z + w**2 + 2*w*z - 2*w + 1"),
 ("LRLRRL","012","w**2*z**4 - w*z**4 + w*z**2 - w + 1"),
 ("LRLRRL","012","w**4*z**2 - 2*w**3*z**2 + w**2*z**4 + w**2*z**2 + w**2 - 2*w*z**2 + z**2"),
 ("LRLRRL","012","w**6*z**2 - 2*w**5*z**2 + w**4*z**4 + 2*w**4*z**2 - w**3*z**4 - w**3*z**2 - w**3 + 2*w**2*z**2 + w**2 - 2*w*z**2 + z**2"),
 ("LRLRRL","024","w**2*z**2 - w**2*z/2 - w*z**2/2 + w*z/2 - w/2 - z/2 + 1"),
 ("LRLRRL","024","w**4*z**2 - w**3*z**2 + w**2*z - w + 1"),
 ("LRLRRL","024","w**4*z**3 + w**3*z**4 - 3*w**3*z**3 + 2*w**2*z**3 - w**2*z**2 + 2*w**2*z - 3*w*z + w + z"),
 ("LRLRRL","034","w**2*z**4 - w*z**4 + w*z**3 - w*z**2 + w*z - w + 1"),
 ("LRLRRL","034","w**4*z**2 + w**2*z**4 - 2*w**2*z**3 + w**2*z**2 - 2*w**2*z + w**2 + z**2"),
 ("LRLRRL","034","w**4*z**2 - w**4*z + w**2*z - z + 1"),
 ("LRLRRL","034","w**4*z**4 - 2*w**4*z**3 + w**4*z**2 + w**2*z**4 - w**2*z**2 + w**2 + z**2 - 2*z + 1"),
 ("LRLRRL","034","w**4*z**4 - w**4*z**3 + w**2*z**3 - w**2*z**2 + w**2*z - z + 1"),
 ("LRRLLR","013","-w**4*z**2 + w**3*z**4 - w**3*z**3 + 2*w**3*z**2 - w**2*z**3 - w**2*z + 2*w*z**2 - w*z + w - z**2"),
}
seen=set();done=set()
for WORD,INDS in shapes():
 idx=''.join(map(str,INDS));cur={row for row in targets if row[:2]==(WORD,idx)}
 if not cur:continue
 c=polys(WORD,INDS);n=len(c);unit=S.Poly(z**3*w**3,z,w,domain='QQ')
 ff={(j,i):factors((c[j]-c[i]).monic()) for j in range(n) for i in range(j)}
 fs={f for j in range(9) for i in range(j) for f in ff[j,i] if min(f.degree_list())>=2}
 for f in sorted(fs,key=lambda p:p.terms()):
  row=(WORD,idx,str(f.as_expr()))
  if row not in cur:continue
  R={g:S.reduced(g,[f],order='lex')[1] for g in c}
  assert not any(r.is_zero for r in R.values()) and all(g==unit or R[g]!=R[unit] for g in c) and len(set(R.values()))>8
  seen.add(row)
  if solve(c,ff,f):done.add(row)
for row in sorted(done):print('CLOSED',*row,sep=' | ')
for row in sorted(seen-done):print('OPEN',*row,sep=' | ')
print('target',len(targets),'seen',len(seen),'closed',len(done),'open',len(seen-done))
assert len(targets)==43 and seen==done==targets
