import numpy as np
from scipy.optimize import minimize
from scipy.special import digamma
from itertools import combinations
pairs=np.array(list(combinations(range(4),2)))
i,j=pairs.T
J=np.eye(4)[i]-np.eye(4)[j]
inc=abs(J)
def fields(p):
    v,a,b=p[:3]
    T=np.array([2,1/p[4],1/p[6],1])
    mu=-np.array([v,p[3],p[5],v])*T
    h=.5*mu**2+(np.pi**2/6)*T**2
    chi=np.log(T)+digamma(.5+(b+1j*(a-mu))/(2*np.pi*T))
    R,I=chi.real,chi.imag
    N=np.array([mu,mu+2*b*I,-2*b*R]).T
    H=np.array([h,h+2*b*(a*I-b*R), -2*b*(mu+b*I+a*R)]).T
    return np.stack([N,H],axis=2)
def flows(p):
    f=fields(p)
    e=p[7:].reshape(6,3)
    return J.T@np.einsum('abc,ab->ac',f[i]-f[j],e)
def cap(e):
    diag=np.array([1.,0.,0.])-inc.T@e
    q=np.concatenate([e,diag],axis=0)
    return q[:,0]-np.sqrt(np.sum(q[:,1:]**2,axis=1)+1e-18)
def dcap(e):
    diag=np.array([1.,0.,0.])-inc.T@e
    q=np.concatenate([e,diag],axis=0)
    deriv=q.copy()
    deriv[:,0]=1
    deriv[:,1:]/=-np.sqrt(np.sum(q[:,1:]**2,axis=1)+1e-18)[:,None]
    return np.einsum('ab,ac->acb',deriv,np.vstack((np.eye(6),-inc.T))).reshape(10,18)
def run(p,heat=True,display=False):
    state=[None,None]
    def call(p):
        if not np.array_equal(p,state[0]):
            f=fields(p)
            e=p[7:].reshape(6,3)
            G=np.einsum('ia,ibc->acib',J,f[i]-f[j]).reshape(8,18)
            F=G@e.ravel()
            grad=np.zeros((8,len(p)))
            grad[:,7:]=G
            for k in range(7):
                y=p[:7].copy();step=1e-6
                y[k]+=step
                diff=(fields(y)-f)/step
                grad[:,k]=(J.T@np.einsum('abc,ab->ac',diff[i]-diff[j],e)).ravel()
            dp=grad[0]*p[0]
            dp[0]+=F[0]
            P=F[0]*p[0]
            Q=F[1]+2*P
            r=np.hstack([1.520925068455-Q if heat else 1.,cap(e)])
            dr=np.zeros((11,len(p)))
            if heat:dr[0]=-grad[1]-2*dp
            dr[1:,7:]=dcap(e)
            state[:]=[p.copy(),(-P,F[2:6],r,-dp,grad[2:6],dr)]
        return state[1]
    bd=[(.05,15),(-50,50),(.001,80),(-100,200),(.03,10),(-100,200),(.03,10)]+[(0,1),(-.5,.5),(-.5,.5)]*6
    return minimize(lambda p:call(p)[0],p,jac=lambda p:call(p)[3],method='SLSQP',bounds=bd,
         constraints=[dict(type='eq',fun=lambda p:call(p)[1],jac=lambda p:call(p)[4]),dict(type='ineq',fun=lambda p:call(p)[2],jac=lambda p:call(p)[5])],
         options=dict(maxiter=600,ftol=5e-10,disp=display))
def seed(p):
    v,a,b,h,c,u,d,phi=p
    e=.5*np.array([1.,np.cos(phi),np.sin(phi)])
    o=np.array([1.,0.,0.])-e
    return np.r_[p[:7],np.array([o,0*e,e,e,0*e,o]).ravel()]

def independent(p,e):
    from scipy.special import expit
    from scipy.integrate import quad_vec
    v,a,b=p[:3]
    y=np.array([v,p[3],p[5],v])
    t=np.array([.5,p[4],p[6],1])
    def f(x):
        r=(x-a-1j*b)/(x-a+1j*b)
        occ=np.sign(x)*expit(-np.sign(x)*(y+t*x))
        tau=e@np.array([1.,r.real,r.imag])
        return np.outer(J.T@(tau*(occ[i]-occ[j])),[1.,x])
    return quad_vec(f,-np.inf,np.inf,points=[0,a],epsabs=1e-12,epsrel=1e-12)[0]


def exact(p,rank):
    if rank==0:
        return seed(p)[7:].reshape(6,3)
    if rank==-1:
        phi=p[7]
        e=np.zeros((6,3))
        e[2]=[p[8],np.cos(phi)*p[9],np.sin(phi)*p[9]]
        return e
    W=p[8:24].reshape(4,4)
    Z=np.tril(W)+1j*np.triu(W,1).T
    Z+=np.tril(Z,-1).conj().T
    V0=.5*np.array([[1,1,1,1],[1,-1,1,-1],[1,-1,-1,1],[1,1,-1,-1]]).T
    phase=np.exp(-.5j*p[7])
    V0=V0*np.array([phase,1j*phase,1.,1j])
    eye=np.eye(4)
    V=np.linalg.solve(eye-1j*Z,(eye+1j*Z)@V0)
    C=V[:,rank:]@V[:,rank:].T
    B=V[:,:rank]@V[:,:rank].T
    u=C[i,j]
    w=B[i,j]
    z=w*u.conj()
    return np.column_stack([abs(u)**2+abs(w)**2,2*z.real,-2*z.imag])


def unitary_opt(p,rank):
    state=[None,None]
    def call(p):
        if not np.array_equal(p,state[0]):
            e=exact(p,rank)
            F=flows(np.r_[p[:7],e.ravel()])
            P=F[0,0]*p[0]
            Q=F[0,1]+2*P
            h=1.520925068455-Q
            if rank==-1:
                h=np.array([h,p[8]-p[9],1-p[8]-p[9]])
            state[:]=[p.copy(),(-P,F[1:3].ravel(),h)]
        return state[1]
    bd=[(.05,15),(-50,50),(.001,80),(-100,200),(.03,10),(-100,200),(.03,10),(None,None)]
    cons=[dict(type='ineq',fun=lambda p:call(p)[2])]
    if rank==-1:
        bd+=[(0,1),(0,.5)]
    else:
        cons.append(dict(type='eq',fun=lambda p:call(p)[1]))
        if rank:
            bd+=[(-3,3)]*16
    return minimize(lambda p:call(p)[0],p,method="SLSQP",bounds=bd,
                    constraints=cons,options=dict(maxiter=320,ftol=5e-11))


def scan(rank,n):
    reference=np.array([1.08779281,2.41219059,1.98155039,1.20749548,.53055795,.81551169,.84745765,3.78404267])
    rng=np.random.default_rng(118128)
    best=-np.inf
    accepted=0
    for k in range(n):
        p=reference.copy()
        if k>0 and (rank<=0 or rank==4 or k%2):
            p[:3]=rng.uniform([.5,-6,.2],[4,8,8])
            p[3:]=rng.uniform([-2,.3,-2,.3,0],[3,2,3,2,6.28])
        if rank==4:
            u=seed(p)
            if k%2:
                e=rng.normal(size=(6,3))
                e[:,0]=np.linalg.norm(e[:,1:],axis=1)
                u[7:]=e.ravel()/25
            out=run(u)
            e=out.x[7:].reshape(6,3)
        else:
            if rank==-1:
                p=np.r_[p,.5,.5]
            if rank>0:
                p=np.r_[p,rng.normal(0,(.25 if k%2 else .06) if k else 0,size=16)]
            out=unitary_opt(p,rank)
            e=exact(out.x,rank)
        if not out.success:
            continue
        w=np.r_[out.x[:7],e.ravel()]
        F=flows(w)
        power=-out.fun
        err=max(np.max(abs(F[1:3])),F[0,1]+2*power-1.520925068455,-min(cap(e)))
        if err>2e-8:
            continue
        accepted+=1
        if power>best:
            best=power
            bestx=out.x.copy()
            beste=e.copy()
            besterr=err
    print('family',{-1:'direct harmonic',0:'switch',1:'rank 1',2:'rank 2',3:'rank 3',4:'cone'}[rank],
          'accepted',accepted,'of',n,flush=True)
    if not accepted:
        return
    print('best P',best,'worst residual',besterr,'a',bestx[1]+2*bestx[0])
    print('parameters',bestx)
    F=independent(bestx,beste)
    print('quadrature P',bestx[0]*F[0,0],'Q',F[0,1]+2*bestx[0]*F[0,0],
          'balance',np.max(abs(F[1:3])),flush=True)


if __name__=='__main__':
    import scipy
    print('numpy',np.__version__,'scipy',scipy.__version__)
    np.set_printoptions(precision=13)
    for family in [-1,0,4,2,1,3]:
        scan(family,16 if family in [-1,0,4] else 6)
