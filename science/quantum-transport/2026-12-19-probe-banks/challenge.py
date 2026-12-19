"""Numerically challenge the full Jacobian at asymmetric states and choose directed errors."""
from simulate import data,network,np,expit,root,grid


def trial(d,row,seed):
    # Targets 0 through 3 push a preconditioned row up. Target 4 pushes net
    # power down and target 5 pushes heat up. Use broadband arbitrary errors.
    rng=np.random.default_rng(seed)
    v,m=d['v'],d['m']
    n=2*m+2
    x,w=grid(d,20)
    phi=np.stack([np.ones_like(x),x])
    i,j=np.triu_indices(n,1)
    inc=(np.eye(n)[i]-np.eye(n)[j]).T
    S=network(d,x,rng)
    nominal=abs(S[:,i,j].T)**2
    c=1-d['suppression']/2
    p=np.zeros((n,2))
    if row<4:
        a,b=np.array(d['yc'][row]),np.array(d['yd'][row])
        for r in range(m):
            p[[r+1,r+1+m],:]=(a+b*(m-1 if r==0 else -1)).reshape(2,2)
    else:
        p[0]=[v,0] if row==4 else [2*v,1]
        p[1:-1]=np.repeat(np.array(d['yo'][row-4]).reshape(2,2),m,axis=0)
        if row==4:p=-p
    # Residual or output price differences select the sign independently.
    dp=p[i]-p[j]
    center=np.repeat(-np.reshape(d['center'],(2,2)),m,axis=0)
    rad=np.repeat(np.reshape(d['radius'],(2,2)),m,axis=0).ravel()
    def states(y):
        return np.vstack([[-v,-.5],y.reshape(-1,2),[-v,-1]])
    f=expit(states(center)@phi)
    sign=np.sign((dp@phi)*(f[i]-f[j]))
    T=nominal*(1-d['suppression']*(sign<0))
    spare=np.maximum(0,1-abs(inc)@T)/(n-1)
    T=np.maximum(0,T+np.minimum(sign*d['extra'],np.minimum(spare[i],spare[j])))
    assert np.max(abs(inc)@T)<1+2e-12
    T/=c
    temp=-1/states(center)[:,1]
    mask=((i==0)&(m<j)&(j<n-1))|((j==n-1)&(i>0)&(i<=m))|((i>0)&(j<n-1)&(j-i==m))
    K=mask*(dp[:,1]*(temp[i]-temp[j])>0)*d['K']/(m*c)
    def evaluate(y,full=False):
        Y=states(y)
        f=expit(Y@phi)
        current=inc@(T*(f[i]-f[j]))
        B=current@(phi*w).T
        B[:,1]+=inc@(K*(-1/Y[i,1]+1/Y[j,1]))
        return B if full else B[1:-1].ravel()
    def jac(y):
        Y=states(y)
        f=expit(Y@phi)
        g=f*(1-f)
        basis=np.array([w,w*x,w*x*x])
        J=np.zeros((2*n,2*n))
        for j0 in range(1,n-1):
            L=T@(basis*g[j0]).T
            L[:,2]+=K/Y[j0,1]**2
            block=inc@(inc[j0,:,None]*L)
            J[:,2*j0:2*j0+2]=block[:,[[0,1],[1,2]]].reshape(2*n,2)
        return J[2:-2,2:-2]
    # Reconstruct the entire preconditioner without selecting a representative row.
    YC,YD=np.array(d['yc']),np.array(d['yd'])
    Y=np.empty((4*m,4*m))
    for i0 in range(m):
        for j0 in range(m):
            r=[2*i0,2*i0+1,2*i0+2*m,2*i0+2*m+1]
            t=[2*j0,2*j0+1,2*j0+2*m,2*j0+2*m+1]
            Y[np.ix_(r,t)]=YC+YD*(m-1 if i0==j0 else -1)
    sol=root(evaluate,center.ravel(),jac=jac,tol=1e-10)
    assert max(abs(sol.fun))<1e-10
    assert max(abs(sol.x-center.ravel())/rad)<1
    a,b=evaluate(sol.x,True)[0]
    net=.999*c*v*a-.0001
    heat=c*(2*v*a+b)+.0004
    jacobian_error=0
    least=100
    lip=0
    test=rad*rng.choice([-1,1],len(rad))
    for z in [center.ravel(),sol.x,center.ravel()+test,center.ravel()-test]:
        J=jac(z)
        least=min(least,np.linalg.eigvalsh((J+J.T)/2)[0])
        L=(np.eye(4*m)-Y@J)*rad[None,:]/rad[:,None]
        lip=max(lip,abs(L).sum(axis=1).max())
        # A directional finite-difference check independent of the derivative construction.
        step=rng.choice([-1,1],len(rad))*1e-6
        jacobian_error=max(jacobian_error,max(abs((evaluate(z+step)-evaluate(z-step))/2-J@step)))
    assert lip<.5 and least>.01 and jacobian_error<1e-10
    assert net>{'P':.39250,'W':.38159,'M':.36501}[d['name']] and heat<1.52092505
    return net,heat,least,lip,jacobian_error


if __name__=='__main__':
    for d in data():
        vals=np.array([trial(d,k,638+k) for k in range(6)])
        print(d['name'],'directed tests 6','minimum net power',vals[:,0].min(),
              'maximum heat',vals[:,1].max())
        print('smallest symmetric eigenvalue',vals[:,2].min(),'max local contraction',
              vals[:,3].max(),'max increment discrepancy',vals[:,4].max())
