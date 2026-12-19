"""Generate a one-page, synthetic explainer with direct numerical convolution."""
from datetime import datetime, timezone
from math import pi, sqrt
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

def profile(x,roots):
    return 9216/np.prod([x*x+r*r for r in roots],axis=0)

def blur(x,roots,T):
    # Independent direct quadrature for the illustration only
    y,w=np.polynomial.legendre.leggauss(384)
    u=32*y
    return profile(x[:,None]-T*u,roots)@(8*w/np.cosh(u/2)**2)

def build():
    mpl.rcParams.update({'font.family':'DejaVu Sans','pdf.fonttype':42})
    fig=plt.figure(figsize=(8.5,11),facecolor='white')
    black='#152D37'
    grey='#48616B'
    teal='#006E66'
    orange='#B04722'
    def label(x,y,s,size=11,c=black,bold=False):
        fig.text(x,y,s,ha='left',va='top',fontsize=size,color=c,
                 weight='bold' if bold else 'normal',linespacing=1.45)
    label(.08,.947,'QUANTUM TRANSPORT    /    CALIBRATION                           19 DEC 2026',10,teal,True)
    label(.08,.902,'One scan, opposite power predictions',23,black,True)
    label(.08,.848,'Two ideal filters can produce exactly the same conductance curve at different\nelectron temperatures. More points on that curve cannot tell them apart.',12)
    roots=[(3,5,7),(2,6,8)]
    x=np.linspace(-8,8,401)
    spectra=[profile(x,r) for r in roots]
    scans=[blur(x,r,(j+1)/pi) for j,r in enumerate(roots)]
    assert np.max(abs(scans[0]-scans[1]))<1e-10
    for j,(curves,title) in enumerate([(spectra,'Underlying transmission'),(scans,'Initial conductance scan')]):
        label(.08+.452*j,.768,title,11,black,True)
        ax=fig.add_axes([.123+.452*j,.554,.331,.18])
        ax.set_ylim(-.01,1.05)
        ax.set_xlim(-8,8)
        ax.set_xticks([-8,-4,0,4,8])
        ax.set_yticks([0,.25,.5,.75,1])
        ax.tick_params(colors=grey,labelsize=8)
        for edge in ['top','right','left']: ax.spines[edge].set_visible(False)
        ax.spines['bottom'].set_color(grey)
        ax.grid(axis='y',color='#D4DFE1',lw=.7)
        ax.set_xlabel('Energy offset',fontsize=9,color=grey)
        for curve,col,ls in zip(curves,[orange,teal],['-','--']):
            ax.plot(x,curve,color=col,lw=2,ls=ls)
    for j,variance in enumerate([7,6]):
        x0=.08+.452*j
        ratio=(48*pi/35)/sqrt(3*variance)
        label(x0,.489,'Filter '+str(j+1)+'     '+('solid' if j==0 else 'dashed'),11,[orange,teal][j],True)
        label(x0,.464,f'{ratio:.4f} × direct',17,[orange,teal][j],True)
        label(x0,.427,'Initial temperature '+str(j+1)+'/π',10,grey)
    label(.08,.379,'How to distinguish this pair',14,black,True)
    label(.08,.342,'Raise the actual electron temperature to between 1.8 and 2.2 times its original\nvalue. Take one new reading at the center. Filter 1 requires a reading between\n0.659 and 0.763. Filter 2 requires a reading between 0.520 and 0.655.',11)
    label(.08,.260,'The test allows 0.05 error in energy offset and 0.03 absolute error in normalized\nconductance. It assumes an unchanged spectrum and only these two candidates.\nA result outside both predicted ranges calls for a check of those assumptions.',10,grey)
    label(.08,.172,'What the numbers mean',12,black,True)
    label(.08,.14,'The comparison uses a four-terminal switch with one mode per lead and two floating\nreservoirs. Each shape is retuned near Carnot efficiency and compared with one ideal\ndirect channel. Both powers tend to zero. The ratios compare their leading coefficients.\nThese are mathematical predictions for three-pole filters. No device was measured.',10,grey)
    fig.savefig('brief.pdf',metadata={'Title':'One scan, opposite power predictions',
                                    'CreationDate':datetime(2026,12,19,tzinfo=timezone.utc)})

if __name__=='__main__':
    build()
