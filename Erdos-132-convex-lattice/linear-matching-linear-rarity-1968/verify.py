from fractions import Fraction as Q
from itertools import combinations
for eta,n in ((0,2048),(Q(1,256),2048*256)):
    slack=Q(57,2)*(1-Q(5,2048)-eta)-56*Q(129,256)
    assert slack*n>=150
    print('eta',eta,'minimum margin',slack*n)
assert 5*1274**2<2**23
assert Q(2048,5)*(1-Q(1,5))>=2

def compatible(e,f):
    a,b=e
    c,d=f
    return bool(set(e)&set(f)) or a<c<b<d or c<a<d<b
def cliques(edges,chosen=()):
    yield chosen
    for j,e in enumerate(edges):
        yield from cliques([f for f in edges[j+1:] if compatible(e,f)],chosen+(e,))
def independent(S,edges):
    return all(x not in S or y not in S for x,y in edges)
def forest(A,edges):
    sets=[{x} for x in A]
    for x,y in edges:
        X=next(s for s in sets if x in s)
        Y=next(s for s in sets if y in s)
        if X is Y:return False
        X.update(Y)
        sets.remove(Y)
    return True
total=trees=0
for m in range(2,10):
    A=set(range(m))
    for edges in cliques(list(combinations(range(m),2))):
        if set(x for e in edges for x in e)!=A:continue
        total+=1
        for x,y in edges:
            left=set(range(x+1,y))
            assert independent(left,edges)
            assert independent(A-left-{x,y},edges)
        if forest(A,edges):
            trees+=1
            assert any(independent(H,edges) and independent(A-H,edges)
                       for i,j in combinations(range(m),2)
                       for H in [set(range(i,j))])
print('PASS graphs',total,'forests',trees)
