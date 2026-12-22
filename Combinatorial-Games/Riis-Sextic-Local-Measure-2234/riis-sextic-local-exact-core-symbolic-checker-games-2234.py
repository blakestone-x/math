"""Exact sextic-circuit core and interval checks for the local-measure extension.
Python 3 + SymPy. Uses rational polynomial arithmetic modulo p-(1-p)^6.
No floating-point decisions. Source formulas Riis arXiv:2612.33153v1
technical companion windows.tex and layers.tex, extended here to v=6.
"""
import sympy as sp
from fractions import Fraction as F
p=sp.Symbol('p')
q=1-p
P=sp.Poly(p-q**6,p,domain=sp.QQ)
def red(f):
    num,den=sp.fraction(sp.cancel(f))
    a=sp.Poly(num,p,domain=sp.QQ)
    b=sp.Poly(den,p,domain=sp.QQ)
    return (a*sp.invert(b,P)).rem(P).as_expr()
def eq(a,b):
    assert red(a-b)==0, (a,b,red(a-b))
def profile(w):
    rows=[]
    for j in range(1,len(w)+1):
        if w[:j]==w[-j:]:
            y=w[:j].count("1")
            z=j-y
            rows.append((j,z+6*y,red(q**(-z-6*y))))
    return rows
def moments(w):
    rows=profile(w)
    return tuple(red(t) for t in (
        sum(h for j,wt,h in rows),
        sum(j*h for j,wt,h in rows),
        sum((wt/(1+5*p)-j)*h for j,wt,h in rows)))
def verify(core,a,sigma_expected,C_expected):
    B,D,E=zip(*(moments(w) for w in core))
    sig=red((B[1]-B[0])/a)
    eq(sig,sigma_expected)
    eq(B[2]-B[1],a*sig)
    kap=red(1+sig)
    H=[red(b+kap*c) for b,c in zip(D,E)]
    C=red(2*H[1]-H[0]-H[2]-sig**2*a**2)
    eq(C,C_expected)
    return B,D,E,sig,C
left=verify(["00000","000001","0000001"],5,1/(5*p),(1-3*p)/p**3)
right=verify(["111","00000011","00000000000"],10,-(1+p)/(10*p**2),(1+p)*(1-2*p)/p**4)
eq(left[0][0],(1-2*p)/p**2)
eq(left[0][1],q/p**2)
eq(left[0][2],1/p**2)
eq(right[0][0],p**(-3)+(1+p)/p**2)
eq(right[0][1],p**(-3))
eq(right[0][2],p**(-3)-(1+p)/p**2)
# Root bracket, exact signs. x=(1-x)^6 unique in (0,1).
lo=F(221,1000); hi=F(223,1000); qhi=1-lo
assert (1-lo)**6-lo>0 and (1-hi)**6-hi<0
assert lo>F(1,5) and hi<F(1,4)  # floor(1/p)=4
assert hi/(1-hi)<F(1,2)        # H=max_i i(p/q)^(i-1)=1
assert qhi*qhi+4*hi*qhi**4<F(95,100)<1
assert F(1,3)-hi>0
assert (1-3*lo)/lo**3<100
assert 1-2*hi>0
assert (1+hi)*(1-2*lo)/lo**4<400
assert (1+lo)/hi**2>10
assert hi<F(1,2)              # P=(pq)^(-1)>4
print("PASS exact sextic affine core means, both C formulas, root, slope and strict window inequalities")

