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
    if f.degree(z)==0 and f.as_expr()!=w:fs.add(f)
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
  assert len(set(R.values()))>=9
  counts['finite horizontal']+=1
  kc=tuple(j for j in range(6) if j not in k)
  keep.append((W,kc,swap(f),{swap(g):swap(r) for g,r in R.items()},[swap(g) for g in c]))
print('horizontal charts',dict(sorted(counts.items())))
F=Counter()
for W,k,f,R,c in keep:F[str(f.as_expr())]+=1
print('horizontal factor census after exchange',dict(sorted(F.items())))

from functools import lru_cache
def cf(P):return S.Poly(P.as_expr(),z,domain='QQ')
@lru_cache(None)
def base(P):
 K=S.QQ.algebraic_field(S.AlgebraicNumber((P,S.Dummy('zz'))))
 L=K.mod.to_list()
 assert [a/L[0] for a in L]==P.monic().rep.to_list()
 assert K.unit.to_list()==[1,0]
 return K
def spec(g,K):
 d={}
 for (a,j),b in g.terms():
  d[(j,)]=d.get((j,),K.zero)+K.convert(b)*K.unit**a
 return S.Poly.from_dict(d,w,domain=K)
def trace(P):
 c=P.all_coeffs();n=P.degree()//2
 T=S.Poly(z,z,domain='QQ');G=S.Poly(c[n],z,domain='QQ')
 A=S.Poly(2,z,domain='QQ')
 for j in range(1,n+1):
  G+=T*c[n-j];A,T=T,S.Poly(z,z,domain='QQ')*T-A
 return G
def eval_at(cs,u,K):
 v=K.zero
 for a in cs:v=v*u+a
 return v
def wc(g,K):return S.Poly.from_list([g],w,domain=K)
def wstar(g,K):
 return S.Poly.from_list([eval_at(a.to_list(),K.one/K.unit,K) for a in reversed(g.rep.to_list())],w,domain=K).monic()
@lru_cache(None)
def fact(g):
 u,l=S.factor_list(g)
 y=S.Poly.from_list([u],g.gens[0],domain=g.domain)
 for p,m in l:y*=p**m
 assert y==g
 return {q.monic() for q,_ in l}
stats=Counter(); WEND=[]; PEND=set(); saw=[]
for W,k,vertical,R,c in keep:
 P=cf(vertical);cs=P.all_coeffs()
 if P.degree()%2 or cs!=cs[::-1] or not trace(P).count_roots(1,2):
  stats["fixed-angle aperture or nonunit"]+=1;continue
 K=base(P)
 S0={g:spec(r,K) for g,r in R.items()}
 assert all(spec(g,K)==S0[g] for g in R)
 S1=list(dict.fromkeys(S0.values()))
 assert len(S1)>=9
 checks=set()
 for k0 in range(9):
  for i in range(k0):checks.update(fact((S1[k0]-S1[i]).monic()))
 stats["physical fixed-angle projections"]+=1
 stats["w algebraic factors tested"]+=len(checks)
 unit=S.Poly(z**3*w**3,z,w,domain='QQ')
 for f in sorted(checks,key=lambda f:(f.degree(),tuple(tuple(c.to_list()) for c in f.rep.to_list()))):
  x=S.Poly(w,w,domain=K)
  if any((x-wc(a,K)).rem(f).is_zero for a in [K.zero,K.one,-K.one,K.unit,K.one/K.unit]):
   stats["w endpoint or equal"]+=1;continue
  if (x**3*wc(K.unit**3,K)+wc(K.one,K)).rem(f).is_zero:
   stats["total aperture endpoint"]+=1;continue
  if f!=wstar(f,K):
   stats["w off unit"]+=1;continue
  V={g:r.rem(f) for g,r in S0.items()}
  if any(r.is_zero for r in V.values()) or any(g!=unit and r==V[unit] for g,r in V.items()):
   stats["forced zero or extra unit"]+=1;continue
  if len(set(V.values()))>8:
   stats["more than 8 widths"]+=1;continue
  stats["late"]+=1
  WEND.append((W,k,P,f,c,V))
  PEND.add((P,f))
  print('LATE',W,k,P.as_expr(),[cc.to_list() for cc in f.rep.to_list()],len(set(V.values())),flush=True)
print('candidate w census',dict(sorted(stats.items())),flush=True)
print('unique remaining phase ideals',len(PEND),flush=True)


assert counts==Counter({'finite horizontal':80,'trivial':100,'unit or zero':137})
assert F==Counter({'z**2 + z + 1':28,'z**4 + 1':6,'z**4 - z**3 + z**2 - z + 1':31,
                   'z**4 - z**3 + z**2/2 - z + 1':6,'z**6 - z**4 + z**3 - z**2 + 1':6,
                   'z**6 - z**5 + z**4 - z**3 + z**2 - z + 1':3})
assert stats==Counter({'forced zero or extra unit':372,'late':5,'more than 8 widths':958,
                       'physical fixed-angle projections':52,'total aperture endpoint':73,
                       'fixed-angle aperture or nonunit':28,'w algebraic factors tested':1635,'w endpoint or equal':227})
assert len(PEND)==3
expected={
 ('LLRLRL',(3,4,5)):(10,[(1,), (1,0,0,0)],8),
 ('LLRLRL',(1,2,3)):(10,[(1,), (1,0,0,0)],8),
 ('LRLRLR',(2,4,5)):(10,[(1,),(-1,0),(1,0,0)],8),
 ('LRLRRL',(3,4,5)):(14,[(1,),(),(-1,0)],7),
 ('LRRLLR',(2,3,5)):(10,[(1,),(1,0,0,0)],8)}
checks=[]
for W,k,P,f,c,V in WEND:
 n,coeff,b=expected[W,k]
 assert P.as_expr()==S.cyclotomic_poly(n,z)
 assert [tuple(a.to_list()) for a in f.rep.to_list()]==coeff,(W,k,f,coeff)
 assert len(set(V.values()))==b
 checks.append((W,k))
assert sorted(checks)==sorted(expected)
print('analytical angle rejection: four rows; one conductor-28 phase remains',flush=True)


from collections import Counter
from itertools import combinations,product
import sympy as S
t=S.symbols('t')
P=S.Poly(t**12-t**10+t**8-t**6+t**4-t**2+1,t,domain='QQ')
assert P.as_expr()==S.cyclotomic_poly(28,t)
zero=S.Poly(0,t,domain='QQ');one=S.Poly(1,t,domain='QQ')
def R(x):return x.rem(P)
def mon(n):return S.Poly(t**(n%28),t,domain='QQ').rem(P)
A=[zero];B=[one];C=[zero];D=[one];e=0
for j,c in enumerate('LRLRRL'):
 d=e+(1 if j in (3,4,5) else 2)
 v=mon(e)-mon(d);u=mon(-e)-mon(-d)
 if c=='L':A.append(A[-1]+v);C.append(C[-1]+u)
 else:B.append(B[-1]-v);D.append(D[-1]-u)
 e=d
Q=[(a+b,a-b) for a,b in zip(A+B,C+D)]
def N(q):return R(q[0]**2-q[1]**2)
def Dsq(q,r):return N(tuple(a-b for a,b in zip(q,r)))
L={Dsq(v,u) for i,v in enumerate(Q) for u in Q[:i]}
assert len(L)==7 and zero not in L and 4*one in L
p=113;t0=2
assert S.isprime(p) and pow(t0,14,p)==p-1 and pow(t0,2,p)!=p-1
def ev(a):
 res=0
 for c in a.all_coeffs():
  n,d=c.as_numer_denom()
  res=(res*t0+int(n)*pow(int(d),-1,p))%p
 return res
assert ev(P)==0
Q0=[tuple(ev(a) for a in q) for q in Q]
assert len(set(Q0))==8
L0={ev(v):v for v in L}
assert len(L0)==7 and 0 not in L0 and 4 in L0
del L0[4]
LR=sorted(L0)
def n0(p0):return (p0[0]**2-p0[1]**2)%p
def d0(a,b):return n0(tuple(x-y for x,y in zip(a,b)))
def sympoint(I,l0,l1,l2):
 a,b,c=[Q[i] for i in I]
 row=lambda v:(2*(a[0]-v[0]),-2*(a[1]-v[1]))
 A,B=row(b);C,D=row(c)
 delta=R(A*D-B*C)
 assert ev(delta)
 inv=S.invert(delta,P)
 vals=[L0[k] for k in (l0,l1,l2)] if l0 else [zero]*3
 l0,l1,l2=vals
 s=l1-l0+N(a)-N(b);r=l2-l0+N(a)-N(c)
 return R((D*s-B*r)*inv),R((A*r-C*s)*inv)
dets=[];counts=Counter();retained=[];exact=set()
for I in combinations((0,2,4,6,7),3):
 a,b,c=[Q0[i] for i in I]
 row=lambda v:(2*(a[0]-v[0]),-2*(a[1]-v[1]))
 A,B=row(b);C,D=row(c);delta=(A*D-B*C)%p;dets.append(delta)
 assert delta
 di=pow(delta,-1,p)
 for l0,l1,l2 in (*product(LR,repeat=3),(0,0,0)):
  s=l1-l0+n0(a)-n0(b);r=l2-l0+n0(a)-n0(c)
  x=((D*s-B*r)*di%p,(A*r-C*s)*di%p)
  if l0 and d0(x,a)!=l0:
   counts['first radius failure']+=1
  elif x in Q0:
   y=sympoint(I,l0,l1,l2)
   assert y==Q[Q0.index(x)]
   counts['anchor identity']+=1
  elif len({d0(x,q) for q in Q0}-L0.keys())>1:
   counts['more than one unknown residue']+=1
  else:
   y=sympoint(I,l0,l1,l2)
   assert tuple(ev(t) for t in y)==x
   known=[i for i,u in enumerate(Q) if Dsq(y,u)==4*one]
   unknown={Dsq(y,u) for u in Q}-set(L0.values())
   retained.append((I,(l0,l1,l2),x,known,len(unknown)))
   if not known and len(unknown)<=1:exact.add(y)
   counts['retained']+=1
assert counts==Counter({'anchor identity':16,'first radius failure':2114,
                        'more than one unknown residue':35,'retained':5})
assert len(exact)==1
print('Phi28 anchor palette, prime and generator',LR,p,t0,'determinants',dets)
print('outside recipes',dict(sorted(counts.items())),retained)

print('distinct algebraic lifts with no unit and at most one unknown:',len(exact))
print('PASS: no w-only original (3,3) finite-core chart at N17.')
