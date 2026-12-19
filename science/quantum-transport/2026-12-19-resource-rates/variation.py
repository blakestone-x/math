"""Independent floating point stress tests for sections 6,9. No proof claim.
Run with OPENBLAS_NUM_THREADS=1 python3 -B variation.py
"""
import numpy as np
from itertools import combinations,product

def stress_crossing(k):
    # Orientation reversals, saturation to an affine ideal, long tails and short steps.
    rng=np.random.default_rng(222+k)
    ranks=np.arange(1,k+1)
    min_gap=1.e20
    for orientation,curv,grid in product([-1,1],[-1,1,0],[None,2,5,k]):
        lengths=(.01+rng.random(k)) * np.maximum(.01,rng.random(k)**4)
        lengths[rng.choice(k,3,replace=False)]*=1.e-6
        t=orientation*np.cumsum(lengths)/np.sum(lengths)*60
        z=1+.8*t+.3*curv*np.logaddexp(0.,t)
        d=.8+.3*curv/(1+np.exp(-t))
        s=curv if curv else 1
        if grid is None:
            m=d+orientation*s*ranks/k**2
            a=z-t*m
            h=1/k**2
        else:
            direction=s*orientation
            dz=np.r_[d[1:],d[-1]]
            m=.2+direction*np.ceil(direction*(dz-.2)*(grid-1)/1.1)*1.1/(grid-1)
        for rho in [1/k**2,1/(k*grid)**2] if grid is not None else [h]:
            if grid is not None:
                a=z-t*m-s*ranks*rho
            for B in [1.7,2.5,5.1]:
                for A in orientation*np.linspace(6,7,k):
                    X=(a-A)/(B-m)
                    by_side=(t-X)*orientation
                    assert by_side.min()>.25
                    gaps=-s*np.diff(X)/rho
                    assert gaps.min()>.04
                    min_gap=min(min_gap,gaps.min())
    return min_gap

def stress_lift(k):
    # Six centers, zero-pairing loads, perturbation defects, edge coefficient size.
    rng=np.random.default_rng(1034+k)
    a=np.array([[5,2],[6,3],[5,4],[-5,5],[-6,6],[-5,7]],float)
    dirs={}; basis={}
    for i,j in combinations(range(6),2):
        dirs[i,j]=unit_perp(a[i]-a[j])
        dirs[j,i]=-dirs[i,j]
    for i in range(6):
        js=list(j for j in range(6) if j//3==i//3 and j!=i)
        basis[i]=js,np.linalg.inv(np.stack([dirs[i,j] for j in js],axis=1))
    ed=list(combinations(range(6),2))
    matrix=np.zeros((6,2,len(ed)))
    for u,(i,j) in enumerate(ed):
        matrix[i,:,u]=dirs[i,j]
        matrix[j,:,u]=dirs[j,i]
    plus=np.linalg.pinv(matrix.reshape(12,-1))
    centered=a-a.mean(axis=0)
    Y=np.broadcast_to(a[:,None,:],(6,k,2)).copy()
    delta=1.e-3
    Y[:,:,0]+=np.linspace(-delta,delta,k)
    actual={e:unit_perp(Y[e[0],:,None,:]-Y[e[1],None,:,:]) for e in ed}
    loads=rng.normal(size=Y.shape)/k
    loads-=loads.mean(axis=(0,1))
    Y0=Y-Y.mean(axis=(0,1))
    loads-=np.sum(loads*Y0)/np.sum(Y0**2)*Y0
    qual=np.max(np.abs(loads))
    residual=loads.copy()
    out={e:np.zeros((k,k)) for e in ed}
    conv=0
    for it in range(8):
        B=abs(residual).max()
        projected=residual-centered[:,None,:]*np.sum(residual*centered[:,None,:])/(k*np.sum(centered**2))
        pmeans=projected.mean(axis=1)
        inc={e:np.zeros((k,k)) for e in ed}
        for i,(js,inv) in basis.items():
            coeffs=(projected[i]-pmeans[i])@inv.T/k
            for j,coef in zip(js,coeffs.T):
                if i<j:
                    inc[i,j]+=coef[:,None]
                else:
                    inc[j,i]+=coef[None,:]
        group_load=(plus@pmeans.flatten())/k
        for ((i,j),tot) in zip(ed,group_load):
            inc[i,j]+=tot
            out[i,j]+=inc[i,j]
            current=inc[i,j][:,:,None]*actual[i,j]
            residual[i]-=current.sum(axis=1)
            residual[j]+=current.sum(axis=0)
        if B>1.e-12*qual:
            conv=max(conv,abs(residual).max()/B)
    assert conv<.03 and abs(residual).max()<1.e-12*qual
    return conv,max(np.max(np.abs(x)) for x in out.values())*k/qual

def unit_perp(d):
    q=d[...,::-1]*np.array([-1.,1.])
    return q/np.linalg.norm(q,axis=-1,keepdims=True)

if __name__=='__main__':
    print(' k     gap/rho      contraction    k*edge/maxload')
    for k in (8,16,32,64,128):
        a=stress_crossing(k)
        b,c=stress_lift(k)
        print(f'{k:3d}  {a:11.8f}     {b:11.7g}       {c:9.6f}')
