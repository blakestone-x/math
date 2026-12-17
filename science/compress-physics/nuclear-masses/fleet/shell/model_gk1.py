import numpy as np

rows = []
vals = []
M = [0, 2, 8, 20, 28, 50, 82, 126, 184]
S = [[(-1, 1, 1), (-2, 1, -1), (0, -1, 1), (-1, -1, -1), (-2, 0, 1)], [(0, -1, 1), (-1, 0, 1), (-1, -1, -1)], [(0, -1, 1)], [(-1, 0, 1)]]
errs = [[3e4] for t in S + [0]]
last = [0.0, 0]


def sh(n):
    a = max(m for m in M if m <= n)
    return n - a, min(m for m in M if m > n) - n


def feats(Z, N):
    A = Z + N
    I = abs(N - Z)
    c = A ** (1 / 3)
    u, v = sh(Z)
    w, x = sh(N)
    p = u * v / (u + v)
    q = w * x / (w + x)
    return [Z, N, c * c, Z * (Z - 1) / c, I * I / A, (1 - Z % 2 - N % 2) / A ** 0.5, I * I / A / c, 1, I, I / A, q, p / c, p / c / c, p * q, min(u, v) * min(w, x), u * w]


def predict(Z, N, sigma, known):
    if len(known) > len(vals):
        for k in list(known)[len(vals):]:
            rows.append(feats(*k))
            vals.append(known[k])
            if len(vals) > 1:
                errs[last[1]].append(vals[-1] - last[0])
    j = len(S)
    if len(vals) < 12:
        mu = 8000.0 * (Z + N)
    else:
        coef = np.linalg.lstsq(np.array(rows), np.array(vals), rcond=None)[0]
        mu = float(np.dot(coef, feats(Z, N)))
        for i, t in enumerate(S):
            if all((Z + a, N + b) in known for a, b, g in t):
                mu += sum(g * (known[Z + a, N + b] - float(np.dot(coef, feats(Z + a, N + b)))) for a, b, g in t)
                j = i
                break
    last[0] = mu
    last[1] = j
    e = errs[j][-200:]
    s = (sum(d * d for d in e) / len(e)) ** 0.5
    return mu, [(0.9, s), (0.1, 5 * s)]
