#!/usr/bin/env python3
"""Integer-only proof of the one-variable calibration bound in theorem.md.
Run: python3 check.py. Python >=3.9; optimization (-O) is not needed.
"""
from math import isqrt, lcm

N = 1000
S = 10**8
nodes = [(0,0), (245,120), (275,70), (300,40),
         (325,16), (350,0), (500,0)]
# Coordinates in thousandths.  Store q(x/N) as q[x]/(N*K).
K = lcm(*(j-i for (i,_),(j,_) in zip(nodes, nodes[1:])))
q = [0]*(N+1)
for (i,u),(j,v) in zip(nodes, nodes[1:]):
    for x in range(i,j+1):
        q[x] = u*K + (v-u)*(x-i)*(K//(j-i))
        q[N-x] = -q[x]
assert max(map(abs,q)) == 120*K
assert all(q[N-x] == -q[x] for x in range(N+1))

def bound(b, t):
    """Lower bound, scaled by S, for .63*lambda(b/N)
    plus twice the integral of D_lambda from 0 to t/N, t<=b.
    """
    f = N*K + min(0, q[b])          # lambda = f/(K*b)
    den = b*K*N
    R = den**2
    assert f >= K*b
    first = (63*f*S)//(100*K*b)
    trap = 0
    for x in range(t+1):
        u = x*f                    # lambda*(x/N) = u/den
        v = u-b*q[x]               # lambda*(x/N)-q(x/N) = v/den
        assert 0 <= u <= den and 0 <= v <= den
        a = isqrt((R-v*v)*S*S)//den
        c = isqrt((4*R-u*u)*S*S)//den - S
        z = min(a,c)
        trap += z if x in (0,t) else 2*z
    return first + trap//N

cases = [(bound(t+k,t), t, k) for t in range(300,N) for k in (0,1)]
val,t,k = min(cases)
assert val > 2*S + S//5000
print("Width intervals:",N-300,"endpoint checks:",len(cases))
print("Minimum certified lower bound:",str(val)+"/"+str(S))
print("At interval",t,"to",t+1,"thousandths; lambda endpoint",t+k)
print("PASS: every lower bound is greater than 2 + 1/5000.")
