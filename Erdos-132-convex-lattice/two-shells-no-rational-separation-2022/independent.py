"""Second 2022 certificate: direct signed half-angle Laurent equations.
All nonlinear tests are in q=exp(i theta/2), with no cosine recurrence
or symbolic package. Integer pseudo-remainders give Q[q]-gcd up to scale.
"""
from itertools import permutations
from collections import Counter
from math import gcd

def plus(*args):
    p = Counter()
    for a in args: p.update(a)
    return {i:k for i,k in p.items() if k}
def mul(a,b):
    p = Counter()
    for j,c in a.items():
        for k,d in b.items(): p[j+k]+=c*d
    return {i:k for i,k in p.items() if k}
def neg(a): return {i:-k for i,k in a.items()}
def chord(j): return {0:2, 2*j:-1, -2*j:-1}
def primitive(a):
    if not a: return {}
    h=gcd(*a.values())
    if a[max(a)]<0: h=-h
    return {i-min(a):k//h for i,k in a.items()}
def common(a,b):
    a,b=primitive(a),primitive(b)
    while b:
        if max(a)<max(b): a,b=b,a
        while a and max(a)>=max(b):
            s=max(a)-max(b)
            a=primitive(plus(mul({0:b[max(b)]},a),mul({s:-a[max(a)]},b)))
        a,b=b,a
    return a

def exhaust():
    q30={30:1,0:-1}
    for m in range(2,5):
        tally=Counter()
        for i,j in permutations(range(1,m+1),2):
            for l in range(2,m+1):
                for s in (-1,1):
                    # Effective signed t, absorbing cos(eta) and sign of sine ratio
                    t={2*(l-1-2*u):s for u in range(l)}
                    t2=mul(t,t)
                    def mixed(a,k):
                        return plus({0:1},t2,neg(mul(t,{a:1,-a:1})),neg(chord(k)))
                    h=common(mixed(1,i),mixed(3,j))
                    for r in range(2,m):
                        v={0:1}
                        for k in range(1,m+1):
                            v=mul(v,plus(mul(t2,chord(r)),neg(chord(k))))
                        h=common(h,v)
                    assert h
                    # q and nonzero scalars are units of the Laurent ring.
                    # Every remaining root must be a 30th root of unity.
                    g=common(h,mul(q30,q30))
                    assert g==h
                    tally[max(h)]+=1
        assert sum(tally.values())==2*m*(m-1)**2
        print('m',m,'signed choices',sum(tally.values()),'degree histogram',sorted(tally.items()))
exhaust()
