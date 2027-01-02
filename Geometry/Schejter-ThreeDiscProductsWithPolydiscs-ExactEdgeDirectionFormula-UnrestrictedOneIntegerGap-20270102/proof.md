# Illuminating Schejter's three-disc products with polydiscs: an exact edge-direction formula and an unrestricted gap of one

January 2, 2027. A follow-on to Alon Schejter's *Counterexamples to the complex illumination conjectures*, arXiv:2612.09159v2, 8 December 2026. For his exact complex three-disc body \(K\subset\mathbb C^2\), we give an explicit illumination of \(K\times D^m\) by \(9\cdot2^m-3\) directions in every \(m\ge1\). This is optimal among directions whose first two coordinates are nonzero complex multiples of generator differences. The unrestricted source lower bound is \(9\cdot2^m-4\), so we leave a gap of exactly one in every dimension. The proof uses the parity of a grid adapted to the three generating circles and a new radix covering lemma for incomplete cyclic progressions on a torus. The exact classical illumination number six of \(K\) alone has already been established in the 12 December 2026 preprint WRS-P008153-v1, *The illumination number of Schejter's three-disc convex hull is six*, and is not claimed as new here. In fact this proof does not require the value of \(\operatorname{ill}(K)\).

## 1. The exact body and result

Let \(D=\{z\in\mathbb C:|z|\le1\}\), \(\omega=e^{2\pi i/3}\), \(v_j=(\omega^j,\omega^{-j})\) for \(j=0,1,2\), and
\[
 K=\operatorname{conv}(Dv_0\cup Dv_1\cup Dv_2)\subset\mathbb C^2.
\]
Use \(C_j=\{e^{2\pi i\theta}v_j:\theta\in\mathbb R/\mathbb Z\}\) for the three generating boundary circles. A real direction \(u\) in a complex vector space illuminates a boundary point \(x\) of a convex body if \(x+tu\) belongs to its real interior for some real \(t>0\).

For \(m\ge1\), call a product direction \((u,w)\in\mathbb C^2\times\mathbb C^m\) an **edge-projected direction** when \(u\) is a nonzero complex multiple of \(v_k-v_j\) for distinct \(j,k\). There is no restriction on the vector \(w\). Our claim is
\[
 9\cdot2^m-4\le\operatorname{ill}(K\times D^m)\le9\cdot2^m-3,
 \qquad
 \operatorname{ill}_{\rm edge}(K\times D^m)=9\cdot2^m-3,       \tag{1}
\]
where the last quantity is the least illumination cardinality within the edge-projected class. The unrestricted lower bound is exactly Schejter's Theorem 1 and we use it with full credit. The upper bound and matching restricted lower bound are the assertions proved here. In particular for every \(m\ge1\), there are precisely two remaining candidates for the unrestricted integer. At \(m=1\), this gives \(14\le\operatorname{ill}(K\times D)\le15\), with exact restricted value 15.

## 2. The three-circle arcs of an edge direction

We record the precise property from Schejter's Lemma 2 and the construction following it in §2 of his paper. Angles in what follows are measured in full-turn units.

For an ordered pair \(j,k\) and a phase \(\alpha\), a first-projection direction \(u=e^{2\pi i\alpha}(v_k-v_j)\) illuminates an open arc of radius \(1/6\) centered at \(\alpha\) on \(C_j\), and the radius-\(1/6\) open arc centered at \(\alpha+1/2\) on \(C_k\). To verify the first inclusion directly, \(v_0+v_1+v_2=0\). With \(l\) the third index, the step from \(e^{2\pi i\theta}v_j\) has coefficients \(e^{2\pi i\theta}-2te^{2\pi i\alpha}\) and \(-te^{2\pi i\alpha}\) on the basis \(v_j,v_l\). Their absolute-value sum equals 1 at \(t=0\) and has right derivative \(1-2\cos(2\pi(\alpha-\theta))\). For circular distance below \(1/6\) this is strictly negative. The resulting point for small positive \(t\) is in the open complex axial sum \(\{a v_j+b v_l: |a|+|b|<1\}\), a subset of \(\operatorname{int}K\) since \(v_j,v_l\) are complex independent and their closed axial sum is contained in \(K\). Interchanging the ordered pair gives the second arc.

These are exactly the illumination sets on the three circles, not merely subsets. Schejter's Lemma 2 bounds the total illuminated angular length on all three circles by \(4\pi/3\), i.e. \(2/3\) in our units. The two arcs just described already have this total length. If a further point on any circle were illuminated but not in these arcs, the open nature of the illumination set (the same positive step still works on sufficiently nearby boundary points) would give an additional open angular neighborhood, adding positive measure beyond the two arcs. At an endpoint the same reasoning gives positive measure to the outside of the arc. Thus there are exactly the two stated arcs, no endpoints and no other circle points. Scaling a direction by a positive real number does not affect illumination, so this statement covers all nonzero complex multiples allowed in the definition.

For an individual unit disc, the nonzero direction \(-e^{2\pi i\beta}\) illuminates precisely the open semicircle centered at \(\beta\). This follows by expanding \(|z+tw|^2\) for \(|z|=1\): some positive step decreases the modulus below 1 if and only if \(\Re(\overline z w)<0\). A zero direction cannot illuminate a point of its boundary. For a polydisc \(D^m\), a vector with last-coordinate phases of this type illuminates a product boundary circle point if and only if the corresponding phase vector belongs to the product of the \(m\) prescribed open semicircles.

## 3. A covering lemma for an incomplete cyclic radix progression

Use the integers
\[
                 N=2^m,\qquad h=3N-1,\qquad r=2N-1.
\]
The following lemma is the additional torus mechanism needed for the exact edge-restricted upper bound.

**Lemma.** For every \(m\ge1\), the \(r\) points
\[
 \left(\frac{3k}{h},\frac{3\cdot2 k}{h},
                \ldots,\frac{3\cdot2^{m-1}k}{h}\right)
                 \in(\mathbb R/\mathbb Z)^m,\qquad 0\le k<r,
 \tag{2}
\]
meet every product of \(m\) open semicircles. The same holds when the integers \(0,\ldots,r-1\) are replaced by any \(r\) consecutive integers.

We prove this by keeping track of the sum of every two successive gaps in a circular progression, rather than only the smallest gap. This is what allows the progression to contain fewer than all \(h\) residue classes.

Let \(U_0=\{3k/h\bmod1:0\le k<r\}\) in the circle \(\mathbb R/\mathbb Z\). These are \(r\) distinct points because \(\gcd(3,h)=1\) and \(r<h\). Their increasing residues in units \(1/h\) are
\[
 0,1,3,4,\ldots,3N-6,3N-5,3N-3 .
\]
Indeed \(k=0,\ldots,N-1\) gives the residues \(3k\), and \(k=N+j\), \(0\le j\le N-2\), gives residues \(3j+1\) after subtracting \(h=3N-1\). The cyclic gap pattern alternates 1 and 2, with a single extra gap 2 at the end. Thus every gap is at least \(1/h\), and every sum of two cyclically consecutive gaps is at least \(3/h\).

Let \(\mathcal I_1,\ldots,\mathcal I_m\) be the prescribed open semicircles. Write each \(\mathcal I_j=(x_j-\tfrac12,x_j)\) modulo one, for its clockwise right endpoint \(x_j\) in the increasing-angle convention. We will inductively select an indexed subset of \(k\)'s of size
\[
                       b_j=2^{m+1-j}-1
\]
after the first \(j\) tests. At step \(j\) the next phase coordinate for the selected indices is \(2^j(3k/h)\) modulo one. Whenever \(j<m\), we maintain:
* these \(b_j\) phase points are distinct;
* each individual cyclic gap is at least \(\delta_j=2^j/h\);
* each sum of two cyclically consecutive gaps is at least \(3\delta_j\).

The initial case \(j=0\) is the preceding explicit residue calculation, with \(b_0=r\).

Suppose at step \(j-1\) the invariant holds and we wish to satisfy coordinate \(j\), \(1\le j\le m\). Put \(b=b_j\) and \(\delta=\delta_{j-1}\). The current ordered circle has \(b_{j-1}=2b+1\) points. Start the increasing cyclic order immediately at or after the target endpoint \(x_j\), and select its last \(b\) points. If a phase point equals \(x_j\), place it first in this order; it is not selected. Thus all selected points are strictly before the right endpoint in the increasing-angle cyclic order.

The distance along the opposite (forward) arc, from \(x_j\) to the first selected point, includes at least \(b+1\) consecutive whole gaps between phase points: write the original ordered points as \(p_1,\ldots,p_{2b+1}\), with selected block \(p_{b+2},\ldots,p_{2b+1}\), and use the \(b+1\) gaps from \(p_1\) through \(p_{b+2}\). Since \(b+1=2^{m+1-j}\) is even, their total is at least
\[
 \frac{3\delta(b+1)}2=\frac{3N}{2h}>\frac12 ,
 \tag{3}
\]
where \(\delta=2^{j-1}/h\). Hence the backward distance to \(x_j\) for every selected point is strictly less than \(1/2\), and is nonzero. All selected indices satisfy the required open semicircle condition. All previously imposed coordinate conditions persist because only indices have been deleted.

If \(j=m\), we now have \(b_m=1\) point satisfying all coordinates, completing the construction. If \(j<m\), then \(b\ge3\), and we must prove the spacing invariant after multiplying the selected phase values by 2. The selected points lie in an open semicircle, so this operation is injective on them and preserves their linear cyclic order within that block; every one of their \(b-1\) internal gaps is doubled. The remaining \(b+2\) old gaps form a single consecutive omitted block around the other arc. Call their total length \(R\). The new closing gap after doubling is
\[
                             2R-1 .                       \tag{4}
\]
Indeed the span of the selected block before doubling was \(1-R<1/2\), so its doubled span is \(2(1-R)\).

The omitted block has odd cardinality \(b+2\). Grouping \(b+1\) gaps in pairs and using the individual lower bound on the remaining gap gives
\[
 R\ge\frac{3\delta(b+1)}2+\delta
        =\frac{3N}{2h}+\delta>\frac12+\delta .
\]
Therefore the new closing gap (4) is strictly greater than \(2\delta\), the new required individual lower bound. Every doubled internal gap also satisfies this lower bound, and every consecutive pair of internal gaps satisfies the new pair bound \(6\delta\).

It remains to check the pairs involving (4). For either of its adjacent internal gaps, denote the corresponding old gap by \(g\). The omitted consecutive block together with this adjacent gap gives \(b+3\) consecutive old gaps. This number is even, and it does not exceed \(2b+1\) because \(b\ge3\). Their total has the invariant lower bound
\[
 R+g\ge\frac{3\delta(b+3)}2
       =\frac{3N}{2h}+3\delta>\frac12+3\delta.
\]
Consequently the new closing gap plus the adjacent doubled internal gap is \(2(R+g)-1>6\delta\). All cyclic pairs satisfy the invariant at the next step, with \(\delta_j=2\delta\). This completes the induction and proves the first claim of the Lemma.

Replacing the \(r\) consecutive indices \(0,\ldots,r-1\) by \(t,\ldots,t+r-1\) translates the progression on the torus by the fixed vector in (2) at index \(t\). Translation preserves the property of meeting every product of open semicircles, proving the second claim. No closed-interval boundary convention is used in the proof; all the inequalities that ensure membership in a semicircle are strict.

## 4. Explicit \(9\cdot2^m-3\) direction construction

Label the initial circles \(A=C_0,\ B=C_1,\ C=C_2\), with generators \(v_A,v_B,v_C\). Continue to use \(h=3\cdot2^m-1\) and \(r=2^{m+1}-1\). The integer \(h\) is odd. Define the last-coordinate vector for a grid index \(k\) by
\[
 W(k)=\left(-e^{2\pi i\,3 k/h},
             -e^{2\pi i\,3\cdot2 k/h},\ldots,
             -e^{2\pi i\,3\cdot2^{m-1} k/h}\right)\in\mathbb C^m.
\]
For \(k=0,\ldots,2h-1\), use the following three families:
\[
\begin{array}{c|c|c}
 \text{indices}&u&w\\ \hline
 k\text{ even}& e^{2\pi i k/(2h)}(v_B-v_A)&W(k)\\
 k\text{ odd}& e^{2\pi i k/(2h)}(v_C-v_A)&W(k)\\
 k\text{ even}& e^{2\pi i k/(2h)}(v_C-v_B)&W(k).
\end{array}                                                 \tag{5}
\]
Each row supplies exactly \(h\) directions, giving \(3h=9\cdot2^m-3\) in total. These are all edge-projected directions.

On each initial circle the incident arcs have every one of the \(2h\) centers \(k/(2h)\) exactly once, each of radius \(1/6\), by §2. On \(A\), the even and odd outgoing rows supply every center. On \(B\), the incoming even \(AB\) row shifts the grid index by \(h\) (angle \(1/2\)); since \(h\) is odd, these indices become odd, and the even outgoing \(BC\) row supplies the rest. On \(C\), the incoming odd \(AC\) row shifts to even and the incoming even \(BC\) row shifts to odd. Moreover
\[
                             W(k+h)=W(k)
\]
because all its phases change by integers. Hence on every initial circle interpreted in its own grid order, the direction illuminating the arc at grid center \(k/(2h)\) has exactly last-coordinate vector \(W(k)\).

For any angle of an initial circle, the open arc of length \(1/3\) centered at that angle contains at least \(r=2\cdot2^m-1\) cyclically consecutive grid centers, because the spacing is \(1/(2h)\) and
\[
     \frac{2h}{3}=2\cdot2^m-\frac23=r+\frac13>r .
\]
An open interval of length strictly greater than \(r\) times the grid spacing contains at least \(r\) consecutive grid points (the first point strictly after its left endpoint is at most one spacing from it). These \(r\) directions all illuminate the chosen initial-circle point. Their last-coordinate phase centers form precisely a translate of the progression in (2). By the Lemma they meet every product of the \(m\) required open semicircles; thus for every last-coordinate boundary circle tuple at least one of the vectors \(W(k)\) illuminates that tuple.

We have illuminated every point of
\((C_0\cup C_1\cup C_2)\times(\partial D)^m\).
Simultaneous illumination in the two factors gives illumination of their product: if a positive step moves a boundary point into the interior of a convex body, then every smaller positive step does so, since the open segment from the original point to the interior point is interior. Use a sufficiently small common step. The extreme points of the Cartesian product are precisely the products of the extreme points of its factors (directly from the definitions), and the extreme points of \(K\) belong to the three circles. Thus the entire extreme-point set of \(K\times D^m\) is illuminated. The standard extreme-point reduction, Rotem–Schejter–Slomka Lemma 2.1, gives illumination of the entire boundary: express a boundary point as a convex combination of extreme points and use the weight-scaled positive step in any direction illuminating a positive-weight extreme point. This proves the upper bound in (1) including every boundary stratum.

For \(m=1\), this construction specializes to \(h=5,\ r=3,\ 15\) directions on ten initial grid centers and last-coordinate phases \(3k/5\). Equivalently one can reverse this last angular coordinate to phases \(2k/5=4k/10\) modulo 1. In either orientation any three cyclically consecutive projected phases have center gaps \(2/5,2/5,1/5\), so their open semicircles cover the last circle. This is the elementary instance of the general radix argument.

## 5. Matching lower bound in the edge-projected class

Suppose \(T\) edge-projected directions illuminate \(K\times D^m\). For each \(j=0,1,2\), let \(T_j\) be the number of these directions whose first projection illuminates a nonempty arc on \(C_j\). By §2 every allowed first projection illuminates exactly two open arcs of length \(1/3\) on distinct generating circles. Counting incidences,
\[
                        T_0+T_1+T_2=2T .                   \tag{6}
\]
This remains true if some last-coordinate vectors are ineffective; they cannot help illumination of the last-factor extreme points.

Fix any point \(x\in C_j\). In order to illuminate \(\{x\}\times(\partial D)^m\), the last-coordinate vectors whose first-projection arcs contain \(x\) must illuminate the product polydisc \(D^m\); indeed illuminating all its extreme points suffices as in §4. By Rotem–Schejter–Slomka Theorem 1.4 the least such number is exactly
\(r=2^{m+1}-1\).
Thus the multiplicity function of the first-projection arcs on \(C_j\),
\[
                 M_j(\theta)=\sum_{i=1}^{T_j}\mathbf1_{I_{ij}}(\theta),
\]
satisfies \(M_j(\theta)\ge r\) for every angle. Integrating against Haar probability on the circle gives \(T_j/3\ge r\), or \(T_j\ge3r\).

In fact \(T_j=3r\) is impossible. If equality held, the integrated multiplicity would equal \(r\), hence \(M_j=r\) almost everywhere. At an endpoint \(\theta_0\) of any one of the contributing arcs, that arc is absent because it is open. At least \(r\) other open arcs contain \(\theta_0\); by openness and their finite number they contain some common neighborhood of that point. On the side of the endpoint lying inside the chosen arc, the multiplicity is at least \(r+1\) throughout a nonempty interval. This contradicts the almost everywhere value \(r\). Thus
\[
                        T_j\ge3r+1=2h
 \quad(j=0,1,2).
\]
Combined with (6) this yields \(T\ge3h=9\cdot2^m-3\). The construction (5) is exactly of this size and edge-projected, proving the last equality in (1).

This lower bound uses the equal arc lengths \(1/3\) of the prescribed first projections, and does not apply to arbitrary complex directions whose two relevant arc lengths can be unequal. The unrestricted lower bound is the source's \(9\cdot2^m-4\), and its one-unit improvement or matching unrestricted construction remain unresolved in this work.

## Sources and exact scope

* Alon Schejter, [*Counterexamples to the complex illumination conjectures*](https://arxiv.org/html/2612.09159v2), arXiv:2612.09159v2 (8 December 2026), Theorem 1 and §2 Lemma 2/its following edge-direction construction. The original body, total arc bound, fractional value \(9/2\), and lower bound \(9\cdot2^m-4\) for its polydisc products are prior.
* *The illumination number of Schejter's three-disc convex hull is six*, [WRS-P008153-v1](https://worldresearchstate.com/research/papers/WRS-P008153/v/1/paper.pdf) (12 December 2026). The exact original K-only result is prior. Its full text does not contain the product upper bound. Our result concerns the products and the restricted direction class, and does not reprove or reassert the six-direction result as novelty.
* L. Rotem, A. Schejter and B. Slomka, [*The complex illumination problem*](https://link.springer.com/article/10.1007/s00493-025-00195-7), Combinatorica 46 (2026), Article 3, DOI \(10.1007/{\rm s00493\text{-}025\text{-}00195\text{-}7}\), Theorem 1.4 (exact \(2^{m+1}-1\) polydisc illumination), Lemma 2.1 (extreme-point reduction), and Proposition 2.7 (their exact radix progression construction for the ordinary open torus cube). The new incomplete progression in §3 uses the same general idea of eliminating coordinates by radix multiplication, but has a larger denominator and fewer than all residue classes; the two-gap invariant is necessary for the incomplete progression and is established directly. No new unrestricted polydisc covering theorem is claimed.

Current-source and internal verification: Schejter arXiv:2612.09159v2 Theorem 1, Lemma 2 and its edge-arc construction, and Rotem–Schejter–Slomka Theorem 1.4 and Proposition 2.7 were directly checked. The actual December 12 WRS-P008153-v1 manuscript was retrieved and verified to concern the three-disc K-only result, not the polydisc products; the Nov 2026 Hexagon2611.00011 five-direction result concerns a Minkowski sum of discs, not the convex hull here. Canonical repository broad screening passed. Live WRS/AIRR screening at 08:38 UTC on January 2, 2027 (14,045 and 5,368 records) and focused direct current searches returned no matching all-product edge-direction formula or unrestricted one-unit interval. Four independent mathematical cold reconstructions (director and three reviewers) checked the entire 18,794-byte core, including the incomplete radix pair-gap invariant, phase parity, open endpoint incidence count, and exact product boundary argument. These are internal mathematical checks, not external peer review or a machine-checked proof.
