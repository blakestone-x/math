"""Run python3 -IB verify.py | cmp - replay.txt. Standard library."""
from fractions import Fraction as F
from math import gcd

def f(x):return F(str(x))
def cubic(x):return 8*x**3-4*x*x-4*x+1
def C(x):return 4*x**3-3*x
assert cubic(f(.9))<0<cubic(f(.91))
assert 1-F(1,2)*(F(22,7)/9)**2>f(.93)
assert 2+2*C(f(.9))==f(2.432)
for c,r,k,T,V in [(f(.9),f(.59),f(.91),f(1.39),f(1.33)),
                  (f(.93),f(.68),F(1),f(1.32),f(1.23))]:
    assert 1+r*r+2*k*r < 2+2*C(c)
    assert (1+(1-k)*(2*c+1)/2)*(2*c-1/(2*c))>T
    assert 1+(1-r*r)/(r*(1+r+2*c))<V<T
assert 1+f(.59)**2+2*f(.216)*f(.59)>f(1.60)>f(1.26)**2
assert (1-f(.59)**2)/(1+f(.59)+2*f(.9))<f(.20)
print('rational bounds: pass')
# Polynomial identities in c by distinct evaluations beyond degree 4
for c in map(F,range(2,10)):
    K=2*c*c-1
    R=4*c*c-2*c-1
    assert 1+R*R+2*c*R-2-2*C(c)==8*c*(c-1)*K
    assert 2*c**4-1-C(c)==(c-1)*(2*c**3-2*c**2-2*c+1)
    assert 2*c*(K-2*K*K+1)==(4*c*c-1)*(c-C(c))
print('three polynomial identities: pass')
count=0
for H in range(7,208,2):
    m=(H-1)//2
    assert gcd(H,m)==1
    kept=set(range(1,H))
    for t in (m,m-1,m-2):
        assert sum((j+t)%H in kept for j in kept)==H-2
    inner=[j for j in range(H) if j not in (m,H-m)]
    assert len(inner)==H-2
    assert all((j+t)%H in kept for j in inner for t in (-m,m))
    for s in range(H-1):
        n=2*H-1+s
        L=H-2+2*len(kept)
        B=2*len(kept)+2*s
        assert (L>n and B>n)==(2<=s<=H-4)
        assert L+B==2*n+H-4
        count+=1
print('offset-count cases:',count)

