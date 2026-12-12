"""Exact diagnostics for the one-partner shell lemma. No symbolic or numerical packages."""
from collections import Counter, defaultdict
from itertools import product
from math import gcd
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions required")


def sub(u,v):
    return u[0]-v[0],u[1]-v[1]


def det(u,v):
    return u[0]*v[1]-u[1]*v[0]


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


def norm(u):
    return dot(u,u)


def label(i,u):
    edge=sub(u,i)
    # First coordinate squared and last two multiplied by the edge length.
    return norm(edge),-dot(i,edge),det(i,u)


def mirror(key):
    h,x,y=key
    return h,x,-y


def ellipse(i,u,r):
    # Here r is the SQUARED radius. Return the primitive quadratic
    # equation for the ellipse of squared-distance pairs (x,y).
    a,b,c=norm(i),norm(u),dot(i,u)
    h,k=r+a,r+b
    D=a*b-c*c
    assert D>0
    coeff=(b,-2*c,a,2*(c*k-b*h),2*(c*h-a*k),b*h*h-2*c*h*k+a*k*k-4*r*D)
    g=gcd(*coeff)
    return tuple(w//g for w in coeff)


def evaluate(c,x,y):
    return sum(k*v for k,v in zip(c,(x*x,x*y,y*y,x,y,1)))


def records():
    P=[(x,y) for x,y in product(range(-3,4),repeat=2) if x or y]
    shells=defaultdict(list)
    for z in P:
        shells[norm(z)].append(z)
    E=defaultdict(lambda:defaultdict(set))
    R=defaultdict(set)
    count=ties=0
    for i,u in product(P,repeat=2):
        if not det(i,u):
            continue
        h=label(i,u)
        for r,Z in shells.items():
            c=ellipse(i,u,r)
            R[c].add((norm(i),r))
            for order in (-1,1):
                if order*(norm(i)-r)>=0:
                    E[c][order].add(h)
            if norm(i)==r:
                ties+=1
            preimages=Counter((norm(sub(i,z)),norm(sub(u,z))) for z in Z)
            assert max(preimages.values())<=2
            for x,y in preimages:
                assert evaluate(c,x,y)==0
            count+=len(Z)
    opposite=reflected=0
    for c,orders in E.items():
        pairs=R[c]
        assert len(pairs)<=2
        if len(pairs)==2:
            opposite+=1
            assert all((b,a) in pairs for a,b in pairs)
        for keys in orders.values():
            v=next(iter(keys))
            assert keys<={v,mirror(v)}
            reflected+=len(keys)==2
    assert opposite and reflected and ties
    print("records/primitive ellipses/reciprocal collisions/reflection classes/ties:",
          count,len(E),opposite,reflected,ties)


def quota():
    # Signed rational unit circle, sampled at nonnegative slopes;
    # the same directions recur on multiple radii. Stress both reserved
    # sites and global labels already used on earlier blocks.
    def rot(t):
        return F(1-t*t,1+t*t),F(2*t,1+t*t)
    def act(u,v):
        return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]
    size=64
    blocks=[]
    for b in range(24):
        base=[rot(10*b+j) for j in range(size//8)]
        row=[]
        for h in range(8):
            w=rot(h)
            row.extend(act(((h+1)*w[0],(h+1)*w[1]),v) for v in base)
        blocks.append(row)
    assert len(set(z for Z in blocks for z in Z))==size*len(blocks)
    # Eight circles; each block has only eight sites per circle.
    R=max(Counter(norm(z) for Z in blocks for z in Z).values())
    cap=8*R//size
    used=Counter()
    exact=0
    for row in blocks:
        U=set(row[size//8:])
        for i in row[:size//8]:
            labels={label(i,v):v for v in U if det(i,v)}
            assert len(labels)>=size//2
            allowed=[h for h in labels if used[h]<cap]
            assert len(labels)-len(allowed)<=size//8
            # Deterministic: repeatedly attempt the most popular available label.
            choice=max(allowed,key=lambda h:(used[h],h))
            U.remove(labels[choice])
            used[choice]+=1
            exact+=used[choice]==cap
    assert max(used.values())<=cap and sum(used.values())==size*len(blocks)//8
    assert exact>0
    print("balanced assignments/cap/max attained/saturated:",sum(used.values()),cap,max(used.values()),exact)


if __name__=="__main__":
    records()
    quota()
    assert F(3,5)*F(1,3)-F(1,4)==F(-1,20)
    print("Endpoint same-label exponent at X=n^(1/3): -1/20.")
