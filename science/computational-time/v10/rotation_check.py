"""Real opposite oscillations on the unit disk. Angular Fourier / radial product integration.

Use --plot to redraw rotation.png. E=0. Boundary harmonics exp(i j theta)/sqrt(2 pi).
The printed coefficients are matrix entries, not norms of the full forward maps.
"""
import os
for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[key]='1'
from pathlib import Path
import numpy as np
from numpy.polynomial.legendre import leggauss, legvander

NS=(4,8,16,32,64,128)

def bump(t):
    # Extended by zero outside (1/4,3/5). Peak one at 17/40.
    x=(t-.425)/.175
    return np.exp(1-1/(1-x*x))

def grid(panels,order):
    """Composite Gauss nodes, weights for t dt, and split-panel cardinal rule."""
    x,w=leggauss(order)
    dx=.35/panels
    left=.25+dx*np.arange(panels)
    center=left+dx/2
    r=center[:,None]+dx*x/2
    area=r*(w*dx/2)
    # Split the cell containing the Green kernel corner at each target node x_i.
    # On each half apply a separate Gauss rule to the degree order-1 interpolant.
    target=x[:,None]
    a=np.concatenate([np.full_like(target,-1.),target],axis=1)
    b=np.concatenate([target,np.ones_like(target)],axis=1)
    y=((a+b)[:,:,None]+(b-a)[:,:,None]*x)/2
    v=((b-a)[:,:,None]*w/2)
    lag=legvander(y,order-1)@np.linalg.inv(legvander(x,order-1))
    t=center[:,None,None,None]+dx*y/2
    return r,area,t,t*v*dx/2,lag

def kernels(N,L,data):
    r,area,t,wt,lag=data
    flat=r.ravel()
    a,b=flat[:,None],flat[None,:]
    inside=r[:,:,None,None]
    def green(j,x,y):
        if j==0:
            return -np.log(np.maximum(x,y))
        return (np.exp(-j*np.abs(np.log(x)-np.log(y)))-np.exp(j*(np.log(x)+np.log(y))))/(2*j)
    mats=[]
    for p in range(L+1):
        j=N*p
        M=green(j,a,b)*area.ravel()
        # Use the split rule only for the diagonal panel blocks.
        local=np.einsum('pihq,ihqk->pik',green(j,inside,t)*wt,lag)
        for i,K in enumerate(local):
            s=slice(i*r.shape[1],(i+1)*r.shape[1])
            M[s,s]=K
        mats.append(M)
    return mats

def solve(N,L,data):
    r,area=(z.ravel() for z in data[:2])
    W=bump(r)
    G=kernels(N,L,data)
    # Free harmonic data equal to one in the angular coefficient at index zero.
    # In the radial coefficients the equation is u = u_free - G (v u).
    responses=[]
    for sign in (1,-1):
        factor=sign*W/(2*N)
        def multiply(u):
            q=np.zeros_like(u)
            q[1:]+=u[:-1]
            q[:-1]+=u[1:]
            return q*factor
        incident=np.zeros((2*L+1,len(r)))
        incident[L]=1
        u=incident.copy()
        for iteration in range(40):
            rhs=multiply(u)
            new=incident.copy()
            for p in range(-L,L+1):
                new[L+p]-=G[abs(p)]@rhs[L+p]
            err=np.max(abs(new-u))
            u=new
            if err<2.e-17:
                break
        else:
            raise ArithmeticError('integral iteration failed to settle')
        # Exact Green identity against a free harmonic. The free map of the
        # constant incident mode is zero. No subtraction of near-unit fields.
        F=multiply(u)
        responses.append([area@F[L],(area*r**N)@F[L+1]])
    plus,minus=map(np.array,responses)
    assert plus[0]<0 and plus[1]>0
    assert abs(plus[0]-minus[0])<=1.e-13*abs(plus[0])
    assert abs(plus[1]+minus[1])<=1.e-13*abs(plus[1])
    linear=(area*r**N)@W/N
    # Check the nonzero return after two interactions against its leading term.
    quadratic=-(area*W)@(G[1]@W)/(2*N*N)
    assert abs(plus[0]/quadratic-1)<.01
    assert abs((plus[1]-minus[1])/linear-1)<.01
    return [abs(plus[0]),plus[1]-minus[1],linear,abs(plus[0]-minus[0])]

def series(panels,order,L):
    data=grid(panels,order)
    return np.array([solve(N,L,data) for N in NS])

def run():
    a=series(16,12,4)
    narrow=series(32,16,2)
    b=series(32,16,4)
    c=series(32,16,6)
    d=series(48,20,6)
    dr0=np.max(abs(a[:,:2]/b[:,:2]-1),axis=1)
    dr=np.max(abs(c[:,:2]/d[:,:2]-1),axis=1)
    dl0=np.max(abs(narrow[:,:2]/b[:,:2]-1),axis=1)
    dl=np.max(abs(b[:,:2]/c[:,:2]-1),axis=1)
    print('Real signed potentials. Unit disk, E=0, b=m=1, bump on (0.25,0.6).')
    print('N  abs(plus-free)00    (plus-minus)N0  paired linear N0   abs(paired)00  rel.grid  rel.modes')
    for n,v,x,y in zip(NS,d,dr,dl):
        print(f'{n:3d}',*(f'{z:.8e}' for z in v[:3]),f'{v[3]:.1e}',f'{x:.1e}',f'{y:.1e}')
    print(f'Max rel. changes 16x12 to 32x16: {dr0.max():.2e}, 32x16 to 48x20: {dr.max():.2e}.')
    print(f'Max rel. changes L=2 to 4: {dl0.max():.2e}, L=4 to 6: {dl.max():.2e}.')
    assert dr0.max()<1.e-6 and dr.max()<1.e-8 and dl.max()<1.e-10
    print('Diagonal and first sideband for one input only. Numerical checks, not operator norm estimates.')
    return d

def plot(data):
    import matplotlib.pyplot as plt
    from matplotlib.ticker import NullLocator
    navy,teal,rust='#17344B','#007971','#BF4F26'
    plt.rcParams.update({'font.size':9,'axes.spines.top':False,'axes.spines.right':False,
                         'axes.edgecolor':'#AABDC3','axes.labelcolor':navy,
                         'xtick.color':navy,'ytick.color':navy,'text.color':navy})
    fig,ax=plt.subplots(figsize=(6.35,3.75))
    fig.subplots_adjust(left=.135,right=.939,bottom=.16,top=.76)
    fig.text(.028,.933,'Boundary response to a constant input',color=navy,
             fontsize=12.3,fontweight='bold')
    ax.set_axisbelow(True)
    ax.grid(axis='y',lw=.5,color='#CDDDE0')
    for j,col,marker,label in [(0,rust,'o','One sign against zero, mode 0'),
                               (1,teal,'s','Opposite signs, mode N')]:
        ax.loglog(NS,data[:,j],marker=marker,color=col,label=label,ms=5,lw=1.65)
    ax.set_xticks(NS)
    ax.set_xticklabels(NS)
    ax.set_xlabel('Angular frequency N of the potential')
    ax.set_ylabel('Absolute coefficient')
    ax.set_ylim(1.e-39,1.)
    ax.set_yticks(10.**np.arange(-36,1,6))
    ax.xaxis.set_minor_locator(NullLocator())
    ax.yaxis.set_minor_locator(NullLocator())
    ax.legend(loc='lower center',bbox_to_anchor=(.48,1.012),frameon=False,ncol=2,
              fontsize=8.6,handlelength=2.,columnspacing=1.6,handletextpad=.6)
    for z,col,txt,dy in [(data[-1,0],rust,r'$2.60\,\times\,10^{-11}$',9),
                         (data[-1,1],teal,r'$1.07\,\times\,10^{-36}$',2)]:
        ax.annotate(txt,(128,z),xytext=((-8 if dy>5 else -33),dy),textcoords='offset points',
                    fontsize=9,color=col,ha='right',va='bottom')
    fig.savefig(Path(__file__).with_name('rotation.png'),dpi=300)
    plt.close(fig)

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--plot',action='store_true')
    make_figure=ap.parse_args().plot
    result=run()
    if make_figure:
        plot(result)
