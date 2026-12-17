"""Front point for at most 1,000 program bits.

Mean: the longitudinal six-point mass relation (Garvey-Kelson type),
M(Z, N-1) + M(Z-1, N) - M(Z-1, N-2) - M(Z-2, N-1) + M(Z-2, N-2), from neighbours already
decoded.  If its outer points are missing: the plane through three neighbours, minus
40 MeV / A.  If those are missing too: mean 0 with a very wide spread.
Spread: two Gaussians, c / A and 9 c / A, with c = 20 MeV.  Nothing is learned online."""
def predict(Z, N, s, K):
    A = Z + N
    c = 2e4
    try:
        m = K[Z, N - 1] + K[Z - 1, N]
        try:
            m += K[Z - 2, N - 2] - K[Z - 1, N - 2] - K[Z - 2, N - 1]
        except:
            m -= K[Z - 1, N - 1] + 4e4 / A
    except:
        m = 0
        c = 6e6
    return m, [(9, c / A), (1, 9 * c / A)]
