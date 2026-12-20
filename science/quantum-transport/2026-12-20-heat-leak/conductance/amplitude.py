"""Post-hoc finite-modulation sensitivity analysis. See README.md."""
from check import TEST, load, calibrate, TRAIN, indices, target, predict, metrics, integrate, contrast
from math import pi, sin, cos, asin, sqrt, fsum, radians
from pathlib import Path
from bisect import bisect_right
import argparse

def moments(x,k):
    # Primitives for mass and first moment on [-1,1].
    s = sqrt(max(0,1-x*x))
    if k=='arcsine':
        return asin(x)/pi, -s/pi
    if k=='semicircle':
        return (asin(x)+x*s)/pi, -2*s**3/(3*pi)
    raise ValueError('Unknown kernel')

def weights(x,grid,h,k):
    # Convolution of a piecewise linear curve under symmetric kernel of radius h.
    if h==0:
        i=grid.index(x)
        return [(i,1)]
    if not (x-h>=grid[0] and x+h<=grid[-1]):
        raise ValueError('Outside scan range')
    w={}
    for j in range(bisect_right(grid,x-h)-1,bisect_right(grid,x+h)):
        if j+1==len(grid): break
        a,b=grid[j:j+2]
        l,r=max(-1.,(a-x)/h),min(1.,(b-x)/h)
        if r<=l: continue
        p,q=moments(l,k)
        P,Q=moments(r,k)
        m=P-p
        beta=((x-a)*m+h*(Q-q))/(b-a)
        w[j]=w.get(j,0)+m-beta
        w[j+1]=w.get(j+1,0)+beta
    if min(w.values())<-1e-12 or abs(fsum(w.values())-1)>1e-12 or abs(fsum(grid[j]*v for j,v in w.items())-x)>1e-12:
        raise ValueError('Kernel check failed')
    return list(w.items())

def cross(volts,rows,h):
    v=volts[2:-2]
    A=[weights(x,volts,h,'arcsine') for x in v]
    H=[weights(x,volts,h,'semicircle') for x in v]
    def smooth(signal,window):
        return [fsum(signal[j]*u for j,u in weights_) for weights_ in window]
    x,R,y={},{},{}
    for i,(mag,phase,dc,_) in enumerate(rows):
        signed=[-r*cos(radians(t)) for r,t in zip(mag,phase)]
        x[i]=contrast(integrate(v,smooth(signed,A)))
        R[i]=contrast(integrate(v,smooth(mag,A)))
        y[i]=contrast(smooth(dc,H))
    dv=contrast(v)
    for label,z in [('magnitude',R),('signed',x)]:
        pars=calibrate(z,y,dv,TRAIN)
        res=metrics(predict(z,dv,pars),y,TEST)
        print(f'{h:10.7f}  {label:10s}',*(f'{q:12.7f}' for q in (*pars,*res)))

if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('input',type=Path)
    args=cli.parse_args()
    _,v,rows=load(args.input)
    print('Post-hoc check. Trim two points per end for all three radii.')
    print('Radius mV    model            gain   offset nS       MAE pA      RMSE pA      bias pA')
    for radius in (0.,.1,sqrt(2)*.1):
        cross(v,rows,radius)
