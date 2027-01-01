"""Exact finite certificate for Jalan Problem 1, 1<=N<32.
Uses the analytic residual reduction and prior density guarantees described in the paper.
The only heuristic is a bounded (100-state) preliminary search; an exhausted budget
returns None and NEVER certifies a cover or establishes failure.
"""
from fractions import Fraction as F
from functools import lru_cache
from multiprocessing import Pool
import sys

C6=F(30221,24480)
@lru_cache(None)
def S(k):
    return sum((F(1,2**j+1) for j in range(k)), F(0))
@lru_cache(None)
def quick(b):
    """Sufficient infinite schedulability, never a failure assertion."""
    if not b:return False
    D=sum((F(1,p) for p in b),F(0))
    q=len(set(b))
    if q>=2 and D>=S(q-1)+F(1,2**(q-1)):return True
    if min(b)>=3 and D>=C6:return True
    if any(p<=i+1 for i,p in enumerate(b)):return True
    D=F(0)
    for i,p in enumerate(b):
        D+=F(1,p)
        if D>S(i+1):return True
    if len(b)<2:return False
    a,z=b[-2:];c=min(a,(z+1)//2)
    if quick(tuple(sorted(b[:-2]+(c,)))):return True
    if len(b)<=2:return False
    # Balanced whole-team fold, from the prior covering construction.
    for p in sorted(set(b)):
        n=b.count(p)
        if n>=p:return True
        b2=tuple(sorted((x*(p-n)+p-1)//p for x in b if x!=p))
        if quick(b2):return True
    return False

def exact_cover(b,M,budget=0):
    """Exact finite cooldown search; None only when the positive budget is exhausted."""
    visits=0
    @lru_cache(None)
    def dfs(left,rest):
        nonlocal visits
        visits+=1
        if budget and visits>budget:raise OverflowError
        if left==0:return True
        if sum((left-1-x)//p+1 for x,p in zip(rest,b) if x<left)<left:return False
        tried=set()
        for j,p in enumerate(b):
            if rest[j] or p in tried:continue
            tried.add(p)
            nxt=[max(x-1,0) for x in rest]
            nxt[j]=p-1
            # Equal-period agents may be permuted. Rest entries remain sorted
            # within their equal-period group after moving the chosen ready agent right.
            i=j
            while i+1<len(b) and b[i+1]==p and nxt[i]>nxt[i+1]:
                nxt[i],nxt[i+1]=nxt[i+1],nxt[i];i+=1
            if dfs(left-1,tuple(nxt)):return True
        return False
    try:return dfs(M,(0,)*len(b))
    except OverflowError:return None

def job(item):
    N,r,s,target=item
    M=N//2**r
    t=F(1,2**r)
    bound=(target-S(r))/t
    nodes=tests=0
    quick.cache_clear()
    @lru_cache(None)
    def cover(b,budget=100):
        nonlocal tests
        tests+=1
        if quick(b):return True
        # Finite-window consequence of the known doubling extension in min3.
        if min(b)>=3 and sum((F(1,p) for p in b),F(0))+sum((F(1,2**j*M+1) for j in range(10)),F(0))>=C6:
            return True
        return exact_cover(b,M,budget)
    def weight(b):
        return sum((1/(p-1+t) for p in b), F(0))
    def visit(lo,hi):
        nonlocal nodes
        nodes+=1
        n=len(lo)
        lo=list(lo);hi=list(hi)
        for i in range(1,n):lo[i]=max(lo[i],lo[i-1])
        for i in range(n-2,-1,-1):hi[i]=min(hi[i],hi[i+1])
        if any(a>b for a,b in zip(lo,hi)):return
        lo=tuple(lo);hi=tuple(hi)
        if weight(lo)<=bound:return
        if cover(hi) is True:return
        if cover(lo) is False:
            raise AssertionError(("counterexample",N,r,s,lo,weight(lo),bound))
        i=max(range(n),key=lambda i:F(hi[i]-lo[i],(lo[i]-1)**2))
        if hi[i]==lo[i]:
            assert cover(lo,0) is True,(N,r,s,lo)
            return
        z=(lo[i]+hi[i])//2
        a=list(hi);a[i]=z;visit(lo,a)
        b=list(lo);b[i]=z+1;visit(b,hi)
    lo=[max(3,i+2) for i in range(s)]
    hi=(max(M,3),)*s
    # Necessary coordinate lower bounds in a failing roster: if h shortest
    # agents can repeat q times at distance d, with enough other singletons,
    # a cover exists. The proof of this elementary construction is in the text.
    for q in range(2,M+1):
        h=(M-s+q-2)//(q-1)
        if h<=0 or h>s or q*h>M:continue
        d=(M-h)//(q-1)
        if d>=h:lo[h-1]=max(lo[h-1],d+1)
    visit(lo,hi)
    return N,r,s,nodes,tests

PLATEAUS=[
 (1,1,()),
 (2,2,(2,)),
 (3,3,(3,3)),
 (4,5,(2,3)),
 (6,6,(3,3,4)),
 (7,7,(3,5,5,5)),
 (8,11,(2,3,5)),
 (12,15,(3,3,4,7)),
 (16,23,(2,3,5,9)),
 (24,31,(2,3,5,17,17)),
]
def main(workers):
    jobs=[];targets={}
    for low,N,w in PLATEAUS:
        assert exact_cover(w,low) is False,(low,w)
        target=sum((F(1,x) for x in w),F(0))
        targets[N]=target
        ell=N.bit_length()-1
        for r in range(ell+1):
            assert S(r)<=target
            M=N//2**r
            for s in range(1,M):
                jobs.append((N,r,s,target))
    if workers==1:
        records=list(map(job,jobs))
    else:
        with Pool(workers) as pool:
            records=list(pool.imap_unordered(job,jobs))
    assert len(records)==len(jobs)
    # Stable output independent of worker ordering.
    for low,N,w in PLATEAUS:
        a=[z for z in records if z[0]==N]
        print(low,N,str(targets[N]),w,len(a),sum(z[3] for z in a),sum(z[4] for z in a))
    print("jobs",len(records),"boxes",sum(z[3] for z in records),"cover tests",sum(z[4] for z in records))
    print("PASS")
if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 1)
