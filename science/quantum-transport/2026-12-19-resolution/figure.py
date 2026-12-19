"""Recreate resolution.png, sampling.png and width.png with NumPy, SciPy and Matplotlib."""
from pathlib import Path
import os
import tempfile
import numpy as np
from tradeoff import critical, optimize, order

folder = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as cache:
    os.environ.setdefault('MPLCONFIGDIR', cache)
    os.environ.setdefault('XDG_CACHE_HOME', cache)
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt

    ink, sea, orange, steel = '#162F44', '#00756C', '#AE441D', '#39639C'
    plt.rcParams.update({'font.size': 10.5, 'text.color': ink, 'axes.labelcolor': ink,
                         'xtick.color': ink, 'ytick.color': ink,
                         'font.family': 'DejaVu Sans', 'mathtext.fontset': 'dejavusans'})
    fig, ax = plt.subplots(figsize=(8.8, 3.38))
    fig.subplots_adjust(left=.095, right=.976, top=.87, bottom=.19)
    last = critical(0.)[1]
    xs = np.unique(np.r_[np.linspace(0., .70, 120), last,
                         last-np.geomspace(1.e-6, .01, 16), .50])
    fixed = np.array([optimize(0.,x,True,False)[1] for x in xs])
    rms = np.array([optimize(0.,x,True,True)[1] if x<last else 0. for x in xs])
    ax.axvline(.5, color='#A9B9C3', lw=1, ls=':', zorder=0)
    ax.axhline(1.,color=ink,lw=1.1,ls=(0,(2.5,2.5)))
    ax.text(.006, 1.035,'Ideal direct power', color=ink, fontsize=9.1)
    for n,values,color,label,style in (
        (3,fixed,steel,'6 poles, fixed shape',(0,(4,2))),
        (3,rms,sea,'6 poles, RMS only','-'),
        (2,rms,orange,'4 poles, RMS only','-')):
        powers = 2*order(n)*values
        ax.plot(xs,powers,color=color,lw=2.4,ls=style,label=label)
        value = powers[xs==.50][0]
        ax.scatter([.5],[value],c=color,s=44,edgecolors='white',lw=1.1,zorder=5)
        if n==3 and values is rms:
            y,offset = 1.27,.50
        elif n==2:
            y,offset = .62,.50
        else:
            y,offset = 1.86,.50
        ax.text(offset,y, f'{value:.3f}×', color=color, weight='bold',fontsize=10,
                horizontalalignment='center', verticalalignment='center',
                bbox=dict(facecolor='white', edgecolor='none', pad=.9))
    ax.set_xlim(0.,.70)
    ax.set_ylim(0.,2.)
    ax.set_xticks(np.arange(8)/10)
    ax.set_yticks([0,.5,1.,1.5,2.])
    ax.set_xlabel(r'RMS limit $S_0$ in thermal units', labelpad=4)
    ax.set_ylabel('Power relative to direct',labelpad=6)
    ax.grid(axis='y',color='#D8E3E7',lw=.7)
    ax.set_axisbelow(True)
    ax.spines[['top','right']].set_visible(False)
    ax.spines[['left','bottom']].set_color('#8DA5B3')
    ax.legend(loc='lower center', bbox_to_anchor=(.5,1.01), ncol=3,
              frameon=False, columnspacing=2.1, handlelength=2.5, fontsize=10)
    fig.savefig(folder/'resolution.png', dpi=210, facecolor='white')

    # The two panels below are separate figures inside the paper.
    from math import pi, log, sqrt
    import json
    import sys
    from scipy.special import expit
    from scipy.optimize import brentq
    from tradeoff import vstar, g, excursion
    from blur_check import diagnostics, limit

    def frame(ylabel,xlabel):
        fig, ax = plt.subplots(figsize=(8.6,3.32))
        fig.subplots_adjust(left=.102,right=.97,top=.85,bottom=.2)
        ax.set_xlabel(xlabel,labelpad=4)
        ax.set_ylabel(ylabel,labelpad=5)
        ax.grid(axis='y',color='#D8E3E7',lw=.7)
        ax.set_axisbelow(True)
        ax.spines[['top','right']].set_visible(False)
        ax.spines[['left','bottom']].set_color('#8DA5B3')
        return fig,ax

    v = vstar
    def diff(t):
        return expit(t-v)-expit(t/2-v)
    k = .5*g(v)
    tstar = -excursion(v)[0]
    tb = brentq(lambda t:diff(t)+t*(g(t-v)-.5*g(t/2-v))-2*t*k,5.,6.5)
    db = diff(tb)/(k*tb)-1
    B = tb**2*db
    assert abs(B-131.0259518)<1.e-5
    # Fixed confidence, sample cost in units delta^{-2}.
    factor = log(20)/((2*v*.15)**2)
    low = np.linspace(.5,db,128)
    pts = np.linspace(tb,tstar,128)
    high = diff(pts)/(k*pts)-1
    fig,ax = frame(r'Limiting $N_{\min}\,\delta^2$', r'Excess penalty $d$ above the ordinary variance, in units of $s^2$')
    ax.plot(low,factor*B/low,color=sea,lw=2.5,label=r'Fixed excursion $t_B$, varying probability')
    ax.plot(high,factor*pts**2,color=orange,lw=2.5,label=r'Excursion $t_d$, full variance budget')
    ax.scatter([1.,db],[factor*B,factor*tb**2],s=40,zorder=4,edgecolor='white',facecolor=ink)
    ax.set_yscale('log')
    ax.set_yticks([50,100,200,400,800],labels=['50','100','200','400','800'])
    ax.set_xticks([.5,1.,2.,3.,4.,5.])
    ax.set_ylim(44,940)
    ax.set_xlim(.42,5.47)
    ax.text(1.10,460,r'$d=1$'+'   414.53',fontsize=10,color=ink)
    ax.text(3.34,68,r'$d_B\approx3.93$',fontsize=10,color=ink)
    ax.legend(loc='lower center',bbox_to_anchor=(.5,1.025),ncol=2,
              frameon=False,columnspacing=2.,handlelength=2.5,fontsize=10)
    fig.savefig(folder/'sampling.png',dpi=210,facecolor='white')

    # Use the same integer-translated coefficient centers as blur_check.py.
    cubic = Path(sys.argv[1]) if len(sys.argv)>1 else folder.parent/'2026-12-19-cubic'
    row = next(r for r in json.loads((cubic/'boxes9-20.json').read_text()) if r['n']==20)
    a = np.geomspace(.1,50.,160)
    observations = diagnostics(row,32,a[::5])
    u = np.array([limit(z,24) for z in a])
    s = pi*sqrt(20/2)
    corrected = ((s+1)*u[:,1]+u[:,2])/(s+.5)
    fig,ax = frame(r'Inward shift divided by $\ell_n$',r'Bin half-width in edge units, $a=2h/\kappa$')
    ax.plot(a,u[:,1],color=steel,lw=2.,ls='--',label='Infinite-order limit')
    ax.plot(a,corrected,color=sea,lw=2.5,label='Finite-order correction')
    ax.scatter(a[::5],observations,color=ink,s=24,zorder=4,ec='white',lw=.8,
               label='Binned order 20 profile')
    ax.set_xscale('log')
    ax.set_xticks([.1,.2,.5,1.,2.,5.,10.,20.,50.],labels=['0.1','0.2','0.5','1','2','5','10','20','50'])
    ax.set_yticks([.6,.8,1.,1.2,1.4])
    ax.set_xlim(.095,51)
    ax.set_ylim(.54,1.49)
    ax.legend(loc='lower center',bbox_to_anchor=(.5,1.025),ncol=3,
              frameon=False,columnspacing=1.5,handlelength=2.,fontsize=10)
    fig.savefig(folder/'width.png',dpi=210,facecolor='white')
