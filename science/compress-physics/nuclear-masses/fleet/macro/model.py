"""Locally refitted smooth formula (agent: macro).

Mean: least-squares fit of a small smooth basis (quadratic in Z and N, a Wigner term
|N-Z|/A, separate proton-parity, neutron-parity and odd-odd terms, kinks at the main
magic numbers) to the masses already decoded, with weights that fall off as a power of
the distance in the (Z, N) plane, so the formula is re-learned around every target.
No coefficient is stored; everything is learned from `known`.
Spread: kernel-weighted rms of the genuine prediction errors made on nearby nuclides.
"""
import numpy
R = []
P = []


def predict(Z, N, sigma, known):
    x = [Z, N, Z * Z, N * N, Z * N, abs(N - Z) / (Z + N), Z % 2, N % 2, Z % 2 * (N % 2)] + [abs(N - k) for k in (50, 82, 126)] + [abs(Z - k) for k in (50, 82)]
    y = numpy.array(list(known.values()))
    m = 0
    s = 1e4
    if len(y) > 1:
        X = numpy.array(R)
        a, b = (X - x).T[:2]
        d = a * a + b * b - a * b / 2 + 0.5
        u = d ** -1.5
        m = numpy.linalg.lstsq(X * u[:, None], y * u)[0] @ x
        u = d ** -2.5
        s = ((y - P) ** 2 @ u / sum(u)) ** 0.5
    R.append(x)
    P.append(m)
    return m, [(0.9, s), (0.1, 3 * s), (0.003, 3e4)]
