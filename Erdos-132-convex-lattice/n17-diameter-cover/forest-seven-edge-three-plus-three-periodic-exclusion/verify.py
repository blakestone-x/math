
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
import sympy as S
z=S.symbols('z')
h=S.Dummy('eta')
M=S.Poly(h**4-h**3+h**2-h+1,h,domain='QQ')
K=S.QQ.algebraic_field(S.AlgebraicNumber((M,h)))
assert K.mod.to_list()==M.rep.to_list() and K.unit.to_list()==[1,0]
e=K.unit; one=K.one
assert not (e**4-e**3+e**2-e+one)
assert S.isprime(101) and (6**4-6**3+6**2-6+1)%101==0 and 18%101
def trim(A):return {i:c for i,c in A.items() if c}
def add(A,B,s=1):
 C=A.copy()
 for j,b in B.items():C[j]=C.get(j,K.zero)+s*b
 return trim(C)
def pad(A,n,a=1):return {j+n:a*b for j,b in A.items() if a*b}
def mul(A,B):
 D={}
 for j,a in A.items():
  for k,b in B.items():D[j+k]=D.get(j+k,K.zero)+a*b
 return trim(D)
def keval(cs,t):
 a=K.zero
 for x in cs:a=a*t+K.convert(x)
 return a
def star(A):return {-j:keval(a.to_list(),one/e) for j,a in A.items()}
def dist(A,B):return mul(add(A[0],B[0],-1),add(A[1],B[1],-1))
def modint(a,p=101):
 n,d=a.numerator,a.denominator
 return int(n)*pow(int(d),-1,p)%p
def ev(A):
 val=0
 for j,a in A.items():
  c=0
  for b in a.to_list():c=(c*6+modint(b))%101
  val=(val+c*pow(18,j,101))%101
 return val
def poly(A):
 j=min(A)
 return S.Poly.from_dict({(k-j,):a for k,a in A.items()},z,domain=K)
def real_reciprocal(f):
 c=list(reversed(f.rep.to_list()))
 return S.Poly.from_list([keval(a.to_list(),one/e) for a in c],z,domain=K).monic()
def display(f):return [c.to_list() for c in f.rep.to_list()]
@lru_cache(None)
def irreducibles(f):
 unit,F=S.factor_list(f)
 check=S.Poly(unit,z,domain=K)
 for q,m in F:check*=q**m
 assert check==f
 return [q.monic() for q,_ in F]
def coord():
 A=[{}];B=[{0:one}];U={0:one}
 for j,c in enumerate('LRRLLR'):
  V=pad(U,1) if j%2 else pad(U,-1,e)
  if c=='L':A.append(add(A[-1],add(U,V,-1)))
  else:B.append(add(B[-1],add(V,U,-1)))
  U=V
 X=[pad(v,0,K.convert(2)) for v in A+B]
 return [(a,star(a)) for a in X]
Q=coord()
S0={}
for j,a in enumerate(Q):
 for b in Q[:j]:
  t=dist(a,b);val=ev(t)
  if val in S0:assert t==S0[val]
  else:S0[val]=t
assert sorted(S0)==[3,4,17,48,62,84,85,97] and S0[4]=={0:K.convert(4)}
V={v:q for v,q in S0.items() if v!=4}
I=(1,2,3);a,b,c=[Q[q] for q in I]
row=lambda v:(add(a[1],v[1],-1),add(a[0],v[0],-1))
A,B=row(b);C,D=row(c);delta=add(mul(A,D),mul(B,C),-1)
assert ev(delta) and tuple(sorted(delta))==(-1,0,1)
L0=mul(a[0],a[1]);dif1=add(L0,mul(b[0],b[1]),-1);dif2=add(L0,mul(c[0],c[1]),-1)
d2=mul(delta,delta)
hits=Counter();tot=0;terminal=[]
for i,j,k in product(sorted(V),repeat=3):
 E=add(add(V[j],V[i],-1),dif1);F=add(add(V[k],V[i],-1),dif2)
 Y=add(mul(D,E),mul(B,F),-1);Z=add(mul(A,F),mul(C,E),-1)
 guard=add(mul(add(Y,mul(a[0],delta),-1),add(Z,mul(a[1],delta),-1)),mul(V[i],d2),-1)
 if not ev(guard):
  assert not guard
  matches=tuple(n for n,(T,U) in enumerate(Q) if Y==mul(T,delta) and Z==mul(U,delta))
  terminal.append((i,j,k,matches))
  continue
 tot+=1
 f=poly(guard).monic()
 assert f.degree()<=6
 for p in set(irreducibles(f)):hits[p]+=1
assert tot==341 and len(hits)==292 and sum(hits.values())==825
assert len(terminal)==2 and sorted(1 if x[-1] else 0 for x in terminal)==[0,1]
assert [(i,j,k) for i,j,k,_ in terminal]==[(62,84,3),(85,84,48)]
print('guard recipes',tot,'unguarded recipe and exact anchor indices',terminal,'different factors',len(hits),'factor incidences',sum(hits.values()),flush=True)
C=set()
for a,b in combinations([{}]+list(S0.values()),2):
 d=add(a,b,-1)
 assert ev(d)
 C.update(irreducibles(poly(d).monic()))
D=set(irreducibles(poly(delta).monic()))
H={p for p,m in hits.items() if m>=5}
assert (len(H),len(C),len(D),len(H|C|D))==(24,21,2,25)
print('sets recipe>=5 / palette / denom / union',len(H),len(C),len(D),len(H|C|D),flush=True)

t0=one/(K.convert(2)+e+one/e)
root0=S.Poly(z,z,domain=K)
tt=K.unit+one/e
def sig(x):
 if x==0:return 0
 a=list(reversed(x.to_list()));a+=[0]*(4-len(a))
 B=K.convert(a[2]); A=K.convert(a[0])-B
 assert A+B*tt==x,(x,A,B)
 u=(2*A+B).to_list()
 v=B.to_list()
 u=u[0] if u else 0
 v=v[0] if v else 0
 a=(u>0)-(u<0); b=(v>0)-(v<0)
 if not a:return b
 if not b or a==b:return a
 c=u*u-5*v*v
 return a*((c>0)-(c<0))
def pval(F,v):return hor(F.rep.to_list(),v)
def hor(cs,v):
 r=K.zero
 for a in cs:r=r*v+a
 return r
def real_sturm(f):
 s=e-one/e
 U=S.Poly.from_list([s,one],z,domain=K)
 V=S.Poly.from_list([-s,one],z,domain=K)
 F=0*U
 d=f.degree()
 for (j,),b in f.rep.to_dict().items():F+=U**j*V**(d-j)*S.Poly.from_list([b],z,domain=K)
 re={m:(a+keval(a.to_list(),one/e))/2 for m,a in F.rep.to_dict().items()}
 im={m:(a-keval(a.to_list(),one/e))/(2*s) for m,a in F.rep.to_dict().items()}
 P=S.Poly.from_dict(re,z,domain=K);Q=S.Poly.from_dict(im,z,domain=K)
 G=S.gcd(P,Q)
 if G.degree()<1:return 0,G
 assert pval(G,K.zero) and pval(G,t0)
 W=G.sturm()
 def variation(v):
  signs=[sig(pval(p,v)) for p in W]
  signs=[s for s in signs if s]
  return sum(a!=b for a,b in zip(signs,signs[1:]))
 return variation(K.zero)-variation(t0),G

def complete(f):
 # Explicit quadratic coefficient quotient, keeping z and eta separate.
 assert f.degree()==2
 _,b,c=f.rep.to_list()
 zero=(K.zero,K.zero);Id=(one,K.zero);Z=(K.zero,one)
 assert c
 I=(-b/c,-one/c)
 def aa(x,y,s=1):return tuple(a+s*b for a,b in zip(x,y))
 def mm(x,y):
  a,b0=x;k,l=y
  return (a*k-b0*l*c,a*l+b0*k-b0*l*b)
 def sc(x,v):return tuple(a*v for a in x)
 assert mm(Z,I)==Id
 def tz(A):
  val=zero
  for j,v in A.items():
   t=Id
   for i in range(abs(j)):t=mm(t,Z if j>0 else I)
   val=aa(val,sc(t,v))
  return val
 vertices=[tuple(tz(A) for A in v) for v in Q]
 L={tz(p) for p in S0.values()}
 assert len(L)==8 and (K.convert(4),K.zero) in L and zero not in L
 L.remove((K.convert(4),K.zero))
 # Optional independent nonsquare certificate for the quadratic over Q(eta);
 # the exact irreducible factors already enter from the preceding factorization.
 irred=None
 reductions=None
 parts=[b.to_list(),c.to_list()]+[a.to_list() for v in vertices for q in v for a in q]+[a.to_list() for q in L for a in q]
 def evk(a,t,p):
  x=0
  for a0 in a.to_list():x=(x*t+modint(a0,p))%p
  return x
 def evt(a,t,z,p):return (evk(a[0],t,p)+z*evk(a[1],t,p))%p
 for pp in S.primerange(101,10000):
  p=int(pp)
  if any(int(a.denominator)%p==0 for g in parts for a in g):continue
  for t in range(1,p):
   if (t**4-t**3+t**2-t+1)%p or not (4*t**3-3*t**2+2*t-1)%p:continue
   B,C0=evk(b,t,p),evk(c,t,p)
   if not C0:continue
   discr=(B*B-4*C0)%p
   if pow(discr,(p-1)//2,p)==p-1:
    if irred is None:irred=(p,t,discr)
    continue
   if reductions is not None:continue
   for z0 in range(1,p):
    if (z0*z0+B*z0+C0)%p:continue
    R=[tuple(evt(q,t,z0,p) for q in v) for v in vertices]
    if len(set(R))!=8:continue
    V={evt(q,t,z0,p) for q in L}
    if len(V)!=7 or 0 in V or 4 in V:continue
    def N(x):return x[0]*x[1]%p
    def Dsq(x,y):return N((x[0]-y[0],x[1]-y[1]))
    for I in combinations(range(8),3):
     v0,v1,v2=[R[i] for i in I]
     row=lambda q:(v0[1]-q[1],v0[0]-q[0])
     A,B=row(v1);C1,D=row(v2)
     dt=(A*D-B*C1)%p
     if not dt:continue
     di=pow(dt,-1,p)
     nr=0
     for l0,l1,l2 in product(sorted(V),repeat=3):
      E=l1-l0+N(v0)-N(v1);F=l2-l0+N(v0)-N(v2)
      q=((D*E-B*F)*di%p,(A*F-C1*E)*di%p)
      if all(Dsq(q,x) in V for x in R):nr+=1
     reductions=(p,t,z0,I,dt,sorted(V),nr)
     break
    if reductions:break
   if irred and reductions:return irred,reductions
  if irred and reductions:return irred,reductions
 raise AssertionError((f,irred,reductions))

physical=[]
count=Counter()
for f in sorted(H|C|D,key=lambda f:(f.degree(),tuple(tuple(a.to_list()) for a in f.rep.to_list()))):
 if real_reciprocal(f)!=f:
  count['off unit']+=1;continue
 if f.degree()==1 and (not pval(f,one) or not pval(f,e)):
  count['aperture endpoint']+=1;continue
 if (root0**2-S.Poly.from_list([e],z,domain=K)).rem(f).is_zero:
  count['equal gaps']+=1;continue
 v,G=real_sturm(f)
 count['tested by Sturm']+=1
 if v:
  count['interior factors']+=1;count['interior roots']+=v
  assert hits[f]>=5 and f not in C and f not in D and v==1
  print('surviving factor',hits[f],int(f in C),v,display(f),'Cayley',display(G),flush=True)
  physical.append(f)
print('angle filter',dict(sorted(count.items())),flush=True)

assert len(physical)==2

witnesses=[]
for f in physical:
 a,b=complete(f)
 witnesses.append((a,b))
 print('completion nonsquare + modular witness',a,b,flush=True)
 assert b[-1]==1
assert [a for a,_ in witnesses]==[(131,42,47),(131,42,122)]
assert [(b[:5],b[-1]) for _,b in witnesses]==[
 ((101,6,11,(0,1,2),79),1),((101,6,48,(0,1,2),58),1)]
print('PASS: periodic Phi10 chart excluded at N17 (other finite-core charts untouched).')

