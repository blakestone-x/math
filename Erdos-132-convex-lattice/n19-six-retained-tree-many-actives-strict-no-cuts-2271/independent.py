"""Tests from the original diameter matrix, not a search for coordinates."""
from itertools import groupby,product,combinations
from fractions import Fraction as F
def ordered(edge):return tuple(sorted(edge))
words=extreme=inc=marks=0
for word in product((0,1),repeat=8):
    runs=[len(list(t)) for s,t in groupby(word)]
    if len(runs)!=4:continue
    # Work in hull order, including every intermediate mate.
    r=word.count(0)+1
    a,b=0,r;rows=[(a,b)]
    for x in word:
        a+=1-x;b+=x
        rows.append((a,b))
    graph=set(rows)
    N=[{v for v in range(10) if ordered((u,v)) in graph} for u in range(10)]
    retained=[rows[0]];j=0
    for l in runs:
        j+=l;retained.append(rows[j])
    K=sorted(set(sum(retained,())))
    assert len(K)==6
    pivots=[(set(u)&set(v)).pop() for u,v in zip(retained,retained[1:])]
    assert sorted(pivots)==[u for u in range(10) if len(N[u])>1]
    possible=set()
    for x,y in combinations(range(10),2):
        if (x,y) in graph:continue
        for u,v in graph:
            if len({x,y,u,v})<4:continue
            if (x<u<y)!=(x<v<y):continue
            a,b,c,d=sorted((x,y,u,v))
            if (a,c) not in graph or (b,d) not in graph:break
        else:possible.add((x,y))
    turn=set()
    for i in range(1,8):
        if word[i]!=word[i-1]:
            ends=(set(rows[i-1])|set(rows[i+1]))-set(rows[i])
            turn.add(ordered(ends))
    assert len(turn)==3 and len(possible)==5
    assert possible==turn|{(0,r-1),(r,9)}
    for x,y in zip(K,K[1:]+K[:1]):
        # Exclude supporting letters themselves; test (2) literally.
        matches={p for p in range(10) if p not in (x,y) and
                 all(v in N[p] or N[p]<=N[v] for v in (x,y))}
        # Apply the extra D-w clearance exactly when the seam pivot is a mate.
        for p in matches-(N[x]&N[y]):
            assert len(N[p])==1 and N[p]==N[x]&N[y]
        matches={p for p in matches if N[p].isdisjoint(N[x]&N[y])}
        assert matches==N[x]&N[y] and len(matches)<=1
        inc+=len(matches)
    siblings=sum(max(0,sum(len(N[y])==1 for y in N[u])-1) for u in pivots)
    assert siblings<=4
    if siblings==4:
        extreme+=1
        assert ordered((pivots[0],pivots[3])) in turn
        assert any(not set(E)<=set(K) for E in turn)
    words+=1
    marks+=len(possible)
print("original words including row reflection:",words,"marks:",marks,
      "eligible double contacts:",inc,"extremal words:",extreme)
assert (words,marks,inc,extreme)==(70,350,280,10)
# Strict comparison 1-XV² > m using a squared rational lower estimate.
D=F('1.37');m=F('.411')
assert 4*(1-D*D/4)*(1-m*m/4)>(1+D*m/2)**2
assert (D*D-1-m*m)**2<3*m*m
assert (1-m)*(2-m)>D*D-1
print("clearance, w and supported-layer rational tests: OK")
