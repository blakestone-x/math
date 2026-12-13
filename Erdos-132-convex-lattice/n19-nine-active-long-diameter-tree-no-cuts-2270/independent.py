"""Independent referee checks for 2270. Python 3, no dependencies."""
from itertools import combinations
from collections import Counter
from fractions import Fraction as Q
def pair(x,y):return frozenset((x,y))
A=Counter();B=Counter();screens=Counter();reads=0
for t in (0,2,3,4,5,6,7):
    r=8 if t else 9
    ring=[*range(1,r+1,2),*range(2,r+1,2)]
    D={pair(z,z+1) for z in range(1,r)}
    if t:
        ring.insert(1+ring.index(t-1),0)
        D.add(pair(t,0))
    # Derive in the original graph by diagonal-sum test against each disjoint D.
    def mark(e):
        for q in D:
            if q&e:continue
            a,b,c,d=[u for u in ring if u in e|q]
            diagonals={pair(a,c),pair(b,d)}
            if e not in diagonals and not diagonals<=D:return False
        return True
    M={e for e in map(frozenset,combinations(ring,2)) if e not in D and mark(e)}
    red=[z for z in ring if z]
    T={pair(z,red[j-1]) for j,z in enumerate(red)}
    assert len(M)==r-1 and not M&T and not T&D,(r,t,M)
    # Every oriented triangle of disjoint active diameters; sort its endpoints in hull order.
    R=set()
    for d in combinations(D,3):
        ends=set().union(*d)
        if len(ends)!=6:continue
        for b in ends:
            ix=ring.index(b)
            for sign in [1,-1]:
                l=[ring[(ix+sign*j)%9] for j in range(9)]
                B0,P,K,F,Q0,O=[y for y in l if y in ends]
                assert {pair(B0,F),pair(P,Q0),pair(K,O)}==set(d)
                need=frozenset([pair(B0,P),pair(P,K),pair(F,Q0)])
                for x in {pair(B0,Q0),pair(P,F)}&M:
                    if need<=T:R.add((need,x))
    reads+=len(R)
    for z in range(1<<(2*r-1)):
        e=sum(z>>h&1 for h in range(r-1));J=(z>>(r-1)).bit_count()
        if e+J<11 or J>9:continue
        marks={x for a,x in enumerate(M) if z>>a&1}
        active={x for a,x in enumerate(T,r-1) if z>>a&1}
        screens['eligible']+=1
        if any(x in marks and need<=active for need,x in R):continue
        sel={a for a in range(2,r) if pair(a-1,a+1) in active}
        o=J-len(sel);eps=int(t in {2,r-1})
        assert e==len(marks)
        for i in range(1,11):
            b=10-i
            if e+J+b<20 or J>b:continue
            assert i<=3 and (i!=3 or r==9)
            A[r,t,i]+=1
            # Enumerate k,F instead of eliminating; direct count all possible neighbor slots.
            nslots=0
            for p in sel:
                for U in (p-1,p+1):
                    if any(pair(U,y) in D and sum(y in edge for edge in D)==1 for y in ring):
                        nslots+=1
            for F in range(len(sel),min(b-o,9)+1):
                for k in range(1,b+1):
                    if eps+F+b-k+3*i+(i==3)<20:continue
                    if 2*len(sel)>2*k+2*(b-F)+nslots:continue
                    break
                else:continue
                break
            else:continue
            B[r,t,i]+=1
            assert M==marks and o==1
            if t:
                tt=t;ss=sel
                if tt>4:tt=9-tt;ss={9-l for l in ss}
                assert (tt,ss)==((2,{2,3,6}) if i==1 else (3,{2,3,4,6}))
print('eligible masks, distinct local reading restrictions',screens['eligible'],reads)
print('before incidence',sum(A.values()),sorted(A.items()))
print('after incidence',sum(B.values()),sorted(B.items()))
assert sum(B.values())==14
# Direct rational root signs and parity-row bounds.
def polynomial(t):
    return 16*t*(2*t-1)**2*(4*t-1)**2*(
        4*(1-t)*(1+1/(2*(2*t-1)*(4*t-1)))
        -1/(16*t*(2*t-1)**2)-1/(4*t-1)**2-1/(2*(2*t-1)*(4*t-1)))
shift=[-5,-44,96,1728,5888,8192,4096]
for t in map(Q,range(1,8)):
    assert polynomial(t)==-sum(x*(t-Q(3,4))**i for i,x in enumerate(shift))
a,b=Q(8997955,10**7),Q(8997956,10**7)
assert polynomial(a)>0>polynomial(b)
for _ in range(25):
    c=(a+b)/2
    if polynomial(c)>0:a=c
    else:b=c
def p(t):return 1/(2*(2*t-1)*(4*t-1))
def X(t):return 1/(16*t*(2*t-1)**2)
def Y(t):return 1/(4*t-1)**2
assert p(a)<Q(13,100)*(Q(13,100)+Q(1732,1000))
# D² - chord(5)² = p(4t-1); D² - chord(7)² = p(16t²-12t+2).
bounds=[(X(b),X(a)),(Y(b),Y(a)),
    (1-p(a)*(16*b*b-12*b+1),1-p(b)*(16*a*a-12*a+1)),
    (4*a*X(b),4*b*X(a)),(4*a*Y(b),4*b*Y(a)),
    (1-p(a)*(4*b-2),1-p(b)*(4*a-2)),
    ((4*a-1)**2*X(b),(4*b-1)**2*X(a))]
from math import isqrt
def floor(w):return isqrt(w.numerator//w.denominator)
print('root floor on 10^12',floor(a*a*10**24),floor(b*b*10**24))
print('low floors on 10^6',[floor(lo*10**12) for lo,hi in bounds])
for (lo,hi),x in zip(bounds,[329,384,490,625,729,784,856]):
    assert Q(x,1000)**2<lo<=hi<Q(x+1,1000)**2
