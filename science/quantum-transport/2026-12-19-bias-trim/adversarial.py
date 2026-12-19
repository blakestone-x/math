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
        extra=d['extra']*np.cos(.62*x+rng.uniform(-np.pi,np.pi,(len(i),1)))
        spare=np.maximum(0,1-abs(incidence)@T)/(n-1)
        T=np.maximum(0,T+np.minimum(np.minimum(spare[i],spare[j]),extra))
        K[links]=rng.integers(0,2,links.sum())*d['K']/m
    assert np.max(abs(incidence)@T)<1+1e-12
    v0=d['v']
    radius=d['radius'][-1]
    def repeat(block):
        return np.repeat(np.reshape(block,(2,2)),m,axis=0)
    center=repeat(d['center'])
    scale=repeat(d['radius'][:4])
    shear=repeat(d['shear'])
    phi=np.stack([np.ones_like(x),x])
    target=1.5209250684554343
    def evaluate(y,v,full=False):
        states=np.vstack([[v,.5],y.reshape(-1,2),[v,1]])
        f=expit(-states@phi)
        J=incidence@(T*(f[i]-f[j]))
        G=J@(phi*wt).T
        G[:,1]+=incidence@(K*(1/states[i,1]-1/states[j,1]))
        return G if full else G[1:-1].ravel()
    def solve(v):
        base=center+shear*(v-v0)
        sol=root(lambda y:evaluate(y,v),base.ravel(),tol=1e-10)
        er=max(abs(sol.fun))
        frac=np.max(abs(sol.x.reshape(-1,2)-base)/scale)
        assert er<1e-10 and frac<1
        N,X=evaluate(sol.x,v,True)[0]
        power=.999*v*N-.0001
        heat=2*v*N+X+.0004
        return power,heat,frac,er
    from scipy.optimize import brentq
    l,r=v0-radius,v0+radius
    assert solve(l)[1]>target+.0002 and solve(r)[1]<target-.0002
    z=brentq(lambda v:solve(v)[1]-target,l,r,xtol=1e-12)
    net,q,frac,err=solve(z)
    assert net>{'A':.37589,'B':.37738,'C':.37585}[d['name']]
    assert abs(q-target)<1e-10
    slope=(solve(z+1e-5)[1]-solve(z-1e-5)[1])/2e-5
    assert -1.17<slope<-.22
    # Common-bias setting and heat sensor can vary independently on each call.
    from feedback import trim,params,target as h0
    count,sensor,*_=params[d["name"]]
    y,P=[],[]
    import itertools
    for signs in itertools.product([-1,1],repeat=count):
      path=[]
      for sgn in signs:
        _,t=trim(d["name"],path)
        p,h,*_=solve(float(t)-sgn*1e-5)
        path.append((h-target)+sgn*float(sensor))
      kind,t=trim(d["name"],path)
      assert kind=="run"
      for sign in [-1,1]:
         p,h,*_=solve(float(t)+sign*1e-5)
         assert p>.37580 and target-.0007<=h<=target
         y.append(target-h);P.append(p)
    return [net,z,frac,err,slope,min(P),min(y),max(y)]
if __name__=='__main__':
    for row in data():
        a=np.array(experiment(row,16))
        b=np.array(experiment(row,28))
        print(row['name'],'nominal loaded P,bias',*b[:2],'order difference',max(abs(a[:2]-b[:2])))
        vals=np.array([experiment(row,20,k+147) for k in range(12)])
        print('12 disturbed trials, minimum matched and worst trim net',
              vals[:,0].min(),vals[:,5].min())
        print('maximum box fraction and residual',*vals[:,2:4].max(0))
        print('slope range',vals[:,4].min(),vals[:,4].max(),'undershoot',vals[:,6].min(),vals[:,7].max())
