#!/usr/bin/env python3
"""Exact low, continuum-branch and high arithmetic for alpha=2."""
from fractions import Fraction as Q
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from certify_two import ALPHA,CELLS,POINTS,MESHES
import prototype_hermite_complementarity as core

EXPECTED=((2004,0,0),(2004,0,0),(2004,0,0),(1856,0,148),
 (1372,0,632),(1118,606,280),(982,874,148),(864,1014,126),
 (764,1136,104),(718,1240,46),(678,1286,40),(1248,2648,108),
 (1454,3444,106),(1638,4258,106),(2122,5822,60),
 (2324,6616,62),(2518,7422,64),(2948,8982,72),
 (3362,10564,78),(3758,12162,84),(4156,13774,72),
 (4544,15386,74),(4918,17006,80),(5296,18636,70))

def det3(M):
    return (M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])
            -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
            +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))

assert Q(37973,10000)/ALPHA==POINTS[0]==Q(37973,20000)
assert len(CELLS)==len(MESHES)==24
rho,sigma,T=Q(323),Q(276),Q(657); c,d=Q(16,3),Q(160,3)
M=((rho*Q(11,400)-1,-c,-d),
   (-c,3*rho-sigma-c*c-576,-c*d),
   (-d,-c*d,16*sigma-d*d))
mins=(M[0][0],M[0][0]*M[1][1]-M[0][1]**2,det3(M))
assert mins==(Q(3153,400),Q(2410541,3600),Q(62572,75))
margin=T-rho*ALPHA-25*sigma/T
assert margin==Q(109,219)>0

ra,rb=Q(17310783,10**8),Q(17310785,10**8)
sb=Q(1874016010,10**10); ba,bb=Q(155969842,10**8),Q(155969843,10**8)
for index,(left,right,tau,n) in enumerate(CELLS):
    nodes=core.make_nodes(n,rb,sb); counts=[0,0,0]
    for j,(a,b) in enumerate(zip(nodes[:-1],nodes[1:])):
        if j in (0,len(nodes)-2): continue
        xl=a if b<=Q(1,2) else 1-b; xr=b if b<=Q(1,2) else 1-a
        phase=("outer" if xr<=ra else "outer_to_free" if xr<=rb else
               "free_or_central" if xr<=sb else "central")
        U=core.potential_upper(xl,phase,ra,rb,ba,bb)
        W=U+(ALPHA if a>=Q(1,3) and b<=Q(2,3) else 0)
        c0=(2*tau-8*W)*left-tau*tau
        c1=(2*tau-8*W)*right-tau*tau
        counts[0 if c0<0 and c1<0 else 1 if c0>=0 and c1>=0 else 2]+=1
    assert tuple(counts)==EXPECTED[index]
    h=nodes[1]-nodes[0]
    for t in (left,right):
        mass=2*tau*t-tau*tau
        assert mass>0 and t*t-mass==(t-tau)**2
        assert 1-Q(4,3)*t*h*h>0
    print("PASS branches",index,n,len(nodes)-1,tuple(counts))
print("PASS low cutoff",POINTS[0])
print("PASS tail minors",*mins)
print("PASS t=657 tail margin",margin)

