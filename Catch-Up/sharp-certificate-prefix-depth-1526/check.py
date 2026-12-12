"""Supplementary checks for minimum-depth prefix composition of batch 1521.

prefix_depth receives the original holes, not a list of surviving counters.
It returns a certificate depth or None. It does not evaluate the game.
"""
from itertools import combinations
from math import isqrt


def prefix_depth(N, holes, x):
    assert 1 <= x <= N
    H = set(holes)
    assert all(1 <= v <= N for v in H)
    h, budget = len(H), 27*x-11*N
    G = sum(v > x-h for v in H)
    if budget >= 140*h+60*G+229:
        return 0
    g = sum(v > x for v in H)
    if x not in H:
        return 0 if budget >= 113*h+60*g+116 else None
    limit = min((87*h-1)//27, (x-1)//2,
                (budget-113*(h+1)-116)//27)
    if limit <= 0:
        return None
    inf = limit+1
    costs = [0]+[inf]*limit
    for v in range(1,limit+1):
        if v in H:
            continue
        for s in range(limit,v-1,-1):
            alt = costs[s-v]+1
            if alt < costs[s]:
                costs[s] = alt
    best = inf
    for s in range(1,limit+1):
        g += (x-s+1 in H)
        q = costs[s]
        if q < best and x-s not in H and budget >= 113*(h+q)+60*g+116+27*s:
            best = q
    return best if best < inf else None


def direct(N, H, x):
    h = len(H)
    return ((x not in H and 27*x >= 11*N+113*h+60*sum(v>x for v in H)+116)
            or 27*x >= 11*N+140*h+60*sum(v>x-h for v in H)+229)


def brute(N, H, x):
    # Literal subset search, with only a raw necessary budget cutoff:
    # both inequalities have RHS >=11N+113*new_h+116.
    def visit(lo, H, x, q):
        if direct(N,H,x):
            return q
        ans = None
        for v in range(lo,x):
            if 27*(x-v) < 11*N+113*(len(H)+1)+116:
                break
            if v not in H:
                depth = visit(v+1,H|{v},x-v,q+1)
                if depth is not None:
                    ans = depth if ans is None else min(ans,depth)
        return ans
    return visit(1,H,x,0)


def play(N, turns):
    scores, H = [0,0], set()
    for j,turn in enumerate(turns):
        i = j%2
        assert turn and scores[i] <= scores[1-i]
        for a,v in enumerate(turn):
            assert 1 <= v <= N and v not in H
            H.add(v)
            scores[i] += v
            assert (scores[i] >= scores[1-i]) == (a==len(turn)-1)
    return scores, H


def examples():
    N,x = 1000,464
    scores,H = play(N,[[463],[462,3],[460],[459],[458],[457],[464]])
    assert scores == [1845,1381] and abs(scores[0]-scores[1])==x
    assert H == {3,457,458,459,460,462,463,464}
    assert not direct(N,H,x)
    singles = [v for v in range(1,x) if v not in H and x-v not in H|{v}]
    assert singles[0] == 8 and all(not direct(N,H|{v},x-v) for v in singles)
    assert direct(N,H|{1,2},461)
    assert prefix_depth(N,H,x)==brute(N,H,x)==2
    print('reachable two-pick example: scores, singleton minimum, depth:', scores, singles[0], 2)

    counts = {}
    for x in (35,56,90,144,233,464):
        coords = [1,2,3,4,x-1,x-2,x-3,x-4,x-5,x+1]
        for r in range(5):
            for extra in combinations(coords,r):
                H = {x,*extra}
                mid = (27*x-113*len(H)-116)//11
                for offset in (-42,-27,-17,-10,0):
                    N = mid+offset
                    if N < max(H):
                        continue
                    k = prefix_depth(N,H,x)
                    assert k == brute(N,H,x)
                    counts[k] = counts.get(k,0)+1
    print('literal subset comparisons by depth:',counts)


def constants(k):
    T = k*(k+1)//2
    delta = (113*(k-1)+60)//87
    h = k*k+delta
    C = 313*T+113*delta+116
    assert h == 2*T-k+delta and C == 113*(h+k)+87*T+116
    return T,delta,h,C


def family(N,k,run_dp=False):
    T,delta,h,C = constants(k)
    x = (11*N+C+26)//27
    assert x <= N and C <= 27*x-11*N <= C+26
    assert x-h > T and 2*(T+delta) < x
    assert 27*(T-k)+87*delta-113*(k-1)>26
    assert 87*delta+27-113*(k-1)>26
    assert all(m%4==0 for m in (T-k,T-1,delta))
    if not run_dp:
        return
    H = set()
    hands = [[],[]]
    for a,b in ((k+1,T),(x-T+1,x-1),(x-T-delta,x-T-1)):
        H.update(range(a,b+1))
        for v in range(a,b+1,4):
            hands[0].extend([v,v+3])
            hands[1].extend([v+1,v+2])
    assert sum(hands[0]) == sum(hands[1])
    turns = []
    scores = [0,0]
    while hands[0] or hands[1]:
        i = len(turns)%2
        turn = []
        while not turn or scores[i]<scores[1-i]:
            v = hands[i].pop()
            scores[i] += v
            turn.append(v)
        turns.append(turn)
    assert scores[0]==scores[1]
    turns.append([x])
    scores,H2 = play(N,turns)
    H.add(x)
    assert abs(scores[0]-scores[1])==x and H2==H and len(H)==h
    assert direct(N,H|set(range(1,k+1)),x-T)
    depth = prefix_depth(N,H,x)
    assert depth==k
    print('N, x, h, turns, depth:',N,x,h,len(turns),depth)


def families():
    count = 0
    for a in range(16):
        for b in range(20):
            k = 1+40*a+696*b
            if k==1:
                continue
            T,delta,h,C = constants(k)
            assert delta==52*a+904*b and 87*delta-113*(k-1)==4*a
            assert 313*k*k < 2*C < 313*(k+1)**2
            for N in [(C+15)//16,(C+15)//16+120,10**12]:
                family(N,k,run_dp=(k==41 or (k==81 and N==(C+15)//16)))
                count += 1
    print('family parameter checks:',count)
    # Consecutive eligible k differ by at most 96.
    assert 696-40*15 == 96
    assert isqrt((32*17218)//313) == 41


if __name__=='__main__':
    examples()
    families()
