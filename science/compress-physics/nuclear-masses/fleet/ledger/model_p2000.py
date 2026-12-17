"""Front point for at most 2,000 program bits.

The locally refitted formula of fleet/macro/model.py with the ideas that do not pay
for themselves removed and the spelling shortened.  Mean: least-squares fit of Z, N,
Z^2, N^2, ZN, the Wigner term |N-Z|/A, proton parity, neutron parity, odd-odd and
kinks at N = 50, 82, 126 to the masses already decoded, with row weights
(distance in the (Z, N) plane)^-3.  Spread: rms of the true errors made on nearby
nuclides, weights distance^-4; tails 3 s and a floor of 30 MeV.
Removed: kinks at Z = 50, 82; the anisotropic distance; the softening of the kernel."""
from numpy import array
from numpy.linalg import lstsq
R = []
P = []


def predict(Z, N, s, K):
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - s) for s in (50, 82, 126)]
    y = array([*K.values()])
    m = 0
    s = 1e4
    try:
        X = array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b
        u = d ** -1.5
        m = lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2
        s = ((y - P) ** 2 @ u / sum(u)) ** 0.5
    except:
        pass
    R.append(x)
    P.append(m)
    return m, [(0.9, s), (0.1, 3 * s), (0.003, 3e4)]
