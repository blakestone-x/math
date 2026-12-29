"""Exact arithmetic diagnostic for Abel bound and harmonic identity.
Run with Python 3. No external dependencies. Not a proof of the hierarchy.
"""
from fractions import Fraction as F
from random import Random
rng = Random(91782)
checks = 0
for n in range(1, 80):
    for trial in range(50):
        e = [F(rng.randint(-23,23), rng.randint(1,13)) for _ in range(n)]
        epsilon = F(rng.randint(0,7), rng.randint(1,13))
        w = sorted((F(rng.randint(1,31), rng.randint(1,17)) for _ in range(n)),
                   reverse=(trial % 2 == 0))
        S = [F(0)]
        for x in e:
            S.append(S[-1] + x)
        # Uniform unweighted error control on every subinterval.
        C = max([F(0)] + [abs(S[j]-S[i])-epsilon*(j-i)
                            for i in range(n) for j in range(i+1,n+1)])
        weighted = sum((a*b for a,b in zip(w,e)), F(0))
        if w[0] >= w[-1]:
            abel = w[-1]*S[-1] + sum(((w[i]-w[i+1])*S[i+1]
                                     for i in range(n-1)), F(0))
        else:
            abel = w[0]*S[-1] + sum(((w[i+1]-w[i])*(S[-1]-S[i+1])
                                    for i in range(n-1)), F(0))
        assert weighted == abel
        assert abs(weighted) <= epsilon*sum(w,F(0)) + C*max(w)
        harmonic = sum((e[i]/(i+1) for i in range(n)), F(0))
        ordinary = S[-1]/n + sum((S[i]/(i*(i+1)) for i in range(1,n)), F(0))
        assert harmonic == ordinary
        checks += 1
assert checks == 3950
print(f"PASS {checks} exact monotone weighted Abel bounds and harmonic identities")
