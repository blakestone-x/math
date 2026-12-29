import sympy as S
from random import Random
from functools import reduce
R=Random(20261229);t=S.Symbol('t');z=S.Symbol('z')
def cont(diag,b):
 a0=S.Poly(1,z);a1=S.Poly(1-diag[0]*z,z) if diag else a0
 for j in range(1,len(diag)):
  a0,a1=a1,S.Poly(1-diag[j]*z,z)*a1+S.Poly(b[j-1]*z*z,z)*a0
 return a1
def imagabs(Q):
 q=Q*Q.compose(S.Poly(-z,z))
 assert all(k[0]%2==0 for k,v in q.terms())
 return S.Poly.from_dict({(k[0]//2,):v*(-1)**(k[0]//2) for k,v in q.terms()},t)
def realfreqpoly(Q):
 assert all(k[0]%2==0 for k,v in Q.terms())
 return S.Poly.from_dict({(k[0]//2,):v*(-1)**(k[0]//2) for k,v in Q.terms()},t)
cases=hits=total_roots=0
for s in range(2,9):
 for mask in range(1,2**s):
  for it in range(2):
   b=[1]*(s-1) if it==0 else [R.randrange(1,6) for _ in range(s-1)]
   d=[S.Rational(R.randrange(1,5),4) if mask>>j&1 else 0 for j in range(s)]
   D=d.copy();D[0]+=S.Rational(1,2)
   N=D.copy();N[0]-=1
   E=imagabs(cont(D,b))-imagabs(cont(N,b))
   J=[j for j in range(s) if d[j]]
   blockp=[]
   for j,k in zip(J,J[1:]+[s]):
    blockp.append(realfreqpoly(cont([0]*(k-j-1),b[j+1:k-1])))
   H=reduce(S.gcd,blockp).monic()
   K=E.exquo(S.Poly(t**(J[0]+1),t))
   res=K.exquo(H**2)
   assert not res.is_zero and res.eval(0)>0
   assert res.count_roots(0,S.oo)==0
   assert H.count_roots(0,S.oo)==H.degree()
   total_roots+=H.degree();hits+=(H.degree()>0);cases+=1
print(cases,hits,total_roots)
# 1002 48 74


from math import factorial
for m in range(2,9):
 for typ in ['odd','even']:
  for tail in [[S.Rational(1,4)],[S.Rational(1,4),S.Rational(1,9),S.Rational(1,16)]]:
   r=m if typ=='odd' else m-1
   a=[S.Integer(2*j-1) for j in range(1,m+1)]
   if typ=='even':
    x=S.Symbol('x');p=S.legendre(r,2*x-1)
    t2=S.integrate((2*r+1)*p*p*(1+S.legendre(2*r,2*x-1)/2),(x,0,1))
    assert t2>1
    a[-1]/=t2
   b=[1/(4*a[j]*a[j+1]) for j in range(m-1)]+[S.Rational(1,25)]+tail
   n=len(b)+1
   d=[S.Integer(0)]*n;d[0]=S.Rational(1,2);d[m-1]=1/(2*a[-1])
   dP=d.copy();dP[0]-=1
   Q=cont(d,b);P=cont(dP,b)
   assert Q.degree()==n and P.degree()<n
   order=2*m-1 if typ=='odd' else 2*m-2
   diff=P-Q*S.Poly(sum(z**j/S.Integer(factorial(j)) for j in range(order+2)),z)
   assert all(diff.nth(j)==0 for j in range(order+1))
   assert diff.nth(order+1)!=0
   E=imagabs(Q)-imagabs(P)
   Tk=cont([0]*(len(tail)+1),tail)
   expected=S.Poly(2*d[m-1]*S.prod(b[:m-1])*t**m,t)*imagabs(Tk)
   assert E==expected
print('28 exact L-stable family instances, both parity orders and loss factor PASS')

