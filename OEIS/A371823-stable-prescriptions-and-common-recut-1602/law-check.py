"""Check the finite inequalities beneath the uniform insertion law.

All masks use bits indexed by VALUE; orders are computed independently
in every cut. Python 3.9+ standard library, integer arithmetic only.
"""
from collections import Counter
from itertools import permutations

cnt = Counter()


def standard(word):
    # Positions of successive values determine the ordinary pattern bijectively.
    return tuple(sorted(range(len(word)), key=word.__getitem__))


def simple_blocks(left, right):
    """Number of blocking masks; no power-set enumeration.

    The lists point outwards from the insertion gap. Condition on
    the greatest selected label t. All greater labels are omitted.
    On each side the nearest such greater point, if any, witnesses
    blocking iff nothing preceding it on that side is selected.
    If t itself intervenes the side cannot work. Otherwise only
    lower independent bits are constrained, on disjoint sides.
    """
    n = len(left)+len(right)
    loc = {x:(s,j) for s, side in enumerate((left,right))
           for j,x in enumerate(side)}
    closest = [n,n]
    count = 1  # empty selection; n >= 1
    for t in range(n,0,-1):
        side,j = loc[t]
        allowed = [s for s in (0,1)
                   if closest[s]<n and not (s == side and j<closest[s])]
        count += sum(1 << (t-1-closest[s]) for s in allowed)
        if len(allowed) == 2:
            count -= 1 << (t-1-sum(closest))
        closest[side] = min(closest[side], j)
    return count


def test(p):
    n = len(p)
    U = 1 << n
    bit = [0] + [1 << i for i in range(n)]
    base = [standard([x for x in p if M & bit[x]]) for M in range(U)]
    mult = Counter(base)
    unique = {M for M in range(U) if mult[base[M]] == 1}
    ambiguous = set(range(U))-unique
    prefix = [[0]*(n+1) for M in range(U)]
    for M in range(U):
        for i,x in enumerate(p):
            prefix[M][i+1] = prefix[M][i] + int(bool(M & bit[x]))
    for h in range(n):
        rot = p[h:]+p[:h]
        sel = [tuple(x for x in rot if M & bit[x]) for M in range(U)]
        old = [standard(xs) for xs in sel]
        D = len(set(old))
        for g in range(n+1):
            child = rot[:g]+(n+1,)+rot[g:]
            gap = (h+g)%n
            marked = [standard(tuple(x for x in child
                                     if x == n+1 or M & bit[x]))
                      for M in range(U)]
            groups = {}
            for M in ambiguous:
                key = (base[M],prefix[M][h],prefix[M][gap])
                pair = (old[M],marked[M])
                assert groups.setdefault(key,pair) == pair
                cnt["two-gap encodings"] += 1
            block = set()
            for M in range(U):
                a = max(sel[M],default=0)
                if any(marked[M] == old[M | bit[v]] for v in range(a+1,n+1)):
                    block.add(M)
            left,right = rot[:g][::-1],rot[g:]
            pred = set()
            for side in (left,right):
                run = 0
                for j,x in enumerate(side):
                    omitted = run | (U - bit[x])
                    pred.update(M for M in range(U) if not M & omitted)
                    run |= bit[x]
            assert pred == block
            assert simple_blocks(left,right) == len(block)
            assert all(marked[M] in old for M in block)
            Q = len(set(old)|set(marked))
            B = len(unique & block)
            assert 2*D - B - len(groups) <= Q <= D + len(unique) - B + len(groups)
            cnt["finite sandwiches"] += 1
            cnt["blocking masks"] += len(block)
    cnt["literal parents"] += 1


def separated(n,K,step):
    # A top band separated on the circle by >2K sites. Test every gap
    # at several cuts, including both sides of the original seam.
    assert step>2*K and n>=step*K
    p = [0]*n
    for i in range(K):
        p[(i*step+1)%n] = n-i
    fillers = iter(range(1,n-K+1))
    p = [x or next(fillers) for x in p]
    for h in (0, 1, n//2, n-1):
        q = p[h:]+p[:h]
        for g in range(n+1):
            blocked = simple_blocks(q[:g][::-1],q[g:])
            b = min(n+1-x + (g-i if i<g else i-g+1) for i,x in enumerate(q))
            # |P - 2^(1-b)| <= 4 * 2^(-K), clear denominators.
            assert abs((blocked << (b-1)) - (1<<n)) <= 4 << (n+b-1-K)
            cnt["separated addresses"] += 1


if __name__ == "__main__":
    assert __debug__
    for n in range(1,7):
        for p in permutations(range(1,n+1)):
            test(p)
    for p in ((1,2,3,4,5,6,7,8), (4,1,7,3,8,6,2,5),
              (6,1,9,4,7,2,5,8,3), (7,2,10,5,8,3,6,1,9,4)):
        test(p)
    for n,K,step in ((35,3,9), (120,7,16), (300,11,25), (561,16,34)):
        separated(n,K,step)
    for key in sorted(cnt):
        print(f"{key}: {cnt[key]}")
