"""Reproduce the exact limiting curvature profiles and anisotropic body, Theorem (5)."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
fig, (ax, bx) = plt.subplots(1,2,figsize=(9,4),gridspec_kw={"width_ratios":[1.1,1]})
u=np.array([-.65,-.5,-.25,.25,.5,.65])
ax.stairs([0,0,1,0,0],u, color='#225b9e', lw=2, label=r'$f_*$')
ax.stairs([0,1,0,1,0],u, color='#cf672d', lw=2, label=r'$g_*$')
ax.set(xlabel='Rescaled normal angle',ylabel='Curvature density',yticks=[0,1],ylim=(-.06,1.15),title='Limiting angular profiles')
ax.legend(loc='upper right',frameon=False)
ax.spines[['top','right']].set_visible(False)
y=np.linspace(0,.5,501)
left=(np.maximum(y,.5-y)**2-.25)/2
right=(1/16-(y-.25)**2)/2
bx.fill_betweenx(y,left,right,color='#dce9f7')
bx.plot(left,y,color='#cf672d',lw=2)
bx.plot(right,y,color='#225b9e',lw=2)
bx.set(xlabel=r'$t^{-2}x$',ylabel=r'$t^{-1}y$',title='Unique anisotropic limiting body',aspect='equal')
bx.spines[['top','right']].set_visible(False)
fig.tight_layout()
fig.savefig('limiting-shape.pdf',bbox_inches='tight')
fig.savefig('limiting-shape.png',dpi=180,bbox_inches='tight')
