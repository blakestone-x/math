#!/usr/bin/env python3
'''Synthetic 1D model test. Exact finite marginal via rooted IG tree plus exterior edges.
Numerical scipy eigensolver, finite samples; not a proof or calibrated error claim.'''
import numpy as np
from scipy.linalg import eigh_tridiagonal
from scipy.special import logsumexp
from scipy.stats import kstest
rng=np.random.default_rng(20270101)
W=1.0
R=12000
J=256
p=[]
for i in range(12):
    logprod=2*np.cumsum(np.log(rng.wald(1.0,W,(R//12,2,J))),axis=2)
    logS=np.logaddexp(0,logsumexp(logprod,axis=(1,2)))
    p.extend(np.exp(-.5*logS))
p=np.array(p)*np.sqrt(2/np.pi)
c=p.mean()
print(f'W={W:g}, perpetuity truncation {J}, samples {R}; c~{c:.7f}, MC SE~{p.std(ddof=1)/np.sqrt(R):.7f}')
for n in (64,256,1024):
    samples=2500; root=n//2; out=np.empty((samples,3)); negatives=0
    for r in range(samples):
        # n real sites plus precisely two external neighbors have the proper
        # marginal on the n requested sites by the infinite rooted-tree law.
        diag=np.zeros(n+2)
        i=root+1
        diag[i]=rng.chisquare(1)
        for step in (-1,1):
            j=i
            while 0 <= j+step<n+2:
                child=j+step; b=rng.wald(1.,W)
                diag[j]+=W*b; diag[child]+=W/b; j=child
        ev=eigh_tridiagonal(diag[1:-1],np.full(n-1,-W),select='i',select_range=(0,2),eigvals_only=True,check_finite=False)
        negatives+=int(np.any(ev<0))
        out[r]=c*n*np.sqrt(np.maximum(ev,0))
    print(f'n={n:4d}, samples={samples}, negative numerical eigenvalues={negatives}')
    print('arrival means:', ' '.join(f'{x:.4f}' for x in out.mean(axis=0)), '; targets 1 2 3')
    print('gap means:', ' '.join(f'{x:.4f}' for x in np.diff(np.column_stack((np.zeros(samples),out)),axis=1).mean(axis=0)))
    print('minimum survival at 0.5,1,2:', ' '.join(f'{np.mean(out[:,0]>x):.4f}' for x in (.5,1,2)), '; targets', ' '.join(f'{np.exp(-x):.4f}' for x in (.5,1,2)))
    print('KS statistic minimum vs Exp(1):', f'{kstest(out[:,0],"expon").statistic:.4f}')
print('Finite-size diagnostic only; truncation, sampling and numerical eigenvalue errors not rigorously bounded.')
