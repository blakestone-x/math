"""Exact guards for the finite-cylinder comparison. Standard library only."""
from fractions import Fraction as F
from math import isqrt
if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def atan_bounds(d):
    # atan(1/d) is bracketed by adjacent partial alternating sums.
    v=sum(F((-1)**i,(2*i+1)*d**(2*i+1)) for i in range(12))
    return v,v+F(1,25*d**25)
def boundsqrt(x):
    x=F(x)
    D=10**16
    k=isqrt(x.numerator*D*D//x.denominator)
    lo,hi=F(k,D),F(k+1,D)
    assert 0<=lo and lo*lo<=x<hi*hi
    return lo,hi
def root(x):
    return boundsqrt(x)[0]
def show(x):
    # A floor, never a rounded test.
    u=x*10**6
    k=u.numerator//u.denominator
    return f"{k//10**6}.{k%10**6:06d}"

# Machin: pi=16 atan(1/5)-4 atan(1/239).
p,q=atan_bounds(5); r,t=atan_bounds(239)
pl,pu=16*p-4*t,16*q-4*r
rl,ru=boundsqrt(3)
cl,cu=pl/6+rl/4,pu/6+ru/4
gl,gu=pl/6-ru/4,pu/6-rl/4
al,au=5/(9*cu),5/(9*cl)
assert F(5807535960,10**10)<al<au<F(5807535961,10**10)
assert F(".577")<1/ru<1/rl<al<au<F(".6")
assert cl-4*ru/9>0
assert 0<gl<gu<F(".10") and 0<1-ru/2<1-rl/2<F(".14")
assert 3/(2*cl)<F("1.6")
assert F(".577")/F("1.6")-F(".1")*F("1.6")>0
assert F(2,3)+F(".14")*F("1.6")<1
print("Sharp three-label area threshold: 0.5807535960 < a_* < 0.5807535961")

# Auxiliary rectangular torus of width two and long period D>6.
assert (2+root(2))*root(F("1.1")*pl)>6
rmax=2/(4*pl/3-ru)
assert 2*rmax**2*(pu/3-rl/4)<F("1.1")
assert 0<3-2*pu/3<3-2*pl/3<1
Vmax=3-pl/3-rl/2
assert Vmax<F("1.1")
print("Auxiliary chain: 1.1 - volume upper bound >",show(F("1.1")-Vmax))

# Finite-network estimates. Every square root in a lower estimate
# is rounded down by exact integer arithmetic.
a=F(".577")
H=3*a
L=F("3.001")
b=a-F(".05")
assert a-F(".02")>F(".55")
assert 2*H>L and root(4*pl*a)>H and root(2*pl*b)>H
assert H/2>boundsqrt(pu*F(".05")/2)[1]
guards={
 "two winding":H+root(pl*b)-L,
 "one winding, split":H+root(2*pl)*(root(b)+root(F(".05"))+root(a))-2*L,
 "no winding, split":root(2*pl)*(root(a-F(".02"))+root(F(".02"))+2*root(a))-2*L,
 "nonwinding union":(2+root(2))*root(2*pl*b)-2*L,
 "interior face":H+(1+root(2))*root(2*pl*b)-2*L,
}
for y in (F(".02"),F(".05")):
    # a/sqrt(y) >= sqrt(a-y)+sqrt(y) follows from a >= 2y.
    assert a>=2*y
for name,margin in guards.items():
    assert margin>F(".001")
    print(name+": strict margin >",show(margin))

# Signed widths and loss on the two seams.
assert a-F(".05")>F(".05")
B=F("1.10")
C=F(".63")
assert L-root(2*pl*a)<B and H-B>C
assert L-H<=F("1.27")
assert B/(2*C)<F(".88")
assert 1/C-1/B<F(".68")
assert 1/C+1/B<F("2.5") and C+B<=H
assert b*F(".4")>F(".21")
loss=(1+F(".27")**3)/(3*(1+root(1-F(".68")**2)))
assert loss<F(".20")
assert 8*boundsqrt(F(".05"))[1]<H*root(pl/2)
print("Seam gain minus loss coefficient >",show(b*F(".4")-loss))
print("All rational guards passed.")

