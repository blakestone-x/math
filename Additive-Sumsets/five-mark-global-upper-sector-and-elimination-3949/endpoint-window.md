# An explicit (very small) endpoint window for the five-mark determinant

Let \(\Delta(s)\) denote the critical determinant of the sheared five-mark body of [3920](../five-mark-global-forty-nine-direction-test-3920/theorem.md), \(0\le s\le1/2\). Then
\[
 \Delta(s)>7/25\qquad\left(0<s\le 2^{-2^{6143}}\right).
\]
This makes the one-sided strictness in [3941](../five-mark-endpoint-equality-and-outward-slope-3941/theorem.md) effective, without evaluating any determinant on a sampled shape. The bound is extremely small; it does not address ordinary positive shapes or determine the unrestricted critical determinant.

## The bounded-format system

Use the ten real variables \(s\) and the nine physical basis entries of \(B\), with positive orientation. By 3920, for any fixed \(s\) in the family, an admissible lattice of determinant at most \(7/25\) exists if and only if this existential system is feasible:
\[
\begin{gathered}
 0\le s\le1/2,\qquad
 4\|B e_j\|^2\le9,\qquad
 1\le4\det B,\qquad25\det B\le7,\\
 \|\operatorname{row}_i(\operatorname{adj} B)\|^2
 \le 7(\det B)^2,\qquad 1\le N_s(Bm)
\end{gathered}
\]
for the 49 primitive paired indices \(m\) of 3920, and all indicated \(i,j\). Clearing denominators and expanding each gauge requirement as a disjunction of linear-facet tests produces integer polynomials of total degree at most six and coefficient \(\ell^1\) norm at most \(2^9\). Indeed the determinant polynomial has coefficient norm six, each adjugate entry at most two, and the norm in an adjugate-row comparison is bounded by \(3\cdot2^2+7\cdot6^2=264\). A facet inequality can be written by multiplying by 2 and choosing a signed form from \(2Y\), \(2X+(1+s)Y\), \(2Z+(2-s)Y\), \(2X+2Z+Y\), with all signs independent where applicable. Since \(\|m\|_1\le6\), each such form evaluated at \(Bm\) minus two has coefficient norm at most 32. The other constraints are smaller.

This is a Boolean formula of polynomial signs: no conversion of disjunctions to products or additional variables is needed. An admissible critical lattice exists for each fixed parameter by compactness (or the contact theorem used by 3941). Thus infeasibility yields strict inequality of the critical determinant, not merely nonattainment of equality.

## Elementary cylindrical projection with explicit format growth

For a finite set of integer polynomials in real variables \(x_1,\ldots,x_n\), write its elements as polynomials in \(x_n\). Produce a projection set in \(x_1,\ldots,x_{n-1}\) as follows:
* Include all coefficient polynomials of the elements.
* For each pair of polynomials and each possible positive degree of their truncations in \(x_n\), include all square minors of the Sylvester matrix of those two truncations. Also do this for each positive-degree truncation and its derivative if the latter has positive degree. Constants require no pair matrix.

Include every possible truncation to allow leading coefficients to vanish after specialization. Discard identically zero polynomials if desired. If the original degree bound is \(D\) and the coefficient norm is at most \(H=2^L\), every projected polynomial has degree at most \(2D^2\). Indeed a minor has order at most \(2D\) and entries of degree at most \(D\). Every entry has coefficient norm at most \(DH\) (allowing derivatives), so the minor has coefficient norm at most \((2D)!(DH)^{2D}\le(2D^2H)^{2D}\), using submultiplicativity and the determinant expansion. Coefficients carried directly have smaller bounds. If \(D,L\le M=2^e,\ e\ge10\), both the new degree and the new base-two logarithmic norm bound are at most \(4M^2=2^{2e+2}\): for the logarithm use \(2M(M+1+2e)\le4M^2\).

For completeness, these projection polynomials suffice for sign-invariant lifting, even for nullified leading coefficients. Let \(C\) be a connected cell on which all projected signs are constant. A specialized polynomial is either identically zero everywhere on \(C\), or has a fixed degree and nowhere vanishing leading coefficient. The correct truncations are therefore fixed on \(C\). The ranks of their specialized Sylvester matrices are constant because every square minor has constant sign. For two univariate nonconstant polynomials over \(\mathbb C\), the Sylvester corank equals the degree of their gcd: dividing both by the gcd reduces the bounded-degree linear relation between the two coefficient rows to multiples of the corresponding coprime opposite polynomials, with exactly the gcd-degree number of free coefficients. Applied to a polynomial and its derivative this makes the number of distinct complex roots constant. Near any point of \(C\), place disjoint small disks around its distinct roots. Continuity of polynomial roots with multiplicity for fixed degree and nonzero leading coefficient keeps each disk occupied with the same total multiplicity, and constancy of the distinct number prevents any disk from splitting into two roots. Each root thus varies continuously locally with its multiplicity. A real root cannot move off the reals in a real-centered disk without splitting into two conjugates. Nonreal roots remain nonreal locally by choosing their disks disjoint from the real axis.

For two polynomials choose disks enclosing their combined distinct roots. A root that was not common cannot become common locally, since roots of the other polynomial are in other disks. A formerly common root cannot split between the two polynomials locally, since this would lower their gcd degree, and there is no compensating newly common root. Thus pairwise coincidence data are locally constant, and the real roots of all polynomials together can be ordered as continuous functions over \(C\). Signs of every original polynomial are constant on each resulting graph or open band (include the two unbounded bands). The cells are connected: graphs are homeomorphic to \(C\), and each band has a continuous rescaling to a product with an interval. On a graph a polynomial is either always zero by the coincidence data or never zero by the same data; on a band no polynomial of positive degree vanishes unless identically zero after specialization. This proves sign invariance. Each of these cells projects surjectively to \(C\), a property preserved on repeated lifting. In one dimension, starting cells are points at the roots and intervals between roots of the final nonzero univariate projection polynomials. This establishes the required cylindrical projection property by induction. Size of the sets can be enormous, but no size bound or actual enumeration is needed to bound the coefficient norms.

## Effective gap from the endpoints of projected cells

Eliminate the nine entries of \(B\), keeping \(x_1=s\). Initially \(D,L\le 2^{10}\). The recurrence \(e_{j+1}=2e_j+2\) with \(e_0=10\) gives \(e_9=6142\). Hence every final nonzero univariate projection polynomial has coefficient norm at most \(2^{\,2^{6142}}\). If an integer polynomial has norm at most \(H\), strip off its initial power of \(s\); the new constant term is a nonzero integer, and for \(0<s\le1/(2H)\) the remaining terms have absolute sum at most \(sH\le1/2\). Thus none of the final projection polynomials has a positive root in this interval. In particular \(0<s\le2^{-2^{6143}}\) is contained in a single open cell of the univariate decomposition, entirely to the right of zero.

The lift over that open cell partitions every existential fiber into sign-invariant cells projecting onto the full base cell. Feasibility of the system is therefore constant throughout it, regardless of a possible rank drop at zero itself. On some initial part it is false by the strict positive right slope of 3941. Therefore it is false through the stated explicit window. This is a format bound, not a practical estimate on the first shape at which a different lattice may compete.