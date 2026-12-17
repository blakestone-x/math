"""Sweep by Z then N; smooth liquid-drop refit online; local regression of the
residuals of decoded neighbours on one-hot N, Z and A (Garvey-Kelson structure);
spread from past errors with similar leverage."""
import numpy as np

R = [[0] * 7]
V = [0]
E = {}
T = []
I = np.eye(20)


def F(Z, N):
    A = Z + N
    return [1, Z, N, A ** (2 / 3), Z * Z / A ** (1 / 3), (N - Z) ** 2 / A,
            (1 - Z % 2 - N % 2) / A ** .5]


def order(L):
    return sorted(range(len(L)), key=lambda i: L[i])


def predict(Z, N, sigma, known):
    if T:
        k = list(known)[-1]
        R.append(F(*k))
        V.append(known[k])
        m, b = T.pop()
        E.setdefault(b, []).append(abs(V[-1] - m))
    c = np.linalg.lstsq(np.array(R), np.array(V), rcond=None)[0]
    X = []
    r = []
    w = []
    for i in range(-2, 3):
        for j in range(-2, 3):
            k = Z + i, N + j
            if k in known:
                X.append(I[0] + I[3 + j] + I[8 + i] + I[15 + i + j])
                r.append(known[k] - np.dot(c, F(*k)))
                w.append((i * i + j * j) ** -2.)
    m = np.dot(c, F(Z, N))
    b = 99
    if X:
        X = np.array(X)
        h = np.linalg.solve(X.T @ (X.T * w).T + I * .01, I[0] + I[3] + I[8] + I[15]) @ X.T * w
        m += h @ r
        b = round(np.log2(h @ h))
    b = b, Z + N < 30
    T.append((m, b))
    e = E.get(b, [])
    if len(e) < 4:
        e = sum(E.values(), [6000] * 4)
    s = np.median(e[-80:])
    return m, [(5, s), (3, 3 * s), (1, 9 * s)]
