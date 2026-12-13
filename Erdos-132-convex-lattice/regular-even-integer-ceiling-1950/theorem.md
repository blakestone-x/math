# Finite parameter bounds for the strict regular even lens, $k\ge6$

Let the diameter endpoints of $n$ distinct planar sites be precisely
a regular even $k$-gon with $k\ge6$. Normalize the second-largest
distance to one. Write $R$ for the circumradius and assume
\[
              r=\sqrt{1-R^2\sin^2(\pi/k)}-R\cos(\pi/k)>1/2 .
\]
Suppose every realized distance other than the diameter occurs more
than $n$ times. Let $q$ count the maximum occupancy of a half-open
angular gap by sites outside the polygon's vertex set that are incident
to a unit pair, using the counterclockwise starting-ray convention.

**Corollary.** Necessarily
\[
       6\le k\le7892,\qquad n\le180k+35\le1\,420\,595 .
\]
In addition, for $k\ge316$ one must have
\[
   \left\lceil\frac{k-16}{44}\right\rceil\le q
              \le\left\lfloor\frac{179k+34}{k-14}\right\rfloor .
\]

**Proof.** The [open cut sides theorem](../regular-even-open-cut-sides-1948/theorem.md)
implies $n\le180k+35$. For $k\ge316$, the
[uniform threshold proof](../regular-even-uniform-threshold-1941/theorem.md)
gives $k\le44q+16$ by its sparse-gap result (1). Also the first
two sections of that proof, through its display (4), require only
$k\ge316$ and the hypothesized counterexample, not the inequality
$k>44q+16$. Namely one gap of size $q$ supplies $(k/2-6)q$
distinct mixed lengths, and the active chords add at least $k/2-q$.
The number of distinct distances is strictly below $n/2$, since
the diameter occurs on $k/2$ pairs and each other distance on
at least $n+1$. Hence
\[
          (k-14)q+k<n\le180k+35.
\]
Integrality gives the stated upper bound for $q$. If $k\ge7894$,
then $179k+34<180(k-14)$, whence $q\le179$ and
$k\le44\cdot179+16=7892$, impossible. The conclusion follows since
$k$ is even.

Only the **integer size parameters** have been bounded. This does not
give a finite list of point configurations or certify an exhaustive
geometric search. It does not cover the square case $k=4$ or the
non-strict lens regimes.
