"""Vector plots of the two certified examples in physical coordinates."""
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FormatStrFormatter
plt.rcParams.update({'font.size':10,'axes.spines.right':False,'axes.spines.top':False,
 'text.color':'#133247','axes.labelcolor':'#133247','xtick.color':'#133247',
 'ytick.color':'#133247','axes.edgecolor':'#758b93','axes.titleweight':'bold',
 'axes.titlelocation':'left','axes.titlepad':12,'axes.titlesize':12,'pdf.fonttype':42})
fig,axs=plt.subplots(1,2,figsize=(8.1,3.85))
x=np.linspace(0,1,3001)
w=1+x
v=x*(1-x)/2+(x-x**3)/6
vp=2/3-x-x*x/2
for m,a,color,label in [(1,0,'#718288','Uniform'),(1,3,'#136aa2','Index 1'),(3,3,'#c55126','Index 3')]:
    z=m*np.pi
    f=np.sqrt(2)*np.sin(z*x)
    g=np.sqrt(2)*z*np.cos(z*x)
    D=1+a*(x-np.sin(2*z*x)/(2*z))
    W=(g*w-f)/z**2
    wt=w+a*f*W/D
    A=(w**3-1)/3+a*(2/z**2-W*W/D)
    r=(1+3*A)**(1/3)
    u=(v+a*f*(W+g*v-f*vp)/(D*z**2))/wt
    assert min(wt)>0 and min(np.diff(r))>0 and abs(r[-1]-2)<1e-10
    for ax,y in zip(axs,[(wt/r)**4,u]):
        ax.plot(r,y,lw=1.6 if a else 1.1,ls='-' if a else '--',color=color,label=label)
    j=u.argmax()
    axs[1].scatter([r[j]],[u[j]],s=35,facecolor=color,edgecolor='white',zorder=10,lw=0.9)
for ax,title in zip(axs,['Conductivity','Steady temperature']):
    ax.set_title(title)
    ax.set_xlabel('Physical radius')
    ax.set_xlim(1,2)
    ax.set_xticks(np.linspace(1,2,5))
    ax.grid(axis='y',lw=.5,color='#c9d6dc',alpha=.8)
    ax.set_ylim(bottom=0)
axs[1].yaxis.set_major_formatter(FormatStrFormatter('%.2f'))
axs[1].set_ylim(0,.14)
axs[1].set_yticks([0,.03,.06,.09,.12])
fig.legend(*axs[0].get_legend_handles_labels(),ncol=3,loc='lower center',frameon=False)
plt.subplots_adjust(left=.06,right=.975,top=.87,bottom=.28,wspace=.3)
plt.savefig('profiles.pdf',metadata={'CreationDate':None})
