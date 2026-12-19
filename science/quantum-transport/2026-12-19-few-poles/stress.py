"""Independent numerical diagnostic of pole errors and correlated phase noise.
Uses mpmath, NumPy and SciPy. This is not a certified worst-case calculation.
"""
import json
from itertools import product
from pathlib import Path
import numpy as np
from mpmath import mp
from scipy.special import expit, roots_legendre
from scipy.optimize import root

mp.dps=80
data=json.loads((Path(__file__).resolve().parent/'inputs.json').read_text(),
                parse_float=mp.mpf)
edges=[(0,2),(0,3),(1,2),(1,3),(2,3)]


def exact_branches(filt, centers):
    p,z,g=filt
    def poly(x):
        return mp.fprod(x-a for a in p)+mp.j*g*mp.fprod(x-b for b in z)
    roots=[]
    for a,b in centers:
        x=mp.findroot(poly,mp.mpc(a,b),tol=mp.mpf("1e-72"),verify=True)
        assert abs(x-mp.mpc(a,b))<mp.mpf("1e-6")
        roots.append(x)
    assert len(roots)==len(p)
    branches=[]
    for sign in (1,-1):
        poles=[complex(x.real,-abs(x.imag)) for x in roots if x.imag*sign>0]
        branches.append((complex((1+sign*mp.j*g)/mp.sqrt(1+g*g)),poles))
    return branches


def powers(x,branches,signs,sigma,level):
    cur=iter(signs)
    gates=[]
    for gate in branches:
        responses=[]
        for phase,poles in gate:
            response=phase*np.exp(1j*(next(cur)*level+next(cur)*sigma))
            for p in poles:
                a=p.real+next(cur)*level*abs(p.imag)
                b=abs(p.imag)*(1+next(cur)*level)
                response=response*(x-a-1j*b)/(x-a+1j*b)
            responses.append(response)
            assert max(abs(abs(response)-1))<1e-13
        gates.append(abs((responses[0]-responses[1])/2)**2)
    s,w=gates
    return np.stack([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])


def check(i,row,rule):
    rho=1e-4
    noise=[.001,.0025,.0025][i]
    delta=[.0018,.003,.0033][i]
    v=float(row["v"])
    branches=[exact_branches(row[key],centers) for key,centers in zip(("s","w"),row["root_centers"])]
    nodes,weights=roots_legendre(rule)
    # Uniform half-unit panels plus cuts at each real part of a pole.
    knots=list(np.arange(-100,100.25,.5))
    for gate in branches:
        for phase,poles in gate:
            for p in poles:
                knots.extend(p.real+j*abs(p.imag) for j in (-3,-1,-.25,0,.25,1,3)
                             if -100<p.real+j*abs(p.imag)<100)
    cuts=np.unique(knots)
    span=np.diff(cuts)[:,None]/2
    x=(cuts[:-1,None]+span*(1+nodes)).ravel()
    E=x+2*v
    wt=(weights*span).ravel()
    prof=[]
    for key in ("s","w"):
        p,z,g=row[key]
        a=float(g)*np.prod(x[:,None]-np.array(z,float),axis=1)
        b=np.prod(x[:,None]-np.array(p,float),axis=1)
        prof.append(a*a/(a*a+b*b))
    s,w=prof
    truth=np.stack([s,1-s,(1-s)*w,s*w,s*(1-s)*(1-w)])
    rng=np.random.default_rng(6557)
    y=np.array(row['center'],float)
    initial=[2*v-y[0]/y[1],-1/y[1],2*v-y[2]/y[3],-1/y[3]]
    records=[]
    for trial in range(5):
        signs=rng.choice([-1,1],size=100)
        if trial==0:
            t=powers(x,branches,signs,0,0)
            assert np.max(abs(t-truth)) < 1e-12
        else:
            deterministic=powers(x,branches,signs,0,rho)
            plus=powers(x,branches,signs,noise,rho)
            minus=powers(x,branches,signs,-noise,rho)
            t=(plus+minus)/2
            bound=2*delta*np.sqrt(np.maximum(truth*(1-truth),0))+delta**2
            assert np.max(abs(deterministic-truth)-bound)<1e-12
            assert np.max(abs(t-deterministic))<4*noise**2+1e-12

        def moments(state,K):
            ma,ta,mb,tb=state
            temp=[2,ta,tb,1]
            f=expit((np.array([0,ma,mb,v])[:,None]-E)/np.array(temp)[:,None])
            n=np.zeros(4)
            q=np.zeros(4)
            for tp,(u,b),leak in zip(t,edges,K):
                vec=wt*tp*(f[u]-f[b])
                j=vec.sum()
                heat=vec@E+leak*(temp[u]-temp[b])
                n[u]+=j
                n[b]-=j
                q[u]+=heat
                q[b]-=heat
            return np.array([n[1],n[2],q[1],q[2],v*n[0],q[0]])
        for l1,l2,l3 in product((0,.05),repeat=3):
            K=(l1,0,l2,l3,0)
            sol=root(lambda a:moments(a,K)[:4],initial,tol=1e-11)
            actual=moments(sol.x,K)
            assert np.max(abs(actual[:4]))<1e-10
            ma,ta,mb,tb=sol.x
            yy=np.array([(ma-2*v)/ta,-1/ta,(mb-2*v)/tb,-1/tb])
            assert np.all(abs(yy-y)<np.array(row['radius'],float))
            records.append(actual[-2:])
    return np.array(records)


if __name__=='__main__':
    for i,row in enumerate(data):
        a=check(i,row,24)
        b=check(i,row,40)
        error=np.max(abs(a-b))
        print('v',row['v'],'nominal',*b[0],'net min',.999*b[:,0].min()-.0001,
              'loaded Q max',b[:,1].max()+.0004,'change',error)
        assert error<1e-9
