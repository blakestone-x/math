"""Axial section of the explicit pre-smoothing construction in the ball."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from scipy.special import expit
from scipy.optimize import brentq
from matplotlib.colors import LinearSegmentedColormap
plt.rcParams.update({'axes.spines.right':False,'axes.spines.top':False,'text.color':'#16364c',
  'axes.labelcolor':'#16364c','axes.edgecolor':'#8b9d9d','xtick.color':'#16364c',
  'ytick.color':'#16364c','font.size':9,'pdf.fonttype':42,'axes.titlesize':11})
L=120
def chi(t):
    s=np.clip(t,1.e-7,1-1.e-7)
    return expit(1/(1-s)-1/s)
s0=brentq(lambda s:chi(s)-1/6,.05,.95)
r0=.5*np.exp(-L*s0)
print('r0 = %.6g, r0^2 / L = %.6g'%(r0,r0*r0/L))
def field(Z,Y):
    R=np.sqrt(Z**2+Y**2)
    A=chi(s0-np.log(np.maximum(1e-100,R))/L)
    return L*((Z**2-Y**2/2)*A-R**2/6)
z=np.linspace(-1.1,1.1,381)
y=np.linspace(-.121,.121,183)
X,Y=np.meshgrid(z,y)
u=field(X,Y)
assert np.all(u[:,190]<=1.e-15)
assert field(.6,0)>.2 and field(-.6,0)>.2
print('Scaled axial rise at 0.6 r0 = %.6f'%field(.6,0))
fig,(ax,bx)=plt.subplots(1,2,figsize=(8,3.05))
cm=LinearSegmentedColormap.from_list('peaks',['#154361','#5b9eac','#f6f7ee','#efb478','#b64b23'])
a=ax.imshow(u,extent=[-1.1,1.1,-.121,.121],origin='lower',aspect='auto',interpolation='bilinear',vmin=-.29,vmax=.29,cmap=cm)
for coll in getattr(a,'collections',[]):
    coll.set_edgecolor('face')
ax.contour(X,Y,u,levels=[0],colors=['#183748'],linewidths=.9)
ax.set_ylabel('Transverse position  y / r₀')
ax.set_title('Section through the center',fontweight='bold',loc='left',pad=10)
ax.set_yticks([-.1,-.05,0,.05,.1])
ax.set_ylim(-.12,.12)
bx.plot(z,field(z,0),color='#006d65',lw=2)
bx.grid(axis='y',color='#dbe5e3',lw=.6)
bx.axhline(0,color='#1b4155',lw=.9)
bx.fill_between(z,0,field(z,0),where=field(z,0)>0,color='#edb37d',alpha=.55)
bx.set_title('Scaled rise on the axis',fontweight='bold',loc='left',pad=10)
for axis in [ax,bx]:
    axis.set_xlabel('Axial position  z / r₀')
    axis.set_xlim(-1.1,1.1)
    axis.set_xticks([-1,-.5,0,.5,1])
plt.subplots_adjust(left=.103,right=.98,top=.86,bottom=.2,wspace=.33)
plt.savefig('split-peaks.pdf',dpi=225,metadata={'CreationDate':None})
