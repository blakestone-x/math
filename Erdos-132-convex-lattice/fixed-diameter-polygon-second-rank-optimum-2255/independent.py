"""Independent exact mixed-cap test for batch 2255: rectangles with M=1."""
from collections import Counter
from itertools import product
def sign(x): return (x>0)-(x<0)
types=Counter()
for q in range(3,161):
    for x in range(1,q//2+1):
        for y in range(x,q//2+1):
            # vertices (+-x,+-y)/q, requiring diameters > 1 and all sides <=1
            S=x*x+y*y
            if 4*S<=q*q: continue
            # K corners on axes: horizontal distance to 0 is
            # (sqrt(q*q-y*y)-x)/q, analogously vertical.
            # Their adjacent squared distance is below 1 precisely when
            # 2x sqrt(q^2-y^2) + 2y sqrt(q^2-x^2) > q^2.
            A=4*x*x*(q*q-y*y)
            B=4*y*y*(q*q-x*x)
            assert A+B>q**4 or 4*A*B>(q**4-A-B)**2
            opposite=[sign(3*q*q-4*S-4*q*v) for v in (x,y)]
            types[tuple(opposite)]+=1
print("rectangles",sum(types.values()),sorted(types.items()))
cases=0
for T in range(2,13):
    for c in range(T//2+1):
        for v in range(T//2-c+1):
            q=T-2*c-2*v
            # Enumerate each opportunity's fullness, allowing nonspecial padding.
            mx=[-1]*(T+v+5)
            for x in product(range(3),repeat=c):
                for y in product(range(4),repeat=v):
                    for z in range(q+1):
                        ct=sum(x)+sum(y)+z
                        mx[ct]=max(mx[ct],ct+x.count(2))
            best=0
            for f,m in enumerate(mx):
                best=max(best,m)
                assert best==min(T+c+v,f+min(f//2,c))
                cases+=1
print("capacity cases",cases)
