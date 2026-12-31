"""Supplementary exact rational/symbolic checks; requires SymPy.
The unbounded analytic proof is in paper.tex.
"""
import sympy as s
c,p=s.symbols("c p", real=True)
M=1-p
b=1/(c+s.Rational(5,3))-s.Rational(1,3)
b3=(3-2*c)/(12*c+14)
a=1/(c+s.Rational(5,3))
p3=4/(6*c+7)
def F(k):
    m=s.binomial(k,2)
    return (M*M-c*(k*p*M-m*p*p))/(k*M+m*(1-2*p))
J=(M*M-c*(5*p*M-10*p*p)+10*(3-c)*(2-c)*p*p/c)/(5*M+10*(1-2*p)+10*(3-c)/c)
def same(x,y): assert s.cancel(x-y)==0
same(b-b3,(11+9*c-18*c*c)/(6*(3*c+5)*(6*c+7)))
for k in (3,4): same(F(k).subs(p,p3),b3)
for k in (2,3): same(F(k).subs(p,a),b)
same(F(2).subs(p,s.Rational(1,2)),(1-c)/4)
same(J.subs(p,s.Rational(9,50)),(4860-2369*c-225*c*c)/(2500*(30+c/2)))
same(J.subs(p,s.Rational(1,5)),(30-17*c)/375)
same(F(4).subs(p,s.Rational(1,5)),(16-10*c)/170)
end=s.Rational(15,14)
assert (b/(2-c)).subs(c,end)==s.Rational(154,4485)>s.Rational(81,2500)
assert b.subs(c,end)==s.Rational(11,345)
assert J.subs({p:s.Rational(9,50),c:1})==s.Rational(1133,38125)<b.subs(c,end)
assert J.subs({p:s.Rational(1,5),c:end})==s.Rational(11,350)<b.subs(c,end)
assert F(4).subs({p:s.Rational(1,5),c:end})==s.Rational(37,1190)<b.subs(c,end)
cstar=(3+s.sqrt(97))/12
assert s.simplify((11+9*c-18*c*c).subs(c,cstar))==0
assert 1<cstar<end
print("PASS: exact first-transition sign, 7 chart identities, 6 rational comparisons.")
