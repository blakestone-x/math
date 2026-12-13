#!/usr/bin/env python3
"""Exact sign-branch and wall audit for the alpha=3/2 tangent cover."""
from fractions import Fraction as Q
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
CORE=HERE
sys.path.insert(0,str(HERE)); from certify_three_halves import CELLS,TARGET
sys.path.insert(0,str(CORE)); import prototype_hermite_complementarity as core

ra,rb=Q(17310783,10**8),Q(17310785,10**8); sb=Q(1874016010,10**10)
ba,bb=Q(155969842,10**8),Q(155969843,10**8)
EXPECTED=(
 {"negative":2004,"positive":0,"crossing":0},
 {"negative":2004,"positive":0,"crossing":0},
 {"negative":2004,"positive":0,"crossing":0},
 {"negative":1440,"positive":0,"crossing":564},
 {"negative":1124,"positive":488,"crossing":392},
 {"negative":952,"positive":856,"crossing":196},
 {"negative":822,"positive":1044,"crossing":138},
 {"negative":740,"positive":1182,"crossing":82},
 {"negative":704,"positive":1264,"crossing":36},
 {"negative":1014,"positive":1948,"crossing":40},
 {"negative":1266,"positive":2650,"crossing":88},
 {"negative":1492,"positive":3420,"crossing":92},
 {"negative":1718,"positive":4212,"crossing":72},
 {"negative":2138,"positive":5706,"crossing":160},
 {"negative":2534,"positive":7334,"crossing":136},
)
for index,(left,right,tau,n) in enumerate(CELLS):
    nodes=core.make_nodes(n,rb,sb); counts={"negative":0,"positive":0,"crossing":0}
    for j,(a,b) in enumerate(zip(nodes[:-1],nodes[1:])):
        if j==0 or j==len(nodes)-2: continue
        xl=a if b<=Q(1,2) else 1-b; xr=b if b<=Q(1,2) else 1-a
        phase=("outer" if xr<=ra else "outer_to_free" if xr<=rb else
               "free_or_central" if xr<=sb else "central")
        upper=core.potential_upper(xl,phase,ra,rb,ba,bb)
        chi=a>=Q(1,3) and b<=Q(2,3); W=upper+(TARGET if chi else 0)
        C=lambda t:(2*tau-8*W)*t-tau*tau; c0,c1=C(left),C(right)
        if c0<0 and c1<0: counts["negative"]+=1
        elif c0>=0 and c1>=0: counts["positive"]+=1
        else: counts["crossing"]+=1
    assert sum(counts.values())==len(nodes)-3
    assert counts==EXPECTED[index]
    mass=lambda t:2*tau*t-tau*tau
    assert mass(left)>0 and mass(right)>0
    h=nodes[1]-nodes[0]
    for t in (left,right): assert 1-Q(4,3)*t*h*h>0
    print("PASS branches",index,left,right,"n",n,counts)
