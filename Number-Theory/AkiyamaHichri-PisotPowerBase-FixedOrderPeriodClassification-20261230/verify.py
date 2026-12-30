"""Exact illustration, not the proof of divergent periods. Python 3 only."""
from math import isqrt

# beta=(3+sqrt(17))/2, beta^2=3*beta+2; state a+b*beta.
def floor_pair(a, b):
    r = isqrt(17*b*b)
    # sqrt(17)*b is irrational unless b=0.
    return (2*a + 3*b + (r if b >= 0 else -r-1)) // 2

expected = [(1,1),(0,2),(0,10),(1,3),(0,69),(1,20),(0,40),
            (1,66),(0,530),(1,2622)]
u,v=1,0
print("n u_n v_n minimal_preperiod minimal_period")
for n in range(1,11):
    if n>1:
        u,v=3*u+v,2*u
    a,b=-3,1
    seen={}
    while (a,b) not in seen:
        assert floor_pair(a,b)==0
        seen[a,b]=len(seen)
        c,d=a*v+2*b*u,a*u+b*v+3*b*u
        a,b=c-floor_pair(c,d),d
        if len(seen)>10000:
            raise AssertionError("unexpectedly long orbit")
    r,l=seen[a,b],len(seen)-seen[a,b]
    assert (r,l)==expected[n-1]
    print(n,u,v,r,l)
print("PASS: ten exact greedy cycles")
