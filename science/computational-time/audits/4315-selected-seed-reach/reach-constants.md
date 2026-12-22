# Exact numerical enclosures for the two unselected reach constants

These constants are from the [unselected reach theorem](../4313-identical-marks-distinct-reach/theorem.md). They are not selected speed coefficients. The inequalities are
\[
0.28983403648<C_A<0.28983403666,\qquad
0.27791657082<C_B<0.27791657099 .
\]

Write \(r_k=2^k\Pr(M\ge k\log 2)\), and \(G_k(a,b)=2^k T(a\,2^{-(k-1)},b\,2^{-(k+1)})\), where \(T\) is the family success polynomial. On \([0,1]^2\) in normalized \(r\) coordinates each partial derivative of \(G_k\) is at most \(1/2\) and is nonnegative. This follows from the unconditional mean bright and dark counts \(1/4,1\) and the family-product formula. The pair-error inequality in 4313 gives \(0\le\Delta^2 r_k\le224\cdot2^{-k}\). Since \(r_k\) has a limit \(C\), summing first and second differences gives
\[
 |r_K-r_{K-1}|\le448\cdot2^{-K},\qquad 0\le r_K-C\le448\cdot2^{-K}.
\]

For \(K=48\), the rational trial vector \(q\), stored in the checker as integers divided by \(10^{15}\), obeys \(q_0=1\), \(q_K=q_{K-1}\), \(0\le q_j\le1\), and
\[
|q_k-G_k(q_{k-1},q_{k+1})|<\epsilon,\quad
\epsilon=161/10^{17},\quad1\le k<K.
\]
All residual inequalities are checked by exact cross multiplication. Let \(e_k=|r_k-q_k|\). Then \(e_k<(e_{k-1}+e_{k+1})/2+\epsilon\) in the interior. The barrier \(E_k=\epsilon k(2K-k)+448\,2^{-K}k\) has \(E_0=0\) and exceeds its neighbor average by \(\epsilon\). Also \(e_K-e_{K-1}\le448\,2^{-K}<E_K-E_{K-1}\), by the reverse triangle inequality and the last trial equality. Thus \(e-E\) cannot have a positive maximum in the interior or at either endpoint, so \(e_K\le E_K\). The checked lower endpoint is below \(q_K-E_K-448\,2^{-K}\), and the checked upper endpoint is above \(q_K+E_K\).

Run `node check-reach-constants.js` for the 94 exact residual checks and the final endpoint comparisons. The trial vectors are only candidate values; the certificate does not assume convergence of a floating-point solver. An independent exact replay obtained the same outward-rounded endpoints.