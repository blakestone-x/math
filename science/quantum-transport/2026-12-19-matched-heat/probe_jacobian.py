"""Rational proof of local uniqueness of the floating states at fixed controls."""

import json
from pathlib import Path

from heat_intervals import Box, F, box, integrated, positive
from verify_heat import run


def occupation(x):
    q,_,_ = positive(abs(x))
    return 1-q if x < 0 else q


def gram(state, left, right, z):
    # Entries 00, 01, 11 of the weighted moment matrix for (1,x-z).
    a,b = state
    n,m = integrated(a,b,left,right)
    f0,f1 = (occupation(a+b*x) for x in (left,right))
    return [(f0-f1)/b,
            ((left-z)*f0-(right-z)*f1+n)/b,
            ((left-z)**2*f0-(right-z)**2*f1+2*(m-z*n))/b]


def combine(x,y,u=1,v=1):
    return [u*a+v*b for a,b in zip(x,y)]


def det(x):
    a,b,c = x
    return a*c-b*b


def product_adj(R,H):
    a,b,c = R
    d,e,f = H
    return [a*f-b*e,b*d-a*e,b*f-c*e,c*d-b*e]


def certify(row):
    z = row["z"]
    l,r,*s = row["BA"]
    if s:
        trim,hb0,hb1,ac0,ac1 = run(row)[5:]
    total = [box(0)]*4
    for i,edge in (("A","AC"),("B","HB")):
        state = row[i]
        if s:
            t0,t1 = (hb0,hb1) if i=="B" else (ac0,ac1)
            mid = row[edge+"_split"]
            H = combine(gram(state,-32,mid,z),gram(state,mid,z,z),t0,t1)
            R = combine(gram(state,l,r,z),gram(state,r,s[0],z),1,trim)
            assert det(H).lo > 0
            S = [a/det(H) for a in product_adj(R,H)]
        else:
            # The corner tests plus monotonicity certify all anchor controls
            # between .74 and .95. Use PSD order for Gram determinants.
            H = gram(state,-32,z,z)
            R = gram(state,l,r,z)
            K = [box(0),box(0),box(row["Kmax"]/state[1]**2)]
            Hlo = [F(".74")*x for x in H]
            Hhi = combine(H,K,F(".95"))
            Rlo = [row["Tmin"]*x for x in R]
            Rhi = combine(R,K)
            assert H[1].hi < 0 < R[1].lo and det(Hlo).lo > 0
            low = product_adj(Rlo,Hlo)
            high = product_adj(Rhi,Hhi)
            S = [Box((u/det(Hhi)).lo, (v/det(Hlo)).hi)
                 for u,v in zip(low,high)]
        assert all(x.lo > 0 for x in S)
        total = combine(total,S)
    a,b,c,d = total
    reduced = (1+a)*(1+d)-b*c
    assert reduced.lo > 0
    print(row["name"],"reduced determinant >", (reduced.lo*10000).__floor__(),"/ 10000")


if __name__ == "__main__":
    for design in json.loads(Path(__file__).with_name("designs.json").read_text(),
                             parse_float=F,parse_int=F):
        certify(design)
