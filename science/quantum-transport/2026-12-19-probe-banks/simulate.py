"""Independent full-network simulations of individual balances, including asymmetry."""
from amplitudes import data,network,np
from scipy.special import expit
from scipy.optimize import root


def grid(d,order):
    cuts=list(np.r_[-84,-48,-32,-24,np.arange(-16.,17.,1),24,32,48,84])
    for group in d['roots']:
        for x,y in np.array(group,float):
            cuts.extend(x+abs(y)*np.array([-4,-1,0,1,4]))
    cuts=np.array(sorted(set(a for a in cuts if -84<=a<=84)))
    x,w=np.polynomial.legendre.leggauss(order)
    h=np.diff(cuts)[:,None]/2
    return (cuts[:-1,None]+h*(1+x)).ravel(),(h*w).ravel()


def experiment(d,order,seed=None):
    rng=None if seed is None else np.random.default_rng(seed)
    x,wt=grid(d,order)
    S=network(d,x,rng)
    m=d['m']
    n=2*m+2
    i,j=np.triu_indices(n,1)
    T=abs(S[:,i,j].T)**2
    incidence=(np.eye(n)[i]-np.eye(n)[j]).T
    K=np.zeros_like(i,dtype=float)
    links=((i==0)&(m<j)&(j<n-1))|((j==n-1)&(i>0)&(i<=m))|((i>0)&(j<n-1)&(j-i==m))
    assert links.sum()==3*m
    # A range of static reciprocal attenuation profiles and independent leaks.
    if rng is not None:
        if seed%3==0:
            loss=np.ones_like(T)
        elif seed%3==1:
            loss=(1+np.cos(.57*x+rng.uniform(-np.pi,np.pi,(len(i),1))))/2
        else:
            loss=np.zeros_like(T)
        T*=1-d['suppression']*loss
        # Spend at most available reflection on extra paths.
        extra=d['extra']*rng.uniform(-1,1,T.shape)
        spare=np.maximum(0,1-abs(incidence)@T)/(n-1)
        T=np.maximum(0,T+np.minimum(np.minimum(spare[i],spare[j]),extra))
        K[links]=rng.integers(0,2,links.sum())*d['K']/m
    assert np.max(abs(incidence)@T)<1+1e-12
    v=d['v']
    center=np.repeat(np.reshape(d['center'],(2,2)),m,axis=0)
    scale=np.repeat(np.reshape(d['radius'],(2,2)),m,axis=0)
    phi=np.stack([np.ones_like(x),x])
    def evaluate(y,full=False):
        states=np.vstack([[v,.5],y.reshape(-1,2),[v,1]])
        f=expit(-states@phi)
        J=incidence@(T*(f[i]-f[j]))
        G=J@(phi*wt).T
        G[:,1]+=incidence@(K*(1/states[i,1]-1/states[j,1]))
        return G if full else G[1:-1].ravel()
    sol=root(evaluate,center.ravel(),tol=1e-10)
    er=max(abs(sol.fun))
    frac=np.max(abs(sol.x.reshape(-1,2)-center)/scale)
    assert er<1e-10 and frac<1
    N,X=evaluate(sol.x,True)[0]
    power=.999*v*N-.0001
    heat=2*v*N+X+.0004
    assert power>{'P':.39250,'W':.38159,'M':.36501}[d['name']] and heat<1.52092505
    def spread(z):
        return np.max(np.ptp(z.reshape(2,m,2),axis=1))
    return np.array([power,heat,frac,er,spread(sol.x)])


if __name__=='__main__':
    for row in data():
        a=experiment(row,16)
        b=experiment(row,28)
        print(row['name'],'unperturbed loaded P,Q',*b[:2],'order difference',max(abs(a[:2]-b[:2])))
        vals=np.stack([experiment(row,20,k+147) for k in range(24)])
        print('24 disturbed simulations, minimum net power and maximum heat',
              vals[:,0].min(),vals[:,1].max())
        print('maximum box fraction, residual, intra-group parameter spread',*vals[:,2:].max(0))
