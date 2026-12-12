"""Exhaust the 61-node symbolic tree; independently test outcomes and pair policies."""
from functools import lru_cache
from itertools import combinations
assert __debug__

# High value m+i is represented by its offset i; the low constants are separate.
# Each row: second witness offset j -> final chosen high offset u.
rows={
  1:{3:4,4:3,5:3,6:3},
  2:{3:4,4:3,5:3,6:3},
  3:{2:4,4:2,5:6,6:5},
  4:{3:1,5:6,6:5},
  5:{4:6,6:4},
  6:{5:3},
}
high=set(range(1,7))
nodes=1
for i in sorted(high):
    nodes+=1
    if i<=2:
        b=3-i
        small=5
    else:
        b=i-2
        small=2
    assert b in high-{i} and small < 5+i
    gap=b+small-i
    avail=high-{i,b}
    if i<=2:
        assert 0<gap<5+min(avail)
        js=avail
    else:
        assert gap==0
        js={j for j in avail if j>b}
    assert js==rows[i].keys()
    for j in sorted(js):
        nodes+=1
        u=rows[i][j]
        assert u in avail-{j}
        extra=5-small
        assert extra<5+j-gap
        lead=u+extra-j+gap
        a,b2=sorted(avail-{j,u})
        assert 0<lead<5+a and lead>=b2-a
        nodes+=2
assert nodes==61
print('PASS: symbolic mixed tree,',nodes,'nodes; valid for all integers m >= 5.')

@lru_cache(None)
def val(A,d):
    if not A:return 0 if not d else -1
    choices=[]
    for i,x in enumerate(A):
        B=A[:i]+A[i+1:]
        choices.append(val(B,d-x) if x<d else -val(B,x-d))
    return max(choices)
for m in (5,6,7,8):
    A=(2,3,m-1)+tuple(range(m+1,m+7))
    assert val(A,m-1)==int(m>=7)
    print('m =',m,'atomic outcome',val(A,m-1))

def partitions(A):
    if not A:
        yield ()
        return
    for i in range(1,len(A)):
        for p in partitions(A[1:i]+A[i+1:]):
            yield ((A[0],A[i]),)+p

@lru_cache(None)
def plays(P,L):
    if not P:return L>=0
    if L<0:return False
    for i,(x,y) in enumerate(P):
        Q=P[:i]+P[i+1:]
        for u,v in ((x,y),(y,x)):
            if u<L or v<u-L or not plays(Q,L-u+v):return False
    return True

pairs=states=0
for k in range(1,5):
    for A in combinations(range(1,11),2*k):
        d0=sum(y-x for x,y in zip(A[::2],A[1::2]))
        ps=list(partitions(A))
        for L in range(12):
            ok=False
            for p in ps:
                d=sum(y-x for x,y in p)
                pred=d<=L<=min(y for x,y in p)-d
                assert plays(p,L)==pred
                ok|=pred
                pairs+=1
            assert ok==(d0<=L<=A[1]-d0)
            states+=1
print('PASS:',pairs,'fixed-matching tests and',states,'optimized support/lead tests.')
