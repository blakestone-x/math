"""Numerical checks of the broad-bin correction with nominal polynomial centers."""
from pathlib import Path
import sys
import numpy as np
from math import pi, sqrt, log, cos, sin, comb
from scipy.special import roots_legendre
from scipy.optimize import brentq
import json

folder=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-cubic'
rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
def measure(row,h):
    n=row['n']
    c=row['x']+[10**82]
    def translated(p):
        return np.array([sum(comb(j,k)*t for j,t in p if j>=k)/10**82 for k in reversed(range(n+1))])
    p=translated([(2*i+n%2,c[i]) for i in range(n//2)]+[(n,c[-1])])
    q=translated([(2*i,c[n//2+i]) for i in range(n//2)])
    k=2*abs(c[-2])/10**82
    loss=1-pi*c[-3]/10**82
    def bin(nodes):
        pts=[h]
        while pts[0]>k/2:
            pts.insert(0,pts[0]/2)
        pts=np.array([0.]+pts)
        t,w=roots_legendre(nodes)
        width=np.diff(pts)[:,None]/2
        x=pts[:-1,None]+width*(1+t)
        x=np.r_[-x,x]
        wt=np.r_[width*w,width*w]
        def equation(y):
            r=x-loss*y
            A=np.polyval(p,r)**2
            B=np.polyval(q,r)**2
            return ((A-B)/(A+B)*wt).sum()
        return brentq(equation,0.,3.,xtol=2e-13)
    u,v=bin(24),bin(44)
    assert abs(u-v)<2e-8,(n,h,u,v)
    s=pi*sqrt(n/2)
    J=log((4-h*h)/h**2)/4-1/(4-h*h)
    w=s+log(h/2)
    arg=2*w*h/pi
    M=cos(2*w*w/pi+pi/3)*sin(arg)/arg/4
    return v,1-2*(J+M)/(3*(s+.5)),1-2*J/(3*(s+.5))

if __name__=='__main__':
    print(' n   h       shift/loss     broad       no sinc')
    for n in (12,16,20):
        for h in (.03,.08,.15,.2,.35,.6,.85):
            y,b,d=measure(rows[n-2],h)
            print(f'{n:2} {h:6.3f}   {y:11.8f}  {b:11.8f}  {d:11.8f}')
