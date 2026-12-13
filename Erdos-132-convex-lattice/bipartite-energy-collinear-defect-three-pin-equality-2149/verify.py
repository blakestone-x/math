"""Exact finite diagnostics for the angle-orbit and equality count in 2149.
No imports outside the standard library. Run python3 -B verify.py.
This checks the finite representative graphs; the reduction to them is analytic.
"""
from collections import Counter
from itertools import product
from fractions import Fraction as F

def label(angle):
    return min(angle % 360, (-angle) % 360)

def orbit(theta, T=None):
    angles = sorted({(s*theta+60*j)%360 for j in range(6) for s in (-1,1)})
    slots = Counter()
    for _ in range(3):
        for angle in angles:
            slots[tuple(sorted([label(angle),label(angle-60)]))] += 1
    fixed = Counter()
    if T is not None:
        assert T in [11,49,71] and theta==11
        # For each directed side i to i+1, the two off-axis intersections
        # have local angles e*T and 60-e*T at i and i+1 respectively.
        for _ in range(3):
            for e in [-1,1]:
                a,b=(e*T)%360,(60-e*T)%360
                assert a in angles and b in angles
                assert label(a)==label(b-60)==T
                assert label(a-60)==label(b)!=T
                fixed[label(b)] += 1
                slots[tuple(sorted([T,label(b)]))] -= 2
        assert sorted(fixed.values())==[3,3]
        assert all(count>=0 and (T not in edge or count==0)
                   for edge,count in slots.items())
    pairs=sorted(slots)
    solutions=[]
    tried=0
    for occ in product(*(range(slots[p]+1) for p in pairs)):
        tried+=1
        d=fixed.copy()
        for (x,y),c in zip(pairs,occ):
            d[x]+=c
            d[y]+=c
        if all(v in ((3,9) if x in fixed else (0,12)) for x,v in d.items()):
            solutions.append((sum(occ),tuple(sorted(d[k] for k in fixed))))
    want=[(0,())]
    if T is not None: want=[(0,(3,3)),(24,(9,9))]
    elif theta: want.append((3*len(angles),()))
    assert sorted(solutions)==want
    print('angle',theta,'T-index',T,'occupancies',tried,'solutions',sorted(solutions))
    return [s for s,_ in solutions]

def cost_check():
    # Histogram of opposite-pin contacts at positive labels; sort by h=1,2,3.
    hist=[]
    for a,b,c in product(range(7),range(4),range(3)):
        zeros=6-a-2*b-3*c
        if zeros<0: continue
        hs=[1]*a+[2]*b+[3]*c
        lo=12*zeros+sum(min(u*(12-u) for u in range(h,13-h)) for h in hs)
        assert lo>=54
        if lo==54: hist.append((a,b,c,zeros))
    assert hist==[(0,0,2,0)]
    print('equality histograms (1,2,3,zero)',hist)

def words():
    # Normalization: gamma=1, so the affine commutator translates by 2*lambda-1.
    for lam in [F(2),F(201,100),F(5,2)]:
        for x in [F(0),F(7,3)]:
            z={x}
            for i in range(9):
                z={lam*y+1+bit*(2*lam-1) for y in z for bit in [0,1]}
                assert len(z)==2**(i+1)
    print('affine: 3 scales x 2 seeds x 512 distinct words')

if __name__=='__main__':
    cost_check()
    assert orbit(0)==[0]
    assert orbit(11)==[0,36]
    c=orbit(30)
    for alpha in (11,49,71):
        b=orbit(11,alpha)
        assert {(6+i+j)%36 for i in b for j in c}=={6,12,24,30}
    words()
    print('PASS: equality residues mod 36 = 6,12,24,30')
