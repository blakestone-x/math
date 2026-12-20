"""Direct real-axis quadrature cross-check of folds.py. Floating point only."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"2026-12-20-equal"))
from independent import quadrature, amplitudes
import numpy as np

def check(n,y):
    x, w = quadrature(n)
    P = abs(amplitudes(x,7,.6,7/8000,.01))**2
    M = np.zeros((len(x),4,5))
    M[:,1,0], M[:,1,1] = 1,x
    M[:,2,2], M[:,2,3] = 1,x-7
    M[:,3,4] = -1
    R = M[:,:,:4].swapaxes(1,2)
    U = (R @ (np.eye(4)-P))*w[:,None,None]
    def system(y):
        z = M @ y
        z[:,0] = 2+x/2
        z[:,3] += x+4
        t = np.exp(-abs(z))
        f = (z<0).astype(float) - (x<0)[:,None] + np.where(z<0,-t,t)/(1+t)
        df = -t/(1+t)**2
        dd = df*(2*(f+(x<0)[:,None])-1)
        F = np.einsum('tij,tj->i',U,f)
        J = np.einsum('tij,tj,tjk->ik',U,df,M)
        H = np.einsum('tij,tj,tjk,tjl->ikl',U,dd,M,M)
        A = J[:,:4]
        L = np.zeros(5)
        for k in range(5):
            for i in range(4):
                B = A.copy()
                B[i] = H[i,:4,k]
                L[k] += np.linalg.det(B)
        return np.r_[F,np.linalg.det(A)],np.vstack([J,L]),H
    for _ in range(4):
        r,K,H=system(y)
        y = y - np.linalg.solve(K,r)
    r,K,H=system(y)
    assert np.max(abs(r))<1e-8
    M = np.linalg.inv(K)
    u = M[:,4]
    curv = -np.einsum('i,ikl,k,l',M[4,:4],H,u,u)
    G = np.zeros((4,4))
    for i in (0,2):
        a,s = y[i:i+2]
        G[i:i+2,i:i+2] = np.array([[1,-a/s],[-a/s,(a*a+np.pi**2/3)/s**2]])/s
    ev = np.sort(np.linalg.eigvals(np.linalg.solve(G,K[:4,:4])))
    assert np.isrealobj(ev) and np.max(ev[:3]) < -1e-3 and abs(ev[3])<1e-10
    return np.r_[y,ev,curv]

if __name__=='__main__':
    for y in [
        [1.4352,.13541,-1.7275,.15454,13.879],
        [1.0285,.03273,-.85432,.03161,12.951]]:
        coarse,fine = [check(n,y) for n in (32,64)]
        assert np.allclose(coarse,fine,rtol=1e-8,atol=1e-12)
        print('a,s,b,t,v',*['%.10f'%a for a in fine[:5]])
        print('spectrum',*['%.8f'%abs(a) if abs(a)<1e-10 else '%.8f'%a for a in fine[5:9]])
        print('fold curvature %.8g'%fine[-1])
