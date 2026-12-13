"""Exact local algebra and cyclic-index diagnostics, not a polygon search."""
from fractions import Fraction as F
from itertools import combinations, product


def add(z, w):
    return z[0]+w[0], z[1]+w[1]


def conj(z):
    return z[0], -z[1]


def mul(z, w):
    return z[0]*w[0]-z[1]*w[1], z[0]*w[1]+z[1]*w[0]


def neg(z):
    return -z[0], -z[1]


def div(z, w):
    return tuple(t/mul(w, conj(w))[0] for t in mul(z, conj(w)))


one = (F(1), F(0))
def rot(t):  # t = tan(angle/2)
    return div((1, t), (1, -t))


def C(t, u):
    return div(add(one, neg(rot(t))), add(one, neg(mul(rot(t), rot(u)))))


incl = miss = 0
ts = [F(k, 20) for k in range(1, 12)]
assert 3 * max(ts)**2 < 1
cs = {(t,u): C(t,u) for t,u in product(ts, repeat=2)}
for a, b, ga, gb in product(ts, repeat=4):
    if not ((ga==b and gb==a) or (ga<b and gb<a)):
        continue
    # Only the inequalities on the virtual partners are needed here.
    A, B = cs[a,ga], cs[b,gb]
    W = add(A, neg(cs[gb,b]))
    assert W == add(add(A,conj(B)),neg(one))
    E = neg(conj(rot(b)))
    assert W == add(E,add(neg(mul(B,E)),A))
    assert 2*A[0]-1 == (a-ga)/(a+ga)
    if ga==b:
        assert W == (0,0)
        incl += 1
    else:
        assert mul((1,b), W)[1] > 0 > mul((1,-a),W)[1]
        miss += 1

def gaps(t, h):
    return [y-x for x,y in zip(t, t[1:]+(t[0]+h,))]


words = valid = triples = 0
for h in range(5,16,2):
    m = h//2
    seen = 0
    for k in range(1,h):
        for T in combinations(range(h),k):
            words += 1
            g = gaps(T,h)
            assert sum(g)==h
            ob = [i for i,e in enumerate(g) if e%2]
            assert len(ob)%2 == 1
            # Direct circular test: do the step-m powers surround zero?
            Q = tuple(sorted(m*i%h for i in T))
            ok = max(gaps(Q,h)) <= m
            assert ok == (len(ob)>=3)
            if ok:
                valid += 1
                I = tuple(T[i] for i in ob[:3])
                assert all(x%2 for x in gaps(I,h))
                assert max(gaps(tuple(sorted(m*i%h for i in I)),h))<=m
                if k==3:
                    seen += 1
    assert seen == h*(h*h-1)//24
    triples += seen
print("local: nonmissing",incl,"strict-missing",miss)
print("words",words,"surrounding",valid,"surrounding-triples",triples)
print("PASS")
