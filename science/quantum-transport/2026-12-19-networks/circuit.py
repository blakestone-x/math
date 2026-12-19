"""Exact feasibility certificate for sparse matched-heat circuits."""
from heat_intervals import F, Box, box, positive, integrated, benchmark
from functools import lru_cache
from pathlib import Path
import json
if not __debug__: raise RuntimeError("Enable assertions")
SC=10**30
ZERO=box(0)

def snap(z):
    return Box(F((SC*z.lo)//1,SC),F(-((-SC*z.hi)//1),SC))
def mag(z):
    return max(-z.lo,z.hi)
@lru_cache(None)
def profile(a,b,l,r):
    def f(x):
        z=a+b*x
        q=positive(abs(z))[0]
        return q if z>=0 else 1-q
    p,q=f(l),f(r)
    i,j=integrated(a,b,l,r)
    return tuple(snap(v) for v in (i,j,(p-q)/b,(l*p-r*q+i)/b,(l*l*p-r*r*q+2*j)/b))

def evaluate(y,edges,cuts):
    n=(len(y)-1)//2
    dim=2*n+1
    assert len(y)==dim and n>=1
    v=y[0]
    states=[(v,F(1,2)),*zip(y[1::2],y[2::2]),(v,F(1))]
    assert len(edges)+1==len(cuts) and len(cuts)>1
    assert min(cuts)>=-40 and max(cuts)<=40
    data=[[ZERO,ZERO] for _ in states]
    jac=[[[ZERO]*dim for _ in range(2)] for _ in states]
    pairs=set()
    for band,l,r in zip(edges,cuts,cuts[1:]):
        assert l<r and band
        used=set()
        for i,j in band:
            assert type(i)==type(j)==int and 0<=i<j<n+2
            assert i not in used and j not in used
            used.update([i,j])
            if i>0 and j<n+1:pairs.add((i,j))
            for k,s in [(i,1),(j,-1)]:
                vec=profile(*states[k],l,r)
                col=0 if k in (0,n+1) else 2*k-1
                for h in range(2):
                    delta=s*vec[h]
                    data[i][h]+=delta;data[j][h]-=delta
                    for t in range(2 if col else 1):
                        q=-s*vec[2+h+t]
                        jac[i][h][col+t]+=q;jac[j][h][col+t]-=q
    cur,first=data[0]
    P,Q=benchmark()
    res=[2*v*cur+first-Q]+[a for pair in data[1:-1] for a in pair]
    heat=[2*v*i+j for i,j in zip(*jac[0])]
    heat[0]+=2*cur
    J=[heat]+[r for col in jac[1:-1] for r in col]
    return res,J,v*cur,len(pairs)

def preconditioner(J):
    # Floating-point proposal, verified below using exact arithmetic.
    n=len(J)
    z=[[float((x.hi+x.lo)/2) for x in r]+[float(i==j) for j in range(n)] for i,r in enumerate(J)]
    for k in range(n):
        j=max(range(k,n),key=lambda i:abs(z[i][k]))
        z[k],z[j]=z[j],z[k]
        z[k]=[x/z[k][k] for x in z[k]]
        for j,row in enumerate(z):
            if j!=k and row[k]:
                z[j]=[a-row[k]*b for a,b in zip(row,z[k])]
    return [[F(round(x*10**13),10**13) for x in row[n:]] for row in z]

def check_structure(n,edges):
    # A is the cold-side group. B is the hot-side group.
    C=n+1
    A={i for band in edges for i,j in band if j==C and i>0}
    B={j for band in edges for i,j in band if i==0 and j<C}
    assert A==set(range(1,len(A)+1)) and B==set(range(len(A)+1,C))
    t=next(i for i,band in enumerate(edges) if [0,C] in band)
    for band in edges[:t]:
        assert len(band)==2
        assert any(i==0 and j in B for i,j in band)
        assert any(i in A and j==C for i,j in band)
    assert edges[t]==edges[-1]==[[0,C]]
    steps=edges[t+1:-1]
    labels=list(range(2+len(A),C+len(A)))
    if len(steps)==1:
        assert len(A)==len(B)
        labels=[C]
    assert len(labels)==len(steps)
    for z,band in zip(labels,steps):
        wanted={(i,z-i) for i in A if z-i in B}
        assert set(map(tuple,band))==wanted|{(0,C)}

def check(d,verbose=True):
    n=d['n']
    y=list(map(F,d['state']))
    cuts=list(map(F,d['cuts']))
    edges=d['edges']
    check_structure(n,edges)
    r=F(1,10**15)
    assert len(y)==1+2*n
    assert 1<y[0]-r and y[0]+r<3
    assert all(F(1,2)<b-r and b+r<1 for b in y[2::2])
    assert all(abs(x-q)>2*r for i,x in enumerate(y[2::2]) for q in y[2::2][i+1:])
    v,J,p,contacts=evaluate(y,edges,cuts)
    A=preconditioner(J)
    norm=max(sum(map(abs,row)) for row in A)
    eps=F(0)
    cols=[[(k,x) for k,x in enumerate(col) if mag(x)>0] for col in zip(*J)]
    for i,row in enumerate(A):
        err=F(0)
        for j,col in enumerate(cols):
            err+=mag(box(int(i==j))-sum((row[k]*x for k,x in col),ZERO))
        eps=max(eps,err)
    assert eps+norm*4000000*r<F(1,10)
    displacement=norm*max(map(mag,v))
    assert displacement<r/2,(float(displacement),float(norm))
    power=p+Box(-6000*r,6000*r)
    gain=100*(power/benchmark()[0]-1)
    assert gain.lo>F(d['gain'])
    assert contacts==d['links']
    if verbose:print('probes',n,'links',contacts,'bands',len(edges),'P >','0.'+str((power.lo*10**10).__floor__()),'gain >',d['gain'],'%','inverse bound',round(float(norm),4))
    return gain
if __name__=='__main__':
    for data in json.loads(Path(__file__).with_name('circuits.json').read_text()):
        check(data)
