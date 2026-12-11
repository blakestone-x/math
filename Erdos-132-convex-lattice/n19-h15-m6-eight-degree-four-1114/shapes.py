"""Graph-shape partition of the eight-endpoint six-diameter universe."""
from collections import Counter
from generate import n,solve

def paths_by_shape(U):
    A={}
    for x,y in U:
        A.setdefault(x,[]).append(y); A.setdefault(y,[]).append(x)
    assert len(A)==8 and len(U)==6
    seen=set(); names=[]
    for a in sorted(A):
        if a in seen:continue
        Q=[a];seen.add(a); V=[]
        while Q:
            u=Q.pop(); V.append(u)
            for v in A[u]:
                if v not in seen:seen.add(v);Q.append(v)
        assert sum(len(A[u]) for u in V)==2*(len(V)-1)
        B=[u for u in V if len(A[u])>=3]
        if not B:names.append('P'+str(len(V)))
        elif len(B)==1:
            limbs=[]
            for v in A[B[0]]:
                before=B[0];length=1
                while len(A[v])==2:
                    v,before=next(u for u in A[v] if u!=before),v
                    length+=1
                assert len(A[v])==1
                limbs.append(length)
            names.append('Y'+str(tuple(sorted(limbs))).replace(' ',''))
        else:
            assert len(B)==2 and all(len(A[v])==3 for v in B)
            assert len(V)==6 and B[0] in A[B[1]]
            names.append('double-star')
    assert len(names)==2
    return tuple(sorted(names))

assert n==15
C=Counter(paths_by_shape(U) for U in solve(6) if len(set(sum(U,())))==8)
assert sum(C.values())==1851
for s,k in sorted(C.items()):print(' + '.join(s),k)
