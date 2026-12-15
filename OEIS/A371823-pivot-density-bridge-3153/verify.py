"""Exact, non-asymptotic diagnostics for 3153. Python 3.9+, assertions on."""
from itertools import permutations, combinations
from collections import Counter, defaultdict


def bits(v):
    return bin(v).count("1")


def ranks(x, i):
    return bits(x & ((1 << i) - 1))


def sites(x, n):
    return [i for i in range(n) if x >> i & 1]


def witnesses(p):
    n = len(p)
    out = defaultdict(list)
    for x in range(1 << n):
        vals = [p[i] for i in sites(x, n)]
        t = tuple(sum(v < w for v in vals) for w in vals)
        out[t].append(x)
    return out


def test_guards(p, x, y, z, fam, ambiguous, count):
    # All subsets S0 are allowed; B here is a toy list size, not 2L.
    n = len(p)
    up = sorted(range(n), key=p.__getitem__)
    def gaps(i):
        return {i, i + 1}
    def hits(k, pool):
        return any(k >> j & 1 for j in pool)
    selected = sites(x, n)
    b = min(abs(i-j)+abs(p[i]-p[j]) for i, j in combinations(range(n), 2))
    for B in (1, 2):
        low = up[max(0,p[z]-B):p[z]]
        missed = len(low) == B and not hits(x, low)
        issue = any(gaps(i) & ambiguous for i in low + [z])
        assert missed or issue
        for s0 in range(1 << n):
            if not hits(s0, low + [z]):
                count['ordinary'] += 1
                continue
            count['exceptional'] += 1
            S = set(sites(s0, n)) | {z}
            F = set()
            for i in S:
                F ^= gaps(i)
            lists = []
            for i in S:
                for sign in (-1, 1):
                    vals = [j for j in up if j not in S and (p[j]-p[i])*sign>0]
                    if sign < 0:
                        vals.reverse()
                    lists.append(vals[:B])
            V = S | {u for col in lists for u in col}
            if any(len(col)==B and not hits(x, col) for col in lists):
                count['missed_list'] += 1
                continue
            if ambiguous & (F | set().union(*(gaps(i) for i in V - S))):
                count['ambiguous'] += 1
                continue
            # For every other witness reconstruct the map on the known region.
            for alt in fam:
                if alt == x:
                    continue
                conv = dict(zip(selected, sites(alt, n)))
                partial = {i:conv[i] if i in S else i for i in selected}
                assert any(i != j for i,j in partial.items())
                assert all(partial[i] in S for i in selected if i in S)
                for i in set(range(n)) - V:
                    partial[i] = i
                assert len(partial) == len(set(partial.values()))
                assert 2*(n-len(partial)) >= b
                for i,j in combinations(sorted(partial), 2):
                    assert partial[i] < partial[j]
                    assert (p[i]<p[j]) == (p[partial[i]]<p[partial[j]])
                count['maps'] += 1
                if len(V) < n:
                    count['proper'] += 1
                if any(i not in V and not x>>i&1 for i in range(n)):
                    count['added'] += 1


def test(p, count):
    n = len(p)
    U = 1 << n
    fs = witnesses(p)
    f = [0]*U
    for fam in fs.values():
        if len(fam)==1:
            f[fam[0]] = 1
    uniq = sum(f)
    W = P = Q = 0
    J = [0]*n   # raw influence counts (twice the edge counts)
    for fam in fs.values():
        if len(fam)==1:
            continue
        rr = [len({ranks(x,i) for x in fam}) for i in range(n+1)]
        ambiguous = {i for i,r in enumerate(rr) if r>1}
        assert ambiguous
        W += sum(rr)-(n+1)
        for z in range(n):
            q = 0
            for x in fam:
                y = x ^ (1 << z)
                if not f[y]:
                    continue
                J[z] += 2
                if y > x:
                    P += 1
                else:
                    q += 1
                if n <= 5:
                    test_guards(p, x, y, z, fam, ambiguous, count)
            Q += q
            assert q <= rr[z+1]
            assert q <= 2*(rr[z+1]+rr[z]-2)
    assert len(fs) - uniq <= W and Q <= 4*W
    assert P-Q == sum((2*bits(x)-n)*v for x,v in enumerate(f))
    assert J == [sum(f[x] != f[x^(1<<z)] for x in range(U)) for z in range(n)]
    assert sum(J) == 2*(P+Q)

    # Integer Walsh-Hadamard transform, no divisions.
    a = f[:]
    for z in range(n):
        for x in range(U):
            y = x ^ (1 << z)
            if x < y:
                a[x], a[y] = a[x]+a[y], a[x]-a[y]
    assert a[0]==uniq and sum(x*x for x in a)==U*uniq
    for z in range(n):
        raw = J[z]
        ss = [s for s in range(U) if s>>z&1]
        assert 4*sum(a[s]**2 for s in ss) == raw*U
        left = 4*sum(3**(n-bits(s))*a[s]**2 for s in ss)
        assert left**2 <= 3**(2*(n-1))*raw**3*U
        count['Fourier'] += 1

    # (11) for every exceptional subset and cutoff, with the square root
    # removed only for a positive residual. Include empty ordinary subsets.
    for mask in range(U):
        exc = sum(J[z] for z in sites(mask,n))
        top = max((J[z] for z in sites(mask^(U-1),n)), default=0)
        for h in range(1,n+1):
            left = (h+1)*(4*uniq*(U-uniq)-exc*U)-sum(J)*U
            right = (h+1)*3**(h-1)*sum(J)
            assert left <= 0 or left**2 <= right**2*top*U
            count['splits'] += 1

    count.update(hosts=1, masks=U, P=P, Q=Q, W=W)


if __name__ == "__main__":
    assert __debug__
    total = Counter()
    for n in range(1, 7):
        c = Counter()
        for p in permutations(range(n)):
            test(p,c)
        print(n, ' '.join(f"{k}={c[k]}" for k in sorted(c)))
        total.update(c)
    assert all(total[k] for k in ('maps','proper','added','missed_list',
                                    'ambiguous','ordinary','P','Q'))
    print("OK", ' '.join(f"{k}={total[k]}" for k in sorted(total)))
