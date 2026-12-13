"""Finite diagnostics only: use the all-order argument in theorem.md.
The literal high-block and unit-list engine is adapted from 2290.
Python 3.10+, assertions required.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product


if not __debug__:
    raise RuntimeError("Run with assertions enabled")

A = "01234567"
junctions = ["12", "56"]
seams = ["01", "45", "23", "67"]


def skeleton(central, word):
    # Cut ends X and Y, in gaps 34 and 70 respectively.
    X, Y = ["x0"], ["y0"]
    cuts = [(X[0], Y[0])]
    for step in word:
        row = X if step == "X" else Y
        row.append(step.lower()+str(len(row)))
        cuts.append((X[-1], Y[-1]))
    arms = [(X[0], "7"), (X[-1], "0"), (Y[0], "3"), (Y[-1], "4")]
    H = list(A[:4])+X+list(A[4:])+Y
    D = {"04", "15", "26", "37", *central}
    marks = {"14", "05", "36", "27", "16", "25"}-D
    assert len(marks) == 4 and len(cuts) == len(H)-9
    mate = {z: set() for z in A}
    high = {z: set() for z in H}
    for x, y in D:
        mate[x].add(y)
        mate[y].add(x)
    for x, y in list(D | marks)+arms+cuts:
        high[x].add(y)
        high[y].add(x)
    N = {v: H[(j+1) % len(H)] for j, v in enumerate(H)}
    P = {x: y for y, x in N.items()}
    flank, pre, post = {}, {}, {}
    for j, v in enumerate(H):
        seq = H[j+1:]+H[:j]
        block = [x for x in seq if x in high[v]]
        assert block and block == seq[seq.index(block[0]):seq.index(block[-1])+1]
        assert not {N[v], P[v]} & high[v]
        flank[v] = {P[block[0]], N[block[-1]]}
        if v not in A:
            continue
        a = min(block.index(x) for x in mate[v])
        b = max(block.index(x) for x in mate[v])
        assert set(block[a:b+1]) == mate[v]
        pre[v], post[v] = block[:a], block[b+1:]
        for seq0, neighbor in ((pre[v], P[v]), (post[v], N[v])):
            assert len(seq0) <= 1
            for t in seq0:
                if t in A:
                    assert neighbor in mate[t]
                else:
                    assert neighbor not in A and neighbor in high[t]
    HH = [(x, y) for x, y in combinations(H, 2) if x in flank[y] and y in flank[x]]
    controller = {}
    for x, y in seams:
        assert N[x] == y
        pivots = mate[x] & mate[y]
        assert len(pivots) == 1
        controller[x] = controller[y] = next(iter(pivots))
    return high, N, P, pre, post, HH, controller, mate


def edges(skel, counts):
    base, N, P, pre, post, HH, controller, mate = skel
    high = {v: h.copy() for v, h in base.items()}
    # E = two ordinary junctions and all singles in their angular orders.
    single = {v: [v+":"+str(j) for j in range(n)] for v, n in zip(A, counts)}
    E = junctions + [x for v in A for x in single[v]]
    assert len(E) == 2+sum(counts)
    candidates = list(HH)
    for x in E:
        left, right = x[0], x[1] if x in junctions else x[0]
        high[x] = {left, right}
        for v in high[x]:
            high[v].add(x)
        candidates.extend([(x, P[left]), (x, N[right])])
    # Only a single imposes a controller test. Do not test at doubles.
    for x, y in combinations(E, 2):
        if x not in junctions and controller[x[0]] not in high[y]:
            continue
        if y not in junctions and controller[y[0]] not in high[x]:
            continue
        candidates.append((x, y))

    tests = {v: [] for v in high}
    for v in A:
        before, after = P[v]+v, v+N[v]
        row = pre[v] + ([before] if before in junctions else []) + single[v]
        row += ([after] if after in junctions else []) + post[v]
        assert set(row) == high[v]-mate[v] and len(row) == len(set(row))
        for j, x in enumerate(row):
            tests[x].append((v, set(row[:j]), set(row[j+1:])))

    def admitted(x, y):
        assert x != y and x not in high[y]
        for u, t in ((x, y), (y, x)):
            for v, left, right in tests[u]:
                # If t is the predecessor only the first may tie.
                # For the successor only the last may tie.
                l = t == N[v] or left-high[t]
                r = t == P[v] or right-high[t]
                if l and r:
                    return False
        return True

    admissible = {tuple(sorted((x, y))) for x, y in candidates if admitted(x, y)}
    return admissible


def jump_guards():
    # In both jumps x,y<1 and F(x), F(y)>sqrt(3)/2>1/2.
    # Occupied: 1-F(x) < x^2/6, so subtract < xy/18.
    a = Q(1, 2)-Q(2, 6**2)
    assert a/(1-a) == Q(4, 5)
    # Vacant: H+F(x),H+F(y) > sqrt(3); each |2x-y|<2.
    z = Q(1, 2)+Q(2*2, 8*3)
    assert z == Q(2, 3) < a/(1-a)



def check(skel, counts):
    def p(x,y):
        return tuple(sorted((x,y)))

    V, N, P, _, _, HH, _, _ = skel
    X = [x for x in V if x[0] == 'x']
    Y = [x for x in V if x[0] == 'y']
    c = len(X)+len(Y)
    words = [[X[-1],'4','5'], list('456'), list('567'), ['6','7',Y[0]],
             [Y[-1],'0','1'], list('012'), list('123'), ['2','3',X[0]]]
    for t, w in zip(A,words):
        assert set(w)==V[t] and N[w[0]]==w[1] and N[w[1]]==w[2]

    strip = {p(x,y) for x in X+['3','4'] for y in Y+['7','0']}
    HH = {p(x,y) for x,y in HH}
    assert len(HH & strip) <= c-1+(c==2)
    fallback = [
        p('1',X[-1]), p('0','12'), p('3','12'), p('2',Y[0]),
        p('5',Y[-1]), p('4','56'), p('7','56'), p('6',X[0])]
    forbidden = {p(x,y) for x,y in ['06','17','24','35']}
    assert HH-strip <= set(fallback)|forbidden

    allowed = edges(skel,counts)
    assert not allowed & forbidden
    charged = set()
    for v,n,f in zip(A,counts,fallback):
        single = {p(v+':'+str(j),t) for j in range(n) for t in [N[v],P[v]]}
        if n:
            assert f not in allowed
        assert len((single|{f}) & allowed) <= 1+(n>0)
        assert not charged & (single|{f})
        charged |= single|{f}
    ee = {(x,y) for x,y in allowed if x not in V and y not in V}
    assert allowed <= (strip|charged|ee)
    left = ee-{p('12','56')}
    for block in ('0145','2367'):
        hit = {(x,y) for x,y in left if any(':' in u and u[0] in block for u in (x,y))}
        assert len(hit)<=1 and all(':' not in u or u[0] in block for e in hit for u in e)
        left -= hit
    assert not left
    excess = len(allowed)-(10+c+sum(counts))
    if excess>0:
        assert c==2 and excess==1
        assert {p('0','3'),p('4','7'),p('12','56')} <= allowed
    return excess


def main():
    jump_guards()
    steps = masks = 0
    high = Counter()
    for central in product(('14','05'), ('36','27')):
        for length in range(10):
            for w in product('XY', repeat=length):
                skel=skeleton(central,w)
                steps += 1
                # Test mixed populations including long lists.
                counts=[(j+length+w.count('X'))%6 for j in range(8)]
                check(skel,counts)
                if length==0:
                    for v in product(range(3),repeat=8):
                        masks+=1
                        if check(skel,v)>0:
                            high[central]+=1
    assert steps==4092 and masks==26244
    print('central choices and cut words, c=2..11:',steps)
    print('c=2, single counts 0,1,2 across eight rows:',masks)
    print('excess rows before jump conflict:',sorted(high.items()))
    print('all tested list charges and both strict ratio guards: pass')


if __name__=='__main__':
    main()
