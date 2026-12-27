"""Illustrate the physical outline and the exact response at one point."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from check import coefficients, s, a, q, p2

s,a,q,p=map(float,[s,a,q,float(p2)**.5])
r=(p+a)/(1+a*p)
F=lambda z:z/(1-s*z**2)
Z=lambda w:(w-a)/(1-a*w)
plt.rcParams.update({'font.size':10,'axes.spines.right':False,'axes.spines.top':False,
'text.color':'#173752','axes.labelcolor':'#173752','xtick.color':'#173752',
'ytick.color':'#173752','axes.edgecolor':'#8d9fa7','pdf.fonttype':42,'axes.titlesize':12})
fig,(left,right)=plt.subplots(1,2,figsize=(8.3,3.12),gridspec_kw={'width_ratios':[1.32,1]})
circle=np.exp(1j*np.linspace(0,2*np.pi,1201))
outer=F(circle)
inside=F(Z(q*circle))
left.fill(outer.real,outer.imag,color='#dfedee',edgecolor='#145b64',lw=1.4)
left.fill(inside.real,inside.imag,color='#c56831',edgecolor='#9b4322',lw=1.1)
left.scatter([-F(p),F(p)],[0,0],s=[34,46],facecolors=['white','#10314d'],edgecolors=['#10314d']*2)
left.text(-.89,-.82,'Insert',ha='center',weight='bold',color='#a35121')
left.text(F(p),.35,'Read here',ha='center',weight='bold')
left.set_aspect('equal')
left.set_xlim(-4.2,4.2)
left.set_ylim(-2.1,2.1)
left.set_xticks(np.arange(-4,4.1,2))
left.set_title('Cooled perimeter',loc='left',weight='bold',pad=10)
g=np.array(coefficients(48)[1:],float)
n=np.arange(1,len(g)+1)
x=np.geomspace(1,100,240)
def rise(k):
    b=(k-1)/(k+1)
    return -200*b*np.sum(g*((q/r)**n-(q*r)**n)/(1-b*q**(2*n)))
right.semilogx(x,[rise(k) for k in x],color='#006e64',lw=2)
right.scatter([10],[rise(10)],color='#c56831',s=40,zorder=4,edgecolors='white')
right.text(8.4,.52,'0.477%',ha='right')
right.set_title('Rise at the right peak (%)',loc='left',weight='bold',pad=10)
right.set_xlabel('Conductivity ratio')
right.set_xticks([1,2,5,10,20,50,100],labels=[1,2,5,10,20,50,100])
right.set_xlim(1,100)
right.set_ylim(0,.69)
right.grid(axis='y',lw=.55,color='#d6e2e3')
fig.subplots_adjust(left=.058,right=.965,bottom=.19,top=.85,wspace=.3)
fig.savefig('Insert.pdf',metadata={'CreationDate':None})
