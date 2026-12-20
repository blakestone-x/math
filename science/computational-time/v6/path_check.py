"""Small exact controls and finite sample diagnostics for the proposed rooted height law."""
from pathlib import Path
from itertools import combinations
from math import pi, exp, log, e, sqrt
from fractions import Fraction as F
from collections import defaultdict
import subprocess
import tempfile
import numpy as np
from scipy.integrate import cumulative_trapezoid
from scipy.special import logsumexp

def brute(n,p):
    edges=list(combinations(range(n),2))
    weights=[p**j*(1-p)**(len(edges)-j) for j in range(len(edges)+1)]
    out=defaultdict(F)
    for mask in range(1<<len(edges)):
        depths=[0]+[-1]*(n-1)
        for bit,(i,j) in enumerate(edges):
            if depths[i]>=0 and (mask>>bit)&1:
                depths[j]=max(depths[j],depths[i]+1)
        out[max(depths)]+=weights[mask.bit_count()]
    return out

def rank_law(n,p):
    states={(0,):F(1)}
    for i in range(1,n):
        nxt=defaultdict(F)
        for depths,w in states.items():
            for a in depths:
                nxt[tuple(sorted(depths+(a+1,),reverse=True))]+=w*p
                w*=1-p
            nxt[depths]+=w
        states=nxt
    out=defaultdict(F)
    for depths,w in states.items(): out[depths[0]]+=w
    return out

for n in range(2,7):
    for p in [F(1,5),F(1,2),F(2,3)]:
        assert rank_law(n,p)==brute(n,p)
print('Rooted rank transition vs every graph through 6 vertices: 15 rational laws passed.')

def logq(x):
    k=np.arange(1,101,dtype=float)
    return .5*log(2*pi)+2*log(pi)-3*log(x)+logsumexp(2*np.log(k)-.5*(k*pi/x)**2)
def image_q(x):
    return 1-2*sum((4*j*j*x*x-1)*exp(-2*j*j*x*x) for j in range(1,101))
for x in np.linspace(.48,3,180):
    assert abs(exp(logq(x))-image_q(x))<1e-12
print('Excursion maximum series vs image sum: 180 points agree to absolute error below 1e-12.')

# P(F_s >= j) = 1-exp(-integral_0^s P(F_u >= j-1) du).
def yule_cdf(t,N):
    h=t/N
    a=np.ones(N+1)
    out=[]
    for j in range(1,int(5*e*t+60)):
        a=-np.expm1(-cumulative_trapezoid(a,dx=h,initial=0.))
        out.append(1-a[-1])
        if a[-1]<1.e-10: break
    assert out[-1]>1-1.e-8 and min(np.diff(out))>=-1.e-13
    return np.array(out)

def ecdf_err(obs,cdf):
    emp=np.searchsorted(np.sort(obs),np.arange(len(cdf)),side='right')/len(obs)
    return max(abs(emp-cdf))

cases=[]
for c in (.125,.5,1.):
    for den,reps in [(100,4000),(1000,1500)]:
        n=round(c*den*log(den)**2)
        cases.append((n,den,reps))
# Additional cases chosen after the first six. The theoretical formula is unchanged.
for c in (.25,.75,1.25):
    cases.append((round(c*2000*log(2000)**2),2000,800))
with tempfile.TemporaryDirectory() as folder:
    exe=Path(folder)/'simulate'
    subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('sample.cpp')),'-o',str(exe)],check=True)
    raw=subprocess.run([str(exe)],input=''.join('%d %d %d\n'%v for v in cases),text=True,check=True,capture_output=True)
print('Finite graphs. Distances below are empirical CDF sup gaps, not total variation.')
print('c n 1/p trials  clock_shift mean_Rn mean_F(T) mean_F(T-shift)  gap_raw gap_shift DKW95')
curves=[]
for (n,den,reps),line in zip(cases,raw.stdout.splitlines(),strict=True):
    obs=np.fromstring(line,sep=' ',dtype=int)
    assert len(obs)==reps
    t=n/den
    c=t/log(den)**2
    shift=-logq(1/sqrt(e*c))/e
    means=[];errors=[]; lines=[]
    for b in [t,t-shift]:
        coarse=yule_cdf(b,32768)
        fine=yule_cdf(b,65536)
        size=max(len(coarse),len(fine))
        diff=np.max(np.abs(np.pad(coarse,(0,size-len(coarse)),constant_values=1)-np.pad(fine,(0,size-len(fine)),constant_values=1)))
        assert diff<2.e-4,diff
        lines.append(fine)
        means.append(np.sum(1-fine))
        errors.append(ecdf_err(obs,fine))
    curves.append((c,den,reps,obs,lines))
    print(f'{c:.4f} {n} {den} {reps}',*[f'{z:.4f}' for z in [shift,obs.mean(),*means,*errors,sqrt(log(40)/(2*reps))]])
print('CDF comparison uses two trapezoid grids, mutual discrepancies <2e-4. DKW95 is a separate 95% uniform sampling bound for each experiment.')
print('The simulated curves are checks on usable graph sizes. The asymptotic theorem gives no finite-sample guarantee.')


if '--plot' in __import__('sys').argv:
    import matplotlib as mpl
    mpl.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.lines import Line2D
    plt.rcParams.update({'font.family':'DejaVu Sans','font.size':9,'axes.spines.right':False,'axes.spines.top':False})
    fig,axs=plt.subplots(3,3,figsize=(9.6,7.9))
    fig.subplots_adjust(left=.07,right=.98,hspace=.77,wspace=.27,bottom=.1,top=.82)
    navy,teal,red='#142F48','#007566','#BD5A32'
    for ax,(c,d,reps,obs,ys) in zip(axs.ravel(),sorted(curves,key=lambda x:(x[1],x[0]))):
        data=np.searchsorted(np.sort(obs),np.arange(len(ys[0])),side='right')/reps
        for y,color,line in zip([ys[0],ys[1],data],[red,teal,navy],['--','-','-']):
            ax.step(np.arange(len(y)),y,where='post',color=color,ls=line,lw=2 if color==teal else 1.15)
        ax.set_xlim(max(0,np.searchsorted(data,.005)-2),max(np.searchsorted(ys[0],.995),np.searchsorted(data,.995))+2)
        ax.set_ylim(-.03,1.04);ax.set_yticks([0,.5,1]);ax.grid(axis='y',color='#d3e1e0',lw=.55)
        ax.set_title(f'c = {c:.3g}     p = 1/{d:,}',loc='left',fontsize=10,fontweight='bold',color=navy)
        ax.tick_params(labelsize=8,color='#71828D');ax.xaxis.set_major_locator(mpl.ticker.MaxNLocator(4,integer=True))
        for edge in ('bottom','left'):ax.spines[edge].set_color('#aebcc5')
    fig.text(.07,.947,'Longest path from vertex one',fontsize=18,color=navy,weight='bold')
    fig.text(.07,.91,'Cumulative probabilities by edge count. Each row uses one link probability.',fontsize=11,color=navy)
    fig.legend([Line2D([0],[0],lw=1.5,color=navy),Line2D([0],[0],lw=2,color=teal),Line2D([0],[0],lw=1.5,color=red,ls='--')],['Graph samples','Shifted tree','Unshifted tree'],ncol=3,loc='upper left',frameon=False,bbox_to_anchor=(.057,.893))
    fig.text(.07,.031,'Top to bottom, 4,000, 1,500 and 800 graphs per panel. The last three cases were added after inspecting the first six.',fontsize=9,color=navy)
    fig.savefig('rooted-cdf.png',dpi=175)
