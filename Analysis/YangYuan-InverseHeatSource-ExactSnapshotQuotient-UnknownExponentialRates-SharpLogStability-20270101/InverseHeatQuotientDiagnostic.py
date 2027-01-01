"""Independent finite diagnostic; not a proof of the continuum assertions."""
import itertools, mpmath as mp
mp.mp.dps=70
N=0
for m in range(1,5):
    for rates in itertools.combinations(range(1,7),m):
        times=[mp.mpf(2*k+1)/3 for k in range(m)]
        sign=None
        for lam in [mp.mpf(j)/2 for j in range(1,16)]:
            M=mp.matrix([[t*mp.exp(-g*t) if lam==g else
                (mp.exp(-g*t)-mp.exp(-lam*t))/(lam-g) for g in rates] for t in times])
            z=mp.det(M)
            assert z!=0
            if sign is None: sign=mp.sign(z)
            assert mp.sign(z)==sign
            N+=1
        times.append(mp.mpf(2*m+1)/3)
        E=mp.matrix([[mp.exp(-g*t) for g in rates] for t in times])
        c=mp.matrix([(-1)**k*mp.det(mp.matrix([[E[i,j] for j in range(m)]
                        for i in range(m+1) if i!=k])) for k in range(m+1)])
        assert mp.norm(E.T*c)<mp.mpf('1e-60')
        for g in rates:
            bp=-sum(c[k]*times[k]*mp.exp(-g*times[k]) for k in range(m+1))
            assert bp!=0
        for lam in [mp.mpf(j)/2 for j in range(1,16) if mp.mpf(j)/2 not in rates]:
            assert sum(c[k]*mp.exp(-lam*times[k]) for k in range(m+1))!=0
print(f'PASS strictly sign-regular response determinants including resonance: {N}; annihilator and confluent conditions')
# Verify the radial bump identity by differentiation across radii and dimensions.
n=0
for d in [1,2,3,5,10]:
    for r in [mp.mpf(j)/100 for j in range(1,100)]:
        b=lambda x:mp.exp(-1/(1-x*x))
        u=1-r*r
        ratio=(mp.diff(b,r,2)+(d-1)*mp.diff(b,r)/r)/b(r)
        explicit=-2*d/u**2-8*r*r/u**3+4*r*r/u**4
        assert abs(ratio-explicit)<mp.mpf('1e-50')*max(1,abs(explicit))
        n+=1
print(f'PASS radial bump Laplacian: {n} checks')
