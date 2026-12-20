"""Floating-point cross-check of both two-pole examples in binary.md.
Requires only NumPy. All integrals use real-axis Gauss-Legendre panels.
This is a separate diagnostic. The interval proof uses binary.py.
"""
import numpy as np

networks = [
    (10., 1., 1/400, 0., [
        ([1.01656, .08502, -.77463, .08230], [-90000,-70000,-40000,-5000,-180],
         [11762252,12150249,-297545,-2432158]),
        ([.78076,.03991,-.56240,.03840], [-60000,-40000,-25000,0,40],
         [25053731,26039355,-430804,-3618787]),
        ([.34826,.00795,-.15295,.00782], [-30000,-23000,-10000,-1000,-4],
         [125847133,127916805,-731342,-6316871])]),
    (7., .6, 7/8000, .01, [
        ([1.62378,.26383,-1.42573,.30451], [-150000,-125000,-50000,-5000,-2000],
         [3790335,3283974,-57422,-364453]),
        ([1.10178,.04082,-.94623,.03964], [-30000,-23000,-11000,0,40],
         [24500789,25226226,-199301,-1386003]),
        ([.95296,.02678,-.80810,.02604], [-23000,-15000,-10000,-1000,-20],
         [37335292,38405430,-254927,-1793197])])]

def quadrature(n):
    powers = 2.**np.arange(5,15)
    knots = np.r_[-powers[::-1], np.arange(-16,17), powers]
    mids, halves = (knots[1:] + knots[:-1])/2, np.diff(knots)/2
    t, w = np.polynomial.legendre.leggauss(n)
    return (mids[:, None] + halves[:, None]*t).ravel(), (halves[:, None]*w).ravel()

def amplitudes(x, c, e, r, d):
    U = np.eye(4, dtype=complex)
    U[1:3,1:3] = [[np.sqrt(1-r), 1j*np.sqrt(r)], [1j*np.sqrt(r), np.sqrt(1-r)]]
    L = np.tile(np.eye(4, dtype=complex), (len(x), 1, 1))
    for j, h, b in [(0, 0, -d), (2, c, d)]:
        B = (1+1j*b)/(1-1j*b) * (x-h-1j*e)/(x-h+1j*e)
        L[:,j:j+2,j:j+2] += (B[:,None,None]-1)/2
    S = U @ L @ U.T
    ST = S.swapaxes(1,2)
    assert np.max(np.abs(S-ST)) < 5e-15
    assert np.max(np.abs(S @ ST.conjugate() - np.eye(4))) < 5e-15
    assert np.max(np.abs(S[:,0,3])) == 0
    return S

def solve(n, c, e, r, d, seed, cuts, lower):
    x, w = quadrature(n)
    P = np.abs(amplitudes(x,c,e,r,d))**2
    # Map each pair of local moment coefficients to the two probe logits.
    M = np.zeros((len(x),4,4))
    M[:,1,0], M[:,1,1] = 1, x
    M[:,2,2], M[:,2,3] = 1, x-c
    R = M.swapaxes(1,2)
    def data(y):
        z = M @ y
        z[:,0], z[:,3] = 2+x/2, x-c-2
        t = np.exp(-np.abs(z))
        # Subtract the same filled sea at all terminals for each x.
        f = (z<0).astype(float) - (x<0)[:, None] + np.where(z<0, -t, t)/(1+t)
        df = -t/(1+t)**2
        current = np.sum(P*(f[:,:,None]-f[:,None,:]), axis=2)
        J = np.sum(w[:,None]*current,axis=0)
        V = np.sum((x*w)[:,None]*current,axis=0)
        assert abs(J.sum()) < 1e-12 and abs(V.sum()) < 1e-10
        F = np.sum(w[:,None]*(R @ current[:,:,None])[:,:,0],axis=0)
        H = df[:,:,None]*M
        K = np.sum(w[:,None,None]*(R @ (H-P @ H)),axis=0)
        return F,K,J[0],V[0]+4*J[0]

    y = np.array(seed)
    for _ in range(4):
        F,K,_,_ = data(y)
        y -= np.linalg.solve(K,F)
    F,K,J,Q = data(y)
    assert np.max(np.abs(F)) < 1e-10
    assert np.max(np.abs(np.linalg.solve(K,F))) < 1e-11
    G = np.zeros((4,4))
    for i in (0,2):
        a,s = y[i:i+2]
        G[i:i+2,i:i+2] = np.array([[1,-a/s],[-a/s,(a*a+np.pi**2/3)/s**2]])/s
    assert np.min(np.linalg.eigvalsh(G)) > 0
    ev = np.sort(np.linalg.eigvals(np.linalg.solve(G,K)))
    assert np.isrealobj(ev)
    assert np.all(np.array(cuts[:-1]) < 1e6*ev) and np.all(1e6*ev < np.array(cuts[1:]))
    stats = np.array([1/y[1],1/y[3],J,Q])
    assert np.array_equal(np.floor(1e6*stats),lower)
    return np.r_[y, stats, ev]

def main():
    np.set_printoptions(precision=10, floatmode='fixed')
    for c,e,r,d,rows in networks:
        print('Gap', c)
        amps = []
        for row in rows:
            coarse,fine = [solve(n,c,e,r,d,*row) for n in (32,64)]
            err = np.max(np.abs(coarse-fine))
            assert err < 1e-8
            print('y',fine[:4])
            print('T_A, T_B, J_H, Q_H',fine[4:8])
            print('Rates',fine[8:])
            print('Unstable directions',np.sum(fine[8:]>0))
            print('32 vs 64 Gauss, max abs discrepancy below 1e-8')
            amps.append(abs(fine[6]))
        print('Attracting current ratio %.8f' % (amps[-1]/amps[0]))

if __name__ == '__main__':
    main()
