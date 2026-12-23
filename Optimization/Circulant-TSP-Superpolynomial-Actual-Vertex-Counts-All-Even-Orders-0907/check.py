from itertools import product
from math import gcd
from collections import Counter

def dist(a,m):return min(a%m,-a%m)
def good(lens):
    q=len(lens)
    for c in product(range(-q,q+1),repeat=q):
        if sum(map(abs,c))<=q and c!=(-1,)*q:
            if abs(sum((a+1)*b for a,b in zip(c,lens)))<=2*q:return False
    return True

def path(m,lens):
    P=list(range(m))
    for ell in lens:
        v=P[-1];x=v-ell
        i=P.index(x)
        assert P[i+1]==x+1
        P=P[:i+1]+P[i+1:][::-1]
        assert P[-1]==v-ell+1
    assert sorted(P)==list(range(m))
    s=1+sum(a-1 for a in lens)
    assert P[-1]==m-s
    C=Counter(dist(P[(i+1)%m]-P[i],m) for i in range(m))
    assert C==Counter({1:m-1-len(lens),s:1,**{x:1 for x in lens}})
    return P

def lift(d,m,P):
    n=d*m; assert d>=2 and d&(d-1)==0 and m%2
    inc=[]; counts=Counter()
    for i in range(m):
        delta=(P[(i+1)%m]-P[i])%m
        r=dist(delta,m); odd=i==m-1
        ell=r if bool(r%2)==odd else m-r
        C=ell if ell%m==delta else -ell
        assert C%m==delta and bool(C%2)==odd
        inc.append(C);counts[ell]+=1
    C=sum(inc);assert C%m==0 and C%2
    J=next(j for j in range(m+1) if (m-2*j+C//m)%d==0)
    E=[-1]*J+[1]*(m-J)
    cur=P[0]; tour=[]
    for j in range(m):
        assert cur%m==P[j]
        # A coset traversal with endpoint E[j]*m: walk in direction -E[j].
        for a in range(d):tour.append((cur-a*E[j]*m)%n)
        end=tour[-1]; assert (end-cur-E[j]*m)%n==0
        cur=(end+inc[j])%n
    assert cur==P[0] and sorted(tour)==list(range(n))
    actual=Counter(dist(tour[(i+1)%n]-tour[i],n) for i in range(n))
    counts[m]=n-m; assert actual==counts,(d,m,actual,counts)
    return counts

checks=0; gs=0
for m in (101,151,255,301,511,1001,2025):
    for q in (2,3):
        L=m//(16*q)
        if L<2:continue
        goodsets=[]
        for lens in product(range(L,2*L+1),repeat=q):
            if lens!=tuple(sorted(lens)) or not good(lens):continue
            goodsets.append(lens)
            if len(goodsets)>=10:break
        for lens in goodsets:
            assert max(lens)*q<m//2
            P=path(m,lens);gs+=1
            d=2
            while d<=m and d*m<=1000000:
                lift(d,m,P); checks+=1;d*=2
print('PASS',gs,'good signed-relation tuples and',checks,'exact all-vertex coset lifts')
