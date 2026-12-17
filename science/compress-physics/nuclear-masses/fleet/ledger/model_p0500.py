"""Front point for at most 500 program bits.

Mean: the plane through three neighbours already decoded,
M(Z, N-1) + M(Z-1, N) - M(Z-1, N-1), which is exact for any f(Z) + g(N) and so cancels
both odd-even staggerings; minus 300 keV for the average proton-neutron interaction.
Spread: one Gaussian of 40 MeV / A.  When a neighbour is missing (edge of the table):
one wide Gaussian.  Nothing is learned online."""
def predict(Z, N, s, K):
    try:
        return K[Z, N - 1] + K[Z - 1, N] - K[Z - 1, N - 1] - 3e2, 4e4 / (Z + N)
    except:
        return 0, 6e4
