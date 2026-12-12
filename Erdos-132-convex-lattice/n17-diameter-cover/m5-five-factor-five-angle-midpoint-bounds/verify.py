#!/usr/bin/env python3
"""Optional midpoint Gram refinement of the five-angle atlas."""
from itertools import combinations
from fractions import Fraction as Q
from functools import lru_cache
PAT=(
 ((0,0),(1,0),(2,0),(3,0),(5,0)),
 ((0,0),(1,0),(3,0),(4,0),(5,0)),
 ((0,0),(2,0),(3,0),(4,0),(6,0)),
 ((0,0),(0,Q(1,2)),(1,0),(1,Q(1,2)),(2,0)),
 ((0,0),(0,Q(1,2)),(1,0),(2,0),(2,Q(1,2))),
 ((-1,0),(0,0),(0,Q(1,3)),(0,Q(2,3)),(1,0))
)
def dif(A,B):
    m=A[0]-B[0];a=(A[1]-B[1])%1
    return min((m,a),(-m,(-a)%1))
from itertools import permutations
import sympy as S
X=S.symbols('x y z w v')
pairs=tuple(combinations(range(5),2))
I={p:i for i,p in enumerate(pairs)}
P0=tuple(tuple(I[tuple(sorted((p[i],p[j])))] for i,j in pairs) for p in permutations(range(5)))
def canon(w):
    def ren(v):
        a={}
        return tuple(a.setdefault(x,len(a)) for x in v)
    return min(ren(tuple(w[i] for i in p)) for p in P0)
def gram(T):
    def d(i,j):return X[T[I[tuple(sorted((i,j)))]]] if i!=j else S.Integer(0)
    return S.Matrix([[d(0,i)+d(0,j)-d(i,j) for j in range(1,5)] for i in range(1,5)])
def dim(B):
    if B.contains(S.Integer(1)):return -1
    lead=[f.monoms(order='grevlex')[0] for f in B.polys]
    for j in range(5):
      for C in combinations(range(4),j):
        if all(any(u[i] for i in C) for u in lead):return 4-j
    raise AssertionError(B)

FIXED = {
 10: ('01236','01246','01247','01357'),
 11: ('01236','01246','01247','01248','01358','01367'),
 12: ('01249',),
}

def metric_template(ds):
    D=sorted(set(ds))
    assert len(D)==5
    return canon(tuple(D.index(a) for a in ds))

@lru_cache(maxsize=None)
def normalized_dimensions(C):
    G=gram(C)
    F=sorted({S.expand(G.extract(A,B).det()) for A in combinations(range(4),3)
              for B in combinations(range(4),3)},key=str)
    ds=[]
    for a in X:
        B=S.groebner([f.subs(a,1) for f in F],*[x for x in X if x!=a],
                      domain=S.QQ,order='grevlex')
        ds.append(dim(B))
    return tuple(ds)

def main():
    print('SymPy',S.__version__)
    for i,p in enumerate(PAT,1):
        C=metric_template([dif(p[a],p[b]) for a,b in pairs])
        ds=normalized_dimensions(C)
        assert ds==((1,1,2,1,2,2)[i-1],)*5
        print('family',i,C,ds)
    for h,words in FIXED.items():
        for w in words:
            T=list(map(int,w))
            C=metric_template([min(T[b]-T[a],h-T[b]+T[a]) for a,b in pairs])
            ds=normalized_dimensions(C)
            exceptional=(h,w) in ((10,'01246'),(10,'01357'))
            assert ds==((1,1,2,2,2) if exceptional else (1,1,1,1,1))
            if exceptional:
                # If class 0 has zero length, 01=02=0 and 03 shares class 1
                # with 12; the first four midpoints coincide.
                assert [C[I[e]] for e in ((0,1),(0,2),(0,3),(1,2))]==[0,0,1,1]
                assert {C[I[i,4]] for i in range(4)}=={2,3,4}
            print('fixed',h,w,C,ds)
    assert normalized_dimensions.cache_info().currsize==11
    print('unique templates',normalized_dimensions.cache_info().currsize)
if __name__=='__main__':
    main()
