"""Numerical continuation in parity using weighted signed amplitude alternation."""
import numpy as np
from scipy.optimize import brentq
from math import log
import json
from pathlib import Path
from system_eq import system

def envelope(n,state):
    odd=n%2
    k=n//2
    p=state[:k]
    q=state[k:-2]
    logQ=state[-2]
    logTau=state[-1]
    def value(x,deriv):
        if x==1:
            assert not odd
            h=logQ+np.sum(np.log((1-q)/q))
            sign=-1.
        else:
            y=-logQ-(1.+odd/2)*log(1.-x)
            if odd: y+=0.5*log(x)
            y+=np.sum(np.log(np.abs((x-p)/(1.-p))))
            y-=np.sum(np.log(np.abs((x-q)/q)))
            sign=-np.tanh(y)
            if deriv:
                dy=(1.+odd/2)/(1.-x)
                if odd: dy+=0.5/x
                dy+=np.sum(1./(x-p))-np.sum(1./(x-q))
                return 2/(2*x-1)+1/(1.-x)+sign*dy
            h=log(abs(2*x-1))-log(1.-x)-np.logaddexp(y,-y)
        grad=np.r_[sign*(-1/(x-p)+1/(1-p)),sign*(1/(x-q)+1/q),-sign,-1.]
        return h-logTau,grad
    bounds=np.r_[0.,p,.5,q,1.]
    peaks=[]
    for i,(a,b) in enumerate(zip(bounds[:-1],bounds[1:])):
        if i==0 and not odd: x=0.
        elif b==1. and not odd: x=1.
        else:
            step=(b-a)*1.e-9
            x=brentq(lambda x:value(x,True),a+step,b-step,xtol=1.e-15)
        peaks.append(value(x,False))
    v,d=zip(*peaks)
    return np.array(v),np.array(d)

def solve(n,init):
    state=np.array(init)
    k=n//2
    for _ in range(60):
        val,jac=envelope(n,state)
        err=max(abs(val))
        if err<2.e-10:
            return state
        direction=np.linalg.solve(jac,val)
        fraction=1.
        while True:
            new=state-fraction*direction
            cuts=np.r_[0.,new[:k],.5,new[k:-2],1.]
            if min(np.diff(cuts))>1.e-9 and max(abs(envelope(n,new)[0]))<err:
                state=new
                break
            fraction*=.5
            if fraction<1.e-8: raise ValueError((n,err,state,direction))
    raise ValueError("iterations")

def insert(n,old):
    k=n//2
    left=old[:k-1]
    right=old[k-1:-2]
    # Shift old finite roots away from the origin/terminus by ~0.5 bands,
    # while inserting one new pair nearer the central threshold.
    a,b=left[-1],right[0] if len(right) else .99
    return np.r_[left,.5-(.5-a)*.42,.5+(b-.5)*.42,right,old[-2],old[-1]-.65]

def seed(n):
    row=json.loads(Path(__file__).with_name('boxes.json').read_text())[n-2]
    _,(_,Q,*_),c=system(n)
    roots=[(z*1.e-8)**2 for group in row["roots"][:2] for z in group if z>0]
    x=np.array(roots)
    return np.r_[x/(1+x),log(row['x'][Q[0]]/1.e82),log(abs(row['x'][c]/1.e82))]

def series(lo=7,hi=20):
    states={}
    for n in range(lo,hi+1):
        init=seed(n) if n<lo+2 else insert(n,states[n-2])
        states[n]=solve(n,init)
        yield n,states[n]
