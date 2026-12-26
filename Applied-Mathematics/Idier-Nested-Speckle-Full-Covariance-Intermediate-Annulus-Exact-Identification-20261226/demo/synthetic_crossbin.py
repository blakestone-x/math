"""Ideal, synthetic positive periodic cross-bin calibration. Not experimental data."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from pathlib import Path

OUT = Path(__file__).resolve().parent
N = 64
theta = 2*np.pi*np.arange(N)/N
k = np.fft.fftfreq(N)*N
H = np.maximum(0, (5-np.abs(k))/5)
H[np.abs(k)>4]=0
phases = 2*np.pi*np.arange(19)/19
contrasts = np.array([-.2,0,.2])
rows = []
for q in [5,7]:
    for a in contrasts:
        vals = []
        for ph in phases:
            obj=1+a*np.cos(q*theta)
            ill=1+.8*np.cos(2*theta+ph)
            assert obj.min() >= 0 and ill.min() >= 0
            Y = H*np.fft.fft(obj*ill)/N
            if q==7:
                assert np.max(np.abs(Y-H*np.fft.fft(ill)/N)) < 5e-15
            vals.append(Y[3]*np.conj(Y[-2]))
        vals = np.array(vals)
        target = .0192*a if q==5 else 0
        assert np.max(np.abs(vals-target)) < 5e-15
        rows.append((q,a,vals.real.mean(),np.max(np.abs(vals-target))))
# A reproducible finite-frame, synthetic uncorrelated noise stress test.
# The analytic bound concerns wrong sign only, using real-part variance <= complex MSE.
sigma=.02
frames=32
A=.24
B=.016
mse=(A*A+B*B)*sigma*sigma+sigma**4
bound=mse/(frames*(A*B)**2)
assert bound < .05
rng=np.random.default_rng(20261226)
nrep=30000
noise=lambda shape: sigma/np.sqrt(2)*(rng.standard_normal(shape)+1j*rng.standard_normal(shape))
ph=np.exp(-1j*rng.uniform(0,2*np.pi,size=(nrep,frames)))
z=(B*ph+noise(ph.shape))*np.conj(A*ph+noise(ph.shape))
means=z.real.mean(axis=1)
controls=[(q,a,v,e) for q,a,v,e in rows]
with open(OUT/"replay.txt","w") as f:
    for q,a,v,e in controls:print(f"q={q}, a={a:+.1f}, cross-bin={v:+.8f}, max error={e:.3g}",file=f)
    print(f"independent Fourier noise, sigma={sigma}, frames={frames}, Chebyshev wrong-sign upper={bound:.8f}; seeded simulation rate={np.mean(means<=0):.8f}",file=f)
# Distinguish correlated noise: same shared additive complex noise gives +sigma^2 cross bias.
zshared=noise(ph.shape)
zcorr=(B*ph+zshared)*np.conj(A*ph+zshared)
with open(OUT/"replay.txt","a") as f:print(f"shared centered noise bias expected={sigma**2:.8f}, simulated={zcorr.real.mean()-A*B:+.8f}",file=f)

plt.rcParams.update({'font.size':11,'axes.spines.top':False,'axes.spines.right':False})
fig,ax=plt.subplots(1,2,figsize=(9,3.6),layout='constrained')
for q,color,marker,label in [(5,'#176b87','o','q=5: recoverable outside mean band'),(7,'#a7643c','s','q=7: negative control')]:
    rr=[row for row in rows if row[0]==q]
    ax[0].plot([x[1] for x in rr],[x[2] for x in rr], marker=marker, color=color,label=label)
ax[0].axhline(0,color='#777777',linewidth=.6)
ax[0].set(xlabel='Object cosine contrast a',ylabel='Raw detector cross product',title='Ideal noiseless response')
ax[0].legend(fontsize=8,loc='upper left')
ax[1].hist(means,bins=55,density=True,color='#176b87',alpha=.8)
ax[1].axvline(A*B,color='#232323',linestyle='--',label='Exact mean')
ax[1].axvline(0,color='#a7643c',linewidth=1,label='Wrong-sign threshold')
ax[1].set(xlabel='32-frame mean cross product',ylabel='Synthetic density',title='Independent Fourier-noise check')
ax[1].legend(fontsize=8)
fig.suptitle('Synthetic cross-bin calibration | not experimental data',fontsize=13,fontweight='bold')
fig.savefig(OUT/"synthetic-crossbin.png",dpi=180)
print((OUT/"replay.txt").read_text())
