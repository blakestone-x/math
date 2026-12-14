"""Exact combinatorial certificate for the original 3118 seating relaxation."""
from collections import defaultdict
from itertools import combinations, permutations, product

ORDER = (0, 2, 4, 5, 7, 1, 3, 6, 8)
EDGES = ((0, 1), (1, 2), (2, 3), (3, 4), (5, 6), (7, 8))
EDGE_SETS = set(map(frozenset, EDGES))
MATES = {a: tuple(b for b in ORDER if frozenset((a, b)) in EDGE_SETS) for a in ORDER}
# The corners named by their preceding center in ORDER.
LONG_LEFT, BARE, LONG_RIGHT = (4, 3), (5, 6), (7, 8)
EMPTY = -1

def induced_pair(e, f):
    return len(set(e+f)) == 4 and all(frozenset((a,b)) not in EDGE_SETS for a in e for b in f)

def cycle_words(matched, corner_modes):
    words = set()
    for modes in product(*(MATES[a] for a in matched)):
        per_arc = {c: [] for c in ORDER}
        for a,c in zip(matched,modes):
            per_arc[c].append(a)
        # All relative orders on a common open support arc are allowed.
        for orders in product(*(permutations(per_arc[c]) for c in ORDER)):
            for corners, extras in corner_modes:
                word = []
                for c,arc in zip(ORDER,orders):
                    word.extend(arc)
                    if c in corners:
                        word.append(EMPTY)
                assert len(word) + extras == 13
                # Unmeasured singleton or two cut endpoints: arbitrary positions.
                # EMPTY labels are indistinguishable because no filter uses their type.
                for insert in combinations(range(13), extras):
                    it = iter(word)
                    words.add(tuple(EMPTY if j in insert else next(it) for j in range(13)))
    return words

def ordered_splits(n, k):
    for cuts in combinations(range(1,n),k-1):
        sides = (0,) + cuts + (n,)
        yield tuple(b-a for a,b in zip(sides,sides[1:]))

def tests(word, sizes, edges, pairs):
    seat = {}
    p = 0
    for shore, size in enumerate(sizes):
        for index in range(size):
            if word[p] != EMPTY:
                seat[word[p]] = shore,index
            p += 1
    positions = []
    for a,b in edges:
        endpoints = sorted((seat[a],seat[b]))
        (h,j),(k,l) = endpoints
        if h == k and l-j < 10:
            return 0
        positions.append(((h,k),(j,l)))
    for e,f in pairs:
        (s,(i,j)),(t,(k,l)) = positions[e],positions[f]
        if s == t and abs(i-k)+abs(j-l) < 5:
            return 1
    return 2

NOCUT4 = [(frozenset(BARE+(a,b)),0) for a,b in product(LONG_LEFT,LONG_RIGHT)]
NOCUT5 = [(x,1) for x,_ in NOCUT4]
NOCUT5 += [(frozenset(BARE+LONG_LEFT+(a,)),0) for a in LONG_RIGHT]
NOCUT5 += [(frozenset(BARE+LONG_RIGHT+(a,)),0) for a in LONG_LEFT]
ONECUT = [(frozenset(BARE+(a,)),2) for a in LONG_LEFT+LONG_RIGHT]

def run(name, missing, corner_modes, splits):
    count = [0,0,0]
    nwords = 0
    for miss in missing:
        matched = tuple(a for a in ORDER if a != miss)
        edges = tuple(e for e in EDGES if miss not in e)
        pairs = tuple((i,j) for i,j in combinations(range(len(edges)),2) if induced_pair(edges[i],edges[j]))
        words = cycle_words(matched,corner_modes)
        nwords += len(words)
        for word in words:
            for w in (word,word[::-1]):
                for r in range(13):
                    cyclic = w[r:]+w[:r]
                    for split in splits:
                        count[tests(cyclic,split,edges,pairs)] += 1
    print(name,'base words',nwords,'splits',len(splits),'step rejects',count[0],
          'induced-pair rejects',count[1],'survivors',count[2])
    assert sum(count)==26*nwords*len(splits) and count[2]==0

assert len(ORDER)==9 and len(EDGE_SETS)==6
assert len(tuple(ordered_splits(13,3)))==66
run('two paths, no cut', ORDER, NOCUT5, ((11,2),(2,11)))
run('two paths, one cut', ORDER, ONECUT, ((11,2),(2,11)))
run('three paths, no cut', (EMPTY,), NOCUT4, tuple(ordered_splits(13,3)))
