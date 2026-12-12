"""Exhaustive branching tree from the two circles of size 3, rooted at label 1.
Advance still-unsplit directed arcs without reading any terminal permutation."""
from collections import Counter
C=Counter()
def descend(a,live):
    n=len(a)
    C['rows']+=1
    ix={u:i for i,u in enumerate(a)}
    # Live iff the current old arc has had no internal insertion since birth.
    # Every such arc was present, in birth order, already at max(endpoint).
    check={}
    for j,x in enumerate(a):
        for l in range(1,(n+1)//2):
            y=a[(j+l)%n]
            t=max(x,y)
            if t>max(3,2*l) and all(a[(j+p)%n]<t for p in range(1,l)):
                check[l,x,y]=t
    assert live==check
    if n==9:
        C['leaves']+=1
        return
    t=n+1
    for k in range(n):
        b=a[:k+1]+(t,)+a[k+1:]
        claimed=set()
        next_live={}
        for (l,x,y),u in live.items():
            place=(k-ix[x])%n
            if place>=l:
                next_live[l,x,y]=u
                continue
            C['splits']+=1
            for h,left,right in [(place+1,x,t),(l-place,t,y)]:
                assert 1<=h<=l and t>2*h
                if l>1 and h==l:continue
                assert abs(right-left)<=abs(x-y)+t-u
                # Stronger: even charging EVERY qualifying child is injective at fixed l.
                assert (l,h,left,right) not in claimed
                claimed.add((l,h,left,right))
                sx=a[(ix[right]-l)%n] if right!=t else left
                sy=a[(ix[left]+l)%n] if left!=t else right
                assert (x,y)==(sx,sy)
                C['charges']+=1
        for h in range(1,(t+1)//2):
            for x,y in [(t,b[(k+1+h)%t]),(b[(k+1-h)%t],t)]:
                assert (h,x,y) not in next_live
                next_live[h,x,y]=t
        assert all((h,x,y) in next_live for l,h,x,y in claimed)
        descend(b,next_live)
for seed in [(1,2,3),(1,3,2)]:descend(seed,{})
assert C['leaves']==40320
print('PASS: direct forward history tree and unique parent per fixed length')
for k in sorted(C):print(k,C[k])
