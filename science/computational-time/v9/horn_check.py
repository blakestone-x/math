"""Recover a Webster horn by tail evolution, then independently shoot its lowest mode."""
from math import pi
from pathlib import Path
import numpy as np


def target(t):
    e = (pi**2/4)*np.exp(.36*np.sin(2*t)+.16*np.cos(3*t))
    q = 2-.72*np.cos(2*t)+.48*np.sin(3*t)
    dq = 1.44*(np.sin(2*t)+np.cos(3*t))
    return e, q, dq


def inverse(n, m, periods=5):
    """n pole tails, m RK4 steps per period. No nearest-point projection."""
    h = 2*pi/m
    t = np.arange(2*m)*h/2
    e,q,dq = target(t)
    g = e/q**2
    diag = 2.+np.arange(n)
    def field(A,i):
        i %= 2*m
        out = -diag*A-3*(np.cumsum(A[::-1])[::-1]-A)-A[0]*A
        out[0] += g[i]
        out[1:] += np.convolve(A[:-1]-A[1:], A)[:n-1]
        return out*q[i]
    A = np.zeros(n)
    first = np.empty(m)
    for k in range(periods):
        before = A.copy()
        for j in range(m):
            first[j] = A[0]
            i = 2*j
            a = field(A,i)
            b = field(A+h*a/2,i+1)
            c = field(A+h*b/2,i+1)
            d = field(A+h*c,i+2)
            A += (h/6)*(a+2*b+2*c+d)
    closure = np.linalg.norm(A-before)
    r = q[::2]*(first-.5) - dq[::2]/(2*q[::2])
    return r, closure


def shoot(r, count, periods=5, test_energy=None):
    """Solve the original flux equation in log coordinates by unwrapped angle.

    The prescribed input curve is not passed into this function. All roots use
    the same initial bracket, regardless of length.
    """
    m = len(r)
    assert m%(2*count)==0
    h = 4*pi/m
    indices = (np.arange(m)[:,None] + np.arange(count)*(m//count)) % m
    rows = 2*r[indices]
    exps = np.exp(2*(np.arange(m*periods+1)-m*periods)*(h/2))
    def endpoint(en):
        u = np.zeros(count)
        for j in range(0,m*periods,2):
            i = j%m
            r0,r1,r2 = rows[i],rows[i+1],rows[(i+2)%m]
            s,c = np.sin(u),np.cos(u)
            a = s*(s-r0*c) + exps[j]*en*c*c
            w = u+h*a/2
            s,c = np.sin(w),np.cos(w)
            b = s*(s-r1*c) + exps[j+1]*en*c*c
            w = u+h*b/2
            s,c = np.sin(w),np.cos(w)
            z = s*(s-r1*c) + exps[j+1]*en*c*c
            w = u+h*z
            s,c = np.sin(w),np.cos(w)
            d = s*(s-r2*c) + exps[j+2]*en*c*c
            u += (h/6)*(a+2*b+2*z+d)
        return u
    if test_energy is not None:
        return endpoint(test_energy)
    lo, hi = np.zeros(count), np.full(count,8.)
    assert np.all(endpoint(hi)>pi/2)
    for _ in range(37):
        mid = (hi+lo)/2
        crossed = endpoint(mid)>pi/2
        lo,hi = np.where(crossed,lo,mid),np.where(crossed,mid,hi)
    return (lo+hi)/2



def profile(r):
    # Periodic trapezoid on the log-area slope. Set A(1)=1.
    slope=1+2*r
    return np.exp(np.r_[0,np.cumsum(slope+np.roll(slope,-1))*pi/len(r)])


def plot(r, recovered):
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.ticker import FormatStrFormatter
    navy,teal,orange='#152F43','#006F71','#C04B1B'
    x=np.linspace(0,1,len(r)+1)
    u=np.arange(len(recovered))/len(recovered)
    A=profile(r)
    rad=np.sqrt(A)
    fig,ax=plt.subplots(3,1,figsize=(6.5,5.8),sharex=True,
                         gridspec_kw={'height_ratios':[1.3,1.35,.77]})
    fig.subplots_adjust(left=.097,right=.961,top=.91,bottom=.115,hspace=.56)
    for a in ax:
        a.spines[:].set_visible(False)
        a.set_xlim(0,1)
        a.tick_params(colors=navy,labelsize=8,length=0,pad=5)
        a.grid(axis='y',color='#D5E2E3',lw=.65)
        a.set_axisbelow(True)
    for a,title in zip(ax,['A    Recovered radius on a logarithmic length axis',
                           'B    Scaled first eigenvalue',
                           'C    Relative error of the forward calculation, parts per billion']):
        a.set_title(title,fontsize=9.2,fontweight='bold',color=navy,loc='left',pad=8)
    ax[0].fill_between(x,-rad,rad,color='#C5E8E5')
    for sign in (-1,1):
        ax[0].plot(x,sign*rad,color=teal,lw=1.6)
    ax[0].axhline(0,color=teal,ls=(0,(4,3)),lw=.7)
    ax[0].set_yticks([-1,0,1])
    ax[0].text(.018,.55,'Radius relative to its value at length 1',color=navy,
               transform=ax[0].transAxes,fontsize=8)
    ax[1].plot(x,target(2*pi*x)[0],label='Prescribed',color=navy,lw=1.8)
    ax[1].scatter(u,recovered,label='Forward solution',s=18,color='white',
                  edgecolors=orange,linewidths=1.2,zorder=3)
    ax[1].set_yticks([1.5,2.5,3.5])
    ax[1].set_ylim(1.23,4.38)
    ax[1].legend(loc='upper left',ncol=2,frameon=False,labelcolor=navy,fontsize=8,
                 borderaxespad=0,handlelength=1.6,columnspacing=1.15)
    err=1e9*(recovered/target(2*pi*u)[0]-1)
    ax[2].axhline(0,color=navy,lw=.65)
    ax[2].vlines(u,0,err,color=orange,lw=.9)
    ax[2].scatter(u,err,color=orange,s=9,zorder=3)
    ax[2].set_yticks([-1,0,1])
    ax[2].set_ylim(-1.45,1.45)
    ax[2].set_xticks([0,.25,.5,.75,1])
    ax[2].xaxis.set_major_formatter(FormatStrFormatter('%.2f'))
    ax[2].set_xlabel(r'Fraction of a length cycle, $\log R\,/\,(2\pi)$',color=navy,fontsize=9)
    fig.savefig(Path(__file__).with_name('horn.png'),dpi=300)
    plt.close(fig)


def run(redraw=False):
    count=32
    grid=np.arange(count)*2*pi/count
    truth=target(grid)[0]
    print('Webster example. 32 lengths per geometric scaling cycle.')
    print('tails inverse_grid forward_grid max_relative_error mean_area_slope')
    errors=[]
    for n,m in [(12,512),(24,1024),(40,2048)]:
        r,closure=inverse(n,m)
        assert closure<1e-11
        recovered=shoot(r,count)
        errors.append(np.max(abs(recovered/truth-1)))
        print(n,m,m//2,f'{errors[-1]:.3e}',f'{np.mean(1+2*r):.9f}')
    assert errors[0]>errors[1]>errors[2] and errors[-1]<2e-9
    angle=shoot(r,count,periods=6,test_energy=recovered)
    assert np.max(abs(angle-pi/2))<3e-10
    # Direct pressure check for a uniform tube, where p(x)=cos(pi*x/(2R)).
    uniform=shoot(np.full_like(r,-.5),count,periods=6,
                  test_energy=np.full(count,pi**2/4))
    assert np.max(abs(uniform-pi/2))<5e-9
    print('log R / (2 pi), target, shot')
    for j in range(0,count,4):
        print(f'{j/count:.3f}',f'{truth[j]:.8f}',f'{recovered[j]:.8f}')
    A=profile(r)
    print(f'Integrated area ratios: min {A.min():.7f} max {A.max():.7f} end {A[-1]:.7f}.')
    print('Moving the left cutoff one cycle earlier: endpoint angle error below 3e-10 rad.')
    print('Numerical first-mode checks, without interval bounds or fabrication tolerances.')
    if redraw:
        plot(r,recovered)


if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--plot',action='store_true')
    run(ap.parse_args().plot)
