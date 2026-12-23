"""Exact rational interval certificate for the scalar allocation in
the subcubic no-triangle/no-C4 Schur pivot lemma.

Run: python3 fejes_toth_local_small_row_allocation_exact.py
No imports except integer square root; all interval endpoints are scaled
integers, outward rounded. Reports the finite binary subdivision counts.
"""
from math import isqrt

Q = 1 << 40
ONE = (Q,Q)

def rat(a,b=1):
    return (a*Q//b, -((-a*Q)//b))

def add(a,b):
    return (a[0]+b[0],a[1]+b[1])

def sub(a,b):
    return (a[0]-b[1],a[1]-b[0])

def mul(a,b):
    v = [x*y for x in a for y in b]
    return (min(v)//Q, -((-max(v))//Q))

def div(a,b):
    assert b[0]>0
    lows = [x*Q//y for x in a for y in b]
    highs = [-((-x*Q)//y) for x in a for y in b]
    return (min(lows),max(highs))

def sq(a):
    lo = a[0]**2 if a[0]>=0 else a[1]**2 if a[1]<=0 else 0
    hi = max(a[0]**2,a[1]**2)
    return (lo//Q,-((-hi)//Q))

def root(a,lower=0):
    lo=max(a[0],lower)
    hi=max(a[1],lower)
    z=isqrt(hi*Q)
    return (isqrt(lo*Q),z+(z*z!=hi*Q))

HALF=rat(1,2); QUARTER=rat(1,4); THREEQ=rat(3,4); C=rat(3,20)

def check(box):
    """0: subdivide, 1: no admissible point, 2: strict certificate."""
    x,b,v=box
    x2,b2,v2=sq(x),sq(b),sq(v)
    # At admissible points v<=u and x²+b²<=3/4.
    if v2[0]>HALF[1] or add(x2,b2)[0]>THREEQ[1]:
        return 1
    u=root(sub(ONE,v2))
    y,z=mul(b,u),mul(b,v)
    y2,z2=sq(y),sq(z)
    # Each radicand is at least 1/4 on admissible domain.
    cA=root(sub(ONE,x2),QUARTER[0])
    cB=root(sub(ONE,b2),QUARTER[0])
    cY=root(sub(ONE,y2),QUARTER[0])
    cZ=root(sub(ONE,z2),QUARTER[0])
    # cos(arcsin x + arcsin y + arcsin z) >= 1/2 is necessary.
    cosS=sub(sub(sub(mul(mul(cA,cY),cZ),
                     mul(mul(x,y),cZ)),
                 mul(mul(x,z),cY)),
             mul(mul(y,z),cA))
    if cosS[1]<HALF[0]:
        return 1
    R=root(sub(ONE,add(x2,b2)),QUARTER[0])
    m=div(b,add(cA,R))
    termY=div(mul(add(HALF,mul(C,sub(x,y))),u),cY)
    termZ=div(mul(add(HALF,mul(C,sub(x,z))),v),cZ)
    val=add(m,mul(cB,add(termY,termZ)))
    return 2 if val[1]<Q else 0

def main():
    stack=[(((0,7*Q//8),(0,7*Q//8),(0,3*Q//4)),0)]
    ct=[0,0,0]; depth=0
    while stack:
        box,d=stack.pop()
        depth=max(depth,d)
        res=check(box)
        ct[res]+=1
        if not res:
            assert d<90, (box,d)
            i=max(range(3),key=lambda j:box[j][1]-box[j][0])
            lo,hi=list(box),list(box)
            a,b=box[i]; p=(a+b)//2
            lo[i]=(a,p); hi[i]=(p,b)
            stack.append((tuple(lo),d+1))
            stack.append((tuple(hi),d+1))
    assert ct==[1225,448,778],ct
    assert depth==17,depth
    print("PASS: boxes",sum(ct),"subdivided/excluded/certified",ct,
          "maximum depth",depth)

if __name__=="__main__":
    main()

