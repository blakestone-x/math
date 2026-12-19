"""Numerical stress test for analytic inequality. No part of the proof uses this script."""
from random import Random
from collections import Counter,defaultdict
from itertools import product

def cls(u,s):
    if u>=0 and u+s>=0:return "G"
    if s<0 and abs(u)<=-s:return "N"
    if s>0 and u<0 and -u<=2*s:return "P"
    assert u<0 and u<=s<=-u/2
    return "D"

def test(u,s,v,r):
    large=max(abs(u),abs(v))>=.75
    if large:
        if abs(v)>abs(u):u,v,s,r=v,u,r,s
        i,j='D','G'
    else:i,j=cls(u,s),cls(v,r)
    if 'DNPG'.index(i)>'DNPG'.index(j) or (i==j=='D' and -u<-v):
        u,s,v,r,i,j=v,r,u,s,j,i
    d,e,D=1-s,1-r,1-s-r
    label=i+j
    if i=='D':
        a,b=-u,v
        if b>=a and not large:
            z=(b-a)/D
            c=(1-z/2)/(a-s*z/2)
            params=(c*u,c*s,0,0)
            label+=' interpolate'
        else:
            c=1+.75/a
            params=(c*u,c*s,v,r)
            label='large' if large else label+' discount'
    elif label=='NN' or label=='NG':
        params=(min(2*u,0),-1,min(2*v,0) if j=='N' else 0,-1 if j=='N' else 0)
    elif label=='NP':
        params=(0,-1,-1,1)
    elif label=='PP':
        if s<r:
            params=(0,0,-1,1)
        else:
            params=(-1,1,0,0)
    elif label=='PG':
        params=(-1,1,0,0)
    elif label=='GG':
        params=(0,0,0,0)
    else:
        raise ValueError(label)
    x,y,p,q=params
    def cap(d,u,x,y):
        if y==1:
            assert x==-1
            return 0.
        assert y<1
        return abs(d*(1+x)-(1-y)*u)**3/(d*(1-y))**2
    def cost(u,s,x,y):
        if y==0:
            assert u*x>=0 and x*s==0
            return 0.
        assert y*s>0
        return abs(x*s-u*y)**3/(s*y)**2
    A=cap(d,u,x,y)
    B=cap(e,v,p,q)
    W=cap(D,u+v,x+p,y+q)
    C=cost(u,s,x,y)+cost(v,r,p,q)
    if label=='GG':
        rhs=1+2*W
    else:
        rhs=1+A+B+2*W+C
    assert rhs<=3+1e-10 and W<=1+1e-10,(u,s,v,r,label,params,rhs,A,B,W,C)
    return label,rhs

if __name__=='__main__':
    counts=Counter()
    peak=defaultdict(float)
    def run(row):
        label,rhs=test(*row)
        counts[label]+=1
        peak[label]=max(peak[label],rhs)
    rng=Random(20261219)
    for _ in range(250000):
        u,v=rng.uniform(-.75,.75),rng.uniform(-.75,.75)
        e,f=rng.uniform(-.125,.125),rng.uniform(-.125,.125)
        run((u,e+f,v,e-f))
        run((16*u,e+f,16*v,e-f))
    a=[x/16 for x in range(-12,13)]
    b=[x/16 for x in range(-4,5)]
    for u,s,v,r in product(a,b,a,b):
        if abs(s)+abs(r)<=.25:run((u,s,v,r))
    for k in sorted(counts):print(k,counts[k],peak[k])
