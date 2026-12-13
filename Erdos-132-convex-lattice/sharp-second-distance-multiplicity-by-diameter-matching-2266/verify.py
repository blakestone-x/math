"""Standard-library finite checks for the integer envelope."""
from itertools import combinations
def bound(n,v):
    return min(2*n-2*v,n+2*v+(n>4*v+1))
def forest(n,v):
    return min(2*n-2*v,n+2*v)
count=0
for t in range(2,10001):
    assert t-(t>=3)<=2*(t//2)
for v in range(2,32):
    for n in range(2*v,6*v+5):
        for a in range(2*v,n+1):
            f=n-a
            for T in range(2,a+1):
                u=a-T
                # We relax the forest ledger by allowing the least k
                # consistent with T-k<=2v and k=0 only for matchings.
                for cyclic in (0,1):
                    if cyclic:
                        if T%2==0 or T>2*v+1:continue
                        k=0
                    else:
                        k=0 if T==a==2*v else max(1,T-2*v)
                    high=n+min(T,f)-u-k
                    assert high<=bound(n,v)
                    if not cyclic:assert high<=forest(n,v)
                    if high==bound(n,v):
                        assert a==T and k==0 and a==2*v+cyclic
                        if cyclic:assert n>=4*v+1
                        else:assert n<=4*v+1
                    count+=1
print('relaxed integer rows',count)
orders=0
for v in range(2,101):
    for a in (2*v,2*v+1):
        freq=[0]*(v+1)
        deg=[0]*a
        for p,q in combinations(range(a),2):
            k=min(q-p,a+p-q)
            freq[k]+=1
            if k==v:
                deg[p]+=1
                deg[q]+=1
        assert set(deg)=={a-2*v+1} and freq[v-1]==a
        assert 5*(v-1)>=a
    for n in range(2*v,8*v+1):
        even=n+min(2*v,n-2*v)
        odd=n+min(2*v+1,n-2*v-1) if n>2*v else -1
        assert even==forest(n,v)
        assert max(even,odd)==bound(n,v)
        assert (even==odd)==(n==4*v+1)
        orders+=1
print('regular counts, orders',orders)
for n in range(4,1001):
    f=n-2
    assert f+min(3,f+min(f//2,1))==n+1
print('single-edge formula orders 4..1000')
