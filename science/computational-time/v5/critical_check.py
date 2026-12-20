"""Direct graph and isolation tests for critical.md, in d=2 with a unit spatial circle."""
from math import log, log1p, exp, sqrt, e
import numpy as np
rng = np.random.default_rng(121207)
b = .5

def draw(n, full):
    p = n**(-.25)
    T = sqrt(n*p)
    radius = sqrt(log(n))/T
    assert radius < b
    t = np.sort(rng.random(n))
    x = rng.random(n)
    # Enumerate all temporal candidates implicitly. Independent geometric gaps
    # implement iid Bernoulli marks. Test the spatial cone only after marking.
    end = np.searchsorted(t,t+radius,side='right')
    cumulative = np.cumsum(end-np.arange(1,n+1))
    total = int(cumulative[-1])
    cursor = 0
    blocks = []
    while cursor<total:
        arr = cursor+np.cumsum(rng.geometric(p,size=max(32,int(1.05*(total-cursor)*p))))
        blocks.append(arr[arr<=total])
        cursor = int(arr[-1])
    chosen = np.concatenate(blocks)
    i = np.searchsorted(cumulative,chosen)
    j = end[i] - 1 - (cumulative[i]-chosen)
    dx = np.abs(x[i]-x[j])
    mask = np.minimum(dx,1-dx) < t[j]-t[i]
    i,j = i[mask],j[mask]
    out = np.bincount(i,minlength=n)
    inc = np.bincount(j,minlength=n)
    z = int(((out==0)&(1-t>b)).sum()+((inc==0)&(t>b)).sum())
    if not full:
        return z, None
    # DP uses -1 to distinguish a missing path from the diagonal.
    h = np.full((n,n),-1,dtype=np.int16)
    np.fill_diagonal(h,0)
    cuts = np.r_[0,np.cumsum(out)]
    for u in reversed(range(n)):
        if out[u]:
            reach = h[j[cuts[u]:cuts[u+1]],:].max(axis=0)
            h[u] = np.maximum(h[u], np.where(reach<0,-1,reach+1))
    assert (h[i,j]>=1).all()
    dx = np.abs(x[:,None]-x)
    dt = np.maximum(0,t-t[:,None])
    tau = np.sqrt(np.maximum(0,dt**2-np.minimum(dx,1-dx)**2))
    error = np.max(np.abs(tau-np.maximum(h,0)/(T*e/sqrt(2))))
    return z, float(error)

print("d=2, xi=0, b=0.5, p=n^(-1/4). Z counts severe isolated roles.")
print("n trials E[Z]exact E[Z]sample P(Z=0) P(E<=b) median(E)  (dash = E not computed)")
for n, trials, full in [(400,400,True),(1200,160,True),(5000,400,False)]:
    rows = [draw(n,full) for _ in range(trials)]
    z = np.array([a for a,_ in rows])
    target = 2*(1-b)*n*exp((n-1)*log1p(-log(n)/n))
    assert abs(z.mean()-target)<6/sqrt(trials)
    detail = '- -'
    if full:
        errors = np.array([u for _,u in rows])
        detail = f'{np.mean(errors<=b):.4f} {np.median(errors):.4f}'
    print(n,trials,f'{target:.4f} {z.mean():.4f} {np.mean(z==0):.4f}',detail)
print(f'Proposed common asymptotic CDF at b: {exp(-2*(1-b)):.4f}. Finite graphs can have other errors.')
