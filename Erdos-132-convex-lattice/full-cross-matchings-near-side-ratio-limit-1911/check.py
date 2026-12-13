from fractions import Fraction as F
import sympy as sy
X,h,d=sy.symbols('X h d',positive=True)
x=h*X
y=h/X
p=h*h
H2=1-(x-y)**2/4
assert sy.simplify(H2-(1-y*y/4)-p*(2-X**2)/4)==0
assert sy.simplify(H2-(d*d-x*x/4)-(1-d*d)-p*(2-X**(-2))/4)==0
assert sy.simplify(H2-(d*d-x*x/4)-(1-d*d)-p*(2-X**2)/4)!=0
print("two offsets: symbols X and 1/X necessary")
f=lambda s:F(str(s))
P=f(.0001); L=f(.01)
S=f(1.41422)
assert S*S>2
C=f(1.06067)
assert C*C>F(9,8)
Z=f(.9999)
assert Z*Z<1-P/2
shift=F(3,2)/(8*Z)
assert shift<f(.2)
sineerr=C+S
assert sineerr<3
flankerr=F(3,2)+2*S*C+2*S*(sineerr+2*f(.71))
chorderr=F(3,2)+2*S*C+4*F(7,2)
assert max(flankerr,chorderr)<20
delta=3+20*P
dl=f(.999)
assert 1-delta*P>dl*dl
k=(1+delta)/(dl*(1+dl))
assert k*(1+P)<3-20*P and k*2*P<1
assert f(1.1)-f(1.1)**3*P/6>C
low=F(1,2)-F(3,2)/4*f(.01)-shift**2*P
high=F(1,2)+F(3,2)/4*(1/Z-1)
assert low>f(.48) and high<f(.52)
margin=60-40/f(.998)-60*40*P/f(.998)
assert margin>18
Hbound=(delta+F(3,8))/(2*dl)
assert Hbound<f(1.8)
assert 4*Hbound**2<13
assert S/2+shift*L<f(.71)
assert 2*f(.71)+S<3
assert f(.99)/(2*S)-2*shift*L>f(.01)
assert 2*shift*L*2*S/f(.99)<f(.02)-f(.02)**3/6
for f0 in range(3,500):
    a=2*f0
    all_edges={tuple(sorted(((i+f0)%a,(i+2)%a))) for i in range(a)}
    assert len(all_edges)==a
    for i in range(a):
        assert tuple(sorted(((i+f0)%a,(i-2)%a))) in all_edges
print("PASS; dimensionless envelopes, proxy bounds, active-index injectivity f=3…499")
print("scaled upper bounds x10^6 rounded down:",[int(y*10**6) for y in [flankerr,chorderr,k,Hbound,4*Hbound**2]])
