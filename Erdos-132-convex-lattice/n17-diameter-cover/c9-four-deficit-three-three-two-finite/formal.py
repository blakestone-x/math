import sympy as s,itertools as I
from collections import Counter
u,v,w=s.symbols('u v w')
def words():
  ans=set()
  for a in I.combinations(range(8),3):
    for b in I.combinations(set(range(8))-set(a),3):
      z=''.join('A' if i in a else 'B' if i in b else 'C' for i in range(8))
      r=z.translate(str.maketrans('AB','BA'))
      ans.add(min(z,r,z[::-1],r[::-1]))
  return sorted(ans)
def pref(x):
  z=s.Integer(1);V=[z]
  for y in x:
    z*=dict(A=u,B=v,C=w)[y];V.append(z)
  return V
def norm(x):return s.Poly(sum(pref(x)),w,v,u,domain=s.QQ)

K=s.QQ.frac_field(u)
def norm_h(a):return s.Poly(a,v,domain=K)

def counts(x):
 s=[0,0,0];out=[tuple(s)]
 for a in x:
  s['ABC'.index(a)]+=1;out.append(tuple(s))
 return out
def formal(H,N,D,x):
 def M(m):return norm_h(m).rem(H)
 mul=lambda a,b:(a*b).rem(H)
 u0,v0=M(u),M(v);one=M(1)
 if not N:return 'generic zero step'
 powu=[one];powv=[one]
 for i in range(3):powu.append(mul(powu[-1],u0))
 for i in range(3):powv.append(mul(powv[-1],v0))
 powd=[one,D,mul(D,D)];pown=[one,N,mul(N,N)]
 Z=mul(mul(powu[3],powv[3]),pown[2])
 a=[(u0,one),(v0,one),(N,D),(powd[2],Z)]
 if any((p-q).is_zero or (p+q).is_zero for p,q in a):return 'generic boundary step'
 for (p,q),(r,s0) in I.combinations(a,2):
  if (p*s0-q*r).rem(H).is_zero:return 'generic repeated step'
 E=[];F=[];A=B=M(0)
 for i,j,k in counts(x):
  E.append(A);F.append(B)
  A+=mul(mul(powu[i],powv[j]),mul(pown[k],powd[2-k]))
  B+=mul(mul(powu[3-i],powv[3-j]),mul(pown[2-k],powd[k]))
 R=set()
 for i,j in I.combinations(range(9),2):
  L=mul(E[i]-E[j],F[i]-F[j])
  if not L:return 'generic coincident vertices'
  if L==mul(powd[2],Z) and j-i not in (1,8):return 'generic extra diameter'
  R.add(L)
  if len(R)>=9:return 'nine formal labels'
 return 'unresolved '+str(len(R))

def mod_formal(J,NN,DD,ww):
 assert s.Poly(J,u,v,domain=s.ZZ).content()==1
 def coefficients(poly):
  ans={}
  for (i,j),a in s.Poly(poly,u,v,domain=s.QQ).terms():
   assert a.q==1
   ans.setdefault(j,[]).append((i,int(a)))
  return ans
 A,B,C=[coefficients(q) for q in (J,NN,DD)]
 def in_u(F,a,p):
  return tuple((j,sum(c*pow(a,i,p) for i,c in r)%p) for j,r in F.items())
 def ev(g,b,p):
  return sum(q*pow(b,j,p) for j,q in g)%p
 for p in [23,31,43,53,67,83,101,127,151]:
  for a in range(1,p):
   a0,b0,c0=[in_u(F,a,p) for F in (A,B,C)]
   if not any(q for j,q in a0):continue
   for b in range(1,p):
    if ev(a0,b,p):continue
    n,d=ev(b0,b,p),ev(c0,b,p)
    if not n or not d:continue
    c=n*pow(d,-1,p)%p
    S={'A':a,'B':b,'C':c}
    U=[0];V=[0];f=g=1
    for x in ww:
     U.append((U[-1]+f)%p);V.append((V[-1]+g)%p)
     r=S[x];f=f*r%p;g=g*pow(r,-1,p)%p
    if len({(U[i]-U[j])*(V[i]-V[j])%p for i,j in I.combinations(range(9),2)})>=9:
     return p,a,b
 return None
import sys
lo,hi=map(int,sys.argv[1:3]);A=Counter()
assert 0<=lo<hi<=len(words())==148
W=words()
for ix,x in enumerate(W):
 if not lo<=ix<hi:continue
 P=norm(x);Q=norm(x[::-1]);G=s.gcd(P,Q)
 if G.total_degree()>0:
  P=P.exquo(G);Q=Q.exquo(G)
 if not P.total_degree() or not Q.total_degree():continue
 R=s.Poly(s.resultant(P.as_expr(),Q.as_expr(),w),u,v,domain=s.QQ)
 lp=s.Poly(P.as_expr(),w,domain=s.QQ[u,v]);lq=s.Poly(Q.as_expr(),w,domain=s.QQ[u,v])
 pp=[norm_h(lp.nth(i)) for i in range(3)];qq=[norm_h(lq.nth(i)) for i in range(3)]
 for J,k in R.factor_list()[1]:
  if J.degree(u)==0 or J.degree(v)==0:continue
  H=norm_h(J.as_expr())
  NN=(pp[2]*qq[0]-qq[2]*pp[0]);DD=(qq[2]*pp[1]-pp[2]*qq[1])
  D=DD.rem(H)
  if not D:continue
  point=mod_formal(J.as_expr(),NN.as_expr(),DD.as_expr(),x)
  if point is not None:z='modular nine formal labels'
  else:z=formal(H,NN.rem(H),D,x)
  A[z]+=1
  print('curve',ix,x,(J.degree(u),J.degree(v)),z,point,flush=True)
  if z.startswith('unresolved'):print('unresolved polynomial',J.as_expr(),flush=True)
assert all(not x.startswith('unresolved') for x in A),A
expected={(0,37):{'modular nine formal labels':37},
 (37,74):{'generic boundary step':2,'generic repeated step':1,'modular nine formal labels':40},
 (74,111):{'generic repeated step':5,'modular nine formal labels':35,'nine formal labels':2},
 (111,148):{'generic repeated step':3,'generic zero step':1,'modular nine formal labels':24}}
if (lo,hi) in expected:assert A==expected[lo,hi],A
print('scope',lo,hi,sorted(A.items()),flush=True)
