"""Independent floating point diagnostic. Descend the BH indices, thinning
surviving counts by binomial transition at each step. No subtraction of nearly
equal probabilities in the baseline. Not a certificate."""
import numpy as np
from scipy.special import ndtr, ndtri_exp, log_ndtr, comb, roots_legendre
from scipy.integrate import quad
n,K=42,43
def run(s,a,u,refined=False):
    j=np.arange(1,K+1)
    t=np.log(K/j) if np.isinf(u) else u*(-ndtri_exp(log_ndtr(-u)+np.log(j/K))-u)
    C=1 if np.isinf(u) else np.exp(-u*u/2-log_ndtr(-u))/np.sqrt(2*np.pi)/u
    def w(v):return C*np.exp(-v-v*v/(2*u*u))
    def F(j,v,D):
        rho=np.sqrt(1-D/u**2)
        return ndtr((rho*v-D/(1+rho)-t[j-1])/np.sqrt(D))
    v,W=roots_legendre(240)
    width,center=(35,-11) if refined else (23,-9)
    v=width*v+center
    W=W*width*w(v)
    for h in (0,1):
        live=np.zeros((len(v),n+1));live[:,n]=1
        p=1
        fd=np.zeros_like(v)
        for j in range(n+h,h,-1):
            k=j-h
            prev=p
            p=F(j,v,s*s)
            x=(p/prev)[:,None,None]
            b,c=np.tril_indices(k+1)
            y=x[:,:,0]**c*(1-x[:,:,0])**(b-c)*comb(b,c)
            mat=np.zeros((len(v),k+1,k+1));mat[:,b,c]=y
            live=np.einsum("ij,ijk->ik",live,mat)
            fd+=k/j*live[:,k]
            live=live[:,:k]
        print('base',h,fd@W)
    for d in (1,.9999 if refined else .99):
        D=s*s*(1-d/n)
        gain=quad(lambda v:n/2*(F(2,v,D)/2-F(1,v,D))*w(v),-100 if np.isinf(u) else (-56 if refined else -42),a-t[1],epsabs=1e-14)[0]
        print('gain',d,gain)
if __name__=='__main__':
    import sys
    if '--refined' in sys.argv:
        run(5.26,-6.26,27.,True)
    else:
        run(5.288,-6.2,np.inf)
        run(5.26,-6.26,28.)
