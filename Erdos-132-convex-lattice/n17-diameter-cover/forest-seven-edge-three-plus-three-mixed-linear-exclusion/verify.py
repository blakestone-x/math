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


counts=Counter(); keep=[];trivial={z-1,w-1,z+1,w+1,z-w}
def swap(a):return S.Poly(a.as_expr().xreplace({z:w,w:z}),z,w,domain='QQ')
for W,k in shapes():
 c=polys(W,k)
 fs=set()
 for j in range(9):
  for i in range(j):
   for f,m in S.factor_list(c[j]-c[i])[1]:
    f=f.monic()
    if f.degree(z)>0 and f.degree(w)>0 and min(f.degree(z),f.degree(w))==1:fs.add(f)
 for f in sorted(fs,key=lambda f:tuple(f.terms())):
  if f.as_expr() in trivial:counts['trivial']+=1;continue
  R={}
  lead=tuple(f.LM(order='lex'))
  for g in c:
   [a],r=S.reduced(g,[f],order='lex')
   assert g==a*f+r
   assert r.is_zero or all(not all(i>=j for i,j in zip(t,lead)) for t,_ in r.terms())
   R[g]=r
  unit=S.Poly(z**3*w**3,z,w,domain='QQ')
  if any(r.is_zero for r in R.values()) or any(g!=unit and R[g]==R[unit] for g in c):
   counts['unit or zero']+=1
   continue
  if len(set(R.values()))<=8:
   assert f.as_expr()==z*w-1
   counts['nonfinite already excluded']+=1
   continue
  counts['finite linearly solved']+=1
  swd=f.degree(w)!=1
  if swd:
   kc=tuple(j for j in range(6) if j not in k)
   keep.append((W,k,f,kc,swap(f),[swap(g) for g in c]))
  else:
   keep.append((W,k,f,k,f,c))

from functools import lru_cache
from sympy.polys.polyclasses import ANP
print('linear-in-one-variable chart census',dict(sorted(counts.items())),flush=True)
print('orientation counts',dict(sorted(Counter((f.degree(z),f.degree(w)) for W,k,f,kk,SF,c in keep).items())),flush=True)
def poly(g):return S.Poly(g,z,domain='QQ')
Z=poly(z)
one=poly(1)
vunit=S.Poly(z**3*w**3,z,w,domain='QQ')
def groups(g):
 C={}
 for (i,j),a in g.terms():C.setdefault(j,{})[(i,)]=a
 return {j:S.Poly.from_dict(c,z,domain='QQ') for j,c in C.items()}
def coeff(g,j):return groups(g).get(j,poly(0))
def num(g,A,B):
 return sum((x*B[j]*A[6-j] for j,x in groups(g).items()),poly(0))
@lru_cache(None)
def fact(g):
 u,l=S.factor_list(g)
 y=S.Poly.from_list([u],z,domain='QQ')
 for p,m in l:y*=p**m
 assert y==g
 return tuple(p.monic() for p,_ in l)
def rec(f):
 t=min(j for (j,),_ in f.terms())
 a=f.exquo(Z**t)
 return S.gcd(a,S.Poly.from_list(list(reversed(a.all_coeffs())),z,domain='QQ')).monic()
@lru_cache(None)
def trace(P):
 c=P.all_coeffs();n=P.degree()//2
 t=Z;G=poly(c[n]);u=poly(2)
 for j in range(1,n+1):
  G+=t*c[n-j];u,t=t,Z*t-u
 return G
@lru_cache(None)
def angular(P):
 c=P.all_coeffs()
 return P.degree()%2==0 and c==c[::-1] and trace(P).count_roots(1,2)>0
class Quotient:
 def __init__(self,P):
  self.mod=P.monic().rep.to_list()
  self.zero=self.make([]);self.one=self.make([1]);self.unit=self.make([1,0])
  assert self.unit.to_list()==[1,0] and self.unit.mod_to_list()==self.mod
 def make(self,cs):return ANP([S.QQ.convert(c) for c in cs],self.mod,S.QQ)
 def convert(self,a):return self.make([a])
@lru_cache(None)
def field(P):return Quotient(P)
def ev(G,v,K):
 t=K.zero
 for c in G.rep.to_list():t=t*v+K.convert(c)
 return t
def conjugate(v,K):
 t=K.zero
 s=K.one/K.unit
 for c in v.to_list():t=t*s+K.convert(c)
 return t

@lru_cache(None)
def cheb(n):
 C=[poly(2),Z]
 for j in range(2,n+1):C.append(Z*C[-1]-C[-2])
 return C
def real(g,P,K):
 assert g==conjugate(g,K)
 seq=list(reversed(g.to_list()))
 return (sum((cc*cheb(len(seq))[j] for j,cc in enumerate(seq)),poly(0))*S.Rational(1,2)).rem(trace(P))
def sign_at(H,G,l,r):
 if G.is_zero:return 0
 if l==r:return S.sign(G.eval(l))
 assert S.gcd(H,G).degree()==0
 while G.count_roots(l,r):
  m=(l+r)/2
  a=H.eval(m)
  if not a:return S.sign(G.eval(m))
  if a*H.eval(l)<0:r=m
  else:l=m
 return S.sign(G.eval((l+r)/2))
def admissible(P,v,pal):
 K=field(P);u=K.unit;ub=K.one/u;vb=K.one/v;H=trace(P)
 T=[v+vb-K.one,(v-vb)/(u-ub),((u*v)**3-(ub*vb)**3)/(u-ub)]
 vals=set(pal.values())
 for a in vals:
  if a!=K.one:T.extend([a,K.one-a])
 R=[real(x,P,K) for x in T]
 out=[]
 for (a,b),e in H.intervals(eps=S.Rational(1,10000),inf=1,sup=2):
  if a==b and (a<=1 or b>=2):continue
  if all(sign_at(H,G,a,b)>0 for G in R):out.append((a,b))
 return out

def complete(P,v,W,k,pal):
 K=field(P);u=K.unit;U=K.one;A=[K.zero];B=[K.one]
 for j,c in enumerate(W):
  V=U*(v if j in k else u)
  if c=='L':A.append(A[-1]+U-V)
  else:B.append(B[-1]+V-U)
  U=V
 Q=[(q+conjugate(q,K),q-conjugate(q,K)) for q in A+B]
 def norm(q):return q[0]**2-q[1]**2
 def dist(a,b):return norm(tuple(x-y for x,y in zip(a,b)))
 L={dist(a,b) for i,a in enumerate(Q) for b in Q[:i]}
 assert L=={4*a for a in pal.values()} and K.convert(4) in L and K.zero not in L
 hidden=8-len(L)
 if hidden>2:return ('too many hidden labels',hidden)
 L.remove(K.convert(4))
 anchors=tuple(range(2*hidden+3))
 triples=list(__import__('itertools').combinations(anchors,3)) if hidden else [(0,1,2)]
 denominators=[P.rep.to_list()]+[a.to_list() for q in Q for a in q]+[v.to_list() for v in L]
 for pp in S.primerange(101,20000):
  p=int(pp)
  if any(int(c.denominator)%p==0 for g in denominators for c in g):continue
  def mod(cs,t):
   a=0
   for c in cs:a=(a*t+int(c.numerator)*pow(int(c.denominator),-1,p))%p
   return a
  for t in range(1,p):
   if mod(P.rep.to_list(),t):continue
   def E(q):return mod(q.to_list(),t)
   L0={E(v):v for v in L}
   if len(L0)!=len(L) or 0 in L0 or 4 in L0:continue
   Q0=[tuple(E(a) for a in q) for q in Q]
   if len(set(Q0))!=8:continue
   def N(q):return (q[0]**2-q[1]**2)%p
   def Dsq(a,b):return N(tuple(a-b for a,b in zip(a,b)))
   def row(a,v):return (2*(a[0]-v[0]),-2*(a[1]-v[1]))
   def det(a,b,c):
    A,B=row(a,b);C,D=row(a,c)
    return A*D-B*C
   dets=[det(*[Q0[j] for j in I])%p for I in triples]
   if any(a==0 for a in dets):continue
   # All rational coefficients and the chosen determinants admit reduction.
   hist=Counter();ls=sorted(L0);xc=set()
   for I,delta in zip(triples,dets):
    a,b,c=[Q0[i] for i in I]
    A,B=row(a,b);C,D=row(a,c)
    di=pow(delta,-1,p)
    for l0,l1,l2 in __import__('itertools').chain(product(ls,repeat=3),[(0,0,0)] if hidden else []):
     r=l1-l0+N(a)-N(b);s=l2-l0+N(a)-N(c)
     q=((D*r-B*s)*di%p,(A*s-C*r)*di%p)
     if l0 and Dsq(q,a)!=l0:
      hist['first radius failed']+=1;continue
     def lift():
      a1,b1,c1=[Q[j] for j in I]
      A1,B1=row(a1,b1);C1,D1=row(a1,c1)
      d=det(a1,b1,c1)
      assert d and E(d)==delta
      vals=[L0[l] for l in (l0,l1,l2)] if l0 else [K.zero]*3
      a0,b0,c0=vals
      r=b0-a0+norm(a1)-norm(b1);s=c0-a0+norm(a1)-norm(c1)
      qq=((D1*r-B1*s)/d,(A1*s-C1*r)/d)
      assert tuple(E(v) for v in qq)==q
      return qq
     if q in Q0:
      assert lift()==Q[Q0.index(q)]
      hist['anchor identity']+=1;continue
     if len({Dsq(q,v) for v in Q0}-L0.keys())>hidden:
      hist['too many unknown labels']+=1;continue
     qq=lift()
     vals={dist(qq,v) for v in Q}
     if K.convert(4) not in vals and len(vals-L)<=hidden:xc.add(qq)
     hist['retained']+=1
   hidden_union={dist(qq,v) for qq in xc for v in Q}-L
   return ('modular fill',hidden,p,t,dets,dict(sorted(hist.items())),len(xc),len(hidden_union))
 raise ValueError(('no prime',W,k,P,v,len(L)))
filter=Counter(); late=[];phys=[];completed={}
for W,marks,first,mm,f,c in keep:
 a=coeff(f,1);b=-coeff(f,0)
 assert a.degree()>=0 and b.degree()>=0 and S.gcd(a,b).degree()==0
 AA=[a**j for j in range(7)];BB=[b**j for j in range(7)]
 E={g:num(g,AA,BB) for g in c}
 assert len(set(E.values()))>=9
 G=None
 for q in E.values():
  if not q.is_zero:G=q if G is None else S.gcd(G,q)
  if G is not None and G.degree()==0:break
 assert G is not None
 E={g:q.exquo(G) for g,q in E.items()}
 Q=sorted(set(E.values()),key=lambda p:(p.degree(),len(p.terms()),tuple(p.terms())))[:9]
 ps=set()
 for j in range(9):
  for i in range(j):
   r=rec(Q[j]-Q[i])
   if r.degree()>0:ps.update(fact(r))
 filter['projected irreducible factors']+=len(ps)
 for P in sorted(ps,key=lambda p:(p.degree(),tuple(p.terms()))):
  if not angular(P):
   filter['projected z not in aperture']+=1;continue
  K=field(P);u=K.unit;av=ev(a,u,K)
  if not av:
   filter['rational denominator zero']+=1;continue
  v=ev(b,u,K)/av
  if not v or v in (K.one,-K.one,u,K.one/u):
   filter['opposite angle zero or excluded']+=1;continue
  if v*conjugate(v,K)!=K.one:
   filter['opposite angle not unit']+=1;continue
  T={g:ev(q,u,K) for g,q in E.items()}
  if any(not r for r in T.values()) or any(g!=vunit and r==T[vunit] for g,r in T.items()):
   filter['extra zero or unit']+=1;continue
  count=len(set(T.values()))
  if count>8:
   filter['still too many labels']+=1;continue
  filter['late rows']+=1
  # Normalize by the surviving unit polynomial, not the eliminated common gcd.
  pal={g:q/T[vunit] for g,q in T.items()}
  late.append((W,marks,first,mm,P,v,pal))
  A0=admissible(P,v,pal)
  if not A0:
   filter['late rejected angle or metric']+=1;continue
  filter['physical chart rows']+=1
  kk=(W,mm,P,v)
  if kk not in completed:completed[kk]=complete(P,v,W,mm,pal)
  phys.append((W,marks,first,mm,P,v,pal,A0,completed[kk]))
  print('PHYSICAL',W,marks,'exchange' if mm!=marks else 'direct',P.as_expr(),v.to_list(),count,A0,completed[kk],flush=True)
print('linear chart filter',dict(sorted(filter.items())),flush=True)

print('distinct physical shapes after exact normalization',len(completed),flush=True)

assert counts==Counter({'finite linearly solved':375,'nonfinite already excluded':2,'trivial':75,'unit or zero':256})
assert Counter((f.degree(z),f.degree(w)) for W,k,f,kk,SF,c in keep)==Counter({(1,1):34,(1,2):122,(1,3):48,(1,4):1,(2,1):116,(3,1):54})
assert filter==Counter({'extra zero or unit':1591,'late rejected angle or metric':45,
                       'late rows':58,'opposite angle zero or excluded':390,'physical chart rows':13,
                       'projected irreducible factors':8932,'projected z not in aperture':3826,
                       'still too many labels':3067})
obstructions=Counter()
for W,k,f,mm,P,v,pal,intervals,b in phys:
 assert b[0]=='modular fill'
 h,number,all_hidden=b[1],b[-2],b[-1]
 if number<6:obstructions['fewer than six exterior lifts']+=1
 elif number==6 and all_hidden>h:obstructions['six lifts need too many common hidden labels']+=1
 else:raise AssertionError(('residual',W,k,f,P,b))
assert obstructions==Counter({'fewer than six exterior lifts':11,'six lifts need too many common hidden labels':2})
print('final obstructions:',dict(sorted(obstructions.items())))
print('PASS: all 375 mixed first-factor charts linear in at least one variable excluded at N17.')
