"""Rational margins and exact finite controls. Standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

assert 20000+8**2 <= 20100
assert F(7)-8*F(8,9) == -F(1,9)
third = F(16384 * 20100**2 * 8**4, 3 * 200**8)
assert third < F(4,1000)
margin = F(24,25)**2 - F(1280,200**2) - F(1,16) - F(4,1000)
assert margin > F(4,5)
assert 5*8**2 == 320 and 200**2 == 125*320
assert F(7,9)-F(3,4)-F(1,72) == F(1,72)
assert F(205,224)>F(8,9)
print("cap: normalized error after rounding <", 1-margin, "(including deletion of self-pairs)")
print("cap: retained normalized lower bound >",margin,"> 4/5; powers and shell factors OK")

def lag(j,k,T):
    return max(0,1-F(j+k,T))

for m in range(1,101):
    T=F(m,3)
    assert sum((r-1)*lag(1,r-1,T) for r in range(2,m+1)) <= T**2/6
print("two-dimensional lag weights: 100 tests OK")

# Same physical sites are pins AND anchors. The parabola is symmetric.
# Shifting its frame converts some symmetry matches to ordinary ones.
P=[(32*i,160-i*i) for i in range(-8,9)]
m=len(P)
R=range(m)
def d2(u,v):
    return sum((s-t)**2 for s,t in zip(u,v))
D=[[d2(p,q) for q in P] for p in P]
labels = {d for row in D for d in row if d}
for i,j,k in combinations(R,3):
    assert D[i][k]>max(D[i][j],D[j][k])
def sides(i):
    return [range(i),range(i+1,m)]
def inspect(origin):
    Q=[(F(x)-origin[0],F(y)-origin[1]) for x,y in P]
    radius=[x*x+y*y for x,y in Q]
    assert all(radius)
    def collinear(i,j):
        return Q[i][0]*Q[j][1]==Q[i][1]*Q[j][0]
    def tag(i,a):
        return sorted((radius[i],radius[a]))
    shells=Counter(radius)
    s=len(shells)
    A=B=E=L=C=0
    counts=Counter()
    W=F(0)
    T=F(17,2)
    for i,j in product(R,repeat=2):
        gaps=ends=0
        for I,J in product(sides(i),sides(j)):
            U=[]
            for a,b in product(I,J):
                if D[i][a]!=D[j][b]:
                    continue
                if tag(i,a)==tag(j,b):
                    if radius[i]==radius[j]:
                        A+=1
                    else:
                        B+=1
                    continue
                U.append((a,b))
                E+=1
            if not U:
                continue
            eps=1 if (U[0][0]<i)==(U[0][1]<j) else -1
            ends+=1
            cut=0
            for (a,b),(c,d) in zip(U,U[1:]):
                g,h=c-a,eps*(d-b)
                assert g>0 and h>0
                gaps+=g+h
                if collinear(a,c) or collinear(b,d):
                    cut+=1
                    continue
                counts[a,b,eps,g,h,radius[i],radius[j]]+=1
                W+=lag(g,h,T)
            assert cut<=4
            C+=cut
            ends+=cut
        assert gaps<=4*m and ends<=20
        L+=ends+F(gaps,T)
    assert (m*(m-1))**2<=(A+B+E)*len(labels)
    assert A+B<=4*m*sum(k*k for k in shells.values())
    assert max(counts.values(),default=0)<=4
    assert E<=L+W
    assert W<=F(4,3)*s*s*m*m*T*T
    assert E<=(20+4*m/T+F(4,3)*s*s*T*T)*m*m
    return (A,B,E,sum(counts.values()),C)

# Interior, exterior, boundary, and a supporting line with a tangent edge.
origins=[(0,0),(32,0),(0,126),(0,96),(-16,F(319,2)),
         (320,66),(96,157),(0,177)]
rows=[inspect(o) for o in origins]
assert all(sum(x)>0 for x in zip(*rows))
print("cap controls: preserved, exchanged, ordinary, transitions, cut losses")
for row in rows:
    print(*row)

def predicted(N,e):
    return N//2+e*(1-2*(N%6==0))

# Exhaust every dense subset in the indicated cyclic range.
tot=0
for N in range(7,17):
    for b in range(2*N//3+1,N+1):
        for A in combinations(range(N),b):
            chords=Counter(min(j-i,N-j+i) for i,j in combinations(A,2))
            assert len(chords)==N//2
            for e in [0,1]:
                hits=chords.copy()
                if e:
                    hits[N//6 if N%6==0 else -1]+=b
                assert sum(1<=r<=b+e for r in hits.values())==predicted(N,e)
                tot+=1
print("dense labeled regular-polygon subsets, with/without center:",tot)

for n in range(12,501):
    pairs=[(predicted(N,e),e,N) for e in [0,1]
           for N in range(n-e,(3*(n-e)+1)//2)]
    assert min(x[0] for x in pairs)==n//2-(n%6 in [0,1])
    below=[(e,N) for k,e,N in pairs if k<n//2]
    assert below==([(1,n-n%2)] if n%6 in [0,1] else [])
print("minimum and strict sub-half cases: n=12..500, all dense grid orders OK")
