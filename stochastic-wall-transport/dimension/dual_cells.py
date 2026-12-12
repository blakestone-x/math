"""Rebuild dual witnesses by independent exact Bernstein quadrature.
Run beside verify.py with python dual_cells.py. No third-party packages.
Only the final equality comparison imports the main checker.
"""
import json
from fractions import Fraction as F
from math import ceil, floor, comb

Z, Y, G, P = 10**12, 10**20, 10**8, 10**25
weights = [41,216,27,272,27,216,41]
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
for power in range(7):
    assert sum(w*F(i,6)**power for i,w in enumerate(weights))/840 == F(1,power+1)

def diff(ctrl):
    degree = len(ctrl)-1
    return [degree*(y-x) for x,y in zip(ctrl,ctrl[1:])]

def sample(ctrl,i,h):
    # Bernstein evaluation at i/h, scaled by h^degree.
    n=len(ctrl)-1
    return sum(c*comb(n,j)*i**j*(h-i)**(n-j) for j,c in enumerate(ctrl))

def rebuild(B,N,shrink,dim):
    assert dim in (2,0)
    name=("" if dim==2 else "all")+str(B)+".json"
    with open(name) as src:
        z,radii,scale,rows=json.load(src)
    assert z[0]==0 and z[-1]*2==Z and len(rows)==len(radii)
    assert all(type(a) is int for a in z+radii+[scale]+sum(rows,[]))
    ts=[F(k*k) if dim==2 else F(k,10**6) for k in radii]
    h=6*N
    divisor=3*Z*Y
    units=0
    means=[]
    for j,(left,right) in enumerate(zip(z,z[1:])):
        d=right-left
        assert d>0
        length=F(d,Z)
        samples=[0]*(h+1)
        for t,row in zip(ts,rows):
            a,u,b,v=row[2*j:2*j+4]
            ctrl=[3*Z*a,3*Z*a+d*u,3*Z*b-d*v,3*Z*b]
            for i in range(h+1):
                samples[i]+=sample(ctrl,i,h)**2
            energy=F(0)
            for order,factor in enumerate((t,2,1/t)):
                norm=sum(w*sample(ctrl,i,6)**2 for i,w in enumerate(weights))
                mean=F(norm,840*(divisor*6**(3-order))**2)
                energy+=factor*mean*length**(1-2*order)
                ctrl=diff(ctrl)
            units+=ceil(2*P*energy)
        for i in range(0,h,6):
            norm=sum(w*samples[i+r] for r,w in enumerate(weights))
            means.append((d,F(norm,840*(divisor*h**3)**2)))
    energy=F(units,P)
    b=F(B*B,2)
    cells=[(d,floor(F(scale*shrink,10**6)/(1+b*q/energy))) for d,q in means]
    assert all(d>0 and g>0 for d,g in cells)
    assert sum(F(d,Z*N) for d,g in cells)==F(1,2)
    I,J=[2*sum(F(d,Z*N)*F(g,G)**power for d,g in cells) for power in (1,2)]
    return cells,ceil(10**6*(J+b)/I**2)

if __name__=="__main__":
    cases=[(100,16,999994,2,11050275),(1000,12,999978,2,271663534),
           (100,10,999965,0,11056965),(1000,9,999930,0,271758971)]
    for B,N,shrink,dim,target in cases:
        cells,micro=rebuild(B,N,shrink,dim)
        assert micro==target
        from verify import build
        assert cells==build(B,N,shrink,dim)
        print("MATCH",dim or "all",B,len(cells),"half-slab cells, upper micro",micro)
