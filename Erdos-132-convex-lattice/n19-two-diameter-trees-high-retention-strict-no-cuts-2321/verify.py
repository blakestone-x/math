"""Strict n=19, two diameter trees, retained order >=9, no cuts.

Exact census and a fresh, fixed-site version of the 1490 chart.
The unmodified six-letter local statement of 1838 is an input.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import isqrt

assert __debug__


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
    return {(i, k), (j, l)}


def strings(pairs):
    return " ".join(str(i)+str(j) for i, j in sorted(pairs))


V = tuple(range(9))
GAPS = {edge(i, (i+1) % 9) for i in V}
CASES = {
    (7, 2, 0): ((4, 0, 5, 1, 6, 2, 7), (3, 8)),
    (6, 3, 0): ((0, 5, 1, 6, 2, 7), (3, 8, 4)),
    (6, 3, 1): ((0, 4, 1, 5, 2, 6), (7, 3, 8)),
    (5, 4, 0): ((0, 5, 1, 6, 2), (3, 7, 4, 8)),
    (5, 4, 1): ((0, 5, 1, 6, 2), (7, 3, 8, 4)),
}


def orders(P, Q, D):
    # All possible orders anchored at 0, not assuming any orientation.
    actual = set()
    for tail in permutations(V[1:]):
        w = (0,)+tail
        chords = [edge(w.index(i), w.index(j)) for i, j in D]
        if all(meet(a, b) for a, b in combinations(chords, 2)):
            actual.add(w)
    expected = set()
    for (p0,q0,label), (X,Y) in CASES.items():
        if (p0,q0) != (len(P),len(Q)):
            continue
        for p, q, rev in product((1, -1), repeat=3):
            ren = dict(zip(X+Y, P[::p]+Q[::q]))
            w = tuple(ren[i] for i in V[::rev])
            idx = w.index(0)
            expected.add(w[idx:]+w[:idx])
    assert actual == expected
    return len(actual)


def profiles():
    out = {}
    for case, (P, Q) in CASES.items():
        vec = case[:2]
        assert tuple(map(len, (P, Q))) == vec and sorted(P+Q) == list(V)
        D = path(P) | path(Q)
        n = orders(P, Q, D)
        M = {e for e in combinations(V, 2) if e not in D and
             all(meet(e, z) or diag(e, z) <= D for z in D)}
        assert len(M) == 9-sum(x >= 3 for x in vec)
        assert not GAPS & (D | M)
        if vec == (7, 2):
            assert strings(D) == "04 05 15 16 26 27 38"
            assert strings(M) == "03 06 14 17 25 28 37 48"
        seam = {edge(T[j-1], T[j+1]): T[j] for T in (P,Q)
                for j in range(1, len(T)-1)}
        assert len(seam) == 5 and seam.keys() <= GAPS

        # All cyclic and reversed readings BPKFQO with a possible lost mark.
        rules = {}
        for word in permutations(V, 6):
            if sum((word[(i+1)%6]-word[i]) % 9 for i in range(6)) not in (9,45):
                continue
            B, J, K, T, U, O = word  # J,T,U denote P,F,Q of 1838.
            if not {edge(B,T), edge(J,U), edge(K,O)} <= D:
                continue
            need = {edge(B,J), edge(J,K), edge(T,U)}
            lost = {edge(B,U), edge(J,T)} & M
            if need <= GAPS and lost:
                rules[frozenset(need), frozenset(lost)] = word
        print("paths", case, "anchored_orders", n, "marks", strings(M))
        print("1838_readings", len(rules),
              " ".join("".join(map(str, w)) for w in sorted(rules.values())))
        by_size = {}
        for j in range(10):
            data = []
            for gaps in combinations(sorted(GAPS), j):
                mask = set(gaps)
                lost = set().union(*(s for need, s in rules if need <= mask))
                pivots = {seam[g] for g in gaps if g in seam}
                data.append((mask, len(M-lost), pivots))
            by_size[j] = data
        out[case] = by_size
    return out


def budgets():
    # Larger retained path first. No omission of any possible excess.
    for R in range(9, 20):
        for t in range(2, R//2+1):
            vec = (R-t,t)
            d = sum(x >= 3 for x in vec)
            e = vec.count(3)
            for u in range(20-R):
                a = R+u
                for i in range(20-a):
                    b = 19-a-i
                    for j in range(min(b,R)+1):
                        if R-d+b+j < 20:
                            continue
                        assert 2*(i+u) <= 18-R-d
                        if i >= 4:
                            assert (vec,u,i,b,j) == ((7,2),0,4,6,6)
                            yield vec,u,i,b,j,0,0,0,0
                            continue
                        assert 2 <= b <= 10
                        for v in range(b+1):
                            q = b-v
                            if q > a or j-v > R-4:
                                continue
                            for k in range(1,b+1):
                                for eps in range(u+e+1):
                                    if eps+q+b-k+3*i+(i == 3) < 20:
                                        continue
                                    assert q >= R+1-2*i+k-e-(i == 3)
                                    assert 2*R+u+v+k-1 <= 17+i+e+(i == 3)
                                    yield vec,u,i,b,j,v,q,k,eps


def triple(row, pivots):
    vec,u,i,b,j,v,q,k,eps = row
    assert k == 2 and b <= 8 and (b == j or (not u and q == b))
    assert any({x,x+1,x+2} <= pivots for x in range(1,vec[0]-3))


def census():
    profiles9 = profiles()
    raw = Counter()
    seen = Counter()
    final = Counter()
    masks7 = []
    n1 = 0
    for row in budgets():
        vec,u,i,b,j,v,q,k,eps = row
        R = sum(vec)
        a = R+u
        raw[vec,u] += 1
        if k == 1 and (q == a or q+min(R,j+1) > a+2*max(0,b-7)):
            n1 += 1
            continue
        # The i=4 record uses only the mark and contact bounds.
        if R == 9 and not u:
            for case,(P,Q) in CASES.items():
                if case[:2] != vec:
                    continue
                for mask,mark_cap,pivots in profiles9[case][j]:
                    seen["tried"] += 1
                    if mark_cap < 20-b-j:
                        continue
                    seen["past_1838"] += 1
                    assert i <= 3
                    if eps == 1 and vec[1] == 3 and j-v >= 2:
                        pivots = pivots - {Q[1]}
                    if len(pivots) < j-v:
                        continue
                    seen["past_match"] += 1
                    if vec == (7,2):
                        assert 20-b-j == 8 and {(4,5),(5,6)} <= mask
                        masks7.append(strings(mask))
                    else:
                        assert vec == (5,4) and j-v == len(pivots) == 5
                        triple(row,{P.index(x) for x in pivots if x in P})
                    final[row] += 1
        else:
            # For general trees the pivot labels are path indices.
            p,t = vec
            possible = {(c,x) for c,T in enumerate((p,t))
                        for x in range(1,T-1)}
            assert len(possible) == R-4
            if not u and eps == 1 and t == 3 and j-v >= 2:
                possible.discard((1,1))
            for s in range(max(0,j-v),min(j,q,len(possible))+1):
                for pivots in combinations(sorted(possible),s):
                    triple(row,{x for c,x in pivots if c == 0})
                    final[row] += 1
    print("integer_rows", sum(raw.values()), "by_shape_u", sorted(raw.items()))
    print("one_path_rejected", n1)
    print("bare_nine", sorted(seen.items()))
    print("P7_edge_masks", sorted(masks7))
    print("survivors_shape_u_i_b_j_v_q_k_eps")
    for row,n in sorted(final.items()):
        print(row,n)
    assert len(masks7) == 4


def constants():
    # At D=28/25, cos(alpha+beta) < 7/10 < 1/sqrt(2).
    assert (1325-F(7,10)*1568)**2 < 159*327
    assert F(7,10)**2 < F(1,2)
    # w < 2 sigma/sqrt(3), and 2*(1+D)^2*m < sqrt(3).
    assert (14*F(3,25))**2 < 3
    assert (2*F(53,25)**2/7)**2 < 3
    assert F(25,28)**2 > F(3,4)
    print("constants_ok")


# Directed closed intervals in units of 2^-40; integers have unlimited size.
S = 1 << 40
O = (0, 0)
U = (S, S)


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def neg(x):
    return -x[1], -x[0]


def sub(x, y):
    return x[0]-y[1], x[1]-y[0]


def mul(x, y):
    a = x[0]*y[0], x[1]*y[0], x[0]*y[1], x[1]*y[1]
    return min(a)//S, -(-max(a)//S)


def half(x):
    return x[0]//2, -(-x[1]//2)


def sq(x):
    a, b = x
    return (0 if a <= 0 <= b else min(a*a, b*b)//S), -(-max(a*a, b*b)//S)


def rt(x):
    assert x[1] >= 0
    return isqrt(max(x[0], 0)*S), isqrt(x[1]*S)+1


def div(x, y):
    assert y[0] > 0
    return mul(x, (S*S//y[1], -(-S*S//y[0])))


def plus(A, B):
    return add(A[0], B[0]), add(A[1], B[1])


def minus(A, B):
    return sub(A[0], B[0]), sub(A[1], B[1])


def scale(A, x):
    return mul(A[0], x), mul(A[1], x)


def perp(A):
    return neg(A[1]), A[0]


def refl(A):
    return neg(A[0]), A[1]


def norm(A):
    return add(sq(A[0]), sq(A[1]))


def sep(A, B):
    return norm(minus(A, B))


def height(h):
    return rt(sub(U, sq(half(h))))


def cw(A, h):
    return minus(scale(A, sub(U, half(sq(h)))), scale(perp(A), mul(h, height(h))))


pairs = set("04 05 15 16 26 27 38 03 06 14 17 25 28 37 48".split())
low = [(i,j) for i,j in combinations(range(9), 2) if str(i)+str(j) not in pairs]
assert len(low) == 21
lo = S//65536


def test(h, g):
    # A,B,C here denote A',B',U in the note; r denotes the squared second level.
    A = half(h), height(h)
    B = minus(A, cw(A, g))
    C = plus(B, cw(minus(A, B), h))
    r = norm(C)
    if r[0] > S or 4*r[1] < 3*S:
        return 1
    r = max(r[0], 3*S//4), min(r[1], S)
    d = minus(C, refl(B))
    q = norm(d)
    if q[1] < lo or q[0] > r[1]:
        return 2
    q = max(q[0], lo), min(q[1], r[1])
    Z = plus(scale(plus(C, refl(B)), half(U)),
             scale(perp(d), rt(sub(div(r, q), half(half(U))))))
    xx = sq(Z[0])
    if not xx[0] <= S//4 <= xx[1]:
        return 3
    T = [refl(B), (O,O), B, Z, refl(C), refl(A), A, C, refl(Z)]
    Y = [sep(T[i], T[j]) for i,j in low]
    X = (O, sub(A[1], rt(sub(r, sq(A[0])))))
    Y.extend(sep(X, T[i]) for i in (0,1,2,3,4,7,8))
    W = plus(scale(plus(T[4], T[5]), half(U)),
             scale(perp(minus(T[4], T[5])), rt(sub(div(r, sq(h)), half(half(U))))))
    Y.extend(sep(W, T[i]) for i in (0,1,2,3,6,7,8))
    Y.append(sep(W, X))
    assert len(Y) == 36
    if any(a > r[1] or b < lo for a,b in Y):
        return 4
    right = -1
    k = 0
    for a,b in sorted(Y, key=lambda x:x[1]):
        if a > right:
            k += 1
            right = b
    if k >= 8:
        return 5
    return 0


def run():
    counts = Counter()

    def split(x):
        a,b = x
        m = (a+b)//2
        return (a,m), (m,b)

    def rec(h, g, d):
        j = test(h, g)
        if j or d == 18:
            counts[j] += 1
            assert j, (h,g)
        else:
            for x,y in product(split(h), split(g)):
                rec(x, y, d+1)

    rec((S//256, S), (S//256, S), 0)
    print("P7_edge", sorted(counts.items()))
    assert counts == {1:239, 3:3292, 4:859, 5:4263}


if __name__ == '__main__':
    constants()
    census()
    run()
