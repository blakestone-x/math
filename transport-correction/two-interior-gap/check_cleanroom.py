#!/usr/bin/env python3
"""Independent explicit-Schur replay of the coefficient-two cover."""
from __future__ import annotations
import argparse,hashlib,sys
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
import mpmath as mp

HERE=Path(__file__).resolve().parent
PINS={HERE/"certify_two.py":"2944a3d6079e416d5fd58beeb4e62a6fed89c7e3989f5ce403eb357e0c3c99b4",
      HERE/"prototype_hermite_complementarity.py":"68da8a3981ff349bee08f4ab489ba53ab1055db5e347bbaad32910f27b8a56d0"}
EXPECTED=((2004,0,0),(2004,0,0),(2004,0,0),(1856,0,148),(1372,0,632),
 (1118,606,280),(982,874,148),(864,1014,126),(764,1136,104),(718,1240,46),
 (678,1286,40),(1248,2648,108),(1454,3444,106),(1638,4258,106),
 (2122,5822,60),(2324,6616,62),(2518,7422,64),(2948,8982,72),
 (3362,10564,78),(3758,12162,84),(4156,13774,72),(4544,15386,74),
 (4918,17006,80),(5296,18636,70))

def cv(x): return mp.mpf(x.numerator)/x.denominator
def mat2(a): return [[cv(a[i][j]) for j in range(2)] for i in range(2)]
def det2(a): return a[0][0]*a[1][1]-a[0][1]*a[1][0]

def replay(assemble,n,t,tau,target):
    _,diag,off=assemble(n,t,t,target,tangent_tau=tau); S=mat2(diag[0])
    mina,mind=S[0][0],det2(S); assert mina>0 and mind>0
    for i in range(len(diag)-1):
        d=det2(S); inv=[[S[1][1]/d,-S[0][1]/d],[-S[1][0]/d,S[0][0]/d]]
        B=mat2(off[i])
        IB=[[sum(inv[r][k]*B[k][c] for k in range(2)) for c in range(2)] for r in range(2)]
        C=[[sum(B[k][r]*IB[k][c] for k in range(2)) for c in range(2)] for r in range(2)]
        D=mat2(diag[i+1]); S=[[D[r][c]-C[r][c] for c in range(2)] for r in range(2)]
        sd=det2(S); assert S[0][0]>0 and sd>0,(i,t,n)
        mina=min(mina,S[0][0]); mind=min(mind,sd)
    return mina,mind

def branches(core,cells,index):
    left,right,tau,n=cells[index]; ra,rb=Q(17310783,10**8),Q(17310785,10**8)
    sb=Q(1874016010,10**10); ba,bb=Q(155969842,10**8),Q(155969843,10**8)
    nodes=core.make_nodes(n,rb,sb); counts=[0,0,0]
    for j,(a,b) in enumerate(zip(nodes[:-1],nodes[1:])):
        if j in (0,len(nodes)-2): continue
        xl=a if b<=Q(1,2) else 1-b; xr=b if b<=Q(1,2) else 1-a
        phase="outer" if xr<=ra else "outer_to_free" if xr<=rb else "free_or_central" if xr<=sb else "central"
        U=core.potential_upper(xl,phase,ra,rb,ba,bb)
        W=U+(Q(2) if a>=Q(1,3) and b<=Q(2,3) else 0)
        c0=(2*tau-8*W)*left-tau*tau; c1=(2*tau-8*W)*right-tau*tau
        counts[0 if c0<0 and c1<0 else 1 if c0>=0 and c1>=0 else 2]+=1
    assert tuple(counts)==EXPECTED[index]
    return tuple(counts)

def synthesis():
    rho,sigma,T=Q(323),Q(276),Q(657); c,d=Q(16,3),Q(160,3)
    M=((rho*Q(11,400)-1,-c,-d),(-c,3*rho-sigma-c*c-576,-c*d),(-d,-c*d,16*sigma-d*d))
    det=(M[0][0]*(M[1][1]*M[2][2]-M[1][2]**2)-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
    mins=(M[0][0],M[0][0]*M[1][1]-M[0][1]**2,det)
    assert mins==(Q(3153,400),Q(2410541,3600),Q(62572,75))
    margin=T-2*rho-25*sigma/T; assert margin==Q(109,219)>0
    return mins,margin

def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--cell",type=int); args=ap.parse_args()
    for p,h in PINS.items(): assert hashlib.sha256(p.read_bytes()).hexdigest()==h,(p,h)
    sys.path.insert(0,str(HERE)); from certify_two import CELLS,ALPHA
    import prototype_hermite_complementarity as core
    mp.mp.dps=100; indices=[args.cell] if args.cell is not None else range(len(CELLS)); globaldet=mp.inf
    for i in indices:
        a,b,tau,n=CELLS[i]; counts=branches(core,CELLS,i); rows=[]
        for t in (a,b):
            p,d=replay(core.assemble_blocks,n,t,tau,ALPHA); globaldet=min(globaldet,d); rows.append((t,p,d))
        print("PASS cleanroom cell",i,a,b,"n",n,"branches",counts)
        for t,p,d in rows: print(" endpoint",t,"pivot",mp.nstr(p,30),"det",mp.nstr(d,30))
    print("PASS cleanroom selected global det",mp.nstr(globaldet,40))
    print("PASS synthesis",*synthesis())

if __name__=="__main__": main()
