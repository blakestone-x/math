"""Independent rational interval cover and cyclic gap guards; no trigonometric floats.
The count tests on finite cyclic orders do not replace the all-orders proof."""
from fractions import Fraction as Q
from math import isqrt

scale = 10**10
def lo(x):
    return Q(isqrt(scale**2*x.numerator // x.denominator), scale)
def hi(x):
    return lo(x) + Q(1,scale)

# Uniform endpoint x=4/13. Prove (4) over 3,400 consecutive boxes by
# monotone enclosures, independently of the author's convexity calculation.
x = Q(4,13)
c = hi(Q(3,4))
h = hi(1+c*x)
k = hi(1+c*x-x*x/16)
assert Q(3,2)/h-x*x/8 > Q(33,25)
gaps = []
for i in range(6600,10000):
    a,b = Q(i,5000),Q(i+1,5000)
    rhs = min(a/h, lo(a*a-Q(3,4)))
    lhs = b*k - lo(1-b*b*x*x/4)/2
    gaps.append(rhs-lhs)
assert min(gaps)>Q(1,1000)
print('closed d-intervals:',len(gaps),'all lower margins > 1/1000')
r = Q(13,4)
assert min(Q(1,4)/(r+c)**2,Q(1,16)/r/(r+c)) > (Q(22,7)/46)**2
print('46 directions: PASS')
narc=0
for N in range(4,21):
    for i in range(N):
        for s in range(3,N):
            arc = [(i+j)%N for j in range(s+1)]
            assert len(set(arc))==len(arc)
            left,right = arc[:3],arc[1:4]
            assert left != arc and right != arc
            assert left[-2:]==right[:2]
            assert left[1]==right[0] and right[1]==left[2]
            narc+=1
print('overlapping proper subarcs (N=4..20):',narc)
