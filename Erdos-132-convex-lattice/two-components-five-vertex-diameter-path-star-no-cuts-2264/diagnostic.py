"""Independent finite diagnostics for the two retained P5-plus-star orders.

No author code imported. Codes are little-endian base three. Bit-sliced
summation reconstructs the pricing bound. Partition by actually present
conflict groups, then solve the corresponding transversal problem.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations

if not __debug__:
    raise RuntimeError("Enable assertions.")


def edge(i, j):
    return tuple(sorted((i, j)))


def all_subsets(items, least=0):
    for k in range(least, len(items) + 1):
        for x in combinations(items, k):
            yield set(x)


def weights(columns, mask):
    """Add 0/1 vectors with bitwise carry. Return exact weight classes."""
    digits = []
    for c in columns:
        i = 0
        while c:
            if i == len(digits):
                digits.append(c)
                break
            digits[i], c = digits[i] ^ c, digits[i] & c
            i += 1
    parts = {0: mask}
    for i, c in enumerate(digits):
        nxt = {}
        for val, bits in parts.items():
            if bits & c:
                nxt[val + (1 << i)] = bits & c
            if bits & ~c:
                nxt[val] = bits & ~c
        parts = nxt
    return parts


def cover_size(family, limit):
    """Return minimum hitting-set size truncated at limit."""
    groups = sorted(family, key=int.bit_count)
    disjoint = paid = lower = 0
    for g in groups:
        if g & disjoint == 0:
            disjoint |= g
            lower += 1
        if g.bit_count() == 1:
            paid |= g
    if lower >= limit:
        return limit
    rest = [g for g in groups if not g & paid]
    n = paid.bit_count()
    if not rest:
        return n
    choices = rest[0]
    while choices:
        one = choices & -choices
        choices -= one
        val = cover_size([g for g in rest if not g & one], limit - n - 1)
        limit = min(limit, n + 1 + val)
        if limit == lower:
            break
    return limit


def strata(items, active, price):
    parts = {(): active}
    for obligation, bits in items:
        if not bits & active:
            continue
        other = {}
        for key, mask in parts.items():
            if mask & bits:
                other[(*key, obligation)] = mask & bits
            if mask & ~bits:
                other[key] = mask & ~bits
        parts = other
    for family, mask in parts.items():
        n = cover_size(family, price)
        if n < price:
            yield family, mask, n


def adj(graph, x):
    return {b if a == x else a for a, b in graph if a == x or b == x}


def diag(A, x, y):
    if not set(x).isdisjoint(y):
        return set()
    a, b, c, d = sorted(x + y, key=A.index)
    cross = {edge(a, c), edge(b, d)}
    return set() if x in cross else cross


def setup(A):
    n = len(A)
    fork = n == 8
    D = {edge(*v) for v in ('PU','QU','QV','WV','AB')}
    if fork:
        D.add(edge('B','C'))
    # Verify all cyclic orders up to symmetry using crossing alone.
    names = ['P', 'Q', 'W', 'A', 'U', 'V', 'B'] + (['C'] if fork else [])
    orders = []
    for tail in permutations(names[1:]):
        B = 'P' + ''.join(tail)
        if all(not diag(B, e, f) for e, f in combinations(D, 2)):
            orders.append(B)
    assert A in orders
    mirror = str.maketrans('PWUV', 'WPVU')
    twins = str.maketrans('AC', 'CA') if fork else str.maketrans('AB', 'BA')
    for B in orders:
        assert any(A in Q+Q for Q in
                   (s.translate(t) for s in [B, B[::-1], B.translate(mirror),
                    B.translate(mirror)[::-1]] for t in ({}, twins)))
    # Units must be mutual flanks, computed before inserting any marks.
    L = {w:A[k-1] for k,w in enumerate(A)}
    R = {w:A[(k+1)%n] for k,w in enumerate(A)}
    sides = [w+R[w] for w in A]
    mates = {w:adj(D,w) for w in A}
    seam = {x:mates[x[0]] & mates[x[1]] for x in sides if mates[x[0]] & mates[x[1]]}
    def flank(x, y):
        return x not in mates[y] and bool({L[x], R[x]} & mates[y])
    leg = sorted(edge(x,y) for x,y in combinations(A,2) if flank(x,y) and flank(y,x))
    assert len(leg) == 6
    jumps = {}
    for x,y in combinations([s for s in sides if s not in seam],2):
        if y[0] not in mates[x[0]] or y[1] not in mates[x[1]]:
            continue
        jumps[x,y] = {edge(x[0],y[1]), edge(x[1],y[0])}
    assert len(jumps) == 2
    assert set(leg) - set().union(*jumps.values()) == {edge('P','V'),edge('U','W')}
    print(A, "cyclic orders:",len(orders), "unit slots:", leg)

    # All 3^n codes are present at once; 0/1/2 means no single, one,
    # or at least two. A single is named W0 or W1 by its extreme.
    N = 3**n
    mask = (1 << N) - 1
    singles = {}
    for k,w in enumerate(A):
        block = 3**k
        stride = mask // ((1 << (3*block)) - 1)
        singles[w+'0'] = stride * (((1 << (2*block))-1) << block)
        singles[w+'1'] = stride * (((1 << block)-1) << (2*block))
    bysize = weights(singles.values(),mask)
    complements = [sum(q for j,q in bysize.items() if j<k)
                   for k in range(1,2*n+1)]
    assert sum(bysize.values()) == mask
    totals = Counter()
    terminal = []
    for units in all_subsets(leg, 1):
        high = {w:adj(D | units,w) for w in A}
        for selected in all_subsets(sides, n+1-len(units)):
            j = len(selected)
            r = len(units) + j - n - 1
            totals['masks'] += 1
            ctrls = dict(seam)
            loose = {}
            both_full = both_skew = False
            highsum = any(high[v] - mates[v] for z in selected & seam.keys() for v in seam[z])
            for (x,y), labs in jumps.items():
                hits = len(labs & units)
                if {x,y} <= selected:
                    both_full |= hits == 2
                    both_skew |= hits == 1
                    highsum = True
                if hits:
                    ctrls[x],ctrls[y] = set(y),set(x)
                else:
                    loose[x],loose[y] = set(y),set(x)
            h = len(loose.keys() - selected)
            eta = (0 if not h or not r else r if h == 1 else 2)
            if eta:
                assert len(loose)==2 and h<=2 and r<=3-h

            ring = [e for w in A for e in (w+'0',w+'1',w+R[w])
                    if e in singles or e in selected]
            support = {e:set(e) if e in selected else {e[0]} for e in ring}
            present = {w:mask for w in [*A,*selected]} | singles
            one = {w:(high[w]-mates[w]) | {e for e in ring if w in support[e]} for w in A}
            one.update(support)

            def extreme(z, target):
                if z in mates:
                    return z not in high[target] and bool({L[z],R[z]} & high[target])
                return target not in support[z] and bool({L[target],R[target]} & support[z])

            # Compile every actual circle list from the predecessor-to-mate
            # extension through the support arc to the other extension.
            rows = {}
            for w in A:
                before = [t for t in A if t in one[w] and R[t] in mates[w]]
                after = [t for t in A if t in one[w] and L[t] in mates[w]]
                row = before+[z for z in (L[w]+w,w+'0',w+'1',w+R[w]) if z in support]+after
                assert len(row)==len(one[w]) and set(row)==one[w]
                rows[w] = row

            def keep(x,y):
                bits = present[x] & present[y]
                for z,t in ((x,y),(y,x)):
                    for w in one[z] & set(A):
                        prior = 0
                        later = 0
                        seen = False
                        for p in rows[w]:
                            if p == z:
                                seen = True
                            elif p not in one[t] and p not in mates.get(t,()):
                                if seen:
                                    later |= present[p]
                                else:
                                    prior |= present[p]
                        assert seen
                        if t == L[w]:
                            bits &= ~prior
                        elif t == R[w]:
                            bits &= ~later
                        else:
                            bits &= ~(prior & later)
                        if not bits:
                            return 0
                return bits

            def bound(x,y):
                axes = [x] if x in selected else [z for z in sides if z not in selected and x[0] in z]
                for z in axes:
                    if z in ctrls:
                        if ctrls[z] & support[y]:
                            return True
                    else:
                        if loose[z] & support[y]:
                            return True
                        shared = support[y] & set(z)
                        if y in selected and shared:
                            cap = {L[y[0]],*y,R[y[1]]}
                            if all(high[w] & cap for w in shared):
                                return True
                return False

            cand = {}
            for x,y in combinations(A,2):
                if not(extreme(x,y) and extreme(y,x)):
                    continue
                if highsum and any(C and not C & D for C in
                                   (diag(A,edge(x,y),e) for e in D)):
                    continue
                cand[edge(x,y)] = keep(x,y)
            for y in ring:
                for w in A:
                    if not extreme(y,w):
                        continue
                    if y in ctrls and not support[y] & mates[w] and not ctrls[y] & high[w]:
                        continue
                    cand[edge(w,y)] = keep(w,y)
            for x,y in combinations(ring,2):
                if not (bound(x,y) and bound(y,x)):
                    continue
                if 'PQ' in (x,y) and (edge('B','U') in units or
                    (A[A.index('U')-1]+'U' in selected and A[A.index('U')-1]+'U' not in (x,y))):
                    continue
                if 'QW' in (x,y) and (edge('A','V') in units or
                    ('VB' in selected and 'VB' not in (x,y))):
                    continue
                cand[edge(x,y)] = keep(x,y)
            cand = {e:v for e,v in cand.items() if v}
            floor = max(0,19-n-j-r)
            columns = complements[floor:]+list(cand.values())
            if r:
                for w in A:
                    unseen = mask
                    for t in one[w]-set(A):
                        unseen &= ~present[t]
                    columns.append(unseen)
            base = 3*n+j-r-eta
            price = {q-base:v for q,v in weights(columns,mask).items() if q>base}
            if not price:
                continue
            totals['positive'] += sum(v.bit_count() for v in price.values())
            totals['peak'] = max(totals['peak'],max(price))
            eid = {e:1 << idx for idx,e in enumerate(sorted(cand))}
            def add(target, *edges):
                key = 0
                codes = mask
                for e in edges:
                    codes &= cand.get(e,0)
                    if not codes:
                        return
                    key |= eid[e]
                assert key
                target[key] = codes

            universal, lower, upper, tiny = {}, {}, {}, {}
            EE = [e for e in cand if set(e)<=support.keys()]
            for e in EE:
                if 'UV' in e:
                    add(lower,e)
                    if highsum:
                        add(universal,e)
                if 'AC' in e:
                    require = []
                    if edge('B','W') in units: require.append('BP')
                    if edge('U','B') in units: require.append('VB')
                    if len(require)==2 or (set(require) & selected) - set(e):
                        add(universal,e)
            for e,f in combinations(EE,2):
                if diag(ring,e,f):
                    add(universal,e,f)
            for w in (*A,*ring):
                fan = adj(cand,w)
                for triple in combinations(fan,3):
                    reached = set().union(*(mates.get(x,()) for x in triple))
                    if not any(z in support and support[z] <= reached for z in triple):
                        add(universal,*(edge(w,t) for t in triple))
                if w in support:
                    for t,q in combinations(fan & support.keys(),2):
                        if any(not support[w] <= mates[v]
                               for v in (support[t]&support[q])-support[w]):
                            add(universal,edge(w,t),edge(w,q))
                elif len(mates[w])==2 and all(
                        t not in high[w] and mates[w].isdisjoint(mates[t])
                        and mates[w]-high[t] for t in (L[w],R[w])):
                    add(universal,edge(w+'0',L[w]),edge(w+'0',R[w]))

            for (x,y),labs in jumps.items():
                if labs.isdisjoint(units):
                    if eta:
                        add(lower,*labs)
                    if {x,y}<=selected:
                        add(upper,*labs)
                if labs<=units and {x,y}<=selected:
                    for z in seam.keys() & selected:
                        for t in [x,y]:
                            if set(t).isdisjoint(z): continue
                            b, = set(t)-set(z)
                            c, = set(z)-set(t)
                            if c not in high[b] and seam[z]<=one[b]:
                                add(universal,edge(b,z),edge(c,t))

            for x in A:
                for y in mates[x]:
                    for z in one[y]-mates[x]:
                        for b,c in combinations(adj(cand,z)&one[x],2):
                            add(lower,edge(b,z),edge(c,z))
            add(lower,edge('W','PQ'))
            add(lower,edge('P','QW'))
            for e in cand:
                if seam.keys() & set(e):
                    add(tiny,e)
            bands = {'L':universal | lower | tiny}
            if not both_skew:
                bands['M'] = universal | lower | upper
                if not both_full:
                    bands['H'] = universal | upper

            active_seams = seam.keys() & selected
            for band,clauses in bands.items():
                for score,codes in price.items():
                    for obligations,bits,deleted in strata(clauses.items(),codes,score):
                        totals[band] += bits.bit_count()
                        if band == 'L':
                            assert not fork and r==0 and active_seams
                            continue
                        assert band=='H' and r<=3 and active_seams
                        while bits:
                            bit = bits & -bits
                            bits -= bit
                            q = bit.bit_length()-1
                            short = {x:(q//3**k)%3 for k,x in enumerate(A)}
                            small = sum(short.values())
                            s0 = max(small,floor)
                            expand = [x for x in A if short[x]==2]
                            for spent in range(r+1):
                                for removed in range(1+spent*fork):
                                    interior = spent-removed
                                    low = max(small,19-n-j-spent)
                                    hi = s0+score-deleted-r+spent
                                    for pop in range(low,hi):
                                        for extra in combinations_with_replacement(expand,pop-small):
                                            S = Counter(short)+Counter(extra)
                                            totals['expanded'] += 1
                                            cycle = []
                                            for k,x in enumerate(A):
                                                cycle += [frozenset(x)]*S[x]
                                                if sides[k] in selected:
                                                    cycle.append(frozenset(sides[k]))
                                            assert len(cycle)==j+pop
                                            transitions = []
                                            for k,x in enumerate(cycle):
                                                y = cycle[k-1]
                                                if len(x&y)==min(len(x),len(y)):
                                                    transitions.append((x,y))
                                            lost = len(cycle)-len(transitions)
                                            allowed = 2*interior+(interior==3)-1
                                            attach = min(S['U'],1)+min(S['V'],1)
                                            if fork:
                                                attach += min(S['B'],2+removed)
                                            else:
                                                attach += min(S['A'],1)+min(S['B'],1)
                                            eligible = active_seams-({'AC'} if removed else set())
                                            siblings = int(fork)+removed
                                            if 'AC' in eligible and len(eligible)>1:
                                                siblings -= 1
                                            if n+removed-attach-len(eligible)+lost>allowed+siblings:
                                                continue
                                            totals['first'] += 1
                                            assert removed==0 and interior in (2,3)
                                            assert {edge('P','V'),edge('W','U')}<=units
                                            assert {'PQ','QW','UV'}<=eligible
                                            for tied in all_subsets(sorted(eligible)):
                                                if ('PQ' in tied) != ('QW' in tied):
                                                    continue
                                                excess = n-attach-len(tied)+lost
                                                unavailable = set(map(frozenset,tied))
                                                excess += sum(not unavailable.isdisjoint(link)
                                                              for link in transitions)
                                                if 'AC' not in eligible or not tied-{'AC'}:
                                                    excess -= int(fork)
                                                if excess<=allowed:
                                                    break
                                            else:
                                                continue
                                            totals['second'] += 1
                                            assert interior==3 and len(units)==6
                                            size = n+pop+j+spent
                                            omitted = sorted(set(sides)-selected)
                                            terminal.append((A,','.join(omitted),
                                                             ''.join(str(S[x]) for x in A),size))
                                            if fork:
                                                triple = [edge('W','AC'),edge('U','AC'),edge('B','Q')]
                                                assert all(cand[t] & bit for t in triple)
                                                extend = (*obligations,sum(eid[t] for t in triple))
                                                effective = score-(pop-s0)-(r-spent)
                                                assert 0<effective<=cover_size(extend,effective)
                                            else:
                                                assert size==19
                                                tested = 0
                                                for name,letters in zip(['VB','BP','AU','WA'],
                                                        ['UVBPQA','QPBVUA','VUAWQB','QWAUVB']):
                                                    if name not in selected: continue
                                                    tested += 1
                                                    cycle6 = ''.join(w for w in A if w in letters)
                                                    assert letters in cycle6*2 or letters in cycle6[::-1]*2
                                                    a,b,c,f,g,h0 = letters
                                                    assert {edge(a,f),edge(b,g),edge(c,h0)}<=D
                                                    assert edge(b,f) in units
                                                    assert {edge(a,b),edge(f,g),edge(b,c)}<=set(
                                                        edge(*z) for z in selected)
                                                assert tested==2
    totals['codes'] = totals['masks']*N
    def read(*fields):
        return tuple(totals[x] for x in fields)
    assert read('codes','positive','peak','L','M','H') == (
        (5205060,130563,6,4,0,130),(22786353,447828,8,0,0,1027))[fork]
    assert read('expanded','first','second')==((128,18,4),(2126,19,4))[fork]
    print(A,sorted(totals.items()))
    return terminal


profiles = setup('PQWAUVB') + setup('PQWACUVB')
assert len(set(profiles))==8
for entry in sorted(profiles):
    print(*entry)

