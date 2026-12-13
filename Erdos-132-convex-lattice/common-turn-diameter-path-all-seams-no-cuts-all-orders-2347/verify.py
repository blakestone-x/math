"""Supplementary arithmetic: the proof for all orders is analytic."""
from fractions import Fraction as F
from collections import Counter
assert __debug__


def scalars():
    # Checks of the stated deflection identity in exact rational arithmetic.
    for i in range(1,1200):
        D = 1+F(i,10000)
        R = D**3/(3*D+1)
        c = (1+1/D)/2
        x = (1-2*R)/(D*D-2*R)
        assert F(1,4)<R<F(1,2)
        assert 0 < x < 1 and 1-x == (D-1)*(3*D+1)/D**2
        assert 1/D**2 - x*D**2 - (1-x)**2*R == (D-1)**2*(1+D-D**2)/D**2 > 0
        assert D*(D-1)<F(3,8)**2 and c>F(53,56)
        assert 8*c*c>4
    assert F(13,2)**2-25 > 25-9
    print("rational guards",1199)


def counts():
    rows=0
    for L in range(6,81):
        # The two signs count ordered mixed shifts, each pair once.
        assert sum(0<=j+v<L for j in range(1,L-1) for v in (-3,3))==2*(L-4)
        for h in (0,1,2):
            for i in range(L-5+h):
                # Evaluate the symbolic counts at s=0. The same s cancels
                # between N and the unit and high-third upper bounds.
                N=2*L-2+h+i
                assert L-3+2*(L-2+h)>N
                assert 2*i+8-h+L-4 <= N-h
                assert 2*(L-4)+8+2*i+8-h-1 <= 4*L-3
                for k in range(i+1):
                    for y in range(min(2,i-k)+1):
                        # i0 cancels, so check both ends of its range.
                        for i0 in (0,i-y-k):
                            ap=i-i0+k+y
                            iso=max(0,i-k+4-2*h+h+2)
                            assert ap+iso <= 2*i+8-h
                            pin_iso=i0+4-2*y+y+6-h
                            assert ap+pin_iso==i+k+10-h
                            smax=2*(L-4)+8+ap+pin_iso-N-1
                            assert smax==k+11-2*h
                            rows+=1
        if L>=13:
            assert 3*L-7>2*L+5 and 2*(L-4)+14==2*L+5+1
    print("original-count endpoint rows",rows)


def bands():
    for L,b in enumerate([10,11,13,16,17],6):
        assert 2*b+4>=4*L-3
    rows=required=sites=0
    for L in range(11,151):
        assert 6*L-24>=4*L-3
        for Q in range(L+4,2*L+3):
            if not Q%2:
                continue
            g,J=Q-L,(Q-1)//2
            # Phase units theta, full circle 2Q.
            p=[j*(Q-1)%(2*Q) for j in range(L)]
            cyclic=sorted(p)
            gaps=[(b-a)%(2*Q) for a,b in zip(cyclic,cyclic[1:]+cyclic[:1])]
            exc=[g+1,g+3] if L%2==0 else [g+2,g+2]
            assert Counter(gaps)==Counter([2]*(L-2)+exc)
            def slot(j):
                return j if j%2==0 else Q-j
            # Include three separate kinds of band entry. The additional
            # t,C1 less the unit account for the +1 in this list count.
            keys={(a,slot(j)) for a in (1,2,3) for j in range(2,L-a+1)}
            b0=len(keys)+1
            assert b0==sum(min(L-a,J) for a in (1,2,3))-2
            rows+=1
            if 2*b0+4>=4*L-3:
                continue
            assert J<L-3 and 2*b0+4==3*(Q-1)
            for h in (0,1,2):
                N0=3*(Q-1)+1
                smin=N0-(2*L-2+h+L-6+h)
                assert smin==3*g+6-2*h
                assert smin-11+2*h==3*g-5>=7
            extra=set(slot(j) for j in range(4,L//2+1))
            assert len(extra)==L//2-3 and slot(3) not in extra
            assert all((a,x) in keys for a in (1,2,3) for x in extra)
            assert 2*(b0+len(extra))+4>4*L-3
            for ell in range(1,L-1):
                sign=1 if L-1-ell>=ell else -1
                assert 0<=ell+sign*(L//2)<L
                sites+=1
            required+=1
    print("odd integral angle rows",rows,"requiring extra bands",required)
    print("all interior locations checked in these rows",sites)


if __name__=="__main__":
    scalars()
    counts()
    bands()
