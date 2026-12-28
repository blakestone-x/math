"""Finite stress check for the pinched column identity. Requires NumPy."""
import numpy as np

rng = np.random.default_rng(28122026)
powers = (1., 1.0001, 1.1, 1.5, 1.95, 2.)
worst = 0.
num_checks = 0
for d in (2, 4):
    for n in (2, 3, 6):
        dn = d*n
        for style in ('dense', 'zero_pinching', 'low_rank', 'partial_null', 'diagonal'):
            for _ in range(5):
                C = rng.standard_normal((dn,n))+1j*rng.standard_normal((dn,n))
                mask = np.arange(dn)[:,None]%n == np.arange(n)[None,:]
                if style == 'zero_pinching':
                    C[mask] = 0.
                if style == 'low_rank':
                    C[:,1:] = C[:,:1]
                if style == 'partial_null':
                    C[:,1] = 0.
                if style == 'diagonal':
                    C[~mask] = 0.
                C /= np.linalg.svd(C,compute_uv=False).sum()
                C0 = C*mask
                b = np.zeros(dn)
                b[:n] = np.linalg.norm(C0,axis=0)
                V = np.zeros((dn,dn),dtype=complex)
                for j in range(n):
                    idx = np.arange(j, dn, n)
                    if b[j] == 0.:
                        Q = np.eye(d)
                    else:
                        Q,B = np.linalg.qr(C0[idx, j:j+1],mode='complete')
                        Q[:,0] *= B[0,0] / abs(B[0,0])
                    V[np.ix_(idx,idx)] = Q
                assert np.max(abs(V[:,:n]*b[:n]-C0)) < 1e-12
                U,z0,XH = np.linalg.svd(C,full_matrices=True)
                z = np.zeros(dn)
                z[:n] = z0
                alpha = np.eye(dn,dtype=complex)
                alpha[:n,:n] = XH.conj().T
                beta = V.conj().T @ U
                R = (XH.conj().T*z0)@XH
                F = V[:,:n]@R-C
                f = np.linalg.svd(F,compute_uv=False)
                for p in powers:
                    eps = np.sum(z**p)-np.sum(b**p)
                    S = ((z[None,:]**p/p + b[:,None]**p*(1-1/p)) *
                         (abs(alpha)**2+abs(beta)**2)/2 -
                         z[None,:]*b[:,None]**(p-1)*(alpha.conj()*beta).real)
                    err = abs(np.sum(S)-eps/p)
                    assert err < 1e-12
                    assert np.min(S - z[None,:]**p*abs(alpha-beta)**2/(4*p)) > -1e-12
                    assert (np.sum(f**p))**(2/p) <= 4*eps + 1e-12
                    num_checks += 1
                    worst = max(worst,err)
assert worst < 1e-12
print(f"{num_checks} additional polar identity and inequality checks passed at tolerance 1e-12.")
