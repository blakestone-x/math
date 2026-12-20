"""Independent matrix simulation of finite-threshold calibration.

Run python3 finiteclock_check.py (requires NumPy).  --save FILE.csv writes the
depth threshold data. No network, earlier files or assumed clock values used
by the stopping rule. Only clock scores use the ambient dimension.
"""
from math import comb, log, exp, lgamma, sqrt
import argparse
import csv
import numpy as np
A = 0.25
I = np.array([1.,1.,0.,0.])
O = 0*I
def positive(x):
    a,b,u,v=np.moveaxis(x,-1,0)
    return (a>0)&(b>0)&(a*b>u*u+v*v)
def reference(rng,n):
    a,b,u,v=rng.random((4,n))
    u,v = u-0.5,v-0.5
    ok=(u*u+v*v)<np.minimum(a*b,(1-a)*(1-b))
    return np.stack([a[ok],b[ok],u[ok],v[ok]],axis=1)
def threshold3(inside):
    """Earliest prefix containing x < y < z in *any* arrival order."""
    n=len(inside)
    edges=positive(inside[None,:,:]-inside[:,None,:])
    j=np.arange(n)
    first_pred=np.where(edges,j[:,None],n).min(axis=0)
    first_succ=np.where(edges,j[None,:],n).min(axis=1)
    return 1+int(np.maximum(j,np.maximum(first_pred,first_succ)).min())
def offline_height(xs):
    order=sorted(xs,key=lambda x: x[0]+x[1])
    rank=[]
    for j,x in enumerate(order):
        rank.append(1+max((rank[i] for i in range(j) if positive(x-order[i])),default=0))
    return max(rank,default=0)
def stop(rng,a,b,raw_batch,verify=False):
    proposals=0
    times=np.empty(0,dtype=int)
    xs=np.empty((0,4))
    while True:
        y=reference(rng,raw_batch)
        m=np.nonzero(positive(y-a)&positive(b-y))[0]
        if m.size:
            times=np.r_[times,proposals+m+1]
            xs=np.vstack([xs,y[m]])
            n=threshold3(xs)
            if n<=len(xs):
                if verify:
                    assert offline_height(xs[:n])==3
                    assert offline_height(xs[:n-1])==2
                return int(times[n-1]),n
        proposals+=len(y)
def psi(n):
    # digamma via recurrence then asymptotic expansion at x>=32.
    ans=0.
    while n<32:
        ans-=1/n
        n+=1
    z=1./(n*n)
    return ans+log(n)-.5/n-z*(1/12-z*(1/120-z*(1/252-z/240)))
def one_score(n,t):
    if n==t:
        return 1.
    return exp(lgamma(t-A)-lgamma(t)-lgamma(n-A)+lgamma(n))
def paired(t,t0,rng):
    # Depth-threshold totals only. No interval membership counts here.
    s,s0=rng.gamma(t),rng.gamma(t0)
    return (s0/s)**A,A*(psi(t0)-psi(t))
def interval(x):
    n=len(x)
    tail=0
    j=0
    while 40*(tail+comb(n,j)) <= 2**n:
        tail+=comb(n,j)
        j+=1
    assert j>0
    x=sorted(x)
    return x[j-1],x[n-j],1-2*(tail/2**n)
def run(reps):
    streams=np.random.SeedSequence(9916047).spawn(3)
    mat,ref,randomize=[np.random.default_rng(stream) for stream in streams]
    s=.2/sqrt(3)
    tens=[[O,np.array([.9,.1,0,0]),I],
          np.vstack([O,np.cumsum([[.25+x*s,.25-x*s,y*s,z*s] for x,y,z in
                      [(1,1,1),(-1,1,-1),(-1,-1,1),(1,-1,-1)]],axis=0)])]
    data=[]
    for chain in tens:
        m=len(chain)-1
        rows=[]
        for j,(a,b) in enumerate(zip(chain,chain[1:]),1):
            for i in range(reps):
                t,n=stop(mat,a,b,4096 if m==2 else 65536,i<3)
                t0,n0=stop(ref,O,I,256,i<3)
                assert t0==n0
                r,ell=paired(t,t0,randomize)
                rows.append([t,n,t0,r,ell,one_score(n,t)])
                data.append([m,j,i+1,t,n,t0,r,ell,one_score(n,t)])
        T,N,T0,R,L,Z=np.array(rows).T
        lo,hi,coverage=interval(m*R)
        mean,se=(m*Z).mean(),(m*Z).std(ddof=1)/sqrt(len(Z))
        print(f'{m} segments, {len(Z)} independent threshold pairs, {int(T.sum())} target and {int(T0.sum())} reference proposals')
        print(f'  target T mean {T.mean():.4f}, accepted N mean {N.mean():.4f}, reference mean {T0.mean():.4f}')
        print(f'  depth only, route median {np.median(m*R):.7f}, sign CI [{lo:.7f}, {hi:.7f}] at {coverage:.6f}')
        print(f'  exp(mean log score) {m*exp(L.mean()):.7f}, log score SE {L.std(ddof=1)/sqrt(len(L)):.7f}')
        print(f'  membership supplied, unbiased route mean {mean:.7f}, Monte Carlo SE {se:.7f}')
    return data
def identities():
    # Verify the series giving both moments, without any random simulation.
    for n in (2,3,7,19):
        for p in (.05,.25,.8,.99):
            q=1-p
            mass=p**n
            z=1.
            hyper=1.
            m0=m1=m2=0.
            h=0.
            for j in range(4000):
                m0+=mass
                m1+=mass*z
                m2+=mass*z*z
                h+=hyper
                hyper*=q*((j+A)/(j+1))*((j+A)/(j+n))
                z*=1-A/(n+j)
                mass*=q*(j+n)/(j+1)
            assert max(abs(m0-1),abs(m1-p**A),abs(m2-p**(2*A)*h))<1e-12
    print('16 conditional laws checked by series, both moments passed.')
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--save',type=str)
    parser.add_argument('--reps',type=int,default=160)
    opt=parser.parse_args()
    identities()
    rows=run(opt.reps)
    if opt.save:
        with open(opt.save,'w',newline='') as f:
            writer=csv.writer(f)
            writer.writerow('segments segment repetition T N T_ref R log_score Z'.split())
            writer.writerows(rows)
