"""Independent all-(4,4) test. Exhaust the 45 possible neighbors per prescribed point."""
from itertools import combinations
from functools import lru_cache
from collections import Counter


def bits(x):
    while x:
        yield x & -x
        x &= x - 1


def pairs(x):
    return [a | b for a, b in combinations(bits(x), 2)]


def initial():
    # Seven cyclic translates of the difference set {0,1,3} give Fano lines.
    central = (1 << 7) - 1
    spokes = tuple((1 << i) | (3 << 7) |
                   sum(1 << (9 + (i + d) % 7) for d in (2,4,5,6))
                   for i in range(7))
    return central, tuple(sorted(spokes))


def is_fano(center, spokes):
    if len(set(spokes)) != 7 or sorted(center & a for a in spokes) != list(bits(center)):
        return False
    if not all((a & b).bit_count() == 4 for a,b in combinations(spokes, 2)):
        return False
    histogram = Counter(p for a in spokes for p in bits(a & ~center))
    return sorted(histogram.values()) == [4]*7 + [7,7]


@lru_cache(None)
def build(center, spokes, new):
    assert new in spokes and is_fano(center,spokes)
    options = []
    for point in bits(new & ~center):
        rows = []
        for remove in pairs(center & ~new):
            for add in pairs(65535 & ~(center | new)):
                result = (center & ~new & ~remove) | point | add
                if all((a & point) or ((a & result & center) and (a & add)) for a in spokes):
                    rows.append(result)
        options.append(rows)
    options.sort(key=len)
    def complete(prefix):
        if len(prefix)==7:
            if is_fano(new,prefix):
                yield tuple(sorted(prefix))
        else:
            for v in options[len(prefix)-1]:
                if all((v & p).bit_count()==4 for p in prefix):
                    yield from complete(prefix+(v,))
    return tuple(complete((center,)))


@lru_cache(None)
def allowed(c, s, d, t):
    # Check each known center/neighbor relation against every other visible line.
    if not (c & d):
        return False
    if (c & d).bit_count()==1 and (d not in s or c not in t):
        return False
    for p in s:
        if not (p & d): return False
        if (p & d).bit_count()==1 and p not in t: return False
        for q in t:
            if not (p & q): return False
            if (p & q).bit_count()==1:
                if q != c and ((c & q).bit_count()!=4 or c & p & q):
                    return False
                if p != d and ((d & p).bit_count()!=4 or d & p & q):
                    return False
    for q in t:
        if not (q & c): return False
        if (q & c).bit_count()==1 and q not in s: return False
    return True


def check():
    c,s=initial()
    d=s[0]
    domains = {v: build(c,s,v) for v in s}
    assert {len(o) for o in domains.values()} == {36}
    print('Completions per directed step',len(domains[d]))
    counts=Counter()
    for t in domains[d]:
        assert allowed(c,s,d,t)
        needed = {v:domains[v] for v in s if v!=d}
        needed.update({v:build(d,t,v) for v in t if v!=c})
        assert len(needed)==12
        live = {v:{f for f in opts if allowed(c,s,v,f) and allowed(d,t,v,f)}
                for v,opts in needed.items()}
        passes=0
        while all(live.values()):
            passes += 1
            updated = {}
            for v,dom in live.items():
                updated[v]={f for f in dom if all(v==w or any(allowed(v,f,w,g) for g in alt)
                                                  for w,alt in live.items())}
            assert updated!=live
            live=updated
        counts[passes]+=1
    print('Synchronous rounds until an empty domain', sorted(counts.items()))
    print('All second fans excluded', sum(counts.values()))


if __name__=='__main__':
    check()
