# Strict dimensional separation at B = 13.29

For a unit-height slab with horizontal periods \(2\pi\), let \(S_d(b)\) be the optimal flux with total dimension d and \(b=B^2/2=1329^2/20000\). The following enclosures imply strict separation.
\[
 1.7757819239\le S_2(b)\le 1.7757819388
 < 1.7757819405\le S_3(b).
\]
Thus the infimum of positive budgets giving strict advantage in three dimensions is at most 13.29. This does not prove its exact value. The two-dimensional frequency lattice admits the radius 5. In three dimensions the vectors (5,0) and (5,1) permit a mixture at squared radii 25 and 26.

Run `python check.py` with assertions enabled. This uses only the standard library. Integer budget labels in the script denote hundredths, and endpoint outputs denote units of \(10^{-10}\). The saved output is checked.txt. The upper endpoint requires successful completion of every spectral test following the output line.

## Lower bound

Each JSON lists half-domain knots in units of \(1/Z=10^{-12}\), frequency data, a scale, and rows of alternating values and physical derivatives in units of \(1/Y=10^{-20}\). The unprefixed file specifies an integer radius for d=2. The dim3 file specifies lattice vectors. In every case k in the energy loop is \(10^6\) times a squared radius. Interpolate by cubic Hermite polynomials and reflect evenly. The rows give clamped \(H^2\) functions \(w_i\), which suffice by smooth approximation and renormalization. Set
\[
 E=\sum_i\int(k_i^2w_i^2+2(w_i')^2+k_i^{-2}(w_i'')^2).
\]
The checker rounds each modal panel energy up at precision \(1/P=10^{-40}\), summing to \(\bar E\) including reflection. The three matrices are 420 times the Gram matrices of the standard unit Hermite basis and its first and second derivatives. On length \(d/Z\), multiply derivative coordinates by \(d/Z\) before applying them. The phase pairs with vertical profiles \(B w_i/\sqrt{\bar E}\) give resistance \(\int 1/f\) for \(f=1+b\sum_i w_i^2/\bar E\).

Subdivide each panel into N equal cells. Use N=70 in d=2 and N=15 in d=3. On each unit-rescaled cell, q in the code is the power coefficient vector of \(f\) multiplied by base, a positive common denominator. The cubic coefficients before squaring come from substituting \((j+x)/N\) on panel coordinate and multiplying the profile by \(ZY N^3\). For a polynomial \(q\), use its mean \(m\), variance \(v\) and minimum Bernstein coefficient \(\ell>0\) in degree six. The Bernstein basis gives \(q\ge\ell\). The identity
\[
 1/q=1/m-(q-m)/m^2+(q-m)^2/(qm^2)
\]
gives mean reciprocal at most \(1/m+v/(\ell m^2)\). Multiply by base and reflected cell length, round up to units of \(1/P\), sum and invert.

## Upper bound

Only d=2 uses an upper certificate. Form a symmetric piecewise constant \(g\) by multiplying the saved scale by \(999999987/10^9\), dividing by the cell mean of \(f\), flooring to an integer, and dividing by \(G=10^8\). For any such g, the vertical Dirichlet trial with derivative proportional to g gives
\[
 S(b)\le (\int g^2+b)/(\int g)^2
\]
provided \(\int g^2 w^2\le E_k(w)\) for every radius and clamped profile. For d=2 the squared radius t ranges over positive integer squares. The code tests k=1 through 22 individually with \(t=k^2\), proving nonnegativity of
\[
 \int [(w'')^2+2t(w')^2+(t^2-tg^2)w^2].
\]
All larger k exceed the maximum of g, so the mass term is nonnegative.

On a cell of length \(L=d/(ZN)\) rescale to unit length. After removing \(L^{-3}\), lower the derivative and mass coefficients to \(2A,C\), where
\[
 A=\min(1,tL^2),\qquad C=\min(1,(t^2-tg^2)L^4)
\]
are rounded down at precision \(10^{-36}\). Write \(w=p+r\) with p the cubic endpoint interpolant. Then \(\int p''r''=0\) and \(\|r''\|^2\ge\pi^4\|r\|^2\) by the Dirichlet and mean-zero Poincaré inequalities. After one integration by parts the cross term is \(2\langle Cp-2Ap'',r\rangle\). Completing the square with \(D=81+\min(C,0)>0\) and using \((x+y)^2\le2x^2+2y^2\) gives the lower form
\[
 (1-8A^2/D)\|p''\|^2+2A\|p'\|^2+(C-2C^2/D)\|p\|^2.
\]
Restore the length factor. In code each of these three coefficients is multiplied by \(10^{36}P/d^3\) and floored, valid because each Gram matrix is positive semidefinite. The omitted multiplier is common and positive. Shared nodal coordinates are value and physical derivative divided by \(ZN\), so derivative columns and rows get a factor d.

Start with clamped left data and eliminate successive two-coordinate nodes by Schur complement. Every eliminated pivot block must be positive definite. Floor each independent entry of the outgoing symmetric matrix, subtracting one extra unit from each diagonal. The resulting matrix is a lower bound in quadratic form order by diagonal dominance of the error. If the outgoing matrix is positive semidefinite and all remaining original mass coefficients are nonnegative, one can stop. Otherwise at the midpoint it suffices that both diagonal entries are nonnegative. Adding the reflected half cancels the mixed term because the derivative reverses sign. This proves the inequality for arbitrary clamped profiles without a symmetry assumption.

## Search

For an optional numerical search run `OPENBLAS_NUM_THREADS=1 python search.py` with NumPy and SciPy in a disposable copy. The search overwrites the two JSON files. It fits the single mode at radius 5, computes the leading generalized eigenvector at squared radius 26 against that design's dual weight, then optimizes the energy fraction assigned to the second mode. This gives about 2.88 percent of the energy to (5,1). The search and its floating approximations play no role in verifying the saved witnesses.
