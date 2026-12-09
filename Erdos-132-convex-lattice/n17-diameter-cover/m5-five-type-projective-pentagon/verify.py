#!/usr/bin/env python3
"""Projective pentagon exclusion for five monic types; SymPy 1.14."""
from itertools import combinations,product,permutations
from collections import Counter,defaultdict
from functools import lru_cache,cmp_to_key
import sympy as S
pairs=tuple(combinations(range(5),2))
families={5:{2}}

def supports(n,k):
 for q in combinations(range(n),5):
  if q!=min(tuple(sorted((a+s*x)%n for x in q)) for a in range(n) for s in (1,-1)): continue
  if len({min(q[j]-q[i], n-q[j]+q[i]) for i,j in pairs})==k:yield q

def parts(n,k):
 def grow(w,m):
  if len(w)==n:
   if m==k:yield w
   return
  for j in range(min(m+1,k)):yield from grow(w+(j,),max(m,j+1))
 return list(grow((),0))

def types(q,n):
 E=tuple(min(q[j]-q[i],n-q[j]+q[i]) for i,j in pairs)
 C=sorted(set(E)); groups=[tuple(i for i,e in enumerate(E) if e==c) for c in C]
 syms=[]
 for a in range(n):
  for d in (1,-1):
   t=tuple((a+d*i)%n for i in q)
   if set(t)!=set(q):continue
   p=tuple(q.index(i) for i in t)
   syms.append(tuple(pairs.index(tuple(sorted((p[i],p[j])))) for i,j in pairs))
 def canon(w):
  rr={}
  return tuple(rr.setdefault(j,len(rr)) for j in w)
 for k in product(range(1,6),repeat=len(C)):
  if sum(k)!=5 or any(a>len(b) for a,b in zip(k,groups)):continue
  for vals in product(*(parts(len(g),s) for g,s in zip(groups,k))):
   w=[None]*10
   for r,g,V in zip(range(5),groups,vals):
    for j,v in zip(g,V):w[j]=4*r+v
   w=canon(w)
   if w==min(canon(tuple(w[i] for i in p)) for p in syms):yield tuple(w)

def transitions(q,n,w):
 first={}; jobs=[]
 for e,ty in zip(pairs,w):
  if ty not in first:first[ty]=e;continue
  f=first[ty]
  i,j=e; M=set()
  for a,b in (f,f[::-1]):
   swap=(a>b)
   for d in (1,-1):
    k=(q[i]-d*q[a])%n
    if (k+d*q[b]-q[j])%n==0:
     for ss in (0,n):M.add(((k+ss)%(2*n),d))
  assert len(M) in (4,8),(q,e,f,M)
  jobs.append((e,f,tuple(sorted(M))))
 return sorted(jobs,key=lambda J:len(J[2]))

def matrices(n,t,p=None):
 one=t**0; zero=one-one; A=[(one,zero,zero,one)]
 # multiply z on previous; a+bz maps to -b+(a+bt)z
 for i in range(1,2*n):
  a,b,c,d=A[-1]
  vals=(-c,-d,a+t*c,b+t*d)
  A.append(vals if p is None else tuple(v%p for v in vals))
 if p is not None:
  assert len(set(A))==2*n and (-A[-1][2]%p,-A[-1][3]%p,(A[-1][0]+t*A[-1][2])%p,(A[-1][1]+t*A[-1][3])%p)==A[0]
 return {(k,v):((a,b,c,d) if v==1 else (a,a*t-b,c,c*t-d)) for k,(a,b,c,d) in enumerate(A) for v in (1,-1)}

def equations(e,f,mat):
 i,j=e; a,b=f
 aa,ab,ba,bb=mat
 one=aa**0; zero=one-one; R=[[zero]*10 for _ in range(2)]
 for k,(x,y) in enumerate(((aa,ab),(ba,bb))):
  R[k][2*j+k]+=one;R[k][2*i+k]-=one
  R[k][2*b]-=x;R[k][2*b+1]-=y
  R[k][2*a]+=x;R[k][2*a+1]+=y
 return [r[2:] for r in R]

def grow_p(B,R,p):
 B=list(B)
 for r in R:
  v=tuple(x%p for x in r)
  for j,row in B:
   d=v[j]
   if d:v=tuple((x-y*d)%p for x,y in zip(v,row))
  for j,d in enumerate(v):
   if d:
    inv=pow(d,-1,p)
    B.append((j,tuple(x*inv%p for x in v)));break
 return tuple(B)

def mod_params(n):
 for p in range(2001,30000):
  if (p-1)%(2*n) or not S.isprime(p):continue
  g=pow(int(S.primitive_root(p)),(p-1)//(2*n),p)
  t=(g+pow(g,-1,p))%p
  x=S.symbols('x'); polys=S.Poly(S.minimal_polynomial(2*S.cos(S.pi/n),x),x)
  assert polys.eval(t)%p==0
  return int(t),p

def key_p(B,p):
 E=sorted(B)
 for k in range(len(E)-1,-1,-1):
  j,r=E[k]
  for a in range(k):
   i,v=E[a]; c=v[j]
   if c:E[a]=(i,tuple((x-c*y)%p for x,y in zip(v,r)))
 return tuple(E)

def scan(n):
 N=Counter(); t,p=mod_params(n); A=matrices(n,t,p)
 leaves=[]
 for k in families[n]:
  for q in supports(n,k):
   N['supports']+=1
   for w in set(types(q,n)):
    N['types']+=1
    jobs=transitions(q,n,w)
    R=[(M,[equations(e,f,A[m]) for m in M]) for e,f,M in jobs]
    def visit(i,B,v):
     if i==len(R):
      N['dim'+str(8-len(B))]+=1;leaves.append((q,w,v,8-len(B),key_p(B,p)));return
     M,T=R[i]
     for m,r in zip(M,T):
      E=grow_p(B,r,p)
      if len(E)==8:N['cut']+=1;continue
      visit(i+1,E,v+(m,))
    visit(0,(),())
 return N,leaves

def exact_rows(n):
 x=S.symbols('x'); c=2*S.cos(S.pi/n)
 K=S.QQ.algebraic_field(c)
 t=K.from_sympy(c); A=matrices(n,t)
 return K,A

def exact_basis(K,A,q,n,w,v):
 R=[]
 for (e,f,M),m in zip(transitions(q,n,w),v):
  R.extend(equations(e,f,A[m]))
 B=[]
 for r in R:
  h=[K.convert(x) for x in r]
  for j,g in B:
   c=h[j]
   if c:h=[a-c*b for a,b in zip(h,g)]
  for j,c in enumerate(h):
   if not c:continue
   if c!=K.one:h=[a/c for a in h]
   B.append((j,h));break
 if len(B)==8:return ()
 B.sort()
 F=[i for i in range(8) if all(j!=i for j,g in B)]
 T=[]
 for i in F:
  h=[K.zero]*8; h[i]=K.one
  for j,g in reversed(B):
   h[j]=-sum((a*b for a,b in zip(g,h)),K.zero)
  T.append(tuple(h))
 return tuple(T)

def sparse_basis(n):
 N,L=scan(n)
 K,A=exact_rows(n); D=defaultdict(set); idx=defaultdict(set); drops=0
 def ok(J,v,E):
  for (e,f,M),m in zip(J,v):
   for row in equations(e,f,A[m]):
    for U in E:
     if sum((K.convert(x)*y for x,y in zip(row,U) if x and y),K.zero):return False
  return True
 for q,w,v,d,k in L:
  J=transitions(q,n,w)
  E=next((E for E in idx[q,k] if len(E)==d and ok(J,v,E)),None)
  if E is None:E=exact_basis(K,A,q,n,w,v)
  if not E:drops+=1;continue
  assert len(E)<=d
  D[q].add(E); idx[q,k].add(E)
 print(n,'modular',dict(sorted(N.items())),'drops',drops,'exact',Counter(len(E) for z in D.values() for E in z),flush=True)
 return K,A,D

def quad(K,t,x,y):
 return x*x+t*x*y+y*y
def cd(K,A,q,i,s):
 a,b,c,d=A[(q[i],1)]
 return (K.convert(s*a)/K.convert(2),K.convert(s*c)/K.convert(2))
def qpoints(K,A,q,E):
 m=[((K.zero,)*len(E),(K.zero,)*len(E))]+[(tuple(e[i] for e in E),tuple(e[i+1] for e in E)) for i in range(0,8,2)]
 return [(cd(K,A,q,i,s),m[i]) for i in range(5) for s in (1,-1)]
def lengths(K,A,q,E):
 t=A[(1,1)][3]
 P=qpoints(K,A,q,E)
 d=len(E);out=[]
 for i,j in combinations(range(10),2):
  if i//2==j//2:continue
  (a,b),(x,y)=P[i];(c,e),(z,w)=P[j]
  a-=c;b-=e
  X=[a]+[c-r for c,r in zip(x,z)]
  Y=[b]+[c-r for c,r in zip(y,w)]
  f=tuple((X[i]*X[j]+t*X[i]*Y[j]+Y[i]*Y[j] if i==j else
   K.convert(2)*X[i]*X[j]+t*(X[i]*Y[j]+X[j]*Y[i])+K.convert(2)*Y[i]*Y[j])
   for i in range(d+1) for j in range(i,d+1))
  out.append(f)
 return out


def slot_audit():
 # Keep the full common support in fixed order.
 x=S.symbols('x0:4'); a,b,c,d=x
 F=S.expand(-S.Matrix([[2,1+a-b,1+c-d],
       [1+a-b,2*a,a+c-1],[1+c-d,a+c-1,2*c]]).det()/2)
 D=tuple(p for p in permutations(range(4))
       if ({p[0],p[3]} in ({0,3},{1,2})))
 assert len(D)==8
 def strict(f):
  if S.Poly(f,*x).total_degree()>1:return False
  V=[f.xreplace(dict(zip(x,c))) for c in product((0,1),repeat=4)]
  return (min(V)>=0 and max(V)>0) or (max(V)<=0 and min(V)<0)
 N=Counter()
 for k in range(1,5):
  L={}; R={}
  for a in product(range(k),repeat=4):
   if len(set(a))!=k:continue
   N[k]+=1
   p=F.xreplace(dict(zip(x,(x[j] for j in a))))
   good=[S.Poly(f,*x).monic().as_expr() for f,e in S.factor_list(p)[1]
       if not strict(f)]
   assert len(good)==1 and good[0].free_symbols==set(x[:k])
   W=min(tuple(a[j] for j in d) for d in D)
   L.setdefault(good[0],set()).add(W); R.setdefault(W,set()).add(good[0])
  assert (len(L),len(R))==((1,1),(4,4),(6,6),(3,3))[k-1]
  assert {len(v) for v in L.values()}=={1} and {len(v) for v in R.values()}=={1}
 assert sum(N.values())==75
 print('D4 support groups: 75 assignments; 1,4,6,3; every factor exactly one orbit',flush=True)
from sympy.polys.rings import ring
from sympy.polys.groebnertools import groebner

def polynomialize(K,E,F):
 d=len(E)
 R,*U=ring(','.join('h'+str(i) for i in range(d)),K)
 C=(R.one,*U)
 M=tuple(C[i]*C[j] for i in range(d+1) for j in range(i,d+1))
 def poly(f):return sum((c*m for c,m in zip(f,M) if c),R.zero)
 return R,U,[poly(f) for f in F]

def closure(n,K,A,q,E):
 F=lengths(K,A,q,E)
 R,U,allf=polynomialize(K,E,F)
 D=list(dict.fromkeys(allf)); C=Counter(); L=[]
 # If p is the midpoint displacement, the two long offset pairs
 # impose |p|^2+2|p dot A| < |B|^2. Therefore the long distances
 # have square > |cos(theta)|; the short distances have square
 # < 4|B|^2 = 2(1-|cos(theta)|).
 two=K.convert(2); zero=K.zero; one=K.one
 def bounds(f):
  t=two*f[0]-one
  j=sign(n,t)
  if j>0:return t,one
  if j<0:
   u=two*(one+t)
   return zero,u if sign(n,u-one)<0 else one
  return zero,one
 J=[bounds(f) for f in F]
 vals=sorted({v for j in J for v in j},key=cmp_to_key(lambda a,b:sign(n,a-b)))
 rank={a:i for i,a in enumerate(vals)}
 I=[(rank[a],rank[b]) for a,b in J]
 # Prefer nearby cross-lengths for early constraints; exact only.
 Z=sorted(D,key=lambda a:(max(map(sum,a)),len(a)))
 seen=set()
 def check(G):
  G=tuple(G)
  if G in seen:return
  seen.add(G); C['nodes']+=1
  if R.one in G:C['unit']+=1;return
  V=[tuple(f.rem(list(G)) for f in U)]
  if all(not v for v in V[0]):C['origin']+=1;return
  V=tuple(f.rem(list(G)) for f in allf)
  if numtypes_reduced(V)<5:
   C['type_node']+=1;return
  seenvals={T for T in V}
  if any((not f or max(map(sum,f))==0) and not good(n,f.get((0,)*len(U),K.zero),K.one) for f in seenvals):
   C['constant']+=1;return
  gaps={}
  for f,(a,b) in zip(V,I):
   if f in gaps:
    x,y=gaps[f]
    a,b=max(a,x),min(b,y)
   if a>=b:
    C['gap']+=1;return
   gaps[f]=(a,b)
  DD=list(gaps)
  if R.one in DD or R.zero in DD:
   C['boundary']+=1;return
  if len(DD)<=7:
   C['terminal']+=1;L.append(G);return
  def disjoint(f,g):
   a,b=gaps[f];c,d=gaps[g]
   return b<=c or d<=a
  def weight(f):
   a,b=gaps[f]
   return (sum(disjoint(f,g) for g in dd0),a-b,-len(f))
  dd0=DD
  DD=[]
  todo=sorted(dd0,key=weight,reverse=True)
  for k in range(8):
   u=max(todo,key=lambda f:sum(disjoint(f,g) for g in DD))
   todo.remove(u); DD.append(u)
  H=set()
  for i,j in combinations(DD,2):
   if disjoint(i,j):continue
   f=i-j
   assert f
   if max(map(sum,f))==0:continue
   H.add(f.monic())
  for g in sorted(H,key=lambda a:(max(map(sum,a)),len(a))):
   if len(U)==1:
    check((G[0].gcd(g).monic(),) if G else (g,))
   else:
    check(groebner([*G,g],R))
 check(())
 return C,L,R,U,allf


from fractions import Fraction as Q

@lru_cache(maxsize=None)
def tbox(n,bits):
 x=S.symbols('x'); H=S.Poly(S.minimal_polynomial(2*S.cos(S.pi/n),x),x)
 ((a,b),m)=H.intervals(eps=S.Rational(1,2**bits))[-1]
 def C(a):return Q(int(a.p),int(a.q))
 return C(a),C(b)

@lru_cache(maxsize=None)
def sign(n,v):
 if not v:return 0
 for b in (8,16,32,64,128,256,512):
  lo,hi=tbox(n,b);a=c=Q(0)
  for x in v.to_list():
   y=Q(x.numerator,x.denominator)
   N=[r*s+y for r in (a,c) for s in (lo,hi)]
   a=min(N);c=max(N)
  if a>0:return 1
  if c<0:return -1
 raise AssertionError((n,v))

def ending(n,K,G,R,U,F):
 T=numtypes(G,F)
 assert T<=5
 if T<5:return ('type',)
 vals=[r.rem(list(G)) for r in U]
 if any(any(sum(m)>0 for m in f.monoms()) for f in vals):return ('nonlinear',)
 xs=tuple(f.get((0,)*len(U),K.zero) for f in vals)
 if not any(xs):return ('origin',)
 V={f.evaluate(list(zip(U,xs))) for f in F}
 assert len(V)<=7
 if any(sign(n,a-K.one)>=0 for a in V):return ('above',)
 if any(sign(n,a)<=0 for a in V):return ('below',)
 return ('physical',xs,tuple(sorted(S.N(K.to_sympy(v),10) for v in V)))


D4=tuple(p for p in permutations(range(4)) if {p[0],p[3]} in ({0,3},{1,2}))
CROSS=tuple((i,j) for i,j in combinations(range(10),2) if i//2!=j//2)
CROSS4=tuple(tuple(CROSS.index((2*i+a,2*j+b)) for a,b in ((0,0),(1,0),(0,1),(1,1))) for i,j in pairs)
def good(n,v,one):return sign(n,v)>0 and sign(n,v-one)<0

def numtypes(G,F):return numtypes_reduced(tuple(f.rem(list(G)) for f in F))

def numtypes_reduced(F):
 rr={}
 V=tuple(rr.setdefault(f,len(rr)) for f in F)
 return len({min(tuple(V[c[i]] for i in p) for p in D4) for c in CROSS4})



MODES=["lines","p0","p1","p2","p3"]
EXPECT={"lines":{"constant":267,"keep_initial1":76,"nodes":1195,"origin":76,"type_initial1":20,"unit":57},"p0":{"constant":183,"keep_initial2":9,"nodes":1159,"origin":9,"type_initial2":3,"type_node":62,"unit":9},"p1":{"constant":265,"keep_initial2":9,"nodes":1189,"origin":9,"type_initial2":2,"type_node":71,"unit":9},"p2":{"constant":245,"keep_initial2":9,"nodes":1159,"origin":9,"type_initial2":2,"type_node":70,"unit":8},"p3":{"constant":252,"keep_initial2":7,"nodes":1263,"origin":7,"type_initial2":4,"type_node":34,"unit":7}}
def main(args):
 if not args or args==['--audit']:
  slot_audit()
  if args:return
 modes=args or MODES
 assert len(set(modes))==len(modes) and set(modes)<=set(MODES)
 n=5
 K,A,D=sparse_basis(n)
 assert set(D)=={(0,1,2,3,4)}
 q=(0,1,2,3,4)
 def code(E):return tuple(tuple(map(str,u.to_list())) for v in E for u in v)
 lines=sorted((E for E in D[q] if len(E)==1),key=code)
 planes=sorted((E for E in D[q] if len(E)==2),key=code)
 assert (len(lines),len(planes))==(96,45) and len(D[q])==141
 for mode in modes:
  print('shard',mode,flush=True)
  C=Counter()
  indices=lines if mode=='lines' else planes[int(mode[1])::4]
  for E in indices:
   _,_,F=polynomialize(K,E,lengths(K,A,q,E))
   t=numtypes((),F)
   assert t<=5
   if t<5:
    C['type_initial'+str(len(E))]+=1
    continue
   C['keep_initial'+str(len(E))]+=1
   C0,LL,_,_,_=closure(n,K,A,q,E);C.update(C0)
   assert not LL,(mode,E,LL)
  assert C==EXPECT[mode],(mode,C)
  print(q,dict(sorted(C.items())),flush=True)
  print('TOTAL',n,dict(sorted(C.items())),flush=True)
if __name__=='__main__':
 import sys
 main(sys.argv[1:])
