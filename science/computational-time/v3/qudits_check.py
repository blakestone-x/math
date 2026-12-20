"""Finite checks of qudits.md. Python 3.10+, NumPy. No external inputs."""
import numpy as np

rng = np.random.default_rng(74297)


def coords(z):
    a = np.outer(z, z.conj())
    i = np.triu_indices(len(z), 1)
    return np.r_[a.diagonal().real, a[i].real, a[i].imag].astype(np.int64)


def modular_rank(a, p=1009):
    # A nonzero minor modulo p gives a lower bound on exact real rank.
    a %= p
    r = 0
    for j in range(a.shape[1]):
        nz = np.flatnonzero(a[r:, j])
        if not len(nz):
            continue
        i = r + nz[0]
        a[[r, i]] = a[[i, r]]
        a[r, j:] = a[r, j:] * pow(int(a[r,j]), -1, p) % p
        a[r+1:, j:] = (a[r+1:, j:] - a[r+1:, j,None] * a[r, j:]) % p
        r += 1
    return r


def tangent_rank(n):
    # Weighting the output's off-diagonal coordinates by two is an
    # invertible column scaling and can be omitted for rank calculations.
    rows = []
    while len(rows) < n**4 + 50:
        x, z = rng.integers(-2,3,(2,n)) + 1j*rng.integers(-2,3,(2,n))
        y = (x.conj()@x)*z - (x.conj()@z)*x
        assert x.conj()@y == 0
        if np.any(y):
            rows.append(np.outer(coords(y), coords(x)).ravel())
    r = modular_rank(np.stack(rows))
    assert r == (n*n-1)**2
    print(f"d={n}: sampled constraints rank >= {r}, local tangent dimension <= {n**4-r}")


def close(x,y):
    assert np.max(np.abs(x-y))<2e-10


def h(n):
    t = rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
    t = (t+t.conj().T)/2
    return t - np.eye(n)*t.trace()/n


def D(p,m):
    return -0.5j*(p@m-m@p)


def C(p,m):
    return 0.5*(p@m+m@p)


def two(a,b):
    p,q,m,n = h(a),h(b),h(a),h(b)
    t=np.kron
    close(t(D(p,m),C(q,n))+t(C(p,m),D(q,n)),D(t(p,q),t(m,n)))
    close(D(p.T,m.T),-D(p,m).T)
    close(C(p.T,m.T), C(p,m).T)
    u = h(a*b)
    pt=lambda z: z.reshape(a,b,a,b).transpose(2,1,0,3).reshape(a*b,a*b)
    close(pt(pt(u)),u)
    x = np.zeros((a,b))
    x[0,0]=x[1,1]=1/np.sqrt(2)
    bell=np.outer(x.ravel(),x.ravel())
    close(np.linalg.eigvalsh(pt(bell))[0],-.5)


def bracket():
    x,y,z=np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])
    def op(f,p):
        return np.array([[np.trace(g@f(p,w))/2 for w in (np.eye(2),x,y,z)]
            for g in (np.eye(2),x,y,z)]).real
    for s,t in [(1,1),(1,-1),(2,3),(0,1),(-2,-1)]:
        def interaction(p):
            return s*np.kron(op(D,p),op(C,z))+t*np.kron(op(C,p),op(D,z))
        a,b=interaction(x),interaction(y)
        m=np.diag([s*s,t*t,t*t,s*s])
        close(a@b-b@a,np.kron(op(D,z),m))
        assert (len(set(np.diag(m)))==1) == (abs(s)==abs(t))
    print("Bracket: 5 two-level coefficient choices checked")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for d in (2,3,4,5):
        tangent_rank(d)
    bracket()
    for a,b in [(2,2),(2,3),(3,3),(3,4),(4,5)]:
        for _ in range(24):
            two(a,b)
    print("120 finite interactions: commutator, transpose and Bell tests passed")
