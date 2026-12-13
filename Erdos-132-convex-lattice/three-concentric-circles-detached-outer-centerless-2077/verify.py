"""Exact checks for the detached staggered radii.  No real-position search."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter

# Auxiliary numerical inequalities.  All angle arguments in the proof
# are analytic; Taylor bounds here only check the quoted simple margins.
assert 2*F(274,100)*F(22,7*18)<1       # alpha > 20 deg
assert 8*F(22,7*9)**2<1                  # F(40)<u
assert F(173,100)**2<3<F(174,100)**2
assert 2+F(174,100)<4
assert F(96,100)**2*4<2+F(173,100)     # cos 15 > .96
assert F(96,100)*(1+F(7,10))>F(162,100)
assert F(224,100)**2>5
assert 4*(3+F(173,100))**2*F(1,16)>4  # F_R(30)>2
assert F(141,100)*F(96,100)**2>1       # d*cos^2(15)>1
print("strict scalar margins PASS")

# Enumerate the coarse population ledger before using any grid assumption.
# A gap w has at most 1+floor((w-90)/20) zero-contact pins (0 for w<90);
# if the available width is positive and 20 divides it, subtract one
# because alpha is strictly greater than 20 degrees.
def cap(w):
    return 0 if w<90 else max(1,(w-90+19)//20)
ledger=Counter()
for b in range(1,13):
    for g in range(min(b,12-b)+1):
        if g==0:
            if b!=12:
                continue
            bound=0
        elif g==1:
            bound=cap(360-30*(b-1))
        else:
            # g>=2 and t>0 require d>=5 at g=2, g>=3 impossible.
            # Coarse safe bound until the number of slack degrees is known.
            total=360-30*(b-g)
            bound=0 if total<60*g+30 else (total-60*g)//20+g
        for d in range(b//2+1):
            for ell in range(b-2*d+1):
                for t in range(bound+1):
                    for P in range(int(t>0),t+1):
                        a=d+ell+t
                        if not a: continue
                        for eps in (0,1):
                            for c in range(1,2*d-2*g-2*P-2*eps-1):
                                n=a+b+c+eps
                                if n<19: continue
                                assert b>=10
                                # Now use the resulting staggered grids (not before).
                                if a>6 or (b==12 and d!=a):
                                    continue
                                assert 3<=a<=6
                                if b==12:
                                    assert n<=10+3*a-eps
                                else:
                                    assert n<=2*b+1
                                ledger[b]+=1
print("population ledger (necessary rows, not realizations):",sorted(ledger.items()))

# p + q sqrt(3).  Squared norms may be compared by exact rational coefficients.
def times(A,B):
    p,q=A
    r,s=B
    return (p*r+3*q*s,p*s+q*r)
def sub(A,B):
    return (A[0]-B[0],A[1]-B[1])
U=(2,1)
V=(4,2)
two=(2,0)
three=(3,0)
# 2cos(k*30deg) and 2sqrt(2)cos(15+k*30deg)
co=[(0,1),(1,0),(0,0),(-1,0),(0,-1),(-2,0)]
mix=[(1,1),(2,0),(-1,1),(1,-1),(-2,0),(-1,-1)]
BB=[times(U,sub(two,h)) for h in co]
AA=[times(V,sub(two,h)) for h in co]
AB=[times(U,sub(three,h)) for h in mix]
assert BB==[(1,0),(2,1),(4,2),(6,3),(7,4),(8,4)]
assert AB==[(1,0),(2,1),(5,2),(7,4),(10,5),(11,6)]
assert AA==[(2,0),(4,2),(8,4),(12,6),(14,8),(16,8)]
assert len(set(BB+AB))==9 and len(set(BB+AB+AA[1:]))==12
rmin=(3,1)
sq=times(rmin,rmin)
assert tuple(x+y+z for x,y,z in zip(sq,U,rmin))==(17,8)
assert times(V,(4,0))==(16,8)
print("symbolic lists:",BB,AB,AA[1:],"C gate above by at least 1 in squared units")

def steps(Q):
    return [min((i-j)%12,(j-i)%12)-1 for i,j in combinations(Q,2)]
def cross(A,B):
    return [(min((2*i+1-2*j)%24,(2*j-2*i-1)%24)-1)//2 for i,j in product(A,B)]
# 15+30*i (A), 30*i (B).  Endpoints of the rotating C window change only at
# phases congruent to 15 degrees; 0 and 15, modulo 30, test open cells and ties.
allA=[]
for a in range(3,7):
    for A in combinations(range(12),a):
        aa=steps(A)
        if 0 in aa: continue
        assert len(set(aa)&{3,4,5})>=1+int(a>=5)
        allA.append((A,aa))
checks=Counter()
for b in (10,11,12):
    for B in combinations(range(12),b):
        bb=steps(B)
        assert len(set(bb))==6
        high=99
        for t in range(0,360,15):
            angles={min((30*j-t)%360,(t-30*j)%360) for j in B}
            high=min(high,sum(r>=105 for r in angles))
        assert high>=2+int(b==12)
        for A,aa in allA:
            ab=cross(A,B)
            assert len(set(ab))==6
            labels={AA[i] for i in aa}|{BB[i] for i in bb}|{AB[i] for i in ab}
            own=len(labels)
            assert own>=10+int(len(A)>=5)
            # Use the analytic caps without pruning by realized short counts.
            nmax=2*b+1 if b<12 else 9+3*len(A)
            assert 2*(own+high)>nmax
            checks[b]+=1
print("staggered grid tests (including masks not realizable under all hypotheses):",sorted(checks.items()))
print("PASS")

