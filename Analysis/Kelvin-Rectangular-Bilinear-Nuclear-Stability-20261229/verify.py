"""Exact equality tests for small matrices of rank at most two (integer Gram discriminant)."""
from itertools import product
from math import isqrt
def transpose(A):return tuple(zip(*A))
def extremal(A):
    nonzero=[i for i,row in enumerate(A) if any(row)]
    if not nonzero:return True
    if len(nonzero)!=2:return False
    x,y=(A[i] for i in nonzero)
    S=[i for i,v in enumerate(x) if v];T=[i for i,v in enumerate(y) if v]
    return len(S)==2 and S==T and len({abs(x[i]) for i in S}|{abs(y[i]) for i in S})==1 and sum(a*b for a,b in zip(x,y))==0

checks=eq=0
for n in range(1,6):
 for a in product((-1,0,1),repeat=2*n):
    A=(a[:n],a[n:])
    B=max(sum(abs(sum(v*s for v,s in zip(row,y))) for row in A) for y in product((-1,1),repeat=n))
    g=sum(x*x for x in A[0]);h=sum(x*x for x in A[1]);t=sum(x*y for x,y in zip(*A))
    # 2 B² = nuclear² = g+h+2 sqrt(gh-t²), compared exactly.
    d=2*B*B-g-h
    actual=d>=0 and d*d==4*(g*h-t*t)
    assert actual==extremal(A),(A,B,d)
    checks+=1;eq+=actual
print('Exact small rectangular equality checks:',checks,'equality:',eq)
