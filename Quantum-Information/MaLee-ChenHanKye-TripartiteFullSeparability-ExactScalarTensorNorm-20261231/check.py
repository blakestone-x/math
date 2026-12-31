"""Exact rational tests of the quadratic criterion and X-state trace map."""
from fractions import Fraction as F
from random import Random
from itertools import product
import sympy as S

Q=S.Matrix([[0,0,0,1],[0,0,-1,0],[0,-1,0,0],[1,0,0,0]])
l=S.symbols("l",real=True)
def test(T,g):
    M=T*(S.eye(4)+l*Q)*T.T
    tau=S.expand(S.trace(M))
    q=S.Poly(S.expand((g*g-tau)**2-4*M.det()),l)
    if any(tau.subs(l,z)>g*g or q.eval(z)<0 for z in [-1,1]): return False
    c2,c1=q.nth(2),q.nth(1)
    if c2>0:
        v=-c1/(2*c2)
        if -1<v<1 and q.eval(v)<0: return False
    return True

XX=S.Matrix([[0,1],[1,0]])
YY=S.Matrix([[0,-S.I],[S.I,0]])
ops=[S.kronecker_product(*v) for v in product((XX,YY),repeat=3)]
def W(c):
    H=S.zeros(8)
    for i,z in enumerate(c):
        H[i,7-i]=z; H[7-i,i]=S.conjugate(z)
    return S.Matrix(2,4,[S.expand(S.trace(H*O)) for O in ops])
def Wfast(c):
    a,b,c,d=c
    u0=a+b+c+d;u1=a-b+c-d;u2=a+b-c-d;u3=a-b-c+d
    return 2*S.Matrix([[S.re(u0),-S.im(u1),-S.im(u2),-S.re(u3)],
                       [-S.im(u0),-S.re(u1),-S.re(u2),S.im(u3)]])

assert Q*Q==S.eye(4) and S.trace(Q)==0
T=S.Matrix([[1,0,0,0],[0,0,0,0]])
assert test(T,1) and not test(T,S.Rational(99,100))
T=S.Matrix([[1,0,0,-1],[0,-1,-1,0]])
assert test(T,4) and not test(T,3)
assert W([S.Rational(1,2),0,0,0])==T
T=S.Rational(2,5)*S.Matrix([[1,0,0,1],[0,1,1,0]])
assert not test(T,1) # endpoints pass, interior quadratic fails
for signs in product([-1,1],repeat=4):
    c=[S.Rational(s,8) for s in signs]
    assert test(W(c),1)==(S.prod(signs)==1)

rng=Random(112)
def circle():
    t=S.Rational(rng.randint(-4,4),rng.randint(1,4))
    return S.Matrix([(1-t*t)/(1+t*t),2*t/(1+t*t)])
for _ in range(50):
    T=S.zeros(2,4)
    c=[0]*4
    for j in range(3):
        x,y,z=circle(),circle(),circle()
        T += x*S.kronecker_product(y,z).T/3
        for bc in range(4):
            b=(bc>>1)&1; d=bc&1
            c[bc] += (x[0]-S.I*x[1])*(y[0]-S.I*(-1)**b*y[1])*(z[0]-S.I*(-1)**d*z[1])/24
    assert W(c)==S.simplify(Wfast(c))
    assert W(c)==T
    assert test(T,1)

for _ in range(30):
    c=[S.Rational(rng.randint(-5,5),7)+S.I*S.Rational(rng.randint(-5,5),11) for i in range(4)]
    assert W(c)==Wfast(c)
print("Exact arbitrary complex trace map: 80 checks")
print("Fully separable mixtures: 50 checks")
print("Sector phase-sign patterns: 16 checks")
print("Endpoint/interior and GHZ controls: PASS")
print("PASS")
