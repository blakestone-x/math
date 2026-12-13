"""Independent exact finite checks. General proof in the accompanying referee notes."""
from itertools import product

def feasible(H):
    # Eliminate y then x in closed half-planes a*x + b*y >= c.
    rows=[(a,c) for a,b,c in H if not b]
    for a,b,c in H:
        if b>0:
            for A,B,C in H:
                if B<0:
                    rows.append((b*A-B*a,b*C-B*c))
    for a,c in rows:
        if a==0 and c>0: return False
        if a>0:
            for A,C in rows:
                if A<0 and a*C-A*c>0: return False
    return True

nquad=nnofit=nfit=0
for L in range(2,19):
    # U=(0,0), T=(L,0); target W=(c,d), intermediary V=(a,b).
    S=[(x,y,x*x+y*y) for x in range(1,2*L+1) for y in range(1,L+1)
       if (L-x)**2+y*y<=L*L]
    for c,d,G in S:
        if G>=L*L: continue
        for a,b,F in S:
            if b*c-a*d<=0 or (b*c-a*d)+L*d<=L*b: continue
            nquad+=1
            # Necessary conditions on twice the witness-center vector:
            # dist(Z,T),dist(Z,V),dist(Z,U) <= dist(Z,W) <= L.
            H=[(L,0,0),(L-c,-d,L*L-G),(a-c,b-d,F-G),(-c,-d,-G)]
            fit=feasible(H)
            if F>=G:
                assert not fit
                nnofit+=1
            if fit: nfit+=1
print('strict exposure sectors, forbidden weak reversals, linearly feasible witnesses:',nquad,nnofit,nfit)

rows=0
for h in range(3,161):
    k=2*h
    for n in [180*k+36,180*k+37]:
        L=(n-1)//2
        for i,d in product(range(h),range(1,5)):
            b=n-k-i
            # Imbalance is maximal when one side spends all L-2 ranks.
            u=1+(b-1-d)-(L-2)
            for z in (u,u-h-1):
                S=L-1-z
                assert S>=0 and z//2>22*S+6 and z-z//2-1>22*S+6
                rows+=1
            G=1+(h+i)//2
            assert G>=2 and (i==0 or G>=3)
            assert 2*G-h>i
for m,f in product(range(1,200),range(5)):
    assert (2*(m+f-1)-f)//m<=4
print('1948: extremal independent two-split dimension tests:',rows)

rows=0
for h in range(8,19):
    k=2*h
    # Bitmask of productive pairs. Each marked pair has at least one
    # cut site in each open gap, independent of its angular offset.
    every=(1<<h)-1
    positive=sum(1<<a for a in range(3,h-1))
    negative=sum(1<<((-a)%h) for a in range(3,h-1))
    allowed=every^(1|2|(1<<(h-1)))
    for mask in range(1<<h):
        if 2*mask.bit_count()<=h: continue
        assert mask & positive and mask & negative and mask & allowed
        rows+=1
    seen={0}
    for step in (-1,1):
        for a in range(1,h-1):
            # Multiply widths by 11; even the furthest endpoint of a
            # whole gap is short of h-1 if X is in its open gap.
            for start in range(1,11):
                assert 11*(a+1)-start<11*(h-1)
            seen.add(a*step%k)
    assert set(range(k))-seen=={h-1,h,h+1}
    for gap in range(k):
        if allowed&(1<<(gap%h)):
            assert {h,h+1}.isdisjoint({(gap+h)%k,(gap+h+1)%k})
    for q in range(300*k,300*k+8):
        assert 10*(q//4)>2*q-1 and q-4>=2*(q//4)
        u=q-4-q//4
        for size,slack in ((q,2*k+1),(u,2*k+9),(u-2*k,4*k+9)):
            assert size-size//2-1>22*slack+6 and size//2>22*slack+6
print('1944: directed coverage masks:',rows)
