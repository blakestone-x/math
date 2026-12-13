"""Independent integer column experiments; no curvature assertion."""
from itertools import permutations, product
from collections import Counter
from bisect import bisect
def brute(A, rows):
    H = sum(A)
    n = len(A)
    l = len(rows)
    pieces = Counter()
    for row in rows:
        assert sum(b-a for i,a,b in row) == H
        pieces.update(row)
    intervals=[[] for _ in A]
    for (i,a,b),c in pieces.items():
        intervals[i].append((a,b,c))
    assert all(sum((b-a)*c for a,b,c in slices) == l*A[i] for i,slices in enumerate(intervals))
    best=l*H
    count=0
    for perm in permutations(range(1,n)):
        start=0
        derivative=Counter()
        # For a target-length slot [start+t,start+t+length], the overlap
        # derivative is the label indicator at upper endpoint minus at lower.
        # Compute the jumps in this derivative directly and sweep around H.
        val=0
        slope=0
        for i in (0,)+perm:
            end=start+A[i]
            for a,b,c in intervals[i]:
                for P in (-H,0,H):
                    left=a+P
                    right=b+P
                    val+=c*max(0,min(end,right)-max(start,left))
                    slope+=c*((left<=end<right)-(left<=start<right))
                for x,coeff in ((a,c),(b,-c)):
                    derivative[(x-end)%H]+=coeff
                    derivative[(x-start)%H]-=coeff
            start=end
        assert start==H
        v0=val
        best=min(best,l*H-val)
        x=0
        for y,delta in sorted(derivative.items()):
            if y==0:continue
            val+=slope*(y-x)
            best=min(best,l*H-val)
            slope+=delta
            x=y
            count+=1
        assert val+slope*(H-x)==v0
    return best,count
def wave(A,U):
    n=len(A)
    checks=0
    events=0
    for signs in product([-1,1],repeat=n):
        rows=[]
        for u in U:
            row=[]
            base=0
            for i,a in enumerate(A):
                row.append((i,base+signs[i]*u,base+a+signs[(i+1)%n]*u))
                base+=a
            rows.append(row)
        best,q=brute(A,rows)
        assert best==n*sum(abs(u) for u in U)
        checks+=1
        events+=q
    return checks,events
def lens(n,U):
    m=(n-1)//2
    A=1000
    H=n*A
    l=len(U)
    assert sum(U)%l==0
    h=sum(U)//l
    cuts=[j*A+(h if j<=m else -h) for j in range(1,n)]
    rows=[]
    for u in U:
        vec=[u]+cuts+[H-u]
        rows.append([(i,vec[i],vec[i+1]) for i in range(n)]+[(m,-u,u)])
    best,count=brute([A]*n,rows)
    assert best==(n+1)*h*l-(sum(min(h,u) for u in U) if not n%2 else 0)
    return count
if __name__=='__main__':
    assert __debug__
    tests=events=0
    for A in [(810,1000,1825),(825,905,1730),(900,900,900),
              (900,995,1201,870),(3440,812,901,1002),
              (801,910,819,887,1000),(770,990,880,950,3590),
              (6100,800,851,872,945)]:
        for U in [(-9,-5,0,5,9),(-6,-4,4,6)]:
            t,e=wave(A,U)
            tests+=t
            events+=e
    print('wave checks; positive phase breakpoints:',tests,events)
    tests=events=0
    for n in range(3,8):
        for U in [(9,8,4,3,0,0),(9,1,1,1,0,0),(6,6,6,2,0),(8,4,1,1,1)]:
            events+=lens(n,U)
            tests+=1
    print('remote checks; positive phase breakpoints:',tests,events)
