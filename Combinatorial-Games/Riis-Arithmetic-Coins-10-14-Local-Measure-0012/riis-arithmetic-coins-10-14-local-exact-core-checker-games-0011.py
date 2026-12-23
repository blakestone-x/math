"""Exact local-window center conditions for v=10,11,12,13,14.
Rational polynomial identities modulo p-(1-p)^v and rational intervals;
no floating-point decisions. Source Riis arXiv:2612.33153v1 technical
companion windows.tex, layers.tex.
"""
import sympy as sp
from fractions import Fraction as F
p=sp.Symbol('p');q=1-p
cases=[(10,".1649",".1650",6),(11,".1555",".1557",6),(12,".1474",".1475",6),(13,".1402",".1403",7),(14,".1338",".1339",7)]
for v,ll,hh,b in cases:
 d=v-1;P=sp.Poly(p-q**v,p,domain=sp.QQ)
 def red(f):
  num,den=sp.fraction(sp.cancel(f));a=sp.Poly(num,p,domain=sp.QQ);B=sp.Poly(den,p,domain=sp.QQ)
  return (a*sp.invert(B,P)).rem(P).as_expr()
 def eq(a,B):assert red(a-B)==0,(v,a,B,red(a-B))
 def moments(w):
  rows=[]
  for j in range(1,len(w)+1):
   if w[:j]==w[-j:]:
    y=w[:j].count('1');z=j-y;wt=z+v*y
    rows.append((j,wt,red(q**(-wt))))
  return tuple(red(t) for t in (sum(h for j,wt,h in rows),sum(j*h for j,wt,h in rows),sum((wt/(1+d*p)-j)*h for j,wt,h in rows)))
 def verify(core,a,sigma_expected,C_expected):
  B,D,E=zip(*(moments(w) for w in core))
  sig=red((B[1]-B[0])/a);eq(sig,sigma_expected);eq(B[2]-B[1],a*sig)
  kap=red(1+sig);H=[red(x+kap*y) for x,y in zip(D,E)]
  C=red(2*H[1]-H[0]-H[2]-sig**2*a**2);eq(C,C_expected)
  return B,D,E,sig,C
 left=verify(['0'*d,'0'*d+'1','0'*v+'1'],d,1/(d*p),(1-3*p)/p**3)
 right=verify(['111','0'*v+'11','0'*(2*v-1)],2*d,-(1+p)/(2*d*p**2),(1+p)*(1-2*p)/p**4)
 eq(left[0][0],(1-2*p)/p**2);eq(left[0][1],q/p**2);eq(left[0][2],1/p**2)
 eq(right[0][0],p**(-3)+(1+p)/p**2);eq(right[0][1],p**(-3));eq(right[0][2],p**(-3)-(1+p)/p**2)
 lo,hi=F(ll),F(hh);qhi=1-lo
 assert (1-lo)**v-lo>0 and (1-hi)**v-hi<0
 assert lo>F(1,b+1) and hi<F(1,b)
 assert hi/(1-hi)<F(1,2)
 assert qhi*qhi+b*hi*qhi**b<1+d*lo
 assert hi<F(1,3) and (1-3*lo)/lo**3<4*d*d
 assert 1-2*hi>0 and (1+hi)*(1-2*lo)/lo**4<16*d*d
 assert (1+lo)/hi**2>2*d and hi<F(1,2)
 print('PASS',v,'exact affine core means, both C formulas, root, slope and strict window inequalities',flush=True)

