"""Rational guards and equal-target geometry for the three-circle proof.
The geometry exercises local configurations, not a search over full sets.
Run with python3 -IB verify.py and assertions enabled.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict
from math import comb

def guards():
    pi_lo, pi_hi = F(314,100), F(22,7)
    r, R, n = F(44), F(47), 900
    assert 899 > 6*pi_hi*47
    assert 900*pi_lo > 36
    c = F(76,100)
    A = 3*(1+3/(2*r))
    assert 6/(2*r)+A/6 < c
    assert (1+A/r)**2 < 2*c*c  # d = sqrt(2)r
    assert (1-c*c)*F(155,100)**2 > 1
    for b,bound in [(F(465,100),5),(F(31,10),F(7,2)),(F(6),7)]:
        assert b*b*R/r < bound*bound*(1-(b/(2*r))**2)
    s = pi_lo/22
    assert s-s**3/6 > F(14,100)
    assert 5 > (F(8,10)*4-1)**2
    assert 9+2*R*R*(1-F(14,100)) < 2*r*r
    assert 9+2*R*R*(1-F(8,10)) < (3*r/4)**2
    assert r-2 > 3*r/4 > 6
    assert 14*2 == 8+10+10 and 10*2 == 6+7+7
    assert 9*2 == 8+10
    assert all(comb(h,2) <= 9*h for h in range(15))
    for k,S,num,den,inactive in [(3,13+9,5,22,1),(2,8,1,10,14)]:
        upper = 7*k+(2*k+2)*S+k+1
        assert (n-inactive)*num > den*upper
        print('active circles',k,': sector <=',upper,
              'but averaging >=',((n-inactive)*num+den-1)//den)
    assert F(7,4)**2 > 3   # 1/2 < 2 sin(15 degrees)
    assert 2*pi_hi*2 < 13 and 2*pi_hi*4 < 26
    assert 8**2 < 9**2*(1-(4/R)**2)
    assert 4*(1-((1+4/R)/2)**2) > 1
    assert 1+16+32+2+40 < n
    print('rational guards: PASS')

def norm(X):
    return X[0]*X[0] + X[1]*X[1]

def sub(X,Y):
    return X[0]-Y[0],X[1]-Y[1]

def dot(X,Y):
    return X[0]*Y[0] + X[1]*Y[1]

def mirror(X):
    return X[0],-X[1]

def cross(X,Y):
    return X[0]*Y[1] - X[1]*Y[0]

def pair(P,X,Y):
    # All inputs are rational Cartesian points; u,v,p below are squared radii.
    p,u,v = map(norm,(P,X,Y))
    assert all(44**2 <= w <= 47**2 for w in (p,u,v))
    assert u != v and cross(P,X)*cross(P,Y)>0
    d = norm(sub(X,P))
    assert 36 <= d <= 2*44**2 and d == norm(sub(Y,P))
    e = sub(Y,X)
    z = norm(e)
    assert z >= 1
    # (sqrt(u)-sqrt(v))^2 <= z < (1.55)^2 (sqrt(u)-sqrt(v))^2.
    assert u+v-z <= 0 or (u+v-z)**2 <= 4*u*v
    w = u+v-z*F(400,961)
    assert w > 0 and w*w > 4*u*v
    # Reflection across the normal through O produces the other possible pin.
    assert 2*dot(P,e) == v-u
    Q = tuple((v-u)*b/z-a for a,b in zip(P,e))
    assert norm(Q)==p and 2*dot(Q,e)==v-u
    q = norm(sub(Q,X))
    assert q == norm(sub(Q,Y))
    return tuple(sorted((u,v))) + (z,p), (d,q), Q

def geometry():
    options = defaultdict(set)
    total = dual = same = triples = 0
    def check(P,X,Y):
        nonlocal total,dual,same
        tag,ds,Q = pair(P,X,Y)
        tag2,ds2,Q2 = pair(*map(mirror,(P,X,Y)))
        assert (tag2,ds2,Q2)==(tag,ds,mirror(Q))
        tag3,ds3,Q3 = pair(P,Y,X)
        assert (tag3,ds3,Q3)==(tag,ds,Q)
        options[tag].update(ds)
        assert len(options[tag])<=2
        total += 1
        d,q = ds
        if d==q:
            same+=1
        elif 36 <= q <= 2*44**2 and cross(Q,X)*cross(Q,Y)>0:
            assert pair(Q,X,Y)==(tag,(q,d),P)
            dual+=1
        return tag
    for p in range(44,48):
        P = F(p),F(0)
        for d in range(6,63):
            pts = []
            # Rational parameterization of the upper half of the d-circle.
            for i in range(15,215):
                w = F(i,50)
                X = p+d*(1-w*w)/(1+w*w),2*d*w/(1+w*w)
                if 44**2 <= norm(X) <= 47**2:
                    pts.append(X)
            tags = {}
            for i,j in combinations(range(len(pts)),2):
                X,Y = pts[i],pts[j]
                if norm(sub(X,Y))>=1:
                    tags[i,j] = check(P,X,Y)
            for i,j,l in combinations(range(len(pts)),3):
                keys = [(i,j),(j,l),(i,l)]
                if all(k in tags for k in keys):
                    assert len({tags[k] for k in keys}) == 3
                    triples += 1
    # Same radial direction for both targets: the second pin gives the
    # same d. This includes the extremal radial span Delta = 3.
    for a,b in combinations(range(44,48),2):
        for h in range(6,14):
            X,Y = (F(a),F(0)),(F(b),F(0))
            P = (F(a+b,2),F(h))
            if norm(P)<=47**2:
                check(P,X,Y)
    assert total>0 and dual>0 and same>0 and triples>0
    print('target-pair fixtures:',total,'each reflected and swapped')
    print('fixtures with distinct second moderate length:',dual,
          '; repeated length under second pin:',same)
    print('three-target fixtures:',triples)
    print('bisectors, signature options and dipole bounds: PASS')

if __name__=='__main__':
    guards()
    geometry()
