"""Front point for at most 1,500 program bits.

Mean: least-squares fit of Z, N, Z^2, N^2, ZN, proton parity, neutron parity and
odd-odd to the masses already decoded, refitted for every target with row weights
(distance in the (Z, N) plane)^-3.  No coefficient is stored.
Spread: fixed, two Gaussians of 10 MeV / A and 40 MeV / A with equal weights, plus a
0.5 % floor of 30 MeV."""
from numpy import array
from numpy.linalg import lstsq
R = []


def predict(Z, N, s, K):
    x = [Z, N, Z * Z, N * N, Z * N, Z % 2, N % 2, Z % 2 * (N % 2)]
    m = 0
    try:
        X = array(R)
        a, b = (X - x).T[:2]
        u = (a * a + b * b) ** -1.5
        m = lstsq(X * u[:, None], u * [*K.values()])[0] @ x
    except:
        pass
    R.append(x)
    A = Z + N
    return m, [(1, 1e4 / A), (1, 4e4 / A), (.01, 3e4)]
