"""Exact arithmetic checks for lower.md. Run with Python 3.11+, assertions on."""

from fractions import Fraction as F
from itertools import combinations_with_replacement, product


def six(h, m, a, b, reverse):
    u, w = min(h,a), min(h,b)
    r = F(u,w)
    e = r/16
    s = dict(H=F(0), A=1-e, B=1-2*e, C=F(1))
    offset = dict(H=F(0), A=e**2, B=-r*e**2, C=F(0))
    cap = dict(H=h, A=a, B=b, C=m)
    edges = {
        "HC": (m, F(m)), "HA": (u, u*(1-e)), "HB": (w, w*(1-2*e)),
        "AC": (1, u*(1-e)-u/(2+r)), "BC": (1, w*(1-2*e)+u/(2+r)),
        "BA": (1, -u/(2+r)),
    }
    order = ["BA", "BC", "HA", "HC", "HB", "AC"]
    if reverse:
        name = str.maketrans("HC","CH")
        s = {i.translate(name): 1-v for i,v in s.items()}
        offset = {i.translate(name): -v for i,v in offset.items()}
        cap = {i.translate(name): v for i,v in cap.items()}
        edges = {pair[::-1].translate(name): val for pair,val in edges.items()}
        order = [pair[::-1].translate(name) for pair in order]
    assert (cap["H"],cap["C"]) == ((m,h) if reverse else (h,m))
    assert s["H"] == offset["H"] == offset["C"] == 0 and s["C"] == 1
    assert min(s.values()) >= 0 and max(s.values()) <= 1
    J, Z = dict.fromkeys(s,F(0)), dict.fromkeys(s,F(0))
    center = {}
    for pair, (multiplicity,q) in edges.items():
        i,j = pair
        assert s[i] < s[j] and q
        assert 1 <= multiplicity <= min(cap[i],cap[j])
        y = (offset[i]-offset[j])/(s[j]-s[i])
        center[pair] = y
        J[i] += q
        J[j] -= q
        Z[i] += y*q
        Z[j] -= y*q
    assert sorted(center,key=center.get) == order and len(set(center.values())) == 6
    assert J["A"] == J["B"] == 0 and not any(Z.values())
    assert J["H"] == -J["C"] == m+u*(1-e)+w*(1-2*e)
    for i in "AB":
        assert center["H"+i] != center[i+"C"]


def assignment(h, m, a, b, independent):
    # Place the smaller lead at Y. Assign A and B to either side.
    # Enumerate XY, XA, XB, AY, BY and AB counts for each group placement.
    best = 0
    for left_a,left_b in product((False,True),repeat=2):
        for d in range(m+1):
            for A in range(min(a,(m if left_a else h)-d)+1):
                for B in range(min(b,(m if left_b else h)-d)+1):
                    if d+A*left_a+B*left_b > m:
                        continue
                    if d+A*(not left_a)+B*(not left_b) > h:
                        continue
                    # For fixed external counts all remaining AB capacity can be used.
                    AB = 0 if independent or left_a == left_b else min(a-A,b-B)
                    best = max(best,d+A+B+AB)
    if independent:
        predicted = max(d+min(h-d,x)+min(m-d,a+b-x)
                        for d in range(m+1) for x in (0,a,b,a+b))
    else:
        predicted = max(min(h+a,m+b),min(h,m+a+b))
    assert best == predicted
    return best


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    budgets = list(combinations_with_replacement(range(1,9),2))
    cases = [0,0,0]
    for (m,h),(a,b) in product(budgets, repeat=2):
        for reverse in (False,True):
            six(h,m,a,b,reverse)
        sep = m+min(h,a)+min(h,b)
        complete = assignment(h,m,a,b,False)
        uncoupled = assignment(h,m,a,b,True)
        assert uncoupled <= complete
        switch = min(h+a,m+b)
        assert max(sep,complete) == max(sep,switch)
        cases[0 if sep > switch else 1 if sep == switch else 2] += 1
    for values in [(10**6,1,1,10**10),(1,1,10**5,10**6),(999,997,1,997)]:
        for reverse in (False,True):
            six(*values,reverse)
    print("PASS  2598 signed six-band cases in both lead orientations")
    print("PASS  1296 complete and independent bipartite assignment comparisons")
    print("Separated wins, ties, simultaneous wins", *cases)
