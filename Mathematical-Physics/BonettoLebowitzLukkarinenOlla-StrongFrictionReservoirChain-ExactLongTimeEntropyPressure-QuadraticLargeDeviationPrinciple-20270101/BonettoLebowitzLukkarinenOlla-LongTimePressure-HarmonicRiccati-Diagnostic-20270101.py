import numpy as np
from scipy.linalg import solve_continuous_lyapunov as lyap, solve_continuous_are as care

def solve(n):
    L=n+1; k=1.; pin=1.; gamma=3.; left,right=1.1,.9
    H=np.diag(np.full(L,pin+2*k));H[0,0]-=k/2;H[-1,-1]-=k/2
    H+=np.diag(np.full(L-1,-k),1)+np.diag(np.full(L-1,-k),-1)
    A=np.block([[np.zeros((L,L)),np.eye(L)],[-H,-gamma*np.eye(L)]])
    K=np.empty((L,L))
    for i in range(L):
        D=np.zeros((2*L,2*L));D[L+i,L+i]=2*gamma
        K[:,i]=np.diag(lyap(A,-D))[L:]
    T=np.empty(L);T[0]=left;T[-1]=right
    T[1:-1]=np.linalg.solve(np.eye(L-2)-K[1:-1,1:-1],K[1:-1,0]*left+K[1:-1,-1]*right)
    B=np.vstack([np.zeros((L,L)),np.diag(np.sqrt(2*gamma*T))]);D=B@B.T
    C=lyap(A,-D)
    assert np.max(np.abs(np.diag(C)[L+1:-1]-T[1:-1]))<1e-9
    g=np.diff(1/T);Q=np.zeros_like(A);J=[]
    for i in range(n):
        qi=np.zeros_like(A)
        for a in (L+i,L+i+1):
            for b,sgn in [(i,1),(i+1,-1)]:
                qi[a,b]+=sgn*k/4;qi[b,a]+=sgn*k/4
        J.append(np.trace(qi@C));Q+=g[i]*qi
    J=np.array(J);assert np.max(np.abs(J-J.mean()))<1e-9
    m=n*np.trace(Q@C)
    err=[]; sym=[]; vals={}
    for l in [-1.,0.,.25,.5,.75,1.,2.]:
        X=care(A,B,-2*l*Q,-np.eye(L),balanced=True)
        resid=A.T@X+X@A+X@D@X-2*l*Q
        assert np.linalg.norm(resid,np.inf)<1e-7
        assert np.max(np.real(np.linalg.eigvals(A+D@X)))<0
        v=n*np.trace(D@X)/2;vals[l]=v
        err.append(abs(v-m*l*(l-1)))
    sym=max(abs(vals[l]-vals[1-l]) for l in [-1.,0.,.25,.5,.75,1.,2.])
    return m,max(err),sym,vals[.5]
for n in [4,8,16,24,32]:
    m,err,sym,mid=solve(n)
    print(f'n={n:2d} m_n={m:.10g} max_quadratic_error={err:.6g} max_FT_symmetry_error={sym:.3g} half_tilt={mid:.10g}')
print('PASS all self-consistency, current constancy, stabilizing Riccati, and residual checks')
