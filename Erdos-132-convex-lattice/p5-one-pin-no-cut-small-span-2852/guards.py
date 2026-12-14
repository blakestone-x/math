"""Exact scalar gates for the original true-leaf pin bound used in 2852."""
from fractions import Fraction as Q

def sinlo(x):return x-x**3/6
def sinhi(x):return x-x**3/6+x**5/120
def coslo(x):return 1-x*x/2

assert 1-Q(7,144)>Q(97,100)**2
assert Q(7,72)/Q(197,50)<Q(1,40)
assert 1-Q(172,1000)/40>Q(995,1000)
assert sinlo(Q(223,1000))**2>Q(7,144)
assert Q(22,7)/12+Q(223,2000)<Q(374,1000)
assert Q(172,1000)/(2*Q(823,1000))<sinlo(Q(105,1000))
assert coslo(Q(374,1000))*coslo(Q(479,1000))/13>Q(63,1000)
assert sinhi(Q(479,1000))<Q(462,1000)
assert Q(823,1000)>2*Q(399,1000)
print("uniform small-span true-leaf case with other support not a diameter mate: exact")

for lo,hi,M,S,X,Y,A in (
 (Q(11,10),Q(28,25),124,184,21,72,844),
 (Q(28,25),Q(57,50),144,200,26,85,810),
 (Q(57,50),Q(29,25),165,216,32,100,775),
 (Q(29,25),Q(7,6),172,221,33,105,743),
):
    m,s,x,y,a=map(lambda z:Q(z,1000),(M,S,X,Y,A))
    L=Q(995,1000)-m
    assert Q(40,39)*(hi-1)<m and hi*(hi-1)/4<s*s
    assert m*s/lo<sinlo(x) and m/(2*L)<sinlo(y)
    assert (2-lo)/(2*lo)<sinlo(a/2)
    assert hi/2<coslo(a+x+y) and hi**2<1+L
print("four diameter-mate support angle bands and strict endpoint bounds: exact")
