"""Independent floating check. Uses NumPy/SciPy only, no certificate logic."""
import json
from pathlib import Path
from itertools import product

import numpy as np
from scipy.optimize import root
from scipy.special import expit, roots_legendre


def load(name):
    return json.loads(Path(__file__).with_name(name + '.json').read_text())


def repeated(row, energy):
    eye = np.eye(4, dtype=complex)
    W = eye.copy()
    entries = iter(row['matrix'])
    for i in range(4):
        for j in range(i,4):
            W[i,j] = next(entries) + (1j*next(entries) if i!=j else 0)
            W[j,i] = W[i,j].conjugate()
    U0 = ((1+1j)*eye+(1-1j)*np.fliplr(eye))/2
    U = np.linalg.solve(eye-1j*W, (eye+1j*W)@U0)
    t = energy-2*row['v']-row['a']
    z = np.exp(-2j*np.arctan2(row['b'], t))
    H = U[None,:,:]*np.where(np.arange(4)<row['r'], z[:,None], 1)[:,None,:]@U.T
    for re,im in row['vectors']:
        u = np.array(re)+1j*np.array(im)
        u /= np.linalg.norm(u)
        Q = eye+(z-1)[:,None,None]*np.outer(u,u.conj())
        H = Q@H@Q.transpose(0,2,1)
    assert np.max(abs(H@H.conj().transpose(0,2,1)-eye))<1e-12
    return abs(H)**2


def pair(row, energy, offsets):
    # Build branch ratio directly from the roots of B+iA.
    p, z, g = row['s']
    roots = np.roots(np.poly(p)+1j*g*np.poly(z))
    ratio = np.full_like(energy, (1+1j*g)/(1-1j*g), dtype=complex)
    for i, pole in enumerate(roots):
        t = energy-2*row['v']-pole.real-.01*offsets[2*i]*abs(pole.imag)
        b = pole.imag*(1+.01*offsets[2*i+1])
        ratio *= (t-1j*b)/(t+1j*b)
    noisy = any(offsets)
    s = np.zeros_like(energy)
    for e in [-int(noisy), int(noisy)]:
        s += abs(1-ratio*np.exp(.02j*(offsets[-1]+e)))**2/8
    H = np.zeros((len(s),4,4))
    H[:,0,2] = H[:,1,3] = s
    H[:,0,3] = H[:,1,2] = 1-s
    if noisy:
        H *= 1-1e-5
        H[:,0,1] = H[:,2,3] = 1e-5
    return H+H.transpose(0,2,1)


def equilibrate(row, energy, weights, matrix, leaks=None):
    v = row['v']
    c = np.array(row['center'])
    K = np.zeros((4,4))
    if leaks is not None:
        c = -c
        K[0,2], K[1,2], K[1,3] = leaks
        K = K+K.T
    a,b,d,e = c
    # Solve in real chemical potentials and temperatures, using E, not x.
    def currents(q):
        mu = np.array([0,q[0],q[2],v])
        T = np.array([2,q[1],q[3],1])
        f = expit((mu-energy[:,None])/T)
        flow = np.sum(matrix*(f[:,:,None]-f[:,None,:]),axis=2)
        return np.stack([weights@flow, (weights*energy)@flow+np.sum(K*(T[:,None]-T),axis=1)],axis=1)
    initial = [2*v-a/b, 1/b, 2*v-d/e, 1/e]
    sol = root(lambda q:currents(q)[1:3].flatten(), initial, tol=1e-11)
    j = currents(sol.x)
    assert np.max(abs(j[1:3]))<1e-10
    a,b,d,e = sol.x
    y = np.array([(2*v-a)/b,1/b,(2*v-d)/e,1/e])
    assert np.all(abs(y-c)<row.get('radius', 1e-9))
    P,Q = v*j[0,0],j[0,1]
    if leaks is not None:
        P,Q = .999*P-.0001,Q+.0004
        assert P>.31974 and Q<1.51845
    return [P,Q,*y]


def run(order):
    nodes, weights = roots_legendre(order)
    E = (np.arange(-100,101)[:,None]+(nodes+1)/2).flatten()
    wt = np.tile(weights/2,201)
    data = []
    for name, threshold in [('five',.32142), ('design',.31896), ('extra',.32570)]:
        row = load(name)
        obs = equilibrate(row,E,wt,repeated(row,E))
        assert obs[0]>threshold and obs[1]<1.51981
        data.append(obs)
        print(name, 'P and Q', *obs[:2])
    row = load('pair')
    pairs = []
    for signs in [(0,)*5, *product([-1,1], repeat=5)]:
        H = pair(row,E,signs)
        for leaks in product([0,.05], repeat=3):
            pairs.append(equilibrate(row,E,wt,H,leaks))
    print(len(pairs), 'pair cases, minimum net power and maximum heat',
          np.min(pairs,axis=0)[0], np.max(pairs,axis=0)[1])
    return np.array(data+pairs)


if __name__=='__main__':
    difference = np.max(abs(run(10)-run(18)))
    print('largest grid change',difference)
    assert difference<1e-9
