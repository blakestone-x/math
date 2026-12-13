"""Independent rational envelopes and algebraic cyclic counts."""
from fractions import Fraction as F
from math import isqrt
def lower_root(x):
    return F(isqrt(10**20*x.numerator//x.denominator), 10**10)
def upper_root(x):
    return lower_root(x)+F(1,10**10)
p=F(1,100)
xl,xh=F(6,7), F(7,6)
D=upper_root(1+p)
C0=1/D
C1=(xl+xh)/2
S0=lower_root(1-p*C1**2)
b0=1-(1-1/D)*(1+xh*xh)
Y0=lower_root(1-p*xh*xh/4)
T0=C0*Y0-xh/2
T1=C1-xl*S0/2
G0=lower_root(1-p*T1*T1)
jmin=b0-2*xh*C1*(1-G0)+2*xl*S0*T0
jmax=1+2*xh*T1
eta0=1-p*xh*xh/2
eta1=lower_root((xl*xl-p/4)*(1+eta0)/(2*D))
nxt=b0-2*xh*C1*(1-eta0)+2*xl*S0*eta1
d0=lower_root(1-jmax*p)
cg=lower_root(1-D*D/(4*d0*d0))
loss=2*(1+jmax)/(1+d0)*(1-cg)
bmax=(2-xl*xl)/(8*Y0)
cmin=xl*xl/4-bmax*bmax*p
cmax=xh*xh/4+2*bmax
assert F('1.67')<jmin<jmax<F('2.37')<F('2.4')<nxt
assert d0>F('.98') and cg>F('.85') and loss<F(1)
assert cmin>F('.18') and cmax<F('.67')
assert jmin/2+cmin>1 and jmin/2>cmax
assert b0-2*xh*C1*(1-G0)>F('.98')
assert sum(3**f-1 for f in range(3,9))==9822
assert sum(4*f*3**(f-2) for f in range(3,9))==32796
for f in range(3,101):
    a=2*f
    records={(i,(i+q)%a,(i+l)%a) for i in range(a) for q,l in [(f-1,-1),(f+1,2)]}
    assert len({(i,k) for i,k,j in records})==2*a
    assert len({(i,j) for i,k,j in records})==2*a
    for i,k,j in records:
        l=(k+f)%a
        assert {l,(l+1)%a}-{i,(i+1)%a}=={j}
        assert k%f!=i%f
print('PASS; strict rational envelopes, two independent cyclic totals, f=3..100')
for key,z in [('flank inf',jmin),('flank sup',jmax),('next inf',nxt),('triple loss sup',loss),('C inf',cmin),('C sup',cmax)]:
    print(key, 'x 10^6 rounded down:', int(10**6*z))
