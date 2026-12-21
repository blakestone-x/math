"""Moving-boundary inverse test on a noncircular metric with nonconstant normal flux.

Compute the two bounding Dirichlet-to-Neumann forms in an outer annulus using
angular diagonalization and radial series. The interior is bracketed analytically.
Use --plot to redraw probe.png. Run with one BLAS thread for reproducibility.
"""
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
from pathlib import Path
import numpy as np
from scipy.linalg import eigh, toeplitz
from scipy.special import jn_zeros, jv, jvp, roots_legendre, ive

J=jn_zeros(0,1)[0]
R0=0.55
ETA,DELTA=.28,.25
ALPHA=np.arange(120)*np.pi/(2*120)
TARGET=1+ETA*np.cos(4*ALPHA)
PAIRS=[(14,30),(30,62),(62,126),(126,254),(254,510),(510,1022)]

def bessel(nu,r):
    """J_nu(jr) without its leading power, and its radial logarithmic derivative."""
    zz=-(J*r)**2/4
    term=np.ones(np.broadcast_shapes(nu.shape,np.shape(zz)))
    F=term.copy()
    G=np.zeros_like(term)
    for i in range(1,25):
        term*=zz/(i*(nu+i))
        F+=term
        G+=2*i*term
    return F,nu+G/F

def radial(nu):
    # q(r) = J_nu(jr)/J_nu(j). Integrate (q(R0)/q(r))^2 d log r.
    f,d=bessel(nu,1.)
    f0,d0=bessel(nu,R0)
    x,w=roots_legendre(128)
    s=-(1+x)*np.log(R0)/2
    F,_=bessel(nu[:,None],R0*np.exp(s))
    ratio=np.exp(-nu[:,None]*s)*f0[:,None]/F
    integral=-np.log(R0)/2*(ratio**2@w)
    qsq=np.exp(2*nu*np.log(R0))*(f0/f)**2
    gap=d0-J*R0*jvp(0,J*R0)/jv(0,J*R0)
    assert np.all((gap>0)&(gap*integral<1))
    slopes=np.vstack([d-qsq*gap/(1-gap*integral),d+qsq/integral])
    # For lower orders compare the normalized series and the log derivative
    # with SciPy's unscaled Bessel evaluations at both endpoints.
    keep=nu<48
    v=nu[keep]
    assert np.max(abs(jv(v,J*R0)/jv(v,J)-np.sqrt(qsq[keep])))<1e-11
    assert np.max(abs(J*jvp(v,J)/jv(v,J)-d[keep]))<1e-10
    return slopes

def angular(limit):
    # Fourier sector n=2 mod 4 in the flat annular angle phi.
    modes=np.arange(-limit+2,limit,4)
    beta=np.sqrt(1-DELTA**2)
    coeff=16/beta*(-DELTA/(1+beta))**np.arange(len(modes))
    coeff[0]-=16
    mu,U=eigh(np.diag(modes**2)+toeplitz(coeff),driver='evd')
    assert mu[0]>0
    return modes,U,radial(np.sqrt(mu))

def test(limit=2496,ngrid=8192):
    """Compute measured A, raw response bounds and paired response bounds."""
    modes,U,slopes=angular(limit)
    phi=np.arange(ngrid)*(2*np.pi/ngrid)
    b=1+DELTA*np.cos(4*phi)
    theta=phi+np.pi/8
    for _ in range(7):
        theta-=(theta+.25*ETA*np.sin(4*theta)-np.pi/8-phi)/(1+ETA*np.cos(4*theta))
    assert np.max(abs(theta+.25*ETA*np.sin(4*theta)-np.pi/8-phi))<4e-15
    diff=np.cos(4*(theta[:,None]-ALPHA))-1
    def response(n):
        boundary=envelope*np.exp(1j*n*theta[:,None])
        coeff=np.fft.fft(boundary,axis=0,norm='forward')[modes]
        angular_mass=np.sum(abs(coeff)**2,axis=0)
        assert np.max(abs(angular_mass/A-1))<1e-8
        Y=U.T@coeff.real
        Z=U.T@coeff.imag
        return slopes@(Y**2+Z**2)+A/2

    result=[]
    for l,k in PAIRS:
        kap=l*l/(64*np.log(l))
        envelope=b[:,None]*np.exp(kap*diff)
        A=np.mean(envelope**2,axis=0)
        Bk,Bl=response(k),response(l)
        pair=(k-l)*A/(Bk-Bl[::-1])
        raw=k*A/Bk
        assert np.all(pair[0]>=pair[1]-3e-12)
        result.append([raw,pair])
    # A second experiment with a common, fixed angular window.
    envelope=b[:,None]*np.exp(16*diff)
    A=np.mean(envelope**2,axis=0)
    p=np.fft.fftfreq(len(ALPHA),1/len(ALPHA))
    w=np.zeros(len(ALPHA))
    keep=abs(p)<=12
    w[keep]=1/ive(p[keep],32.)
    def invert(m):
        return np.fft.ifft(np.fft.fft(m,axis=-1)*w,axis=-1).real

    ns=np.array([238,302,382,474,582,726,866,1022])
    Y=np.array([response(i) for i in ns])
    def fit(samples,count):
        mat=np.column_stack([(ns/512)**(1.-r) for r in range(count)])
        rhs=np.linalg.lstsq(mat,samples,rcond=None)[0]
        den=invert(rhs[0]/512)
        # Geodesic curvature is one on this specific test circle.
        numerator=invert(2*rhs[1])
        V=J**2+invert(2*rhs[2]*512)*den/numerator**2
        return np.stack((numerator/den,V))
    # Take data from the Dirichlet inner boundary. Compare to the other bound.
    estimates=np.stack([fit(Y[:,1],count) for count in (3,4,5,6,7,8)])
    lower=fit(Y[:,0],6)
    # Deliberate sensitivity check on one frequency. Not a model for measurement noise.
    perturbed=Y[:,1].copy()
    perturbed[-1]*=1+1e-8
    nearby=fit(perturbed,6)
    return np.array(result),estimates,lower,nearby

def true_values():
    q=DELTA*np.sin(4*ALPHA+ETA*np.sin(4*ALPHA))
    return np.stack([TARGET,-16*q/(1+q)])

def plot(R,fit):
    import matplotlib.pyplot as plt
    from matplotlib.ticker import NullLocator
    navy,teal,rust='#17344B','#007971','#BF4F26'
    plt.rcParams.update({'font.size':9,'axes.spines.top':False,'axes.spines.right':False,
                         'axes.edgecolor':'#AABDC3','axes.labelcolor':navy,
                         'xtick.color':navy,'ytick.color':navy,'text.color':navy})
    fig,ax=plt.subplots(3,1,figsize=(6.35,6.4))
    fig.subplots_adjust(left=.115,right=.956,bottom=.085,top=.949,hspace=.7)
    for a in ax:
        a.grid(axis='y',lw=.5,color='#D1DFE3')
        a.set_axisbelow(True)
        a.tick_params(length=2.5)
    x=ALPHA*180/np.pi
    for a,target,got,title in zip(ax[:2],true_values(),fit,
        ['A    Angular length factor at the boundary','B    Potential at the boundary']):
        a.set_title(title,loc='left',color=navy,fontsize=10.5,fontweight='bold',pad=7)
        a.plot(x,target,color=navy,lw=1.8,label='Reference')
        a.scatter(x[::5],got[::5],facecolor='white',edgecolor=teal,lw=1.1,
                  s=23,label='Recovered',zorder=3)
        a.set_xticks([0,15,30,45,60,75,90])
        a.set_xticklabels([str(u)+'°' for u in [0,15,30,45,60,75,90]])
        a.set_xlim(0,90)
    ax[0].set_yticks([.75,1,1.25])
    ax[0].legend(frameon=False,loc='upper center',bbox_to_anchor=(.5,1.08),ncol=2,
                 fontsize=8,handlelength=1.7,columnspacing=1.1)
    ax[1].set_yticks([-2,0,2,4])
    ax[2].set_title('C    Maximum error in angular length from narrowing windows',
                    loc='left',color=navy,fontsize=10.5,fontweight='bold',pad=7)
    carriers=np.array(PAIRS)[:,1]
    for j,col,label,m in [(0,rust,'Single carrier','o'),(1,teal,'Paired carriers','s')]:
        err=np.max(abs(R[:,j]-TARGET),axis=(1,2))
        ax[2].loglog(carriers,err,color=col,marker=m,lw=1.5,ms=4,label=label)
    ax[2].set_xticks(carriers)
    ax[2].xaxis.set_minor_locator(NullLocator())
    ax[2].set_xticklabels(carriers)
    ax[2].set_yticks([1e-4,1e-3,1e-2,1e-1])
    ax[2].yaxis.set_minor_locator(NullLocator())
    ax[2].set_ylim([1e-4,1.4e-1])
    ax[2].legend(loc='upper right',frameon=False,fontsize=8)
    ax[2].set_xlabel('Higher angular frequency')
    fig.savefig(Path(__file__).with_name('probe.png'),dpi=300)
    plt.close(fig)

def run(redraw=False):
    R,est,lower,nearby=test()
    R2,est2,_,_=test(2752,12288)
    print('Nonrotational metric. 120 packet centers, two angular resolutions.')
    print('carriers  max raw error   max paired error   bracket width   cutoff change')
    errors=[]
    for (l,k),(raw,pair),other in zip(PAIRS,R,R2):
        e=np.max(abs(pair-TARGET))
        errors.append(e)
        print(f'{l:3d}/{k:4d}',*(f'{x:.4e}' for x in
              [np.max(abs(raw-TARGET)),e,np.max(abs(pair[0]-pair[1])),
               np.max(abs(pair-other[1]))]))
    assert np.all(np.diff(errors)<0) and errors[-1]<.00016
    assert np.max(abs(R-R2))<2.e-9
    print('Fixed windows, fit terms, maximum length and potential errors')
    true=true_values()
    for i,fit in enumerate(est,3):
        print(i,*(f'{x:.3e}' for x in np.max(abs(fit-true),axis=1)))
    assert np.all(np.max(abs(est[3]-true),axis=1)<[1e-6,3e-4])
    assert np.max(abs(est[3]-est2[3]))<1e-4
    assert np.max(abs(nearby[1]-est[3,1]))>2
    for name,fit in [('refined grid',est2[3]),('other bound',lower),
                     ('1e-8 change to last carrier',nearby)]:
        print(name,'max changes',*(f'{x:.2e}' for x in np.max(abs(est[3]-fit),axis=1)))
    print('Finite Fourier and quadrature approximations, without certified error bounds.')
    if redraw:
        plot(R,est[3])

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--plot',action='store_true')
    run(ap.parse_args().plot)
