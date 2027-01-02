from itertools import product
from fractions import Fraction as F
from math import lcm
import random
import sympy as s

def check(mods):
 e=lcm(*mods);m=(e-1)//2
 G=list(product(*[range(k) for k in mods]));D=len(G);zero=G[0]
 add=lambda a,b:tuple((x+y)%k for x,y,k in zip(a,b,mods))
 scale=lambda n,a:tuple(n*x%k for x,k in zip(a,mods))
 neg=lambda a:scale(-1,a)
 half=lambda a:scale((e+1)//2,a)
 pairing=lambda a,b:sum((e//k)*x*y for x,y,k in zip(a,b,mods))%e
 # Exact exponent identities on basis coordinates.
 rng=random.Random(30+e+D)
 for _ in range(500):
  rs=[rng.choice(G) for _ in range(m)]
  l=rng.choice(G);alpha=rng.choice(G)
  total=zero
  for r in rs:total=add(total,r)
  for sign in [1,-1]:
   t=scale(2*sign,total)
   u=[add(r,neg(rs[-1])) for r in rs[:-1]]
   su=zero
   for r in u:su=add(su,r)
   # 2*sign*m is -sign modulo e
   last=scale(-sign,add(t,neg(scale(2*sign,su))))
   assert last==rs[-1]
   assert [add(v,last) for v in u]+[last]==rs
   shifted=[add(r,scale(sign,l)) for r in rs]
   total2=zero
   for r in shifted:total2=add(total2,r)
   assert scale(2*sign,total2)==add(t,neg(l))
   assert [add(r,neg(shifted[-1])) for r in shifted[:-1]]==u
   # R_plus (sign=1) phase α(-2Σr - m l), bar V phase α(-t+l/2).
   # R_minus (sign=-1) phase α(-2Σr + m l), V phase α(t-l/2).
   lhs=pairing(alpha,add(scale(-2,total),scale(-sign*m,l)))
   rhs=pairing(alpha,add(scale(-sign,t),scale(sign,half(l))))
   assert lhs==rhs
 print('coordinate modulus',mods,'exponent',e,'PASS 1000 exact phase/recovery checks')
 if m>2 or D>9:return
 # Exact cyclotomic arithmetic; expressions represented by coefficient arrays
 x=s.Symbol('x');cyc=s.Poly(s.cyclotomic_poly(e,x),x)
 def C(k=0,v=1):
  z=[F(0)]*e;z[k%e]=F(v);return tuple(z)
 def plus(a,b):return tuple(x+y for x,y in zip(a,b))
 def mul(a,b):
  z=[F(0)]*e
  for i,c in enumerate(a):
   for j,d in enumerate(b):z[(i+j)%e]+=c*d
  return tuple(z)
 def conj(a):return tuple(a[(-i)%e] for i in range(e))
 def scalar(c,a):return tuple(c*x for x in a)
 def exacteq(a,b):
  z=plus(a,scalar(-1,b))
  return s.Poly(sum(s.Rational(c.numerator,c.denominator)*x**i for i,c in enumerate(z)),x).rem(cyc).is_zero
 labels=list(product(G,G))
 # strictly PPT p_i: mixture uniform with arbitrary point-mass q_i of weight 1/(2D+2).
 # Phase-point P(q_i) is a Hermitian unitary; positivity by simple norm bound.
 eps=F(1,2*D+2)
 ps=[]
 for i in range(2*m):
  chosen=labels[(7*i+3)%len(labels)]
  ps.append({a:(1-eps)/len(labels)+eps*(a==chosen) for a in labels})
 def P(p,r,t):
  a=neg(add(r,t));z=C(0,0)
  for b in G:z=plus(z,C(pairing(b,add(t,neg(r))),p[(a,b)]))
  return z
 def density(group,sign):
  # output basis t = 2 sign sum; trace over invariant u_i
  ans={}
  for t,t2 in product(G,repeat=2):
   z=C(0,0)
   for u in product(G,repeat=m-1):
    su=zero
    for v in u:su=add(su,v)
    rlast=scale(-sign,add(t,neg(scale(2*sign,su))))
    rlast2=scale(-sign,add(t2,neg(scale(2*sign,su))))
    r=[add(v,rlast) for v in u]+[rlast]
    r2=[add(v,rlast2) for v in u]+[rlast2]
    a=C()
    for p,rj,rj2 in zip(group,r,r2):
     v=P(p,rj,rj2)
     if sign==-1:v=conj(v)
     a=mul(a,v)
    z=plus(z,a)
   ans[t,t2]=z
  return ans
 sigma=density(ps[:m],-1)
 rho=density(ps[m:],1)
 def conv(p,q):
  r={a:F(0) for a in labels}
  for (a,b),(a2,b2) in product(labels,repeat=2):
   r[add(a,a2),add(b,b2)]+=p[a,b]*q[a2,b2]
  return r
 q=ps[0]
 for p in ps[1:]:q=conv(q,p)
 # exact equality with Bell diagonals
 for a,b in labels:
  z=C(0,0)
  for r,r2 in product(G,repeat=2):
   phase=C(pairing(b,add(r2,neg(r))))
   z=plus(z,mul(phase,mul(rho[r,r2],sigma[add(r,a),add(r2,a)])))
  assert exacteq(scalar(F(1,D),z),C(0,q[a,b])),(mods,a,b)
 print('heterogeneous Bell product equality',mods,'PASS',len(labels),'exact cyclotomic checks')
for mods in [(3,),(5,),(7,),(9,),(3,3),(3,5),(9,3)]:
 check(mods)
