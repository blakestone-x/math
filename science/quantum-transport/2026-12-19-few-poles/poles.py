"""Exact disk certificates for spectral-factor poles."""
from fractions import Fraction as F
from itertools import combinations

def shifted(roots,x,y):
    # ascending complex coefficients of product ((x+i*y)+z-r)
    coeffs=[(F(1),F(0))]
    for r in roots:
        coeffs=[(a*(x-r)-b*y+c,a*y+b*(x-r)+d)
                for (a,b),(c,d) in zip(coeffs+[(0,0)],[(0,0)]+coeffs)]
    return coeffs


def certify(row, radius=F(1,10**6)):
    assert radius > 0
    disks=[]
    for (P,Z,g),centers in zip((row['s'],row['w']),row['root_centers'],strict=True):
        assert len(P)==len(Z)==len(centers) and g>0
        for x,y in centers:
            coeff=[(a-g*d,b+g*c)
                   for (a,b),(c,d) in zip(shifted(P,x,y),shifted(Z,x,y),strict=True)]
            err=sum((abs(a)+abs(b))*radius**k for k,(a,b) in enumerate(coeff) if k!=1)
            assert max(map(abs,coeff[1]))*radius>err
            assert abs(y)>radius
            disks.append((x,-abs(y)))
    for (a,b),(c,d) in combinations(disks,2):
        assert (a-c)**2+(b-d)**2>(2*radius)**2
    lower=min(abs(b) for a,b in disks)-radius
    print(len(disks),"distinct poles, min damping >",float(lower))
    return lower
