"""Independent floating replay of both directional witnesses.

Uses NumPy and SciPy only, and imports none of the exact checkers. This
diagnostic takes the all-line cap as given. Provide the witness directory
as the first argument, or keep the files alongside this script.
"""
from pathlib import Path
import json
import sys
import heapq
from itertools import combinations
import numpy as np
from scipy.special import expit

if not __debug__:
    raise RuntimeError("Assertions required")
DIR=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
C=np.pi**2/6
CEILING=np.sqrt(4+2*C)-2
K=(2+CEILING)/3
CAP=1.00024
IH=.349987791
A=np.array([.5,0.])
B=np.array([1.,-2.])
TRIALS=[(.69,94,104,30),(.699,1032,1052,6),(.6999,13420,13562,3)]
VERTICES=np.array(json.loads((DIR/'paths120.json').read_text()))/1e9
PRICES=np.loadtxt(DIR/'fine.txt').reshape(-1,2,18)/1e10


def slope_bounds(i,Tlo,Thi,p):
    mus=[(-IH,-p/2),(2+p/2,2+IH)][i]
    return np.array([(1/t,-u/t) for t in (Tlo,Thi) for u in mus])


def val(lines,E):
    return lines[:,0,None]*E+lines[:,1,None]


def crossings(lines,l,r):
    ix,jx=np.triu_indices(len(lines),1)
    d=lines[ix,0]-lines[jx,0]
    e=np.divide(lines[jx,1]-lines[ix,1],d,out=np.full_like(d,np.inf),where=(d!=0))
    return e[(l<e)&(e<r)]


def quadrule(knots,rule):
    x,w=rule
    edges=np.unique(knots)
    h=np.diff(edges)[:,None]/2
    return (edges[:-1,None]+h*(x+1)).ravel(),(h*w).ravel()


def strips():
    energy=[-26,-22,-19,-17,-15,-14,-13,12,13,15,18,22]
    energy.extend(np.arange(-72,67)/6)
    for i in (.34998,.35):
        energy.extend([-4*i,2-2*i,6+2*i,8+4*i])
    energy=np.unique(energy)
    slabs=[]
    W=0.
    for l,r in zip(energy,energy[1:]):
        if r-l<1e-4:
            continue
        pair=[]
        mid=(l+r)/2
        for i in (0,1):
            lead=(A,B)[i^(mid>4)]
            reps=np.array([(2/3,2*j/3 if i==0 else -(4+2*j)/3) for j in (.34998,.35)])
            delta=(reps-lead)@np.array([mid,1])
            assert np.prod(delta)>0
            inner=reps[np.argmin(abs(delta))]
            rep_high=delta[0]>0
            edges=np.linspace(lead,inner,19) if rep_high else np.linspace(inner,lead,19)
            prices=PRICES[len(slabs),i]
            height=np.max((edges[-1]-edges[0])@np.array([[l,r],[1,1]]))
            variation=np.maximum(0,np.diff(np.r_[0,prices])).sum()
            W+=(r-l)*(variation+height*max(prices)/4)
            pair.append((rep_high,edges,prices))
        # Sorted cold strip is below the hot one even where the leads swap.
        assert np.min((pair[0][1][0]-pair[1][1][-1])@np.array([[l,r],[1,1]]))>=-1e-13
        slabs.append((l,r,pair))
    assert len(slabs)==len(PRICES)
    return slabs,W


def area(slabs,rule,p=None,lo=None,hi=None):
    J=0.
    for l,r,pair in slabs:
        for i,(rep_high,edges,q) in enumerate(pair):
            cuts=[l,r]
            if p is not None:
                corners=slope_bounds(i,lo,hi,p)
                cuts.extend(crossings(np.vstack([edges,corners]),l,r))
                other=slope_bounds(1-i,lo,hi,p)
                dist=val(other-edges[0 if i==0 else -1],np.array([l,r]))
                assert np.all((2*i-1)*dist>0)
            E,w=quadrule(cuts,rule)
            lines=val(edges,E)
            if p is not None:
                t=val(corners,E)
                if rep_high:
                    lines=np.minimum(lines,t.min(axis=0))
                else:
                    lines=np.maximum(lines,t.max(axis=0))
            # Exact angular antiderivative; only the energy integral is numerical.
            primitive=2*np.arctan(np.exp(lines/2))
            J+=np.sqrt(q)@np.diff(primitive,axis=0)@w
    return J


def necessary(rule):
    slabs,W=strips()
    J=area(slabs,rule)
    rate=J*J/(2*K*CAP)
    print("Asymptotic diagnostic W, J, rate",W,J,rate)
    assert W<4.290562 and J>1.351761 and rate>1.014909
    out=[W,J,rate]
    for p,n,_,_ in TRIALS:
        s=np.sqrt(10-2*(p+(p/2)**2)/C)
        entropy=2*C*(s-3)
        d=3.
        for k in range(25):
            radius=np.sqrt(s*s-d*d)
            j=area(slabs,rule,p,(d-radius)/2,(s+radius)/2)
            cost=j*j/(2*(W+(n-1)*CAP))
            if cost>entropy:
                break
            d=max(d,3+cost/(2*C))
        assert cost>entropy
        print("Finite exclusion",p,"m",n-1,"iteration",k+1,"cost,available",cost,entropy)
        out.extend([cost,entropy])
    return np.array(out)


def parameters(p,step):
    i=p/2
    t=np.sqrt((5-(p+i*i)/C)/2)
    U,V=np.array([1/t,i/t]),np.array([1/t,-(2+i)/t])
    paths=[np.vstack([lead,vertices[step-1::step],rep])
           for lead,vertices,rep in zip((A,B),VERTICES,(U,V))]
    assert np.all(np.diff(paths[0][:,0])>0) and np.all(np.diff(paths[1][:,0])<0)
    return np.array([A,B,U,V]),paths,2*C*(2*t-3)


def costs(p,step,rule):
    external,paths,entropy=parameters(p,step)
    coeff=[]
    for i,path in enumerate(paths):
        for x,y in zip(path,path[1:]):
            lines=np.vstack([external,x,y])
            knots=np.r_[np.arange(-128,129,4),crossings(lines,-128,128)]
            E,w=quadrule(knots,rule)
            a,b,u,v,j,k=val(lines,E)
            width=abs(k-j)
            # Intersect each original segment with its own chain AND each active gap.
            left=np.maximum(np.minimum((a,b)[i],(u,v)[i]),np.minimum(j,k))
            right=np.minimum(np.maximum((a,b)[i],(u,v)[i]),np.maximum(j,k))
            G=np.zeros(len(E))
            for lead,rep in [(np.where(E<4,a,b),u),(np.where(E<4,b,a),v)]:
                lo=np.maximum(left,np.minimum(lead,rep))
                hi=np.minimum(right,np.maximum(lead,rep))
                change=np.where(lo>=0,expit(-lo)-expit(-hi),expit(hi)-expit(lo))
                G+=np.where(lo<hi,change,0.)
            coeff.append((w@(width*G)/2,w@(width**2*G)/12))
    return np.array(coeff),entropy


def sufficient(rule):
    coeff,_=costs(CEILING,1,rule)
    lengths=np.sqrt(coeff[:,0]).reshape(2,-1).sum(axis=1)
    rate=lengths.sum()**2/K
    print("Route diagnostic lengths and rate",*lengths,rate)
    assert rate<1.024972
    out=[*lengths,rate]
    for p,_,n,step in TRIALS:
        coeff,available=costs(p,step,rule)
        def cost(j,k):
            b,c=coeff[j]
            return b/k+c/(k*k)
        q=[(cost(j,2)-cost(j,1),j) for j in range(len(coeff))]
        heapq.heapify(q)
        counts=[1]*len(q)
        for _ in range(n-len(q)):
            _,j=heapq.heappop(q)
            counts[j]+=1
            k=counts[j]
            heapq.heappush(q,(cost(j,k+1)-cost(j,k),j))
        achieved=sum(cost(j,k) for j,k in enumerate(counts))
        assert achieved<available and sum(counts)==n
        print("Route budget",p,"m",n,"cost,available",achieved,available)
        out.extend([achieved,available])
    return np.array(out)


if __name__=='__main__':
    values=[]
    for order in (12,22):
        rule=np.polynomial.legendre.leggauss(order)
        values.append(np.r_[necessary(rule),sufficient(rule)])
    change=max(abs(values[0]-values[1]))
    print("Grid change",change)
    assert change<1e-10
