"""Sweep by Z then N.  Smooth liquid-drop formula refit online on every decoded
mass; local ridge regression of the decoded neighbours' residuals on one-hot N, Z
and A (Garvey-Kelson structure) in a 5x5 window; spread = median of past absolute
errors made with a similar leverage."""
import numpy as np

P = []
I = np.eye(20)
I[0] *= 30


def F(Z, N):
    A = Z + N
    return np.array([Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A]).T


def order(L):
    return sorted(range(len(L)), key=lambda i: L[i])


def predict(Z, N, sigma, known):
    c = F(Z, N) * 0
    if P[8:]:
        c = np.linalg.lstsq(F(*np.array(list(known)).T), list(known.values()))[0]
    X = [I[0] * 0]
    r = [0]
    for i in range(-2, 3):
        for j in range(-2, 3):
            k = Z + i, N + j
            if k in known:
                X.append(I[0] + I[3 + j] + I[8 + i] + I[15 + i + j])
                r.append(known[k] - F(*k) @ c)
    X = np.array(X)
    h = np.linalg.solve(X.T @ X + I * .05, I[0] + I[3] + I[8] + I[15]) @ X.T
    m = F(Z, N) @ c + h @ r
    b = round(np.log2(h @ h + 1e-9))
    e = [9e3] + [abs(known[k] - q) for k, (q, a) in zip(known, P) if a == b]
    P.append((m, b))
    s = np.median(e[-80:])
    return m, [(6, s), (3, 2 * s), (1, 5 * s)]
