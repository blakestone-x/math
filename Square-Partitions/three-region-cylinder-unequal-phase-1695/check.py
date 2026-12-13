"""Exact guards for the unequal half-chain comparison. No floating point."""
from fractions import Fraction as f

if not __debug__:
    raise RuntimeError("Run without disabling assertions.")

# Classical 333/106 < pi < 355/113. All remaining checks are rational.
pl,pu=f(333,106),f(355,113)
wl,wu=f("1.73205"),f("1.73206")
assert wl*wl<3<wu*wu
Amin,Amax=f(".57735"),f(".581")
assert 3*Amin**2<1
cl,cu=pl/6+wl/4,pu/6+wu/4
hl,hu=f("1.732"),f("1.78")
assert 3*Amin>hl and cl*hu+4*Amin/hu>3
# H>=3a makes Phi increasing at fixed a, so H=3a is worst.
assert cl>4/(9*Amin)
assert 3*Amin*cl+f(4,3)>f("2.9901")
assert 3*Amax*cl+f(4,3)>3
assert f("3.0001")-f("2.9901")==f(".01")
assert f(".0905")<pl/6-wu/4 and pu/6-wl/4<f(".0907")
print("Circumference, volume and initial budget guards passed.")

# Construction. Use sin(xi)<=xi and cos(xi)>=1-xi^2/2.
xi=f(".007")
tan=f(".0071")
assert xi/(1-xi**2/2)<tan
al,au=f(".987"),f("1.013")
assert 1-xi**2/2-wu*xi>al and 1+wu*xi<au
assert 1-(au/2)**2>f(".86")**2
# Derivative upper bounds by squared comparison, all factors positive.
assert f(".27")**2*(1-(au/2)**2)**3>f(1,6)**2
assert f(".34")**2*(1-xi**2)**3>f(1,3)**2
assert tan/3<f(".0024")
Gl,Gu=f(".088"),f(".093")
assert f(".0905")-f(".27")*xi>Gl and f(".0907")+f(".27")*xi<Gu
p0,p1=hl/2,hu/2
X=f(".018")
dl,du=f(".56"),f(".61")
Bwidth=f(".011")
assert (2*Amin-Gu*2*(p1**2+X**2))/hu>dl
assert (2*Amax+Bwidth-Gl*2*p0**2)/hl<du
assert hl-2*Amax-Bwidth>0
assert 2*Gu<f(".20") and f(".27")*2*(p1**2+X**2)/hl<f(".25")
K0,K1=f("2.10"),f("2.26")
assert wl*p0+(p0**2-X**2)/(2*du)>K0
assert wu*p1+p1**2/(2*dl)<K1
Kx,Kxi=f(".29"),f(".32")
assert X/dl+p1**2*f(".20")/(2*dl**2)<Kx
assert p1**2*f(".25")/(2*dl**2)<Kxi
assert K1*tan<X and Kx*tan<1
assert (K0-tan*Kxi)/(1+tan*Kx)>2
assert ((1+tan**2)*K1+tan*Kxi)/(1-tan*Kx)<f("2.4")
dp=f(".8")
assert f(".25")+f(".20")*f("2.4")<dp
der=2*dl*2-2*X*dp-8*du*dp*f(".0024")-4*du**2*f(".34")
assert der>f("1.6") and f("1.6")*xi>Bwidth
Tmin,Tmax=f(".848"),f(".91")
assert p0-X>=Tmin and p1+X<Tmax
rmin,rmax=f("1.08"),f("1.20")
ms=f(".013")
assert al/Tmax>rmin and au/Tmin<rmax and xi/dl<ms
assert du+f(".14")/rmin<1
assert ms**2*du**4<f(".005")**2*(1-ms**2*du**2)
assert f("2.9901")+Bwidth*rmin>3
print("Fixed point, angle equation, fitted arcs and switch guards passed.")

# T's initial estimate and new guard on mean seam imbalance.
budget=f(".01")
assert f("1.10")*budget==Bwidth
assert 2*f(".02")/pl<f(".013")
e=f("1.10")
assert e/(2*f(".63"))<f(".88") and e/(2*p0)<f(".64")
assert (2-f(".88")**2-f(".64")**2)*f(".17")**2/(2*e)>budget
z=f(".72")
assert (f("1.27")+f(".17"))/2==z
assert z**3+(f("1.27")-z)**3<f(".54")
assert 1-f(".68")**2>f(".73")**2
assert f(".54")/(3*(1+f(".73")))<f(".105")
assert (f(".21")-f(".105"))*f(".31")**2>budget
assert p1**2*f(".31")/2<f(".123")
t0,t1=f(".74"),f("1.02")
assert p0-f(".123")>t0 and p1+f(".123")<t1
assert 1/t0+1/(hl-t0)<f("2.4")
print("Narrow seam-increment and endpoint guards passed.")

# Two new pressure tests and endpoint Taylor estimates.
m=f(".35")
assert al/t1>f(".96") and au*f("2.4")<f("2.44")
assert f(".31")+f(".013")*f("2.4")<m
kt0,kt1=f("2.4"),f("2.88")
assert rmin*4/hu>kt0 and rmax*f("2.4")==kt1
assert au*e/(2*t0)<f(".76")
assert 1-f("2.44")*f(".013")>f(".95")
assert ms**4*z**2 < f(".0002")**2*(1-ms**2*z**2)
assert ms**2*z**4 < f(".007")**2*(1-ms**2*z**2)
assert f(".54")**2<(6*f(".101"))**2*(1-m**2*z**2)**3
assert dl*kt0-f(".101")*kt1**2>f(".5")
assert f(".007")*kt1<f(".021")
assert 2*e<f("2.3")**2*(1-f(".76")**2)
assert e*f("2.3")==f("2.53")
assert 2*f("2.53")**2<(f("2.1")*hl)**2
assert 2*Gu==f(".186")
assert Bwidth+f(".02")<f(".04") and 1/hl<f(".6")
assert f(".12")**2+f("2.1")**2<f("2.2")**2
# Substitute |D_j|<=U*sqrt(Z)+V*|Delta| for both j in (11).
U,V=f("2.2"),f(".2")
mix=2*f(".021")*U+4*f(".0001")*U*V
lhs=f(".95")-2*f(".0001")*U**2-mix/2
rhs=f(".5")-2*f(".021")*V-2*f(".0001")*V**2-mix/2
assert lhs>f(".8") and rhs>f(".4")
print("Final coefficients on Z and spacing squared exceed 4/5 and 2/5:",lhs,rhs)

# Examples with identical H and identical minimum area.
H,a=f("1.748"),f(".578")
assert 3*a*a>1
for b,C in [(f(".582"),f(".588")),(f(".583"),f(".587"))]:
    assert a<b<C and a+b+C==H
    low=cl*H+4*a/H+rmin*(b-a)
    high=cu*H+4*a/H+rmax*(b-a)
    assert cu*H+4*a/H<3
    if b==f(".582"):
        assert high<3
        print("First example: chain cost below",high,"< 3")
    else:
        assert low>3
        print("Second example: chain cost above",low,"> 3")
