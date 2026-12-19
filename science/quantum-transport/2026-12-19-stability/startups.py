"""Numerical diagnostic for constant density of states equal to one at each probe."""
import argparse
from pathlib import Path
import numpy as np
from scipy.integrate import solve_ivp, quad_vec
from scipy.special import expit, spence

home=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument("--root",type=Path,default=home.parent/"2026-12-19-local"/"root.txt")
parser.add_argument("--figure",action="store_true")
args=parser.parse_args()
v,a,b,d,e,A,B,C,D,lam,z,t=np.loadtxt(args.root)
contact_A=(-A/B,(v-a)/(b-1))
contact_B=((C-v*(1-2*lam))/(-lam-D),(v-d)/(e-.5))
link=((a-d)/(e-b),(C-A)/(B-D))
hot=(-2*v,2.)
cold=(-v,1.)
target=np.array([-a/b,1/b,-d/e,1/e])
K=np.pi**2/6

def inventory(y):
    nu,T=y
    return np.array([nu,nu*nu/2+K*T*T])

def tail(y,x):
    nu,T=y
    s=(nu-x)/T
    L=np.logaddexp(0.,s)
    return np.array([T*L,x*T*L+T*T*(spence(1-expit(s))+L*L/2)])

def band(y,I):
    return tail(y,I[0])-tail(y,I[1])

def external(y,I):
    return inventory(y)-band(y,I)-band(y,(z,t))

cold0=external(cold,contact_A)
hot0=external(hot,contact_B)

def currents(y):
    A,B=y[:2],y[2:]
    J=band(A,link)-band(B,link)
    return np.r_[external(A,contact_A)-cold0+J,external(B,contact_B)-hot0-J]

def by_integration(y):
    def flow(y,w,l,r):
        def fun(x):
            f=expit((y[0]-x)/y[1])-expit((w[0]-x)/w[1])
            return np.array([f,x*f])
        return quad_vec(fun,l,r,epsabs=2e-12,epsrel=2e-13,points=[q for q in (y[0],w[0]) if l<q<r])[0]
    def lead(y,w,I):
        return flow(y,w,-np.inf,I[0])+flow(y,w,I[1],z)+flow(y,w,t,np.inf)
    J=flow(y[:2],y[2:],*link)
    return np.r_[lead(y[:2],cold,contact_A)+J,lead(y[2:],hot,contact_B)-J]

def rhs(_,y):
    r=-currents(y)
    r[1::2]=(r[1::2]-y[::2]*r[::2])/(2*K*y[1::2])
    return r

def storage(y):
    diff=(y-target)**2
    return ((diff[...,::2]/2+K*diff[...,1::2])/target[1::2]).sum(axis=-1)

samples=[
    ("Lead states",[*cold,*hot]),
    ("Interchanged",[*hot,*cold]),
    ("Cold A",[7.,.1,-9.,6.]),
    ("Cold B",[-14.,5.,10.,.2])]
grid=np.r_[0.,np.geomspace(1e-6,150,900)]
curves=[]
print("Target nu_A, T_A, nu_B, T_B:",*target)
print("Root current residual",np.max(np.abs(currents(target))))
print("Case | starting storage | minimum temperature | final distance | largest quadrature difference")
for name,initial in samples:
    initial=np.array(initial)
    sol=solve_ivp(rhs,[0,grid[-1]],initial,method="DOP853",rtol=2e-12,atol=1e-13,t_eval=grid)
    assert sol.success
    y=sol.y.T
    ref=storage(y)
    curves.append((name,y,ref))
    err=max(np.max(np.abs(currents(q)-by_integration(q))) for q in y[[0,500,750,-1]])
    print(name,"|",f"{ref[0]:.8g} | {y[:,1::2].min():.8g} | {np.linalg.norm(y[-1]-target):.3g} | {err:.3g}",flush=True)
    assert err<1e-9 and y[:,1::2].min()>0 and np.max(np.diff(ref))<1e-11
    assert np.linalg.norm(y[-1]-target)<1e-5

if args.figure:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    from matplotlib.ticker import FixedLocator,FixedFormatter
    plt.rcParams.update({"font.size":10,"axes.spines.top":False,"axes.spines.right":False,
                         "axes.edgecolor":"#8a969a","text.color":"#163642","axes.labelcolor":"#163642",
                         "xtick.color":"#395965","ytick.color":"#395965","axes.titleweight":"bold"})
    fig,axes=plt.subplots(1,3,figsize=(11.6,4.15))
    fig.subplots_adjust(left=.063,right=.982,top=.73,bottom=.195,wspace=.31)
    palette=["#146987","#cb6129","#6d4ba1","#128b70"]
    for i,(ax,label,k) in enumerate(zip(axes,["Probe A temperature","Probe B temperature","Relative storage"],[1,3,None])):
        for j,(name,y,ref) in enumerate(curves):
            if k is not None:
                line=y[:,k]
            else:
                line=ref/ref[0]
            ax.plot(grid,line,label=name,color=palette[j],lw=1.9)
        if k is not None:
            ax.axhline(target[k],c="#354c55",dashes=(3,3),lw=1.15)
            ax.set_ylim(0,6.4)
        else:
            ax.set_yscale("log")
            ax.set_ylim(1e-13,3.)
            ax.set_yticks([1,1e-3,1e-6,1e-9,1e-12])
        ax.set_title(label,loc="left",pad=9)
        ax.grid(axis="y",color="#e2e9e9",lw=.8)
        ax.set_xscale("log")
        ax.set_xlim(.001,150)
        ticks=[.001,.01,.1,1,10,100]
        ax.xaxis.set_major_locator(FixedLocator(ticks))
        ax.xaxis.set_major_formatter(FixedFormatter([".001",".01",".1","1","10","100"]))
        ax.minorticks_off()
        ax.set_xlabel("Time")
    fig.text(.063,.918,"Return to the same two-probe equilibrium",fontsize=16,fontweight="bold")
    fig.legend(*axes[0].get_legend_handles_labels(),loc="upper left",bbox_to_anchor=(.055,.887),ncol=4,frameon=False)
    fig.text(.063,.032,"Numerical trajectories with unit density of states. Dashed lines mark the two target temperatures.",size=9,color="#395965")
    fig.savefig(home/"startups.pdf")
    fig.savefig(home/"startups.png",dpi=165)
