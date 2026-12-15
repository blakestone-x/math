"""Ordered cutoff certificate. Python 3.10+, exact integers and fractions."""
from functools import cache
from fractions import Fraction
from itertools import combinations_with_replacement, product

H = 19*10**23 + 100
A = 10_866_939_237_259_914_118_047
X = 762_499_536_049_318_910_019
PENALTY = [(24,10**14), (549,10**12), (1092,10**10),
           (790,10**8), (285,10**6)]
OLD = (3299655071434, 2701637488394773, 459404287615396401,
       28223477490602088164, 878933278762627182072)
CAPS = (1424217092018, 1368411546330184, 265120748078602919,
        18814789668216108444, 666659599137984665209)
DEPTH = {3:17, 4:19, 5:20}
RATIO = {3:207, 4:157, 5:131}


@cache
def subsets(mask):
    i = mask
    out = [i]
    while i:
        i = (i-1) & mask
        out.append(i)
    return tuple(out)


def joint(q,n,D,m=27):
    """Best penalized suffix over all nonincreasing active pair sets."""
    d = q-1 if q>1 else 9
    keep = [t for t in range(1,10) if not q<=t<=7]
    bit = [1 << keep.index(t) if t in keep else 0 for t in range(10)]
    top = (1<<len(keep))-1
    edges = [(i,h) for i in subsets(top) for h in subsets(i)]
    leaf = {edge:(D-n,D-n) for edge in edges}

    @cache
    def negative(j,i):
        # A digit in [q,7] was just appended. It is a fixed selector.
        size = i.bit_count()+8-q
        a,b = 1,1
        for _ in range(j):
            a,b = 10*a-b, size*a-b*bool(i & bit[d])
        return -n*a

    @cache
    def block(j,prev):
        # No earlier active pair match, no deleted digit yet.
        # Edge (i,h) carries (whole, arbitrary suffix) optima.
        if not j:
            return leaf
        cur = {edge:(0,0) for edge in edges}
        for t in range(10):
            if q<=t<=7:
                child = {(i,h):(negative(j-1,i),0) for i,h in edges}
            elif t==d and prev:
                old = block(j-1,bit[t])
                child = {}
                for i,h in edges:
                    if h & prev:
                        row = (0,0)
                    elif i & prev:
                        row = (old[i^prev,h][1],)*2
                    else:
                        row = old[i,h]
                    child[i,h] = row
            else:
                child = block(j-1,bit[t])
            nxt = {}
            for i,h in edges:
                # Whole left and right, or suffix starting in either.
                whole = cur[i,h][0]+child[h,h][0]
                suffix = child[i,h][1]
                for z in subsets(i^h):
                    a,b = cur[i,z|h]
                    c = child[z|h,h][0]
                    whole = max(whole,a+c)
                    suffix = max(suffix,b+c)
                nxt[i,h] = whole,suffix
            cur = nxt
        return cur

    if q==1:
        # A 99 already occurs in the fixed prefix. While this selector
        # survives all scores vanish, so its lifetime joins the blank prefix.
        top ^= bit[9]
    result = block(m,bit[9])[top,0][1]
    block.cache_clear()
    return result


def budgets():
    total = 0
    print("q n D optimum contribution cumulative former-cumulative")
    for q,(n,D) in enumerate(PENALTY,1):
        score = joint(q,n,D)
        part = (n*H+score)//D
        total += part
        print(q,n,D,score,part,total,OLD[q-1])
        assert total == CAPS[q-1] < OLD[q-1]


def ratios(b):
    # Check the continuation-ratio inequality of predecessors, pp. 5-6.
    # Integer endpoints are rounded out after scaling by 10**9.
    k = b+1
    S = 10**9
    tests = 0
    for a in range(10-k):
        for c in combinations_with_replacement(range(1,k+1),a):
            n1 = k+a+1
            g = 1+sum(x+a+1 for x in c)
            n2 = k*n1+g
            other = n1+sum(x*n1+g for x in c)
            lo,hi = S//k,-(-S//k)
            for _ in range(DEPTH[b]-2):
                tests += 1
                assert n2*S+other*hi <= RATIO[b]*(S+c.count(k)*lo)
                upper = 0
                for w in product((lo,hi),repeat=a):
                    den = k*S+lo+sum(i*x for i,x in zip(c,w))
                    upper = max(upper,-(-(S+sum(w))*S//den))
                lo,hi = S*S//(k*S+(1+sum(c))*hi),upper
    return tests


def threshold(b):
    R = RATIO[b]
    F,G = 1,0
    alpha = error = Fraction()
    for j in range(1,DEPTH[b]+1):
        F,G = 10*F-G,9*F-G
        if j>=2:
            add = Fraction(1,91) if j==2 else (1-alpha)/R
            error += (83-10*b)*F*add
            alpha += add
    cap = CAPS[b-1]
    residual = ((1-alpha)*cap+error)//alpha
    return residual,A-82-residual,max(0,X-65-residual)


def tests():
    print("b depth ratio cases residual a x")
    delta = 999*CAPS[1]+63000
    print("row loss",delta)
    for b in [3,4,5]:
        residual,a,x = threshold(b)
        print(b,DEPTH[b],RATIO[b],ratios(b),residual,a,x)
        print("  lower basis points",10000*a//A,10000*x//X)
        assert residual > delta
    assert threshold(3)[1] > threshold(4)[1] > threshold(5)[1]
    assert threshold(5)[1] == 6687031565236132721522
    assert threshold(4)[1] == 10714399421248752895186
    assert threshold(3)[1:] == (10863827579418500372830,759387878207905164819)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    budgets()
    tests()
