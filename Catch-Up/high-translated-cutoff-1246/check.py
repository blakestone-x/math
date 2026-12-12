"""Complete-turn minimax plus traces of both strategy invariants (Python 3.9+)."""
from collections import Counter
from functools import cache
from itertools import combinations, product

totals = Counter()
trace = Counter()


@cache
def val(S, d):
    if not S:
        return -int(d > 0)
    if sum(S) < d:
        return -1
    # A subset can be a completed turn iff its largest can go last.
    best = -1
    for j in range(1, len(S)+1):
        if j > 1 and sum(S[:j-1]) >= d:
            break
        for T in combinations(S, j):
            score = sum(T)
            if score < d or (j > 1 and score-T[-1] >= d):
                continue
            R = tuple(x for x in S if x not in T)
            best = max(best, -val(R, score-d))
            if best == 1:
                return best
    return best


def gamma(C):
    return sum(y-x for x,y in zip(C[::2], C[1::2]))


def limits(S):
    f = [0, 1]
    for i in range(2, len(S), 2):
        gap = S[i]-S[i-2]
        f.append(f[-1]+1 if gap <= f[-1]+1 else f[-2])
        assert abs(f[-1]-f[-2]) == 1 and f[-1] >= 0
    return f


def strategy(S):
    L, D = S[0], S[-1]-S[0]
    r = len(S)//2
    f = limits(S)
    assert L >= 2*D and gamma(S)==r

    @cache
    def lose(C, d, mode):
        k = len(C)//2
        G = gamma(C)
        assert d>0 and d+G<=L
        if mode == "partner":
            assert d>G
        else:
            odd = mode == "odd"
            assert (sum(C)+d)%2 == odd
            P = S[:2*k]
            b = (1+k%2) if odd else (f[k]+2)
            delta = sum(C)-sum(P)
            assert delta>=0 and d-delta>=b
            if C:
                M = P[-1]
        if not C:
            trace["loss_terminal"] += 1
            return
        for i,x in enumerate(C):
            assert x>=d
            A = C[:i]+C[i+1:]
            if d>G:
                y = C[i^1]
                B = tuple(u for u in A if u!=y)
                assert gamma(B)==G-abs(x-y)
                trace["partner"] += 1
                lose(B,d+y-x,"partner")
                continue
            y = A[-1]
            assert y>=M-1
            prev = (1+(k-1)%2) if odd else (f[k-1]+2)
            if y==M-1 and d-delta==b and prev==b+1:
                assert k>=2 and C[:-1]==P[:-1] and x==C[-1]>=M
                z = P[-3]
                before = (1+(k-2)%2) if odd else (f[k-2]+2)
                assert before==b and M-z>b
                assert x-d-z==M-b-z>0
                assert y-(x-d-z)==z+b-1
                trace["loss_double_"+mode] += 1
                if x>M:
                    trace["loss_replaced_top"] += 1
                for w in P[:-3]:
                    assert w<=z-1
                    B = tuple(u for u in P[:-3] if u!=w)
                    assert sum(B)-sum(P[:-4])==z-1-w
                    lose(B,z+b-1-w,mode)
            else:
                h = d+y-x
                B = A[:-1]
                assert h>0 and G+gamma(B)+abs(x-y)<=2*D
                assert h-(sum(B)-sum(P[:-2]))==d-delta+2*y-2*M+1
                trace["loss_ordinary"] += 1
                lose(B,h,mode)

    def forbidden(C,h,us):
        k = len(C)//2
        if not C or us or f[k]!=f[k-1]+1:
            return False
        P = S[:len(C)]
        return C[:-1]==P[:-1] and h+sum(C)-sum(P)==f[k]

    @cache
    def safe(C,h,us):
        # h is signed deficit of the protected player; us means that player acts.
        k = len(C)//2
        P = S[:len(C)]
        T = h+sum(C)-sum(P)
        G = gamma(C)
        assert abs(h)+G<=L and (h+sum(C))%2==0
        assert (h>=0 if us else h<=0)
        assert T<=f[k] and not forbidden(C,h,us)
        if not C:
            assert h<=0
            trace["safe_terminal"] += 1
            return
        if h < -G:
            trace["safe_partner"] += 1
            lose(C,-h,"partner")
            return
        assert abs(h)<=G
        M = P[-1]
        if us:
            plays = [(x,C[-1]) for x in C[:-1]]
        else:
            plays = [(x,C[-1] if x!=C[-1] else C[-2]) for x in C]
        for x,y in plays:
            assert (y if us else x)>=abs(h)
            B = tuple(u for u in C if u not in (x,y))
            v = h+x-y
            nxt = v>0 or (v==0 and us)
            W = v+sum(B)-sum(P[:-2])
            assert G+gamma(B)+abs(x-y)<=2*D
            assert W==T+2*(M-y)-1 and W<=f[k-1]
            if not forbidden(B,v,nxt):
                trace["safe_ordinary"] += 1
                if v==0:
                    trace["safe_tie_"+str(nxt)] += 1
                safe(B,v,nxt)
                continue
            trace["tie_repair"] += 1
            assert k>=2 and not us and v==0 and y==M
            N = P[-3]
            assert M-N==f[k] and B[-1]==M-1
            assert h+x==M and M-1 in C
            # Play M-1 first, then M on the same turn. Opponent picks w.
            for w in B[:-1]:
                v2 = 1+w-M
                R = tuple(u for u in B[:-1] if u!=w)
                assert v2<0 and v2+sum(R)-sum(P[:-4])==-f[k]
                safe(R,v2,False)

    def start(d):
        assert d+r<=L
        if (r+d)%2:
            if d:
                lose(S,d,"odd")
            else:
                for x in S[:-1]:
                    B = tuple(u for u in S[:-1] if u!=x)
                    lose(B,S[-1]-x,"odd")
        elif d>f[-1]:
            lose(S,d,"even")
        else:
            safe(S,d,True)
            safe(S,-d,False)

    return start


def test(gaps, extra, direct):
    a = [0]
    for g in gaps:
        assert g>=2
        a.append(a[-1]+g)
    r = len(a)
    D = a[-1]+1
    L = 2*D+extra
    S = tuple(L+x+j for x in a for j in (0,1))
    f = limits(S)[-1]
    start = strategy(S)
    totals["boards"] += 1
    if direct:
        totals["minimax_boards"] += 1
    for d in range(L-r+1):
        expected = (1 if d==0 and r%2 else 0 if (r+d)%2==0 and d<=f else -1)
        start(d)
        totals["strategy_positions"] += 1
        if direct:
            assert val(S,d)==expected, (gaps,L,d,expected,val(S,d))
            if expected>=0:
                assert -val(S[:-1],S[-1]-d)==expected
            totals["minimax_positions"] += 1
    val.cache_clear()


assert val((),0)==0 and val((),1)==-1
for r in range(1,6):
    for gaps in product((2,3,4,6),repeat=r-1):
        test(gaps,0,True)
for gaps in [(2,3,4,5,6),(3,2,2,7,11),(6,2,3,2,9),(2,2,2,2,2),
             (2,8,2,4,11),(2,3,18,2,3),(10,2,3,4,2),(3,2,4,2,4)]:
    test(gaps,3,True)
for gaps in [(2,)*7,(3,2,4,2,9,4,3),(2,3,4,5,6,7,8),(2,2,8,4,2,3,4)]:
    test(gaps,0,False)
assert trace["tie_repair"] and trace["loss_double_even"] and trace["loss_double_odd"]
print("Complete-turn minimax and strategy tests:", sorted(totals.items()))
print("Cached strategy branch counts:",sorted(trace.items()))
