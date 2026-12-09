# The nonshared-direction congruent core is a single similarity type

**Proposition.** Up to similarity there is exactly one eight-point, at-most-eight-distance configuration of four disjoint diameter edges in two congruent nonsquare midpoint rectangles of distinct centers and with no common centered reflection direction. Together with the two shared-direction types, there are exactly three congruent nonsquare endpoint types. None admits a ninth point under the same diameter-edge and distance-budget hypotheses.

This optional supplement uses the already exact [nonshared congruent endpoint ledger](../congruent-nonsquare-nonshared-complete/README.md). Run `python verify.py ../congruent-nonsquare-nonshared-complete/replay.txt` with Python 3 and SymPy. The checker pins the full input replay by SHA-256 before using its exact fibers.

## A normalized representative

Let \(\eta\) be the unique root in \((0,1)\) of
\[
 h_1(z)=z^8-\tfrac{72}{5}z^6+\tfrac{106}{5}z^4-\tfrac{64}{5}z^2+\tfrac95.
\]
Use the unit complex half-angle map \(U(t)=(1-t^2+2it)/(1+t^2)\). Put
\[
 u=\frac{275\eta^7-3915\eta^5+5137\eta^3-1873\eta}{576},
 \qquad a=U(u),\qquad b=U(\eta),
\]
and take the two corner lists to be \(\{1,a,-1,-a\}\) and \(m+\{b,ba,-b,-ba\}\), where
\[
\begin{aligned}
 \Re(m)&=(3445\eta^6-48333\eta^4+53639\eta^2-9271)/13184,\\
 \Im(m)&=(605\eta^7-9397\eta^5+21695\eta^3-9263\eta)/13184 .
\end{aligned}
\]
Equivalently, \(-m\) is the circumcenter of \(b-1,ba-1,ba-a\), the mixed pin with indices \((0,1,5)\) in row-major order. This representative has diameter 2 and appears in the strict metric ledger.

## Exact transport and comparison

The 22 strict metric occurrences of the nonshared ledger use just the two octics \(h_1\) and
\[
 h_2(z)=z^8-\tfrac{64}{9}z^6+\tfrac{106}{9}z^4-8z^2+\tfrac59
       =\tfrac59 z^8 h_1(1/z).
\]
Both are even and have four real roots. For \(h_1\), the two physical embedding indices 1 and 2 in increasing order correspond to \(-\eta,\eta\). For \(h_2\), indices 0 and 3 correspond to \(-1/\eta,1/\eta\). The receipt verifier checks those exact embedding indices. It reads the appropriate linear fiber equations for \(u\), transports them by these substitutions into the single field \(\mathbb Q[\eta]/(h_1)\), and reconstructs every center and corner. Exact sign checks there regenerate the same 22 occurrences.

Since all sets are normalized to diameter 2, similarity is equivalent to isometry. An isometry must send the first center to one of the other set's two diameter midpoint centers and its chosen first anchor to one of the four corresponding endpoints. The image of this ordered center/anchor pair, together with the orientation sign, determines the entire isometry. For every occurrence the verifier tries those possibilities against each prior representative and compares all eight point coordinates by exact field equality. It finds one class containing all 22 occurrences. The lack of a ninth point comes from the already verified metric extension proof, not from the similarity comparison.
