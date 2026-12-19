# The exact Cohen–Macaulay fraction for four-mark monomial curves

19 December 2026 UTC. Independently reconstructed and internally audited. This answers the fixed-degree question posed by [Ping Li and Leslie G. Roberts, slides 12–13](https://www.math.unl.edu/~bharbourne1/slides/aggcaSS/roberts.pdf) and revisited in [their 2021 notes, §3 and Table 1](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf), which gave experimental evidence of about 30–31%. [Roberts's 2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) similarly describes the value as experimental.

For each integer degree \(b\), sample uniformly from \(0<p_1<p_2<b\) with \(\gcd(p_1,p_2,b)=1\). The associated projective monomial curve is defined by \((U^b,U^{b-p_1}V^{p_1},U^{b-p_2}V^{p_2},V^b)\). As \(b\to\infty\) along all integers, the proportion of these curves which are arithmetically Cohen–Macaulay (ACM) tends to
\[
 \frac{3}{\pi^2}=\frac1{2\zeta(2)}=0.3039635509\ldots.
\]
The probability of exactly two minimal homogeneous ideal generators tends to zero; the probability of exactly three tends to the same \(3/\pi^2\). This does not determine the probabilities of four or more generators or an effective rate. It gives the same limit when primitive exponent sets are identified in pairs under reflection: the \(O(b)\) reflection-fixed pairs are negligible among \(\gg b^2\) primitive sorted pairs.

Conditioned on limiting weights \(0<x<y<1\), in the sense of a joint limit tested in weight windows with boundary of Lebesgue measure zero, the probability equals
\[
 \frac{\log P\log(1-P)+2\operatorname{Li}_2(P)}{2\zeta(2)},\qquad
 P=\frac{x(1-y)}{y(1-x)}.
\]
This is an average over random weights in each window, not a pointwise assertion for arbitrary deterministic sequences of individual exponents. The [interval model of 3828](../random-permanent-onset-and-regularity-3828/theorem.md) gives the same unconditional limit.
 
## Fixed degree equidistribution, not just averaged degree

Put \(r=(p_1,p_2)\) and \(\Gamma_r=\{z\in\mathbb Z^2:r\cdot z\equiv0\bmod b\}\). Use [Lee–Marklof, arXiv:1609.00525, Thm 1.2 (EMSS) or effective Thm 1.3](https://arxiv.org/pdf/1609.00525), ambient dimension 3. El-Baz–Huang–Lee arXiv:1811.04019 uses internal dimension 2 for this case and states its coverage in Remark 1.2, not in the literal scope of Thm 1.1. The joint weak law of \((\mathrm{SL}_3(\mathbb Z)n_+(r/b)D(b),r/b)\) is affine-lattice Haar times uniform on \(\mathbb T^2\), with \(D(b)=\mathrm{diag}(\sqrt b,\sqrt b,b^{-1})\) and \(n_+\) lower last-row unipotent. Read the subgroup element as \(\begin{pmatrix}A&\xi\\0&1\end{pmatrix}\). Projection of integer rows to their first two coordinates is both \(\mathbb Z^2 A\) and \(\sqrt b\,\mathbb Z^2+b^{-1/2}\mathbb Zr\); dualizing gives \(b^{-1/2}\Gamma_r\), because pairing with \(\sqrt b\,\mathbb Z^2\) forces the scaled integral vector and pairing with the extra generator forces its congruence. Forgetting the shift and dualizing are continuous and preserve the relevant Haar probability on unimodular lattices. Restricting to \(0<x<y<1\) is legitimate by its null boundary; limiting weights are ordered uniforms, independent of Haar \(L\). Weak convergence applies, not an automatic effective rate for the discontinuous ACM indicator.

The 3828 generic mesh proof works directly with \(t=\sqrt b\): residue classes are \(t^{-1}\mathbb Z^2/(t^{-1}\Gamma_r)\); finite testing sets on a local compact family follow from a common uniformly bounded positive representative in each coset and both costs bounded below by a positive multiple of \(\ell^1\). For generic \((x,y,L)\), no nonzero lattice vector lies in either coordinate plane or either cost-kernel. The weights are \(l(z)=xz_1+yz_2\), \(u(z)=(1-x)z_1+(1-y)z_2\). At a limit representative, at most one test label per coordinate can be on the corresponding face. Independent infinitesimal signed shifts recover the limiting finite feasible-label pattern along any convergent subsequence; cost order remains strict. Conversely a realized pattern can be shifted into strict orthant signs, then approximated on the dense residue mesh. A coset with two Pareto records therefore exists eventually exactly when one exists generically in the limit. The finite curve is ACM iff each residue has one homogenized Apéry record by Lemma 2.4(2). This gives the desired convergence of the indicators (e.g. after a Skorokhod coupling).

## A unique lattice chart of full Haar measure

Use basis columns \(v_1=(a,-b_0)\), \(v_2=(-c,d)\), with all four parameters positive, \(b_0,c<\min(a,d)\), and \(ad-b_0c=1\). First ignore the weights and use only the single cost \(z_1+z_2\). On this chart, \(a\) is the least positive first coordinate of a mixed-sign lattice vector \((A,-B)\) with \(B>0\) and \(A-B>0\). To see this, write the vector as \(n v_1+j v_2\). If \(n,j\le0\), the sum cost is not positive. If \(n\le0,j>0\), its first coordinate is negative. If \(n>0,j\le0\), its first coordinate is at least \(a\). Finally if \(n,j>0\), its negative second coordinate requires \(j<n\) by \(b_0<d\); its first coordinate is at least \(na-(n-1)c\ge a\). The same characterization with the two coordinates exchanged determines \(d\). In the full-measure class of lattices with no nonzero horizontal or vertical vector, each such extremal coordinate determines its vector uniquely. Hence the chart is injective almost everywhere in the lattice quotient.

The normalized chart density computed below, integrated over \(0<r,s<1,\ s<z<1/r\), has total mass
\[
 \frac1{2\zeta(2)}\int_0^1\int_0^1\frac{-\log(rs)}{(1-rs)^2}\,dr\,ds=1.
\]
Indeed expand \((1-rs)^{-2}\); the \(j\)-th term, indexed with powers \(j\ge0\), integrates to \(2/(j+1)^2\). This establishes full Haar measure without assuming the chart exhaustive.

For this chart the half-open broken rectangle
\[
 D=[0,a)\times[0,d)\setminus([a-c,a)\times[d-b_0,d))
\]
has exactly one representative of each coset in the nonnegative orthant. Subtract \(v_1\) if the first coordinate is at least \(a\), \(v_2\) if the second is at least \(d\), or \(v_1+v_2\) in the removed corner. Each step preserves nonnegativity and reduces the sum by a fixed positive amount. Two points of \(D\) cannot have difference \(nv_1+jv_2\ne0\): if the coefficients have opposite signs or one is zero, one coordinate difference has magnitude at least \(a\) or \(d\). If both are positive and unequal, the larger coefficient similarly gives first-coordinate difference at least \(a\) or second-coordinate difference at least \(d\). If both equal a positive integer, the larger point is in the removed corner. Negation handles both negative. Thus the representative is unique and strictly minimizes the sum cost.

With the two costs \(l(z)=xz_1+yz_2\) and \(u(z)=(1-x)z_1+(1-y)z_2\), the same reductions strictly decrease both exactly when \(r=b_0/a<x/y\) and \(s=c/d<(1-y)/(1-x)\). If the first inequality reverses strictly, the coset containing \((a,0)\) and \((0,b_0)\) has no common minimizer: \((0,b_0)\) is in \(D\), hence the unique sum-cost minimizer, while \((a,0)\) is strictly better for one cost. For the other inequality use \((0,d)\) and \((c,0)\). Equality walls carry zero probability under independent continuous weights and Haar. This proves the needed event characterization. In a nearby discrete lattice the two columns have mesh coordinates, as do these axial witnesses. The same strict-inequality argument applies directly to every such lattice; alternatively one can use the generic continuity argument above. The discrete Apéry L-shape is classical; compare [Chaudhary–Khandelwal, Theorem 4.1 and Lemma 2.4(2)](https://arxiv.org/html/2610.24121v1).

## Haar integration

Set \(r=b_0/a,\ s=c/d,\ z=a/d\). Then \(s<z<1/r\), and \(0<r<x/y,\ 0<s<(1-y)/(1-x)\). The two other positive-cost inequalities follow from these since \(x<y\). Use the invariant hypersurface measure from \(da\,db_0\,dc\,dd\,\delta(ad-b_0c-1)\); ambient Lebesgue measure and determinant are invariant under left/right special linear multiplication. The full quotient covolume in this measure is \(\zeta(2)\): write first column \(u\), second \(t u+Ju/\|u\|^2\) where \(J\) rotates by \(+\pi/2\). Tracking the determinant parameter gives \(d^2u\,dt\). With \(\theta=\arg u,\ y_0=1/\|u\|^2\) this is \((1/2)d\theta\,dt\,dy_0/y_0^2\); standard modular reduction puts \(t+iy_0\) in the fundamental region of hyperbolic area \(\pi/3\), and the central matrix \(-I\) reduces angle length from \(2\pi\) to \(\pi\). Hence mass \(\pi^2/6\). No extra sign factor: the basis chart has a fixed positive first and second diagonal and one representative per lattice. Changing variables to \(r,s,z,a d\) yields normalized density
\[
 \frac{dr\,ds\,dz}{2\zeta(2)z(1-rs)^2}.
\]
The \(z\) integral is \(-\log(rs)\). For fixed \(r,s\), the allowed \((x,y)\) form the triangle with vertices \((0,0),(1,1)\), and \((r(1-s)/(1-rs),(1-s)/(1-rs))\). The probability under density 2 is \((1-r)(1-s)/(1-rs)\). Thus
\[
\mathbb P(\mathrm{ACM})=(2\zeta(2))^{-1}
  \int_0^1\int_0^1\frac{(1-r)(1-s)(-\log(rs))}{(1-rs)^3}\,dr\,ds.
\]
Expanding \((1-rs)^{-3}=\sum_{j\ge0}\binom{j+2}{2}(rs)^j\) by Tonelli, the \(j\)-th paired term equals \((j+1)^{-2}-(j+2)^{-2}\). The integral is one. For fixed weights expand \((1-rs)^{-2}\) over \(r\in[0,x/y],s\in[0,(1-y)/(1-x)]\); the integrated term is \(P^j[-\log P/j+2/j^2]\) for \(j\ge1\), giving the indicated dilogarithm.


## Two versus three generators

On a strict ACM chart for the finite integer lattice, restore integer units in \(a,b_0,c,d\). The three reductions by \(v_1,v_2,v_1+v_2\) become homogeneous binomials whose interior pure monomials are \(X_1^a,X_2^d,X_1^{a-c}X_2^{d-b_0}\). The other monomial in each binomial contains endpoint variables: the two strict decreases in the costs are positive multiples of the degree, exactly the two added endpoint powers. Every monomial reduces to one whose interior exponent is the unique same-residue point of \(D\); its two endpoint exponents are then fixed by its semigroup bidegree. Thus these three binomials generate the homogeneous toric ideal.

They are minimal. Every proper divisor of any of their three pure interior monomials has its interior vector in \(D\). This divisor is alone in its semigroup bidegree: any distinct monomial in that bidegree either has the same interior vector and same endpoint exponents (so was not distinct), or reduces from outside \(D\) using at least one reduction, thereby strictly increasing the endpoint exponents, impossible for a pure interior terminal monomial. Therefore such a divisor never occurs with nonzero coefficient in an ideal element. In particular no element of the homogeneous maximal ideal times the toric ideal can have a nonzero coefficient at any of the three pure interior monomials. The three binomials thus give independent classes in the ideal modulo that product. The strict chart is open and has full limiting probability among ACM inputs, as shown above. A non-ACM curve in this model needs more than three ideal generators, by [Li–Roberts, §2(4)](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf). This proves both generator-count limits.

## Interval model and finite checks

For a uniform four-set in \([Q]\), each normalized primitive pair of span \(b\) has \(\sum_{g\ge1:gb<Q}(Q-gb)\) lifts, independent of its two interiors. The probability \(b\) stays bounded is zero asymptotically (only finitely many primitive pairs, each with \(O(Q^2)\) lifts versus \(\binom Q4\)). Therefore the fixed-degree limit gives exactly the same interval limit by weighted averaging.

Run **node check-acm.cjs** to enumerate 11,299 primitive tuples through degree 44 and compare exact Apéry staircases with 4,006 strict-chart decisions, with no mismatches. The finite counts at these degrees are not asymptotic estimates; the proof uses fixed-denominator equidistribution. No outside refereeing or priority claim.
