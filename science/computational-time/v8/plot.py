"""Redraw the analytic comparison figure. This is not selected-population data."""
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.linalg import eigh_tridiagonal
fig,axes=plt.subplots(2,1,figsize=(8.6,7.4))
fig.subplots_adjust(left=.123,right=.945,bottom=.14,top=.826,hspace=.69)
navy,teal,orange='#152F43','#00736f','#aa4320'
fig.text(.038,.93,'Two ways a rare family changes speed',weight='bold',fontsize=19,color=navy)
fig.text(.04,.884,'The mean family size and jump law stay fixed. The horizontal axes vary the tail amplitude.',fontsize=11,color=navy)
for ax,title in zip(axes,[r'At a cubic tail, the coefficient of log log N can change sign',r'At a quadratic tail, the leading slowdown itself changes']):
    ax.set_title(title,loc='left',pad=10,color=navy,weight='bold',fontsize=12)
    ax.grid(axis='y',color='#d9e3e4')
    ax.spines[:].set_visible(False)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=5,colors=navy)
    ax.set_xlim(-.02,3.03)
    ax.set_xlabel(r'Tail amplitude  $c\,/\,\sigma^2$',color=navy)
x=np.linspace(0,3,61)
axes[0].plot(x,3-2*x,c=teal,lw=2.5)
axes[0].axhline(0,color=navy,lw=.8)
axes[0].scatter([0,1.5,3],[3,0,-3],c=orange,s=40,zorder=3)
axes[0].text(1.575,.36,'Cancellation',color=orange,fontsize=11)
axes[0].set_ylabel('Width coefficient',color=navy)
axes[0].set_yticks([-3,-1.5,0,1.5,3])
n=2048
j=np.arange(1,n,dtype=float)
y=[eigh_tridiagonal(2+2*t/(j*j),-np.ones(n-2),select='i',select_range=(0,0),eigvals_only=True)[0]*n*n/np.pi**2 for t in x]
axes[1].plot(x,y,c=teal,lw=2.5)
axes[1].scatter([1],[y[20]],c=orange,zorder=3)
axes[1].text(1.09,1.72,'2.046 times the baseline',color=orange,fontsize=11)
axes[1].set_ylabel('Slowdown ratio',color=navy)
axes[1].set_yticks([1,1.5,2,2.5,3,3.5])
fig.text(.044,.018,'Predictions for the marked tail F(t) ∼ c/t³ (top, examples in Section 1) and F(t) ∼ c/t² (bottom).\nThe lower curve uses a 2,048-interval eigenvalue calculation. Neither curve is a simulated speed.',fontsize=9.4,color=navy)
fig.savefig(Path(__file__).with_name('phase.png'),dpi=180)
