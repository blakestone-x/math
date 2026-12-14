"""Supplementary exact tests.  The argument for arbitrary k is in theorem.md."""
from itertools import combinations, product
from fractions import Fraction as F

def sq(v):
    return sum(a*a for a in v)

def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])

def check(P):
    lengths=sorted({sq(sub(a,b)) for a,b in combinations(P,2)},reverse=True)
    r=len(lengths)
    ranks={x:1+lengths.index(max(sq(sub(x,y)) for y in P)) for x in P}
    counts={}
    for x in P:
        for y in P:
            if x==y:
                continue
            counts.setdefault(sub(y,x),[]).append((ranks[x],ranks[y]))
    cells=0
    peak=0
    for v,occ in counts.items():
        s=sq(v)
        e=[0]
        for j,d in enumerate(lengths):
            # d_a^2 > d_j^2 + s and d_a <= d_j + sqrt(s)
            bad=sum(z>d+s and (z-d-s)**2<=4*d*s for z in lengths[:j])
            e.append(e[-1]+bad)
        for k in range(1,r+1):
            for l in range(1,r+1):
                actual=sum(i<=k and j<=l for i,j in occ)
                limit=2*k*l+2*(e[k]+e[l])
                assert actual<=limit<=(k+l)*(k+l-1)
                if s>=lengths[0]-lengths[max(k,l)-1]:
                    assert actual<=2*k*l
                if k==l==2:
                    peak=max(peak,actual)
                cells+=1
    return cells,peak

def lattice():
    grid=list(product(range(4),range(3)))
    sets=cells=peak=0
    for size in range(2,len(grid)+1):
        for P in combinations(grid,size):
            m,b=check(P)
            sets+=1
            cells+=m
            peak=max(peak,b)
    print("grid subsets",sets,"displacement-rank tests",cells,"peak k=2",peak)

def examples():
    total=0
    for k in range(1,65):
        a=[100+F(k-i,10*k) for i in range(1,k+1)]
        pts=set()
        for p,q in product(a,a):
            x=(q-p-1)/2
            y2=p-x*x
            assert -F(11,20)<x<-F(9,20) and 9**2<y2<11**2
            assert (x+1)**2+y2==q
            pts.update(((x,y2),(x+1,y2)))
        assert len(pts)==2*k*k
        assert sum((x+1,y2) in pts for x,y2 in pts)==k*k
        total+=k*k
    print("construction k=1..64, exact translates",total)

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    lattice()
    examples()
