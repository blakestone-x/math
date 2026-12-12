"""Whole-turn minimax checks; use Python 3.9 or later with assertions."""
from functools import cache
from itertools import combinations, product
from collections import Counter

counts = Counter()
trace = Counter()

@cache
def val(S,d):
    if not S: return -int(d!=0)
    if sum(S)<d: return -1
    # Enumerate complete turns, not individual picks; largest can be placed last.
    best=-1
    for k in range(1,len(S)+1):
        if k>1 and sum(S[:k-1])>=d: break
        for A in combinations(S,k):
            t=sum(A)
            if t<d or (k>1 and t-A[-1]>=d): continue
            B=tuple(x for x in S if x not in A)
            v=-val(B,t-d)
            best=max(best,v)
            if best==1: return 1
    return best



def gamma(C):
    return sum(b-a for a,b in zip(C[::2], C[1::2]))


def loss_trace(S, initial_d):
    """All choices by the original mover; only the specified responses."""
    L, D = S[0], S[-1]-S[0]
    assert L >= max(2*D, initial_d + len(S)//2)
    assert all(S[i+2] - S[i] >= 3 for i in range(0,len(S)-2,4))

    @cache
    def visit(C, d, template):
        k = len(C)//2
        G = gamma(C)
        assert d > 0 and d+G <= L and (d+sum(C))%2 == 0
        if template:
            P = S[:len(C)]
            delta = sum(C)-sum(P)
            assert delta >= 0 and d-delta >= 2+k%2
            if P:
                M = P[-1]
                assert all(u in P or u>M for u in C)
        else:
            assert d > G
        if not C:
            trace["terminal"] += 1
            return
        for i,x in enumerate(C):
            assert x >= d
            A = C[:i]+C[i+1:]
            # Γ safeguard: after entering this branch the template is unnecessary.
            if d>G:
                y = C[i^1]
                B = tuple(u for u in A if u!=y)
                assert gamma(B) == G-abs(x-y)
                trace["partner"] += 1
                visit(B,d+y-x,False)
                continue
            assert template
            y = A[-1]
            assert y>=M-1
            if y==M-1 and k%2==0 and d-delta==2:
                assert C[:-1]==P[:-1] and x==C[-1] and x>=M
                z = P[-3]
                assert z<=M-3 and x-d-z==M-2-z>0
                B = tuple(u for u in A if u!=z)
                assert G+gamma(B)+abs(x-z)<=2*D
                assert y-(x-d-z)==z+1
                assert B[-1]==y
                trace["four_pick"] += 1
                if x>M:
                    trace["four_pick_after_replacement"] += 1
                for w in B[:-1]:
                    assert w<=z-1
                    C2 = tuple(u for u in B[:-1] if u!=w)
                    assert sum(C2)-sum(P[:-4])==z-1-w
                    visit(C2,z+1-w,True)
            else:
                B = A[:-1]
                h = d+y-x
                assert G+gamma(B)+abs(x-y)<=2*D
                assert h-(sum(B)-sum(P[:-2]))==d-delta+2*y-2*M+1
                trace["ordinary"] += 1
                visit(B,h,True)

    visit(S,initial_d,True)
    visit.cache_clear()


def build(gaps,height):
    bases = [height]
    for step in gaps:
        assert step >= 2
        bases.append(bases[-1]+step)
    return tuple(a+j for a in bases for j in (0,1))


def classify(gaps,extra=0):
    r, D = len(gaps)+1, sum(gaps)+1
    S = build(gaps,2*D+r-1+extra)
    v = val(S,2)
    if r%2:
        assert v==-1
        counts["odd_loss"] += 1
    elif 2 in gaps[::2]:
        assert v==0 and val(S[:-1],S[-1]-2)==0
        counts["touch_draw"] += 1
    else:
        assert v==-1
        counts["no_touch_loss"] += 1
    val.cache_clear()


for length,steps in [(0,(2,)),(1,range(2,15)),(2,(2,3,7,11)),
                     (3,(2,3,4,7,15)),(4,(2,3)),(5,(2,3))]:
    for gaps in product(steps,repeat=length):
        classify(gaps)
for gaps in [(2,7,16,4,13),(9,2,2,10,15),(14,3,60,4,2),
             (9,2,5,2,4),(100,2,13,5,21),(3,5,4,3,6)]:
    classify(gaps,17)
for gaps,expected in [((3,2,3),-1), ((2,3,3),0)]:
    assert val(build(gaps,30),2)==expected
print("Deficit two, complete-turn minimax:",sorted(counts.items()))

tested = 0
for r in range(1,8):
    for gaps in product((2,3,5) if r<=5 else (2,3),repeat=r-1):
        if 2 in gaps[::2]:
            continue
        D = sum(gaps)+1
        for d in (2+r%2,4+r%2,2*D+r):
            S = build(gaps,max(2*D,d+r))
            loss_trace(S,d)
            if r<=5:
                assert val(S,d)==-1
                val.cache_clear()
                tested += 1
assert trace["four_pick_after_replacement"]>0
print("Additional no-contact full-turn comparisons:",tested)
print("Loss-strategy trace:",sorted(trace.items()))
