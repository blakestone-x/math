"""Independent exact arithmetic of original populations and resonances."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
assert __debug__

def bits(z):
    while z:
        q=z&-z
        z-=q
        yield q.bit_length()-1

def phases():
    # Omit the extra active unit value, not merely one slot.
    results=Counter()
    placements=0
    for L in range(6,20):
        Q=L+(2 if L%2 else 3)
        j=Q//2
        def phase(n):
            v=n*j%Q
            return min(v,Q-v)
        key=[phase(n) for n in range(L)]
        active={key[n] for n in range(2,L) if key[n]!=key[3]}
        mixed={key[n] for n in range(L-1) if n!=1}
        copies=set(key[1:L-2])
        baseline=len(active)+len(mixed)+len(copies)
        assert baseline==sum(min(q,j) for q in (L-1,L-2,L-3))-2
        if L%2:
            assert key[-1]==key[3] and 2*baseline+4==3*L+3
        elif L==6:
            assert baseline==9
        else:
            assert key[L-2]==key[5] and 2*baseline+4==3*L+6
            for ell in range(1,L-1):
                far=max(ell,L-1-ell)
                reached={key[m] for m in range(4,L//2+1) if m<=far}
                assert len(reached)==L//2-3 and key[3] not in reached
                assert reached<=active&mixed&copies
                placements+=1
        for pattern in range(1,1<<(L-2)):
            number=pattern.bit_count()
            r=L-2-number
            mask=0
            for index in bits(pattern):
                mask |= pattern >> index
            cc={key[d] for d in bits(mask) if d>0}
            # Left and right extremes determine all available mixed shifts.
            end1=(pattern&-pattern).bit_length()
            end2=pattern.bit_length()
            far=max(end2,L-1-end1)
            real_m={key[n] for n in range(far+1) if n!=1}
            assert 3<=far<=L-2
            assert len(copies-cc)<=r
            assert len(mixed-real_m)<=r//2
            if L%2:
                assert len(mixed-real_m)<=1
                results["odd g=2"]+=1
            elif L>=8 and number>=3:
                assert real_m==mixed
                results["even g=3"]+=1
            elif L==6:
                results["six"]+=1
    print("resonant masks",sorted(results.items()),"radial placements",placements)

def populations():
    counts=Counter()
    for L in range(6,73):
        # (type,extra units,active ties,exceptional double cap,small gap)
        if L%2:
            profiles=[("res",1,0,2,0)]+[("ordinary",0,t,2,0) for t in (0,1)]
        else:
            profiles=[("res",0,0,1,0),("ordinary",0,0,1,0)]
            profiles.extend(("ordinary",0,t,2,1) for t in (0,1,2))
        for mode,e,u,cap,q in profiles:
            for a in range(1,L-1):
                r=L-2-a
                # Minimum p gives the worst mixed-pair bound.
                p=max(4-r,0)
                for h in range(cap+1):
                    for i in range(a+h+e-3):
                        N0=L+a+h+i
                        assert L-3+e+2*(a+h)>N0
                        # Number of singles cancels at d>=G.
                        assert u+(L-4)+(2*i+6-h)<=N0
                        counts["G"]+=1
                        if u+2*q+2*i+8-h>N0:
                            assert L==6 and r<=2
                            upper=u+8+2*i+8-h-1
                            assert upper<=19-2*r<=22-3*r
                            counts["strict six"]+=1
                        # d=B. For pin count k the two bounds are
                        # N <= high-1 and N <= zero+ k -1.
                        high=u+2*a-p+8-4*q+2*i+8-h
                        zero=u+2*a-p+8-4*q+i+10-h
                        assert high-1<=4*L-5-3*r+h+2*e+u-4*q
                        assert zero-1-N0<=11-2*h+u-4*q
                        if mode=="ordinary" or L==6:
                            b=9 if mode=="res" else 3*L-(9 if L<14 else 15)
                            assert high-1<=4*L-2-3*r
                            assert 4*L-2-3*r<=2*(b-(3*r)//2)+4
                            counts["ordinary or six"]+=1
                        elif L%2:
                            assert N0+4<=3*L+3-2-2*r
                            counts["odd"]+=1
                        else:
                            assert a>=3
                            small=3*L+6-2*r
                            if high-1>small:
                                needed=(small+1)-(zero-1)
                                assert needed>=4
                                assert high-1<=small+L-6
                                counts["pin threshold"]+=1
    print("population checks",sorted(counts.items()))

def scalar():
    # Exact endpoint tests. For cos(pi/10)^2=(5+sqrt(5))/8.
    c=F(9,10)
    assert 8*c**3-4*c**2-4*c+1<0
    assert (8*F(53,56)**2-5)**2<5
    assert (1-F(4,5)/F(1732,1000))**2>F(4,15)
    assert F(1732,1000)**2<3
    assert F(5,4)*F(1,4)<F(4,5)**2
    for j in range(5,550):
        D=1+F(1,j)
        R=D**3/(3*D+1)
        c=(1+1/D)/2
        assert F(1,4)<R<F(1,2)
        assert 1-R<1/D**2
        lower=1-F(7,3)*(D-1)/D
        assert D*((D+1)*(1+lower)-(2/D-1)*(3*D+1))==(D-1)*(8*D-1)/3>0
        assert 4*(1-c*c)==(D-1)*(3*D+1)/D**2
    print("scale and interpolation guards checked")

if __name__=="__main__":
    scalar()
    phases()
    populations()
