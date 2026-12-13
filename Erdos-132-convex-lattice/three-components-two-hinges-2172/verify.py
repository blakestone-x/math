"""Rational checks for the wider three-component hinge estimates."""
from fractions import Fraction as f

def F(s): return f(str(s))
def C(t): return 1-t*t/2+t**4/24
def S(t): return t-t**3/6+t**5/120-t**7/5040

D=F(1.0709); p=D**2-1; sigma=D-1
assert (6+2*F(1.4142))**2*p > (D*f(22,7))**2 and F(1.4142)**2<2
assert p<F(.147) and 1-p>F(.923)**2 and D**2<2*(1-p)
assert F(1.733)**2>3>F(1.732)**2
assert (F(1.13)**2-1)*sigma+F(1.13)*F(1.733)<2
assert 4*sigma**2<3*F(.082)**2
print('scale, widths: PASS')

D=F(1.071); p=F(.147); sigma=D-1
assert D**2-1<F(.1471) and F(.4)**2*(1-F(.4)**2/2)>p
assert S(F(.486))*2*D>1
z=F(.326)
assert (C(z)-z**6/720)**2>D**2-f(1,4)
assert F(.486)-z<F(2.26)*sigma
for a,b,t in ((0,.36,2.32),(.36,.38,2.38),(.38,.39,2.34),(.39,.4,2.29)):
    a,b=F(a),F(b)
    v=(3*a/(2*D)+3*a/2-a**3/2-p/(2*a))/2 if a else f(0)
    assert 0<=v<1
    assert D+1-F(.1471)-b*b>F(t)*2*D*b*C(v)
    print('PV=d:',a,b,'tilt/sigma >',F(t))
assert 2*sigma-sigma**2<F(.14)
# radical: (3-2b-b^2)-3(1-b/3-b^2/3)^2 = b^2(2-2b-b^2)/3
assert 2-2*F(.14)-F(.14)**2>0
assert F(1.13)**2>F(1.27) and (4*F(.27)-F(.27)**2*sigma)/3>F(.35)
assert 2+f(7,3)*sigma<F(2.17)
assert 4+2*F(.35)-F(2.17)-2==F(.53)
print('PV=1, reversed rays: PASS')

assert F(1.5)**2*p<f(1,2) and F(.82)**2-F(.82)+p<0
assert F(1.82)>F(.849)*2*D
D=F(1.032)
assert (6**2)*(D**2-1)>(D*(f(22,7)-2*F(.849)))**2 and D**2-1<F(.066)
assert 4/D-F(3.2)>0 and (4/D-F(3.2))**2>F(2.6)**2*F(.066)
p=F(.0067)
assert (f(22,7)/(12*F(3.2)))**2<p and F(2.54)*p/2<F(.094)**2
assert (2-F(1.415))>F(.188)**2 and F(1.415)**2>2
assert S(F(.35)*p)>p/(2*F(1.732))
assert F(1.72)**2<3-p and 2*(F(1.732)+F(1.72))*F(.15)>1
assert (1-F(1.2)*p)*(1+F(1.4)*p)>1
assert (2+p/2)*(2+F(1.4)*p)-(2-4*p)<2+9*p
assert (1-p)*(1-F(1.2)*p)*F(1.732)*F(6.4)>10 and 100>F(14.6)**2*p
print('past-radial hinges, common-turn estimates: PASS')

assert F(.384)**2>F(.147)
assert 2*F(1.13)**2-F(2.071)>F(.482)
assert F(.482)>(F(2.071)+F(.482))**2*sigma
print('radial bracket scale: PASS')
