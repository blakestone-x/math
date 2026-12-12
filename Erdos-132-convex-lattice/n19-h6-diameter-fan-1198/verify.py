"""Exact finite checks for the angular-fan reduction. Python 3, standard library."""
from itertools import combinations, product
from collections import Counter

def graph_check():
    V = range(6)
    pairs = list(combinations(V, 2))
    def crosses(a, b):
        i,j = a
        k,l = b
        return i < k < j < l or k < i < l < j
    shapes = Counter()
    for m in range(3, 7):
        for G in combinations(pairs, m):
            adj = [set() for i in V]
            for a,b in G:
                adj[a].add(b)
                adj[b].add(a)
            if not all(1 <= len(a) <= 2 for a in adj):
                continue
            if not all(set(a)&set(b) or crosses(a,b)
                       for a,b in combinations(G,2)):
                continue
            assert all((j-i)%6 not in (1,5) for i,j in G)
            unseen = set(V)
            orders = []
            while unseen:
                block = {min(unseen)}
                while True:
                    new = block.union(*(adj[i] for i in block))
                    if new == block:
                        break
                    block = new
                assert sum(len(adj[i]) for i in block) == 2*(len(block)-1)
                orders.append(len(block))
                unseen -= block
            shapes[tuple(sorted(orders))] += 1
    print("cyclically labelled diameter graphs:", sorted(shapes.items()))
    assert shapes == {(2,2,2):1, (2,4):6, (3,3):6, (6,):6}

def flank_check():
    # 1 = d and 2 = D. Four sites L, A, B, R occur in that angular order.
    # If A (resp. B) is an inner D, choose L (resp. R) of radius D.
    # Increasing the angular separation with the same pair of radii
    # increases length strictly. Replacing d,d by d,D or D,D at the same
    # angle increases length strictly. A D,d chord of length D subtends
    # >60 degrees and any wider D,D pair is impossible.
    pairs = list(combinations(range(4), 2))
    allowed = 0
    for r in product((1,2), repeat=4):
        if r[1]>r[0] or r[2]>r[3]:
            continue
        allowed += 1
        def kind(pair):
            i,j = pair
            return tuple(sorted((r[i],r[j])))
        for labels in product((0,1,2),repeat=len(pairs)):
            # 0 means strictly shorter than d. Do not compare 0 with 0.
            s = dict(zip(pairs,labels))
            if s[1,2] == 0:
                continue
            possible = True
            for inner,outer in product(pairs,repeat=2):
                if (inner == outer or inner[0]<outer[0] or
                        inner[1]>outer[1] or s[inner] == 0):
                    continue
                if kind(inner) == kind(outer) or kind(inner)==(1,1):
                    if s[outer] <= s[inner]:
                        possible = False
                if (kind(inner)==(1,2) and s[inner]==2
                        and kind(outer)==(2,2)):
                    possible = False
            assert not possible, (r,s)
    assert allowed == 9
    print("radial patterns:", allowed, "inner-pair violations: 0")

if __name__ == "__main__":
    graph_check()
    flank_check()
