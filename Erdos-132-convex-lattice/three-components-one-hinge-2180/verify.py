"""Supplementary rational checks: three components, one hinge."""
from fractions import Fraction as f

def F(s): return f(str(s))
def C(t): return 1-t*t/2+t**4/24-t**6/720
def cap(z,x): return x*x<1 and C(F(z))>x
D=F(1.0977)
assert D*D<1+F(.205)
assert cap(.425,1/D) and cap(.299,(1+1/D)/2)
assert (6*F(.425)+2*F(.299))*7>22
D=F(1.08258); d=F(.94427)
assert D*D<1+F(.172) and d*d>1-F(.63)*F(.172)
assert cap(.393,1/D) and cap(.277,(1+1/D)/2)
assert cap(.511,d/D) and cap(.455,(1+d)/(2*D))
assert 7*(2*F(.277)+4*F(.393)+2*F(.511))>22
assert 7*(2*F(.277)+2*F(.393)+4*F(.455))>22
print("projective turn bounds: PASS")
D=F(1.098); p=F(.205); d=F(.891)
assert D*D>1+p and d*d<1-p and 2*d*d>D*D
assert F(1.732)**2<3<F(1.733)**2
assert F(1.732)-(D-1)>F(.63)*(D+1)
assert F(.63)*D<1 and F(.63)*(D+1)<3-D
assert (2-D)**2*(1-(D-1)**2/4)>f(3,4)
assert d-p>F(.685) and F(.685)**2>2*p
assert D/(2*d)<F(.62) and 1-F(.62)**2>F(.78)**2
assert f(3,4)>F(.80)**2*D
assert F(.14)*(F(1.732)-F(.14))>p
assert (1-f(1,2)*F(.14)**2)/D>F(.63)
print("regular rows: PASS")
for lo,hi,aa,bb,cc in [(.54,1,.557,.463,.47),(.54,.59,.434,.273,.74)]:
    l,h,a,b,c=map(F,[lo,hi,aa,bb,cc])
    for r in (l,h):
        assert (r/2+p/(2*r))<F(1.0825)*a and r<F(1.0825)*2*b
    assert (1-a*a)*(1-b*b)>(c+a*b)**2
    assert 2*(F(.59) if h==1 else F(.54))**2*(1+c)>1
assert F(1.0825)**2<1+F(.172)
assert 1-F(.54)**2/4>F(.962)**2 and 1+F(.172)-F(.54)**2/4>F(1.048)**2
assert F(1.048)*(F(1.048)+F(.962))>F(2.10)
assert (F(2.10)-F(.5)-p)/(F(2.10)-p/2)>F(.698)
assert F(.77)**2+F(.27)**2<1
assert 2*F(.962)>F(.91)*(1+D)
assert 1-F(.54)**2/4-f(4,9)>F(.694)**2
assert F(.54)/(F(.962)+F(.866))<F(.30)
assert F(.962)-F(.30)*F(.54)/2==F(.881)
assert F(.881)**2-(1+F(.30)**2)*p>F(.739)**2
assert F(.62)*(F(.881)+F(.739))>1
assert 2/(F(.962)+F(.866))<F(1.10)
assert F(1.24)*F(1.10)/4<F(.342)<2*F(.698)-1
assert F(.62)*F(1.10)*F(.54)**2<F(.342)
assert 1/(F(.962)+F(.694))<F(.605)
assert F(.55)+2*F(.605)==F(1.76)
assert F(.55)+F(.605)*(1-F(.698))/(1+F(.698))<F(.68)
assert F(.62)*F(.68)*F(.54)**2*(1-F(.698))<F(.038)
print("four-charge and full-leg guards: PASS")
for a,b,k,z,U,L in [(0,.26,.838,.353,.273,.293),(.26,.30,.816,.356,.220,.265),(.30,.36,.778,.342,.193,.215),(.36,.43,.726,.285,.114,.146),(.43,.54,.698,.239,.061,.108)]:
    a,b,k,z,U,L=map(F,[a,b,k,z,U,L])
    assert k<=max(F(.698),1-(p+2*b*b)/F(2.10))
    assert (2+k)*z>1 or 2*a*z>p
    assert max(0,F(1.24)*z*(F(1.76)*z-a/2))<U<L<k/(1+k)-(1-k)
    print('one missing leg:',a,b,'PASS')

