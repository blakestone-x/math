"""Exact staircase diagnostic for n=2,...,10000; theorem proof is analytic."""
import heapq
from fractions import Fraction

def witness(n):
    assert n>=2
    J,p,x=6*n-2,n,2*n-1
    bases=list(range(J-x,J-x+n-1))
    D=n-1
    jobs=bases[::-1]+[x,x]+list(range(x,p,-1))+[p,p]
    assign=list(range(n-2,-1,-1))+[D,D]+list(range(n-1))+[D,D]
    assert len(jobs)==len(assign)==2*n+2
    assert all(a>=b>0 for a,b in zip(jobs,jobs[1:]))
    return J,p,jobs,assign

def check(n):
    J,p,jobs,assign=witness(n)
    # At assignment to a player with prior count c, all count <= c
    # buckets must have minimum load >= the selected one.
    # Lazy heaps indexed by count avoid O(n^2) explicit comparisons.
    count=[0]*n; load=[0]*n
    buckets=[[(0,i) for i in range(n)]]+[[] for _ in range(4)]
    for x,i in zip(jobs,assign):
        for k in range(count[i]+1):
            h=buckets[k]
            while h and (count[h[0][1]]!=k or load[h[0][1]]!=h[0][0]):
                heapq.heappop(h)
            if h:assert load[i]<=h[0][0]
        load[i]+=x;count[i]+=1
        heapq.heappush(buckets[count[i]],(load[i],i))
    assert load==[J]*n
    lh=[0]*n;heapq.heapify(lh)
    for x in jobs:heapq.heapreplace(lh,lh[0]+x)
    assert sorted(lh)==[J-1]*(n-1)+[J-1+p]
    assert Fraction(max(lh),J)==Fraction(7*n-3,6*n-2)

if __name__=='__main__':
    # Dense small sweep plus large values to exercise the infinite construction.
    ns=list(range(2,501))+[1000,2000,5000,10000]
    for n in ns:check(n)
    print('PASS',len(ns),'integer staircase instances; n=2..500,1000,2000,5000,10000.')
