"""Nineteen sites, two diameter trees, strict gap, no cuts,
a>=9, retained orders (4,4),(6,2),(5,3),(5,2).

1838's unmodified local result is an input to the gap reading.
The bare P5 plus a star case is already covered by 2264.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, permutations
import sys

assert __debug__
V = tuple(range(9))
SHAPES = ((4,4),(6,2),(5,3),(5,2))


def edge(i, j):
    return min(i, j), max(i, j)


def path(row):
    return {edge(i, j) for i, j in zip(row, row[1:])}


def meet(a, b):
    i, j = a
    k, l = b
    return bool(set(a) & set(b)) or i < k < j < l or k < i < l < j


def diag(a, b):
    i, j, k, l = sorted(a+b)
    return {(i,k), (j,l)}


def cyclic_readings():
    for w in combinations(V, 6):
        for v in (w, w[::-1]):
            for z in range(6):
                yield v[z:]+v[:z]


def budget():
    for vec in SHAPES:
        R = sum(vec)
        d = sum(x >= 3 for x in vec)
        e = vec.count(3)
        for u in range(9-R, 20-R):
            a = R+u
            for i in range(20-a):
                b = 19-a-i
                for j in range(min(b, R)+1):
                    if R-d+b+j < 20:
                        continue
                    assert 2*(u+i) <= 18-R-d and i <= 3 and 2 <= b <= 10
                    for v in range(b+1):
                        q = b-v
                        if q > a or j-v > R-4:
                            continue
                        for k in range(1, b+1):
                            for eps in range(u+e+1):
                                if eps+q+b-k+3*i+(i == 3) < 20:
                                    continue
                                yield vec,u,i,b,j,v,q,k,eps


def long_enough(k, b, q, S, a, vec):
    if k != 1:
        return True
    L = 7 if vec in ((4,4),(6,2)) else 5
    return q+S <= a+2*max(0,b-L) and not (q == a and b < 2*L)


def profiles(vec, add):
    p,t = vec
    R = p+t
    A = V[:p]
    B = V[p:R]
    edges = path(A) | path(B) | {edge(R+l,c) for l,c in enumerate(add)}
    assert len(edges) == 7
    disjoint = [(i,j,k,l) for (i,j),(k,l) in combinations(edges,2)
                if len({i,j,k,l}) == 4]
    for perm in permutations(V[1:]):
        order = (0,)+perm
        pos = tuple(order.index(z) for z in V)
        # Every disjoint diameter pair must alternate.
        if not all(((pos[k]-pos[i])%9 < (pos[j]-pos[i])%9) !=
                   ((pos[l]-pos[i])%9 < (pos[j]-pos[i])%9)
                   for i,j,k,l in disjoint):
            continue
        D = {edge(pos[i],pos[j]) for i,j in edges}
        assert all(meet(a,b) for a,b in combinations(D,2))
        fan = {v:tuple((v+l)%9 for l in range(1,9)
                       if edge(v,(v+l)%9) in D) for v in V}
        omitted = {x for row in fan.values() for x in row[1:-1]}
        if omitted != set(pos[R:]):
            continue
        # Extra labels explicitly denote the actual intermediate mates.
        P, Q = pos[:p], pos[p:R]
        W = tuple(x for x in V if x not in omitted)
        gaps = path(W+(W[0],))
        M = {g for g in combinations(V,2) if g not in D and
             all(meet(g,z) or diag(g,z) <= D for z in D)}
        assert len(M) <= R-sum(x >= 3 for x in vec)
        assert not gaps & (D | M)
        seam = {edge(row[0],row[-1]):u for u,row in fan.items()
                if len(row) >= 2}
        assert len(seam) == R-4 and seam.keys() <= gaps
        short = {edge(x,y) for row in fan.values()
                 for x,y in zip(row,row[1:])
                 if len(fan[x]) == len(fan[y]) == 1}
        assert len(short & seam.keys()) <= 1
        rules = {}
        for w in cyclic_readings():
            U,J,K,T,H,O = w  # B P K F Q O respectively
            if not {edge(U,T),edge(J,H),edge(K,O)} <= D:
                continue
            need = {edge(U,J),edge(J,K),edge(T,H)}
            lost = {edge(U,H),edge(J,T)} & M
            if need <= gaps and lost:
                rules[frozenset(need),frozenset(lost)] = w
        if "--readings" in sys.argv:
            print("template",vec,"add",add,"order",order,"marks",sorted(M))
            for (need,lost),w in sorted(rules.items(), key=lambda pair:pair[1]):
                print("BPKFQO","".join(map(str,w)),sorted(need),sorted(lost))
        yield P,Q,gaps,M,seam,short,rules


@lru_cache(None)
def templates(vec, u):
    p,t = vec
    choices = tuple(range(1,p-1))+tuple(range(p+1,p+t-1))
    rows = []
    for add in combinations_with_replacement(choices, u):
        if p == 5 and not any(x < p for x in add):
            continue  # already 2264
        sub = list(profiles(vec,add))
        assert sub
        rows.extend((add,)+row for row in sub)
    return rows


def census():
    counts = Counter()
    rem = Counter()
    final = Counter()
    ledger = Counter()
    which = set()
    for record in budget():
        vec,u,i,b,j,v,q,k,eps = record
        R = sum(vec)
        a = R+u
        counts["integer"] += 1
        if not long_enough(k,b,q,min(R,j+1),a,vec):
            continue
        counts["past_path"] += 1
        rem[vec,u] += 1
        assert a == 9
        samples = templates(vec,u)
        which.add((vec,u))
        for add,P,Q,gaps,M,seam,short,rules in samples:
            if eps > len(short):
                continue
            for subset in combinations(sorted(gaps), j):
                mask = set(subset)
                counts["masks"] += 1
                lost = set().union(*(s for need,s in rules if need <= mask))
                if len(M-lost) < 20-b-j:
                    continue
                counts["past_1838"] += 1
                candidates = mask & seam.keys()
                if eps == len(short) and j-v >= 2:
                    candidates -= short
                if len(candidates) < j-v:
                    continue
                counts["past_pivots"] += 1
                W = set().union(*mask)
                if not long_enough(k,b,q,len(W),a,vec):
                    ledger[vec,k,b,j,q,len(W)] += 1
                    continue
                counts["past_support"] += 1
                pivots = {seam[g] for g in candidates}
                assert k == 1 and vec[0] == 5 and b <= 10
                assert j-v == len(pivots) and set(P[1:4]) <= pivots
                assert 2 not in add  # middle pivot has no omitted mate
                final[record,add] += 1
    for vec,u in sorted(which):
        S = templates(vec,u)
        print("shape", vec, "orders", len(S), "rules",sum(len(a[-1]) for a in S))
    print("counts", sorted(counts.items()))
    print("past_path_by_shape_u", sorted(rem.items()))
    print("last_support_rejections_shape_k_b_j_q_S", sorted(ledger.items()))
    print("triple_records_shape_u_i_b_j_v_q_k_eps_add")
    for key,n in sorted(final.items()):
        print(key,n)
    assert sum(len(templates(*key)) for key in which) == 108
    assert counts == dict(integer=58, past_path=38, masks=14540,
                          past_1838=2584, past_pivots=160, past_support=112)
    assert sum(final.values()) == 112


def constants():
    assert F(4,3) < F(116,100)**2
    assert (10*F(16,100))**2 < 3
    assert 4*F(216,100)**2*F(16,100) < 3
    assert (1325-F(7,10)*1568)**2 < 159*327
    assert F(7,10)**2 < F(1,2)
    assert (14*F(3,25))**2 < 3
    print("constants_ok")


if __name__ == "__main__":
    constants()
    census()
