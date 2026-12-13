"""2292: necessary one-cut incidence masks and P4+P4 flanks.
Python 3.10+; assertions required. No geometric sampling.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import factorial

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def guards():
    def lowcos(x):
        return sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(6))

    def atan_sum(x, n):
        return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))

    pi_hi = 16*atan_sum(Q(1, 5), 7)-4*atan_sum(Q(1, 239), 2)
    assert pi_hi < Q('3.141593')
    sqrt2, sqrt3, sqrt6 = map(Q, ('1.41421', '1.73205', '2.44948'))
    assert sqrt2**2 < 2 and sqrt3**2 < 3 and sqrt6**2 < 6
    for D, tau, gamma, eta, mult, w in [
        ('1.172', '.38547', '.80395', '0', 4, '.195'),
        ('1.136', '.347752', '.719064', '0', 2*sqrt6, '.155'),
        ('1.107', '.31216', '.64097', '0', 6, '.122'),
        ('1.114', '.32127', '.66080', '.45635', 2*sqrt2, '.130'),
    ]:
        D, tau, gamma, eta, w = map(Q, (D, tau, gamma, eta, w))
        assert lowcos(tau) > (1+1/D)/2
        assert lowcos(gamma) > (3-D*D)/(2*D)
        assert lowcos(eta) > 1/D
        assert mult*tau+2*(gamma+eta) > pi_hi
        assert D*D-1 < w*(sqrt3+w)
    assert 7*2*Q('.136') < sqrt3*Q('1.136')
    assert 8*2*Q('.114') < sqrt3*Q('1.114')
    assert Q('1.172')+2*Q('.195') < sqrt3
    assert Q('1.16')**2+2*Q('1.16')*lowcos(Q('.70')) > 3
    assert 3*pi_hi/14 < Q('.70')
    assert Q('.619')+1+Q('.155')/Q('.97')-Q('.155') < sqrt3
    assert Q('1.107')/Q('.107')*(1-Q('.619')**2/4) > 9
    assert 1/(4*(1+sqrt3/2)**2) < Q('.072')
    assert Q('.928')/Q('1.072') > Q('.86') > 1/sqrt3
    print('Scalar margins: pass')


A = '12345678'


def E(a, b):
    return ''.join(sorted((a, b)))


def subs(s):
    for a in range(len(s)+1):
        yield from map(frozenset, combinations(sorted(s), a))


def shapes():
    # A single long tree: canonicalize under reversal and exchanging rows.
    for z in product('XY', repeat=6):
        w = ''.join(z)
        if sum(x == y for x, y in zip(w, w[1:])) > 2:
            continue
        h = w.translate(str.maketrans('XY', 'YX'))
        if w == min(w, w[::-1], h, h[::-1]):
            yield w
    # Two components, longer word first; first single jump is X.
    # The original P6+P2 shape is outside this theorem.
    for a, b in [(4, 0), (3, 1), (2, 2)]:
        for z in product('XY', repeat=a+b):
            u, v = ''.join(z[:a]), ''.join(z[a:])
            if u[0] != 'X':
                continue
            if sum(x == y for x, y in zip(u, u[1:])) != (a == 4):
                continue
            if len(v) == 2 and v[0] == v[1]:
                continue
            yield u+'B'+v


def graph(word):
    n = 1+word.count('X')+word.count('B')
    X, Y = A[:n], A[n:]
    x = y = 0
    D = {E(X[0], Y[0])}
    pivots = []
    for t in word:
        if t == 'X':
            pivots.append(Y[y])
        if t == 'Y':
            pivots.append(X[x])
        x += t != 'Y'
        y += t != 'X'
        D.add(E(X[x], Y[y]))
    mate = {x: set() for x in A}
    for x, y in D:
        mate[x].add(y)
        mate[y].add(x)
    inner = {q for x in A for q in sorted(mate[x])[1:-1]}
    assert all(len(mate[u]) == 1 for u in inner)
    rows = [''.join(z for z in row if z not in inner) for row in (X, Y)]

    # A cross-row mark and any disjoint, noncrossing diameter force
    # both diagonals to be diameters.
    def available(x, y):
        for edge in D:
            if x in edge or y in edge:
                continue
            a, b, c, d = sorted([x, y, *edge])
            diagonals = {E(a, c), E(b, d)}
            if E(x, y) not in diagonals and not diagonals <= D:
                return False
        return True

    M = {E(x, y) for x in X for y in Y if E(x, y) not in D and available(x, y)}
    J = {E(x, y) for row in rows for x, y in zip(row, row[1:])}
    T = [E(X[0], Y[-1]), E(X[-1], Y[0])]
    assert all(x not in inner for z in T for x in z)
    assert not M & D and not J & (D | M | set(T)) and not D & set(T)
    P = {z: next(iter(mate[z[0]] & mate[z[1]]))
         for z in J if mate[z[0]] & mate[z[1]]}
    assert set(P.values()) == set(pivots)
    assert len(P) == len(set(pivots))
    return X, Y, D, M, J, T, mate, inner, P, ''.join(dict.fromkeys(pivots))


def implications(D, M, J, T):
    tests = []
    for six in combinations(A, 6):
        for d in (six, six[::-1]):
            for a in range(6):
                b, p, k, f, q, o = d[a:]+d[:a]
                if {E(b, f), E(p, q), E(k, o)} <= D:
                    req = {E(b, p), E(p, k), E(f, q)}
                    ban = {E(b, q), E(p, f)} & M
                    if req <= J | set(T) and len(req & set(T)) <= 1 and ban:
                        tests.append((req, ban))
    return tests


def ledger(word):
    X, Y, D, M, J, T, mate, inner, P, piv = graph(word)
    tests = implications(D, M, J, T)
    before = 0
    after = Counter()
    cases = set()
    for marks in subs(M):
        for doubles in subs(J):
            for arms in range(16):
                f = 4-arms.bit_count()
                cut_pairs = {z for t, z in enumerate(T) if (arms >> (2*t)) & 3 == 3}
                lim = min(len(marks)+len(doubles)-6-f, 9-len(doubles))
                if lim < 0:
                    continue
                before += lim+1
                actual = doubles | cut_pairs
                if any(req <= actual and not req & marks and ban & marks
                       for req, ban in tests):
                    continue
                S = {P[x] for x in doubles if x in P}
                selection = ''.join('1' if x in S else '0' for x in piv)
                ordinary = len(doubles-P.keys())
                for i in range(lim+1):
                    after[i] += 1
                    assert i <= 2
                    if not S:
                        assert word in ('XYBXY', 'XYBYX')
                        assert i == 0 and marks == M and doubles == {'23', '67'} and f == 0
                        cases.add('no seam')
                    if 'B' not in word:
                        if len(inner) == 2 and i:
                            assert i == 1 and selection == '1111'
                            cases.add('r6 four')
                        if len(inner) == 1 and i == 1:
                            leaf_pair = any(len(mate[x]) == 1 and mate[x] == mate[y]
                                            for x, y in combinations(A, 2))
                            if leaf_pair:
                                assert word == 'XXYXYX' and piv == '63748' and f == 0
                                assert selection in {'11011','11101','10101','11001','11010'}
                                if selection == '11001':
                                    assert not M-marks
                                cases.add('r7 sibling '+selection)
                        if i == 2:
                            assert f == 0
                            if inner:
                                assert word == 'XYXYYX' and piv == '52638'
                                assert selection == '10111' and not M-marks
                                cases.add('r7 split')
                            else:
                                assert word == 'XYXYXY' and piv == '526374'
                                if M-marks:
                                    assert (selection, tuple(M-marks)) in [
                                        ('101011',('38',)), ('101101',('27',)),
                                        ('110101',('16',))]
                                else:
                                    assert selection in {'101010','101001','100101','010101'}
                                cases.add('r8 '+selection)
                    else:
                        if i == 1 and ordinary == 0:
                            assert word in ('XYYXB','XYXBX','XYXBY')
                            if word != 'XYYXB':
                                assert selection == '1011'
                            cases.add('no ordinary')
                        if i == 2:
                            assert word in ('XYYXB','XYXBX','XYXBY') and ordinary == 1
                            if word != 'XYYXB':
                                assert selection == '1011'
                            cases.add('i2 one ordinary')
    assert after[0] > 0
    print(word, before, [after[k] for k in range(3)], '; '.join(sorted(cases)) or '-')
    return before, sum(after.values())


guards()
print('word, raw, surviving [i0,i1,i2], exceptional rows')
rows = [ledger(w) for w in shapes()]
print('shapes, raw, surviving:', len(rows), sum(a for a,b in rows), sum(b for a,b in rows))


def pair(x,y):
    return tuple(sorted((x,y)))


# One bit for each vector of single populations truncated at two.
codes = [v for v in product(range(3), repeat=8)
         if sum(v)==7 or (sum(v)<7 and 2 in v)]
allmask = (1 << len(codes))-1
singles = [z+t for z in A for t in '-+']
act = {z+t: sum(1 << k for k,v in enumerate(codes) if v[A.index(z)] >= n)
       for z in A for n,t in enumerate('-+', start=1)}


def screen(word):
    X, Y, D, M, gaps, T, mate, inner, Piv, piv = graph(word)
    H = list(X+'x'+Y+'y')
    arms = [(v,q) for q,L in zip('xy',T) for v in L]
    cuts = ['xy']
    J = {'23','67'}
    ctrl = {k:{v} for k,v in Piv.items()} | {'23': {'6','7'}, '67': {'2','3'}}
    assert set(ctrl)==gaps and not inner
    actual = allmask
    hi = {v: set() for v in H}
    for x, y in sorted(D)+sorted(M)+arms+cuts:
        hi[x].add(y)
        hi[y].add(x)
    N = {v: H[(j+1) % len(H)] for j, v in enumerate(H)}
    P = {x: y for y, x in N.items()}
    order, flank = {}, {}
    for j, v in enumerate(H):
        order[v] = seq = H[j+1:]+H[:j]
        h = [x for x in seq if x in hi[v]]
        assert h == seq[seq.index(h[0]):seq.index(h[-1])+1]
        assert N[v] not in hi[v] and P[v] not in hi[v]
        flank[v] = {P[h[0]], N[h[-1]]}
    HH = {pair(x, y) for x in H for y in flank[x] if x in flank[y]}

    # Potential E sites. Each junction label is directed in active order.
    support = {z: set(z) for z in J} | {z: {z[0]} for z in singles}
    for z, centers in support.items():
        hi[z] = centers
        for v in centers:
            hi[v].add(z)
    tests = {v: [] for v in hi}
    for v in A:
        block = [x for x in order[v] if x in hi[v]]
        a = min(block.index(x) for x in mate[v])
        b = max(block.index(x) for x in mate[v])
        assert a <= 1 and len(block)-b <= 2
        assert set(block[a:b+1]) == mate[v]
        # Each extension lies farther from the indicated polygon neighbor
        # than any E entry: D for active, 1 for cut.
        for t, h in [(z, P[v]) for z in block[:a]] + [(z, N[v]) for z in block[b+1:]]:
            if t in A:
                assert h in mate[t]
            else:
                assert h not in A and h in hi[t]
        positions = [z for z in (P[v]+v, v+'-', v+'+', v+N[v]) if z in support]
        seq = block[:a]+positions+block[b+1:]
        assert set(seq) == hi[v]-mate[v]
        for j, z in enumerate(seq):
            tests[z].append((v, set(seq[:j]), set(seq[j+1:])))

    present = {v: allmask for v in hi}
    present.update(act)

    def any_of(S):
        mask = 0
        for v in S:
            mask |= present[v]
        return mask

    admissible = {}

    def edge(x, y):
        assert y not in hi[x]
        yes = present[x] & present[y] & actual
        for z, t in ((x, y), (y, x)):
            for v, left, right in tests[z]:
                L = allmask if t == N[v] else any_of(left-hi[t])
                R = allmask if t == P[v] else any_of(right-hi[t])
                yes &= ~(L & R)
        if yes:
            e = pair(x, y)
            assert e not in admissible
            admissible[e] = yes

    for x, y in HH:
        edge(x, y)
    for z, centers in support.items():
        for h in (P[z[0]], N[z[-1] if z in J else z[0]]):
            if z in J and not (ctrl[z] & hi[h] or centers & mate.get(h, set())):
                continue
            edge(z, h)

    def allows(z, t):
        if z in J:
            return bool(ctrl[z] & support[t])
        return any(z[0] in g and support[t] & ctrl[g] for g in gaps-J)

    for x, y in combinations(support, 2):
        if allows(x, y) and allows(y, x):
            edge(x, y)

    # The score histogram carries disjoint bit sets for the exact admitted codes.
    score = {0: actual}

    def add(mask):
        nonlocal score
        new = Counter()
        for j, f in score.items():
            if mask & f:
                new[j+1] |= mask & f
            if f & ~mask:
                new[j] |= f & ~mask
        score = new

    for mask in admissible.values():
        add(mask)
    assert sum(m.bit_count() for m in score.values()) == actual.bit_count()
    assert sum(score.values()) == actual
    assert max(score) == 20 and score[20].bit_count() == 4
    for x,y in [('1','4'), ('5','8'), ('23','67')]:
        assert not score[20] & ~admissible[pair(x,y)]
    print(word, 'single codes', len(codes), 'maximum', max(score))
    for k,v in enumerate(codes):
        if (score[20] >> k) & 1:
            print('terminal', ''.join(map(str,v)), 'forced 14 58 J23-J67')


for w in ('XYBXY','XYBYX'):
    screen(w)
