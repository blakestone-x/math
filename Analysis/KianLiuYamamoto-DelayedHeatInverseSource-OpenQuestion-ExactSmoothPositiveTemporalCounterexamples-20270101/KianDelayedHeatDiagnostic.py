"""Finite numerical replay of the explicit radial moment and positive-switch algebra."""
import mpmath as mp
mp.mp.dps=75
checks=0
for d in (2,3,4,7):
    nu=mp.mpf(d)/2-1
    R=mp.mpf('0.2'); gamma=mp.mpf('0.5'); K=4
    rates=[1+(mp.besseljzero(nu,n)/R)**2 for n in range(1,9)]
    ell=[K*mp.log(n+1)/(lam-gamma) for n,lam in enumerate(rates,1)]
    q=[mp.exp(-lam*h) for lam,h in zip(rates,ell)]
    atoms=[(mp.mpf(0),mp.mpf(1))]
    for h,c in zip(ell,q): atoms += [(x+h,-c*w) for x,w in atoms]
    assert len(atoms)==2**len(rates)
    w_atoms=sorted((x,w*mp.exp(gamma*x)) for x,w in atoms)
    M=mp.fsum(w for x,w in w_atoms)
    assert M>0
    tv=mp.fsum(abs(w) for x,w in w_atoms if x>0)
    assert tv<1
    partial=mp.mpf(0)
    for x,w in w_atoms:
        partial+=w
        assert partial>0
        checks+=1
    assert abs(M-mp.fprod(1-mp.mpf(n+1)**(-K) for n in range(1,9)))<mp.mpf('1e-65')
    for lam in rates:
        terms=[w*mp.exp(lam*x) for x,w in atoms]
        assert abs(mp.fsum(terms)) <= mp.mpf('1e-60')*max(1,mp.fsum(abs(z) for z in terms))
        checks+=1
    # Smooth pulse convolution factor: test a nonnegative compact polynomial pulse
    # (smoothness not needed for this finite test). Weighted cumulative is guaranteed
    # positive from support shifts and TV; check it over and after the switch.
    a=mp.mpf('0.01'); b=mp.mpf('0.02')
    cdf=lambda t: (mp.mpf(0) if t<=a else mp.mpf(1) if t>=b else
                    ((t-a)/(b-a))**2*(3-2*(t-a)/(b-a)))
    end=b+sum(ell)
    for t in [end*mp.mpf(j)/100 for j in range(101)]:
        eta=mp.fsum(w*cdf(t-x) for x,w in w_atoms)/M
        assert eta>=-mp.mpf('1e-65')
        checks+=1
    assert abs(mp.fsum(w*cdf(end-x) for x,w in w_atoms)/M-1)<mp.mpf('1e-65')
print(f'PASS radial finite convolution Laplace zeros, weighted TV/cumulative positivity and switch normalization: {checks} checks')
