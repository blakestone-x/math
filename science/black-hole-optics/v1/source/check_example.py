"""Reproduce the smooth millionfold shell example and algebraic checks."""
from fractions import Fraction as F
from pathlib import Path
import numpy as np
from scipy.integrate import cumulative_trapezoid
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from math import log
from scipy.integrate import quad

p=F(13,24)
assert 2-4*p*p-p/2-F(2,64)==F(151,288)
assert F(15,16)-2*p*p-p/2-F(4,64)==F(5,288)
assert F(7,4)-3*F(26,25)**2+F(3,2)*F(26,25)-F(6,128)==F(18325,10**6)
# Check the two transition lengths independently by integrating the step.
def step(x):
    if x<=0: return 0.
    if x>=1: return 1.
    a,b=np.exp(-1/x),np.exp(-1/(1-x))
    return a/(a+b)
for L0,L1,L2 in [(2/9,.25,.3),(.4,.5,.6)]:
    left=L0
    for j,right in enumerate([L1,L2]):
        T=2*log((1-left)/(1-right))
        H=(lambda u:1-step(u/T)) if not j else (lambda u:step(u/T))
        result=1-(1-left)*np.exp(-quad(H,0,T)[0])
        assert abs(result-right)<1e-12
        left=result
    print('shell caps', L0,L1,L2,'OK')
L=12*log(1e6)
S=L+12
v=np.linspace(-4,4,8001)
b=np.zeros_like(v)
ok=np.abs(v)<1
b[ok]=np.exp(-1/(1-v[ok]**2))
B=cumulative_trapezoid(b,v,initial=0)
B/=B[-1]
density=(np.interp(v+2,v,B)-np.interp(v-2,v,B))/4
G=cumulative_trapezoid(density,v,initial=0)
G/=G[-1]
s=np.linspace(0,S,50001)
a=np.interp(s-6,v,G)-np.interp(s-6-L,v,G)
d=(np.interp(s-6,v,density)-np.interp(s-6-L,v,density))/24
p=.5+a/24
rho=1-p*p-2*d
pr=3*p*p+.5*p-1
pt=(p+.25)**2+2*d
logarea=2*cumulative_trapezoid(p-.5,s,initial=0)
area=np.exp(logarea[-1]-logarea)
assert abs(area[0]/1e6-1)<1e-8
assert np.all(rho>=np.maximum(pr,pt)) and np.min(pr)>=-1e-13 and np.min(pt)>0
assert abs(d).max()<=1/64
print('area ratio',area[0], 'min rho-Pr',min(rho-pr),'min rho-Pt',min(rho-pt))
print('R_ref(0)/R(S)',np.exp(-S/2),'max |p-prime|',abs(d).max())
mpl.rcParams.update({'font.family':'DejaVu Sans','axes.spines.right':False,
'axes.spines.top':False,'axes.edgecolor':'#93A9B5','text.color':'#14263A',
'xtick.color':'#41586A','ytick.color':'#41586A','pdf.fonttype':42,'font.size':9})
fig,axs=plt.subplots(1,2,figsize=(8.7,2.88))
for ax in axs:
    ax.set_xlim(0,S)
    ax.set_xticks([0,40,80,120,160])
    ax.grid(axis='y',color='#e2ebed',linewidth=.65)
    ax.set_xlabel(r'Shell coordinate  $s$',color='#41586A',labelpad=1)
    ax.tick_params(length=3)
axs[0].plot(s,np.log10(area),lw=2.6,c='#A64624')
axs[0].set_title('Ratio of sphere areas',loc='left',fontsize=11,weight='bold')
axs[0].set_ylim(-.25,6.35)
axs[0].set_yticks([0,2,4,6],['1','100','10,000','1,000,000'])
axs[1].plot(s,.25*(s-S)/np.log(10),lw=4.2,c='#0b6d72')
axs[1].plot(s,.25*(s-S)/np.log(10),lw=1.5,ls=(0,(3,3)),c='#e2f5ec')
axs[1].set_title('Optical function in both models',loc='left',fontsize=11,weight='bold')
axs[1].set_ylim(-20,1.8)
axs[1].set_yticks([-20,-15,-10,-5,0],[r'$10^{-20}$',r'$10^{-15}$',r'$10^{-10}$',r'$10^{-5}$','1'])
axs[1].text(.08,.83,r'$J(s)\,/\,J(S)$',transform=axs[1].transAxes,color='#016d71',fontsize=12)
fig.subplots_adjust(bottom=.2,top=.84,left=.105,right=.985,wspace=.32)
fig.savefig(Path(__file__).with_name('example.pdf'),metadata={'CreationDate':None})

