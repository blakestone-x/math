"""Exact checks for the high-shape classifier and the reachability bridge."""
from functools import lru_cache
from itertools import combinations


def gap(S):
    return sum(y-x for x,y in zip(S[::2],S[1::2]))


@lru_cache(None)
def literal(S,d):
    if not S:
        return -int(d>0)
    vals = []
    for i,x in enumerate(S):
        v = literal(S[:i]+S[i+1:],abs(x-d))
        vals.append(v if x<d else -v)
    return max(vals)


@lru_cache(None)
def shape(S,d):
    # Normalized offsets from the minimum for even sets, always d<=min.
    D = S[-1]
    if d>gap(S):
        return -1
    if len(S)==2:
        return int(d<D)
    scores = []
    for x in S:
        row = []
        for y in S:
            if x==y:
                continue
            B = tuple(t for t in S if t not in (x,y))
            h = d+y-x
            v = shape(tuple(t-B[0] for t in B),abs(h))
            row.append(v if h>=0 else -v)
        scores.append(min(row))
    return max(scores)


def classified(S,d):
    L = S[0]
    if len(S)==1:
        return int(d<L)
    if len(S)%2==0:
        return 1 if d>L else shape(tuple(t-L for t in S),d)
    if d<=L:
        return 1
    outcomes = []
    for x in S:
        B = tuple(t for t in S if t!=x)
        v = shape(tuple(t-B[0] for t in B),abs(d-x))
        outcomes.append(v if x<d else -v)
    return max(outcomes)


def paired(S,d):
    r,L = len(S)//2,S[0]
    if d>L or (d==0 and r%2):
        return 1
    f = [0,1]
    for i in range(2,len(S),2):
        f.append(f[-1]+1 if S[i]-S[i-2]<=f[-1]+1 else f[-2])
    return 0 if (d+r)%2==0 and d<=f[-1] else -1


def shapes():
    cases,even,odd,unit,extension,fallback = 0,0,0,0,0,0
    assert literal((1,),0)==1 and literal((1,),1)==0
    for D in range(1,11):
        for L in (2*D-1,2*D,2*D+4):
            for mask in range(1<<(D-1)):
                S = (L,)+tuple(L+i for i in range(1,D) if mask>>(i-1)&1)+(L+D,)
                cases += 1
                for d in range(L+D+1):
                    v = literal(S,d)
                    assert v==classified(S,d)
                    if len(S)%2:
                        odd += 1
                        continue
                    even += 1
                    G = gap(S)
                    if G==len(S)//2:
                        assert v==paired(S,d)
                        unit += 1
                        extension += L<max(2*D,d+len(S)//2)
                    if not G<=d<=L:
                        continue
                    for i,x in enumerate(S):
                        y = S[i^1]
                        B = tuple(t for t in S if t not in (x,y))
                        if B and d+y-x>B[0]:
                            assert i>=2 and i%2==0
                            y = S[i-1]
                            B = tuple(t for t in S if t not in (x,y))
                            fallback += 1
                        h = d+y-x
                        assert h>=gap(B) and (d==G or h>gap(B))
                        assert not B or h<=B[0]
                        assert literal(B,h) <= (0 if d==G else -1)
            literal.cache_clear()
    print('boards, even deficits, odd deficits, paired, outside 1246, fallback replies:',
          cases,even,odd,unit,extension,fallback)
    for D in range(3,201):
        m = 2*D-2
        B = (m,m+1,m+D-1,m+D)
        assert literal(B,m)==0
        assert literal(tuple(t+1 for t in B),m)==-1
    print('sharpness families checked:',198)


@lru_cache(None)
def signs(L,p):
    # Dictionary of signed imbalances and a realizing positive part.
    opts = {0:()}
    for v in range(5,L):
        if v!=p:
            opts = {z+e*v:A+((v,) if e==1 else ())
                    for z,A in opts.items() for e in (-1,1)}
    return opts


def reserve(L,H,d):
    if d==0:
        return 1,[4,3]
    if d==1:
        return 2,[3]
    if d<=L-2:
        return 1,[d+1]
    x = max(H)
    a = x-d
    assert 0<=a<=L-2
    return (a,[x]) if a<=2 else (0,[a,x])


def history(N,S,d):
    L = min(S)
    H = set(range(1,N+1))-set(S)
    q,end = reserve(L,H,d)
    R = H-set(end)
    run = set(range(5,L))
    omit = run-R
    assert len(omit)<=1
    hands = [{1},{2}]
    scores = [1,2]
    for x in sorted(R-run-{1,2}):
        i = int(scores[0]>scores[1])
        hands[i].add(x)
        scores[i] += x
    plus = set(signs(L,next(iter(omit),0))[q-scores[0]+scores[1]])
    hands[0] |= plus
    hands[1] |= (run-omit)-plus
    assert sum(hands[0])-sum(hands[1])==q
    picks = []
    scores = [0,0]
    i = 0
    while hands[0] or hands[1]:
        x = min(hands[i])
        hands[i].remove(x)
        picks.append(x)
        scores[i] += x
        if scores[i]>=scores[1-i]:
            i = 1-i
    assert abs(scores[0]-scores[1])==q
    for x in end:
        scores[i] += x
        assert scores[i]>=scores[1-i]
        picks.append(x)
        i = 1-i
    assert picks[:2]==[1,2] and len(picks)==len(H) and set(picks)==H
    assert scores[1-i]-scores[i]==d
    return picks


def reachable():
    radii = []
    for p in [0,*range(5,12)]:
        V = signs(12,p)
        radii.append(next(i-2 for i in range(max(V)%2,100,2) if i not in V))
    assert radii==[46,25,36,23,30,27,24,35]
    print('signed radii at 12:',radii)
    n = 0
    for L in (12,13):
        for N in range(L,2*L-2):
            for mask in range(1<<(N-L)):
                S = {L}|{L+i for i in range(1,N-L+1) if mask>>(i-1)&1}
                H = set(range(1,N+1))-S
                for d in range(sum(H)%2,max(H)+1,2):
                    history(N,S,d)
                    n += 1
    print('literal prescribed-opening histories:',n)
    for S,d in [((13,14,16,17,18,19),15),(tuple(range(13,20)),0),
                (tuple(range(13,19)),11)]:
        n = max(S)+1
        while n%4 not in (0,3):
            n += 1
        assert (sum(S)+d)%2==0
        print('N, S, d, value, picks:',n,S,d,classified(S,d),history(n,S,d))


if __name__=='__main__':
    shapes()
    reachable()
