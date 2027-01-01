"""Exact finite tensor checks for edge chromatic nonnatural interpolation.
Uses Python stdlib for direct finite sums and SymPy for polynomial identities."""
from itertools import product
from fractions import Fraction as F
import sympy as S

def JI(a,b,t):return F(int(a==b))+t
def E(a,b,c):return int(a==b==c)
def Delta(a,b,c):return int(a==b)+int(a==c)+int(b==c)
def AD(a,b,c):return int(len({a,b,c})==3)
def transform(q,abc,t,f):
    return sum(f(*old)*JI(old[0],abc[0],t)*JI(old[1],abc[1],t)*JI(old[2],abc[2],t)
               for old in product(range(q),repeat=3))
def abcformula(q,c,s):
    u=1+q*s
    A=1+3*s;B=s*s+c*u*u
    C=s**3+3*c*s*u*u+c*c*q*(3+c*q*q)*u**3
    return A,B,C
def triangle(q,abc,c,s):
    a,b,d=abc
    tot=F(0)
    for i,j,k,l,u,v in product(range(q),repeat=6):
        # first vertex legs (a,i,v), second (b,j,k), third (d,l,u).
        tot+=(E(a,i,v)+c)*(E(b,j,k)+c)*(E(d,l,u)+c)*JI(i,j,s)*JI(k,l,s)*JI(u,v,s)
    return tot
N=0
for q in range(3,7):
    t0=F(1,2-q);c=F(-1,(q-2)**2)
    for abc in [(0,0,0),(0,0,1),(0,1,2)]:
        assert transform(q,abc,t0,AD)==2*(E(*abc)+c)
        N+=1
    for s in [F(0),F(1,3),F(-1,5)]:
        A,B,C=abcformula(q,c,s);D=A+q*B
        for abc in [(0,0,0),(0,0,1),(0,1,2)]:
            assert triangle(q,abc,c,s)==A*E(*abc)+B*Delta(*abc)+C
            if A and D:
                t=-B/D;gamma=(A*A*C-3*A*B*B-q*B**3)/D**3
                f=lambda a,b,d:A*E(a,b,d)+B*Delta(a,b,d)+C
                assert transform(q,abc,t,f)==A*(E(*abc)+gamma)
            N+=1
print("exact finite AD3/triangle/equality transformation checks:",N)
x,s,c=S.symbols('x s c')
A=1+3*s;B=s*s+c*(1+x*s)**2;C=s**3+3*c*s*(1+x*s)**2+c*c*x*(3+c*x*x)*(1+x*s)**3
gamma=(A*A*C-3*A*B*B-x*B**3)/(A+x*B)**3
assert S.factor(S.diff(gamma,s).subs(s,-1/x)-3*(x-3)*(x-1)**2/(x*(x-2)**4))==0
assert gamma.subs({x:3,c:-1,s:0})==S.Rational(9,4)
assert gamma.subs({x:3,c:-1,s:1})==S.Rational(11759,68921)
print("symbolic gamma derivative and q=3 exceptional parameter values: PASS")
N=0
for k in range(3,8):
    d=(k-1)*(k-2);o=(k-2)*(k-3)
    for u,v in [(0,0),(0,1)]:
        C=sum(AD(u,a,b)*AD(v,a,b) for a,b in product(range(k),repeat=2))
        assert C==(d if u==v else o)
        N+=1
    M=S.ones(k,k)-S.eye(k);B=(d-o)*S.eye(k)+o*S.ones(k,k)
    a=d-o;r=S.Rational((k-1)*(k-2),2)
    for j in range(1,4):
        assert M*B**j==(-a**j)*(S.eye(k)+((1-k)*r**j-1)/k*S.ones(k,k))
        N+=1
print("two-port diagonal/offdiagonal and series transfer checks:",N)
# Three exact shifted-root fixtures in the quotient rings of cyclotomic polynomials.
z=S.symbols('z')
for h in [3,4,6]:
    p=S.Poly(S.cyclotomic_poly(h,z),z)
    q=1-z;a=2*(q-2);b=(q-2)*(q-3);ratio=(q-1)*(q-2)/2
    def rem(f):return S.rem(S.Poly(S.expand(f),z),p).as_expr()
    assert rem((1-q)**(2*h)-1)==0
    assert rem(a+q*b-a*ratio)==0
    assert rem(ratio)!=0
    assert len({str(rem(ratio**j)) for j in range(1,9)})==8
print("exact cyclotomic shifted-root fixtures: 3")
print("PASS (finite and symbolic gadget diagnostics only)")

