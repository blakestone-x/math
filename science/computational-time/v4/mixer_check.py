"""Seeded checks for single-port fractions and complex two-by-two effects."""
import numpy as np

rng = np.random.default_rng(20261219)
n = 120_000


def uniform_check(name, x):
    """Two-sided empirical CDF distance with a conservative DKW threshold."""
    x = np.sort(x)
    i = np.arange(len(x)) / len(x)
    distance = max(np.max(x-i), np.max(i+1/len(x)-x))
    assert x.min() >= -1.e-10 and x.max() <= 1+1.e-10
    assert distance < 3/np.sqrt(len(x))
    print(f'{name}: mean {x.mean():.6f}, uniform CDF distance {distance:.6f}')


for beta in (1, 2, 4):
    z = rng.standard_normal((n, 2, beta))
    energy = np.sum(z*z, axis=2)
    f = energy[:, 0]/energy.sum(axis=1)
    expected = 1/(4*(beta+1))
    assert abs(f.mean()-.5) < 6*np.sqrt(expected/n)
    assert abs(f.var()-expected) < 6*np.std((f-.5)**2)/np.sqrt(n)
    print(f'beta {beta}, n {n}, mean {f.mean():.6f}, variance {f.var():.8f}, target {expected:.8f}')
    if beta == 2:
        uniform_check('Complex single-port share', f)

# Positive square root formula for a 2 by 2 positive definite Hermitian matrix:
# sqrt(S) = (S + sqrt(det S) I)/sqrt(tr S + 2 sqrt(det S)).
# Apply its analytic inverse to Gaussian rows to obtain the Stiefel draw.
Z = rng.standard_normal((n, 2, 4)) + 1j*rng.standard_normal((n, 2, 4))
S = Z @ Z.conj().transpose(0, 2, 1)
r = np.sqrt(S[:, 0, 0].real*S[:, 1, 1].real - abs(S[:, 0, 1])**2)
tr = S[:, 0, 0].real + S[:, 1, 1].real
I = np.eye(2)
inv = ((tr+r)[:, None, None]*I-S)/(r*np.sqrt(tr+2*r))[:, None, None]
Q = inv @ Z
defect = np.abs(Q @ Q.conj().transpose(0, 2, 1)-I).max()
assert defect < 1.e-10
W = Q[:, :, :2] @ Q[:, :, :2].conj().transpose(0, 2, 1)
t = .5*(W[:, 0, 0].real + W[:, 1, 1].real)
xyz = np.column_stack((W[:, 0, 1].real, -W[:, 0, 1].imag, W[:, 0, 0].real-t))
radius2 = (xyz**2).sum(axis=1)
bound = np.minimum(t, 1-t)
assert np.all(bound > 0) and np.all(radius2 < bound**2)
U = (2*bound)**4
V = (radius2/bound**2)**1.5
print(f'Complex four-port sample {n}, maximum row orthogonality error {defect:.3g}')
uniform_check('Folded budget U', U)
uniform_check('Radial volume fraction V', V)
# Check independence on a 10 x 10 grid, and positive/negative half balance.
hist = np.histogram2d(U, V, bins=10, range=((0, 1), (0, 1)))[0]
chisq = ((hist-n/100)**2/(n/100)).sum()
corr = np.corrcoef(U, V)[0, 1]
assert chisq < 200 and abs(corr) < 6/np.sqrt(n)
assert abs((t < .5).mean()-.5) < 3/np.sqrt(n)
print(f'Joint grid chi-square {chisq:.3f} (99 df), correlation {corr:.6f}')
# Test the angular law separately because radial uniformity alone is insufficient.
directions = xyz/np.sqrt(radius2)[:, None]
uniform_check('Normalized angular height', (directions[:, 2]+1)/2)
uniform_check('Normalized azimuth', (np.arctan2(directions[:, 1], directions[:, 0])+np.pi)/(2*np.pi))
# Disjoint pairs give independent Bernoulli trials.
dt = t[::2]-t[1::2]
dx = xyz[::2]-xyz[1::2]
ordered = dt**2 > (dx**2).sum(axis=1)
se = np.sqrt(.1*.9/len(ordered))
assert abs(ordered.mean()-.1) < 6*se
print(f'Comparable pairs {ordered.sum()}/{len(ordered)} = {ordered.mean():.6f}, target 0.100000, SE {se:.6f}')

# Check the excluded double-copy case and the sharp trine bound by simulation.
# A random real 2-frame in R^4, orthonormalized by Gram-Schmidt.
a, b = rng.standard_normal((2, n, 4))
a /= np.linalg.norm(a, axis=1,keepdims=True)
b -= ((a*b).sum(1)[:,None])*a
b /= np.linalg.norm(b, axis=1,keepdims=True)
p11 = (a[:,:2]**2).sum(1)
p22 = (b[:,:2]**2).sum(1)
double_share = (p11+p22)/2
assert abs(double_share.var()-1/36)<.001
print(f'Real two-copy share variance {double_share.var():.7f} predicted {1/36:.7f}')
v = np.array([[1,0],[-.5,np.sqrt(.75)],[-.5,-np.sqrt(.75)]])
u = rng.standard_normal((n,2)) + 1j*rng.standard_normal((n,2))
u /= np.linalg.norm(u,axis=1,keepdims=True)
for a,b in [(0,1),(1,2),(2,0)]:
    share = (np.abs(u @ v[[a,b]])**2).sum(1)/2
    assert abs(share.var()-1/48)<.0007
    print(f'Trine labels {a},{b} variance {share.var():.7f} predicted {1/48:.7f}')
eta,delta,nu,alpha=.001,.002,.001,.05
M=(1+2/eta)**4
R=60000
err=2*eta+delta/4+nu+np.sqrt(np.log(2*(M**2+M)/alpha)/(32*R))
assert err<1/96
print(f'Illustrative net bound {err:.8f} M at most {int(M)} R={R} per setting group. This net was not run.')
