#!/usr/bin/env python3
"""Independent finite check of plane Whitney-chain degree via local Newton polygons.

The analytic proof in the companion manuscript uses mixed volume; this checker
instead uses the three monomial local base ideals on the line sum(x)=0.
For a chain of length L, local exponent pairs at coordinate i are
(count_i(prefix k), L-k), 0<=k<=L. Their Newton complement area times two
is the local Hilbert--Samuel multiplicity. The map is birational and the
projective coordinate forms have degree L+1, so degree=(L+1)^2-sum(e_i).
See classical base-point multiplicity formula for rational plane maps.
"""
from itertools import product
from math import ceil

def local_multiplicity(word, c):
    pts=[]
    m=0
    L=len(word)
    for k in range(L+1):
        if k and word[k-1]==c:
            m+=1
        p=(m,L-k)
        if pts and pts[-1][0]==m:
            pts[-1]=p
        else:
            pts.append(p)
    if m==0:
        return 0
    hull=[]
    for p in pts:
        while len(hull)>=2:
            a,b=hull[-2:]
            cross=(b[0]-a[0])*(p[1]-b[1])-(b[1]-a[1])*(p[0]-b[0])
            if cross>0:
                break
            hull.pop()
        hull.append(p)
    return sum((b[0]-a[0])*(b[1]+a[1]) for a,b in zip(hull,hull[1:]))

def main():
    checked=0
    for L in range(12):
        best=0
        for w in product(range(3),repeat=L):
            c=tuple(w.count(i) for i in range(3))
            e=sum(local_multiplicity(w,i) for i in range(3))
            degree=(L+1)**2-e
            bound=1+2*L+c[0]*c[1]+c[0]*c[2]+c[1]*c[2]
            assert degree<=bound, (w,degree,bound)
            best=max(best,degree)
            checked+=1
        expected=(L+1)**2-(2*L*L+2)//3
        assert best==expected,(L,best,expected)
        print(L,best)
    print("PASS",checked)
if __name__=="__main__":
    main()

