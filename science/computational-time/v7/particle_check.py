"""Exact small Markov chains and fixed-seed count simulations for two binary laws.

Each particle has two children. A child advances by 1 with probability 1/4.
Mode 1 uses independent children. Mode 2 uses one shared jump per sibling pair.
"""
from fractions import Fraction
from collections import defaultdict
from math import comb, log, exp, pi, sqrt
from itertools import product
import numpy as np
from scipy.optimize import brentq

def exact(n, mode):
    # Direct transitions from individual level counts, solved in rational arithmetic.
    states = [(n,)]
    kernel = []
    rewards = []
    for state in states:
        row = defaultdict(Fraction)
        gain = Fraction()
        trials = [2*x//mode for x in state]
        for hits in product(*(range(t+1) for t in trials)):
            prob = Fraction(1)
            new = [0]*(len(state)+1)
            for i,(k,t) in enumerate(zip(hits,trials)):
                prob *= Fraction(comb(t,k)*3**(t-k),4**t)
                new[i] += mode*k
                new[i+1] += mode*(t-k)
            gain += prob*(new[0]>0)
            if not new[0]:
                new.pop(0)
            left = n
            target = []
            for val in new:
                target.append(min(val,left))
                left -= target[-1]
                if left == 0:
                    break
            target = tuple(target)
            assert len(target) <= (n-1).bit_length()+1
            row[target] += prob
            if target not in states:
                states.append(target)
        assert sum(row.values()) == 1
        kernel.append(row)
        rewards.append(gain)
    # Gaussian elimination on pi P = pi, sum pi = 1.
    d = len(states)
    mat = [[kernel[j][states[i]]-int(i==j) for j in range(d)]+[Fraction(0)]
           for i in range(d-1)]+[[Fraction(1)]*(d+1)]
    for i in range(d):
        k = next(k for k in range(i,d) if mat[k][i])
        mat[i],mat[k] = mat[k],mat[i]
        den = mat[i][i]
        mat[i] = [x/den for x in mat[i]]
        for k in range(d):
            if k!=i and mat[k][i]:
                t = mat[k][i]
                mat[k] = [x-t*y for x,y in zip(mat[k],mat[i])]
    p = [row[-1] for row in mat]
    assert min(p)>=0 and sum(p)==1
    assert all(p[i]==sum(p[j]*kernel[j][s] for j in range(d))
               for i,s in enumerate(states))
    return sum(a*b for a,b in zip(p,rewards)),d

def simulation(levels, replicas=20, warm=3000, steps=24000):
    rng = np.random.default_rng(2026122017)
    params = [(k,mode) for k in levels for mode in (1,2)]
    n = np.repeat([2**k for k,m in params], replicas)[:,None]
    m = np.repeat([m for k,m in params], replicas)[:,None]
    counts = np.zeros((n.size,max(levels)+2),dtype=np.int64)
    counts[:,0] = n[:,0]
    gains = np.zeros(n.size,dtype=np.int64)
    for i in range(warm+steps):
        hits = rng.binomial((2*counts)//m,0.25)*m
        new = hits.copy()
        new[:,1:] += (2*counts-hits)[:,:-1]
        advance = new[:,0]>0
        if i>=warm:
            gains += advance
        new[~advance,:-1] = new[~advance,1:]
        new[~advance,-1] = 0
        cum = np.minimum(new.cumsum(axis=1),n)
        counts[:,0] = cum[:,0]
        counts[:,1:] = np.diff(cum,axis=1)
        if i%500==0:
            assert np.all(counts[:,-1]==0) and np.all(counts.sum(axis=1)==n[:,0])
            assert np.all(counts[:,0]>0) and counts.min()>=0
    return dict(zip(params,(gains/steps).reshape(-1,replicas),strict=True))

def main():
    speeds = {}
    for n in (2,4,8):
        for m in (1,2):
            v,d = exact(n,m)
            speeds[n,m] = float(v)
            print(f'Exact chain: N={n}, mode={m}, {d} states, v={float(v):.9f}',
                  str(v) if n<=4 else '(stationarity checked as fractions)')
        assert speeds[n,1]>speeds[n,2]
    for n in (2,4):
        assert exact(n,1)[0]==exact(n*2,2)[0]
    print("Cloned pairs at 2N and independent siblings at N agree exactly for N=2,4.")
    psi = lambda t: log((3+exp(t))/2)
    drift = lambda t: exp(t)/(3+exp(t))
    theta = brentq(lambda t:t*drift(t)-psi(t),.001,10)
    v = drift(theta)
    D = pi*pi*theta*v*(1-v)/2
    print(f'Critical theta={theta:.9f}, v={v:.9f}, leading deficit constant={D:.9f}')
    print('mode 1 independent siblings. mode 2 perfectly correlated siblings.')
    print('20 replicas, 3000 burn-in, 24000 measured generations, model jump probability 1/4.')
    print('log2N mode measured replica_SE leading shifted_width effective_width_minus_L_minus_3logL')
    for (k,m),obs in simulation([1,2,3,8,14,20,26,32,38]).items():
        mean = obs.mean()
        se = obs.std(ddof=1)/sqrt(len(obs))
        if k<=3:
            assert abs(mean-speeds[2**k,m])<max(7*se,.002)
            print(f'{k} {m} {mean:.7f} {se:.7f} (small-chain control)')
            continue
        L = k*log(2)
        W = L+3*log(L)
        assert mean<v
        print(f'{k} {m} {mean:.7f} {se:.7f} {v-D/L**2:.7f} {v-D/W**2:.7f} {sqrt(D/(v-mean))-W:.4f}')
    print('The errors are between-run standard errors only. The omitted bounded width shift can matter.')
if __name__=='__main__':
    main()
