"""Textbook liquid drop (Bethe-Weizsaecker) with fixed coefficients, in keV."""


def predict(Z, N, sigma, known):
    A = Z + N
    B = (15750 * A - 17800 * A ** (2 / 3) - 711 * Z * Z / A ** (1 / 3)
         - 23700 * (A - 2 * Z) ** 2 / A
         + 11200 * (1 - Z % 2 - N % 2) / A ** 0.5)
    return 7289 * Z + 8071 * N - B, 3000
