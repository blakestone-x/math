"""Exact no-cut examples with J actually positive, including internal-I second rank."""
from fractions import Fraction as F
from collections import Counter
from itertools import combinations
def arc(t):
    return (1-t*t)/(1+t*t),2*t/(1+t*t)
def d(x,y):
    return (x[0]-y[0])**2+(x[1]-y[1])**2
def check(k,both,i):
    A=[(F(0),F(0)),(F(4,3),F(0))]
    left=[arc(F(x,10*k)) for x in range(-k,k+1)]
    right=[(F(4,3)-x,y) for x,y in left] if both else []
    B=left+right
    I=[(F(2,3),F(j,50)) for j in range(i)]
    P=A+B+I
    n=len(P)
    w=i+2
    D=d(*A)
    assert D>1 and len(set(P))==n
    count=Counter(d(x,y) for x,y in combinations(P,2))
    assert count[D]==1 and count[1]==len(B)
    assert all(d(x,y)<1 for x,y in combinations(B+I,2))
    assert all(d(x,y)<1 for x in I for y in A)
    assert all(d(x,y)==1 for x,y in [(x,A[0]) for x in left]+[(x,A[1]) for x in right])
    t,r=1+both,both
    D0=sorted(count,reverse=True)
    assert D0[:2]==[D,1]
    J=max(0,(n-3*w)//(6*w))
    assert J>0 and len(D0)>=J+2
    for j,z in enumerate(D0[2:],1):
        assert 2*count[z]<=4*j*(t+2*r)+12+(9*j+8)*i
        if j<=J:assert count[z]<=n
    if i>=3:
        levels=Counter(d(x,y) for x,y in combinations(I,2))
        assert levels[sorted(levels,reverse=True)[1]]<=2*i
    return J,len(D0)-2
if __name__=='__main__':
    if not __debug__:raise RuntimeError
    T=[check(k,both,i) for k in (30,42,57) for both in (0,1) for i in (0,3,4)]
    print('cases / positive prefix tests / realized subunit ranks:',len(T),sum(x for x,y in T),sum(y for x,y in T))
