"""Voltage pulse class. All estimates below are rational and outward."""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Enable assertions")


def exp_bounds(x):
    assert 0 <= x <= 5
    total = term = Q(1)
    for n in range(1,41):
        term = term*x/n
        total += term
    # All successive ratios starting at term 41 are less than 1/2.
    return total, total+2*term*x/41


def decay_lo(x):
    return 1/exp_bounds(x)[1]


def decay_hi(x):
    return 1/exp_bounds(x)[0]


def report(label,x):
    a = x*10**10
    lo = a.numerator//a.denominator
    print(label,lo,lo+1,'in units of 1e-10')


minimum = Q(84,100)
p = Q(26,10)
r = Q(8,10)
assert 2*minimum**4 < 1
D = sum(minimum**(-j) for j in range(4))/4
assert p*p>2*p+D and r*r+r>D
start = Q(1,4)
inc = minimum*decay_lo(p*start)/(2*(p+r)) * (
       decay_lo((p+2)*start)-decay_hi(p+2))/(p+2)
assert inc>Q(429,100000)
report('lower bound on confined rise at u=-1/4',inc)

for time,ceiling in [(3,772),(5,491),(8,116)]:
    lag = Q(time-1,2)
    sinh_lower = (exp_bounds(lag)[0]-decay_hi(lag))/2
    z = 1+sinh_lower*(decay_lo(Q(1,2))-decay_hi(Q(2)))/4
    assert z**-2 < Q(ceiling,1000)
    report('upper bound on causal temperature at u='+str(time),z**-2)
