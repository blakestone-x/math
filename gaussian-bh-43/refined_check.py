"""Independent floating point diagnostic. Descend the BH indices, thinning
surviving counts by binomial transition at each step. No subtraction of nearly
equal probabilities in the baseline. Not a certificate."""
import numpy as np
from scipy.special import ndtr, ndtri_exp, log_ndtr, comb, roots_legendre
from scipy.integrate import quad
n,K=42,43
def run(s,a,u):
    j=np.arange(1,K+1)
    t=np.log(K/j) if np.isinf(u) else u*(-ndtri_exp(log_ndtr(-u)+np.log(j/K))-u)
    C=1 if np.isinf(u) else np.exp(-u*u/2-log_ndtr(-u))/np.sqrt(2*np.pi)/u
    def w(v):return C*np.exp(-v-v*v/(2*u*u))
    def F(j,v,D):
        rho=np.sqrt(1-D/u**2)
        return ndtr((rho*v-D/(1+rho)-t[j-1])/np.sqrt(D))
    v,W=roots_legendre(480)
    v=35*v-11
    W=W*35*w(v)
    base=0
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
        base+=(fd@W)/2
    for d in (1,.9999):
        D=s*s*(1-d/n)
        gain=quad(lambda v:n/2*(F(2,v,D)/2-F(1,v,D))*w(v),-56,a-t[1],epsabs=1e-14)[0]
        print('gain',d,gain)
        r=np.arange(2,n+1)
        b=a-t[r]
        rho=np.sqrt(1-D/u**2)
        def bound(j,v,r):
            m=rho*(u*u*(1-rho)+t[j-1]-rho*v)/D
            den=r*m-1
            print('min denominator',np.min(den))
            return C*np.exp(-v)*F(j,v,D)**r/den
        tail=n/2*bound(K,-56,1)
        loss=0.5*np.sum((1+r/2)*comb(n,r)*bound(r+1,b,r))
        print('D, base, tail, loss', D,base,tail,loss)
        err=0
        for l,upper,N,H in [(-46,24,35,1),(-56,a-t[1],24,n)]:
            h=(upper-l)/(2*N)
            cs=l+(2*np.arange(N)+1)*h
            e=4*h*(h/5)**68/(1-h/5)*C*H*np.sum(np.exp(-cs+5+25/(2*u**2)+25*n/54))
            print('half width, error',h,e)
            err+=e
        print('diagnostic bound ignoring subnormal penalties',base+gain-tail-loss-err)
run(5.26,-6.26,27.)
