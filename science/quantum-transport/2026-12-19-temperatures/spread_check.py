"""Optional numerical checks for the narrow-temperature array proof.
NumPy, Python 3.10+. Synthetic loads. No transport claim or interval bound.
"""
import numpy as np
from itertools import combinations,product

def rows(m):
    return np.linspace(-.5,.5,m)

def array(n,s):
    b=rows(len(s))
    return np.array([[j+a,y] for j in range(n) for a,y in zip(s,b)])

def edges(n,m):
    return np.array([(i,j) for i in range(n*m) for j in range(i+1,min(n*m,(i//m+3)*m))
                     if i%m!=j%m])

def constraints(y,m):
    a,b=y.T
    out=[np.tile([1.,0.],len(a)),np.tile([0.,1.],len(a)),y.ravel()]
    if m==2:
        out.append(np.array([a*a,2*a*b]).T.ravel())
    return np.array(out)

def divergence(y,e):
    d=y[e[:,0]]-y[e[:,1]]
    z=d[:,::-1]*[-1,1]
    length=np.linalg.norm(z,axis=1)
    z/=length[:,None]
    A=np.zeros((len(y),2,len(e)))
    for j,(i,k) in enumerate(e):
        A[i,:,j]=z[j]; A[k,:,j]=-z[j]
    return A.reshape(2*len(y),-1),z

def verify_local():
    least=np.inf
    for m,n in product((2,3),repeat=2):
        e=edges(n,m)
        for s in product((0.,.03,.07,.1), repeat=m):
            y=array(n,s)
            C=constraints(y,m)
            A,_=divergence(y,e)
            assert abs(C@A).max()<1e-13
            k=2*n*m-(6-m)
            assert np.linalg.matrix_rank(C)==6-m and np.linalg.matrix_rank(A)==k
            least=min(least,np.linalg.svd(A,compute_uv=False)[k-1],
                      np.linalg.svd(C,compute_uv=False)[-1])
    print('Local ranks checked. Least sampled nonzero singular value',round(least,6))

def construction(m,N):
    delta=1/N
    r=4-m
    K=N**r
    n=8*N+1
    shifts=np.array([K//7,K//2,5*K//6][:m])/(10*K)
    y=delta*array(n,shifts)-[4,0]
    e=edges(n,m)
    i,j=e.T
    w=np.zeros_like(y)
    # Fixed, zero-total demands with positive pairing and a nontrivial quadratic moment.
    w[np.array([3,4,5])*N*m]=[[-3,0],[5,0],[-2,0]]
    C=constraints(y,m)
    totals=C@w.ravel()
    R=totals[2]
    assert abs(R-1)<1e-12
    mass=np.full(len(e),R/len(e))
    if m==2:
        mass*=.1
        d=y[i,0]+y[j,0]
        lo,hi=d<-7,d>7
        rem=(totals[3]-mass@d)/(.9*R)
        share=(rem-d[lo].mean())/(d[hi].mean()-d[lo].mean())
        assert 0<share<1
        mass[lo]+=.9*R*(1-share)/lo.sum()
        mass[hi]+=.9*R*share/hi.sum()
    dif=y[i]-y[j]
    base=dif*(mass/(dif*dif).sum(axis=1))[:,None]
    load=w.copy()
    np.add.at(load,i,-base);np.add.at(load,j,base)
    assert abs(C@load.ravel()).max()<1e-10
    # Store prefix constraints on consecutive column pairs.
    P=np.cumsum((C*load.ravel()).reshape(len(C),n,2*m).sum(2),axis=1)
    C2=constraints(array(2,shifts),m)
    sols=np.zeros((n+1,2*m,2))
    for col in range(n-1):
        p=P[:,col].copy()
        a=-4+delta*col
        if m==2:p[3]=(p[3]-2*a*p[2]+a*a*p[0])/delta**2
        p[2]=(p[2]-a*p[0])/delta
        sols[col+1]=np.linalg.lstsq(C2,p,rcond=None)[0].reshape(-1,2)
    lookup={tuple(edge):j for j,edge in enumerate(e)}
    ops={}
    for nc in (2,3):
        ee=edges(nc,m)
        A,z=divergence(array(nc,shifts),ee)
        ops[nc]=(ee,z,np.linalg.pinv(A))
    cur=base.copy()
    for col in range(n):
        left=max(col-1,0)
        nc=min(col+2,n)-left
        ee,z,inv=ops[nc]
        t=np.zeros((nc*m,2))
        pos=(col-left)*m
        t[pos:pos+m]=load[col*m:col*m+m]
        if col>0:t[:2*m]+=sols[col]
        if col<n-1:t[-2*m:]-=sols[col+1]
        co=inv@t.ravel()
        for edge,v in zip(ee+left*m,z*co[:,None]):
            cur[lookup[tuple(edge)]]+=v
    err=w.copy()
    np.add.at(err,i,-cur);np.add.at(err,j,cur)
    residual=abs(err).max()
    assert residual<1e-7
    gap_error=abs((cur*dif).sum(axis=1)/mass-1).max()
    assert gap_error<1e-6
    # Pick crossing intervals, recover the two positive coefficients independently.
    x0=-dif[:,0]/dif[:,1]
    q=cur[:,1]-x0*cur[:,0]
    assert np.all(q*dif[:,1]>0)
    scaled=delta**r*np.linalg.norm(cur,axis=1).max()
    eta=min(.005,.25/(delta**r*abs(cur[:,0]/q).max()))
    assert 4*eta*delta**r<1/(10*K)
    nodes,weights=np.polynomial.legendre.leggauss(12)
    cols=[]
    for sign in (-1,1):
        dx=sign*(1.5+.5*nodes)*eta*delta**r
        x=x0[:,None]+dx
        # Evaluate F(zi)-F(zj) through expm1 of the small signed slope gap.
        zi=(.75-y[i,1,None])*x-y[i,0,None]
        zj=(.75-y[j,1,None])*x-y[j,0,None]
        f=-np.expm1(-dif[:,1,None]*dx)/((1+np.exp(zi))*(1+np.exp(-zj)))
        wgt=.5*eta*delta**r*weights
        cols.append(np.column_stack((f@wgt,f@(wgt*dx))))
    M=np.stack(cols,axis=-1)
    ctrl=np.linalg.solve(M,np.column_stack((cur[:,0],q))[...,None])[...,0]/K**2
    assert np.all(ctrl>0)
    return scaled,eta,delta**(r+1)*ctrl.max(),residual,gap_error

if __name__=='__main__':
    verify_local()
    print('Synthetic array diagnostics. All mode coefficients are per edge and per variant pair.')
    print('rows  inverse width    scaled flow       eta     scaled control   balance err.  reserve rel.err.')
    for m in (3,2):
        for N in (4,8,16,32,64):
            a,b,c,d,e=construction(m,N)
            print(f'{m:4d} {N:12d} {a:14.6f}  {b:9.2e}  {c:16.5e}  {d:12.2e} {e:15.2e}')
