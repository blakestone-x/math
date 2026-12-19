# Arithmetic generator means converge for every fixed number of marks at least five

December 19, 2026. Independently internally audited.

Fix any integer \(d\ge3\). For a uniformly sampled primitive increasing \(d\)-tuple of interior marks with true endpoints \(0,b\), let \(G_b\) be the minimum number of homogeneous binomial generators of the associated projective monomial curve. Let \(G\) be its [ordered-weight and Haar-lattice limit](../higher-mark-finite-haar-generator-mean-3880/theorem.md). Then
\[
 \mathbb E G_b\longrightarrow\mathbb E G<\infty
 \qquad(b\to\infty\text{ through all integers}).
\]
In fact, for each fixed \(d\) there exist \(\sigma_d,c_d>0\) such that
\[
 \sup_{1\le q\le1+\sigma_d}
    |\mathbb E G_b^q-\mathbb E G^q|
        =O_d(b^{-c_d}).
\]
These are dimension-dependent bounds, not uniform when the number of marks grows with \(b\). They do not locate the sharp arithmetic moment cutoff or establish convergence of second moments. The four-mark limiting mean is infinite in the earlier model and is outside this theorem.

The new input is the [simultaneous local cap induction](local-cap-induction.md), proved in every fixed dimension. Combined with the [many-width census](../nine-mark-unrestricted-mean-convergence-3979/many-width-and-local-caps.md), it resolves every endpoint region. The retained-window approximation is the previously proved [3889 theorem](../higher-mark-shrinking-endpoint-windows-3889/theorem.md) in every fixed dimension.

## Tall edges and their projected moments

Use one disjoint-support difference per spanning-tree component edge of a fiber, as in 3979. Signed differences determine the monomials because the supports are disjoint. The elementary alternating-sign rearrangement of any matched list of signed mark differences gives degree at most \(2b\): a proper zero block would supply a linker between the components, and the distinct partial sums before return to zero lie in an interval of \(2b\) integers. Thus a deterministic bound is \(G_b\le(4b+1)^d\).

Let \(X=b^{1/d}R\) be the maximum of \(b^{1/d}\) and the last minimum in the full index-\(b\) relation lattice, and \(U=b/X\ll b^{1-1/d}\). Fix endpoint strip of width \(b^{1-u}\) and separation \(\eta b\gg b^{1-u}\), treating marks farther from both ends as far. The focal and two-pivot clearance moves in 3979 depend only on fixed dimension: a single mark \(p\) has cap \(O(X b/\min(p,b-p))\); padding the midpoint except two opposing pivots separated by \(\Delta\) costs \(O(bX/\Delta)\). Hence an edge of height \(>C_dX/\eta\) has both fat pivots in the same near cluster, and the other coordinates outside that responsible cluster have cap \(O(X/\eta)\). This includes coordinates near the opposite endpoint, by the opposite fat pivot. Reflect so the responsible endpoint is zero.

If the largest pivot is the \(j\)-th mark in its cluster, let the positive pivot gap \(n\) be in \((N/2,N]\) and put \(\gamma_i=W_{\max(i,j)}/b\) for the surviving padded near slots \(i=2,\dots,m\), where the \(W_i\) are dyadic near widths and \(m\) is the cluster size. Then \(N\ll W_j\). Deleting the two pivot exponents projects injectively to the index-\(n\) relation lattice of dimension \(d\); index is exact by primitivity. The alternate last-minimum scale is \(X_\mathrm{alt}=n^{1/d}S\), \(S\ge1\), and midpoint rounding there gives height \(O((b/n)X_\mathrm{alt})\). The affine weight equation makes one true far endpoint a slab of width \(O(X_\mathrm{alt})\), with \(d-1\) other padded widths \(O(X/\gamma_i)\) and \(O(X/\eta)\). Voronoi thickening and division by covolume \(n\) give the count
\[
 O_d\!\left(\eta^{-d}(\prod\gamma_i)^{-1}(b/n)^{(d-1)/d}
                  (R^{d-1}S+S^d)\right).
\]
The dimension is that of the actual sample throughout, even when only a subset lies near an endpoint.

Fix \(n\). There are \(d-1\) varying physical coefficients in padded widths at least \(n\), and one fixed coefficient \(b\). With two internal pivots, the true endpoint pair \((-p,b-p)\) is changed by the bounded unimodular triangular operation to \((-p,b)\); the lower pivot mark replaces the projected zero slot at fixed gap, and the other shifted coefficients are a triangular image of the variables. If zero is a pivot this change is unnecessary. The joint residue density bound for the \(d-1\) varying coefficients modulo \(\ell\mid n\) is \(O_d(\ell^{-(d-1)})\), from enlarged interval cardinalities, without assuming independence of actual ordered differences. At exact order \(\ell\), the alternate common dual numerator bound is \(V\ll\ell/(n^{1/d}S)\). For \(\ell\nmid b\), only \(O(V)\) units can place the fixed \(b\) in range, giving \((\ell/n)S^{-d}\); for \(\ell\mid b\), at most \(\ell\) units give \(O(\ell n^{-(d-1)/d}S^{-(d-1)})\). A nonzero numerator forces \(S\ll\ell/n^{1/d}\), so the weighted \(S^d\) sum in the latter case costs \(O(\ell^2/n)\). Bounded shells \(S=O(1)\), including \(n=1\), contribute their ordinary fixed-gap sample mass without requiring a nonzero dual witness. Sum orders and use \(\sum_{N/2<n\le N}\gcd(n,b)^2/n\ll N\tau(b)\). This proves
\[
 \mathbb E[S^d;\text{gap bin}]\ll_\varepsilon b^\varepsilon(\prod\gamma_i)N/b .
\]

## Original ray counts and complete coverage

At original dual order \(\ell\mid b\) the padded numerator width is \(U'\ll U\ell/b\). Summing one marked gap over units and the remaining regular near coordinates in rank-two rectangles gives the standard base probability \(O_\varepsilon(b^\varepsilon R^{-d}(\prod\gamma_i)N/b)\). There are \(d-m\) far factors costing \(O(U)\) choices per unit before normalization; they are already included in the base. Bounded \(R\) shells may be included by ordinary padded sample mass. For a rank-one prefix of size \(k\ge2\), use the many-width bound of 3979 with \(k-1\) physical heights and one numerator factor. Its excess over the base count is bounded, up to divisor powers, by \(b^{k-2}/(U^{k-1}\gamma_k)\). Here \(j\le k\) by the nested equal padded widths up to \(j\), so \(\gamma_k=W_k/b\). A one-factor prefix was already summed without loss over units.

With ratio at most \(b^\xi\) the original \(d\)-moment on the bin is \(O_\varepsilon(b^{\xi+\varepsilon}(\prod\gamma_i)N/b)\). Hölder with the alternate moment and the slab count above leaves
\[
 O_\varepsilon\big(\eta^{-d}b^{(d-1)\xi/d+\varepsilon}(N/b)^{1/d}\big).
\]
In a bad mixed ray \(2\le k<d\), all first \(k\) actual marks lie on the common ray. The local endpoints are 0 and its largest mark. Apply the unrestricted \((k-1)\)-free cap, and solve its last difference congruence using the same bounded degree box and gcd factors as in 3979. The weighted ray cutoff gives normalized charge \(U W_k\min(U,W_k)^{k-1}/b^k\), up to divisor powers and far-cap losses \(\eta^{-d}\). Write \(v=\log_b U\), \(w=\log_b W_k\). The bad condition is \((k-1)v+w\le k-1-\xi\). Thus the exponent of the charge is at most \(v-1-\xi\le -1/d-\xi\). The new induction supplies the needed local caps for every \(k\). For the pure \(k=d\) ray use its \((d-1)\)-free cap. Its unconditional cost \(W_d U^d/b^d\ll W_d/b\) yields the strip gain. None of these estimates deletes a clustered mark and substitutes a theorem in a different dimension.

Short edges have height \(O(X/\eta)\) and count \(O(\eta^{-d}R^d)\) by full-lattice thickening. Enlarge the widths of one nonempty endpoint cluster to its widest width \(W_m\), taking one actual mark in place of a gap. If this rectangle has rank two, the regular factors give saving \((W_m/b)^m\); if one factor only, the unit sum gives that saving directly. Otherwise apply the mixed or pure ray bound with identical widths, using the same good/bad ratio and saving at least \(W_m/b\) in the regular part. Opposite-end marks are counted by the far boxes and the uniform short-height cap. Tall edges have exactly one responsible endpoint up to reflection, so these cases cover also strips at both ends.

The complement of the central shrinking window has a nonempty cluster at scale \(u_0\). Use \(d+1\) successive half-open power annuli for the distances to the nearer endpoint, with strictly decreasing fixed exponents \(u_i\), so one annulus is empty among \(d\) marks and the inner cluster remains nonempty. Choose \(\xi_i\ll u_i/d\), the next \(u_{i+1}\ll \xi_i/d\), and a common sufficiently small divisor slack. The factor \(\eta^{-d}\) and the fixed-dimension polylogarithmic sums are then absorbed into a fixed power saving in \(b\). This makes the discarded endpoint-strip mean \(O(b^{-c})\) for some \(c>0\). Apply 3889 on the retained strip to conclude the full means, and apply the moment transfer below.



## Quantitative moments slightly above one

For a sufficiently small fixed \(u_0>0\), the finite annular ladder above shows
\(\mathbb E[G_b;\mathrm{outside}\ K_{b^{-u_0}}^{\rm end}]=O_d(b^{-c})\) for some \(c>0\). Each successive annulus exponent is taken sufficiently smaller than the ratio cutoff and the previous strip exponent, and the final finitely many logarithmic losses are absorbed by reducing the power saving. Therefore the discarded part of the \(q\)-moment is \(O_d(b^{-c+d(q-1)})\) by the deterministic degree and difference bound.

Let \(\theta>0\) be the adaptive moving-window total variation exponent from 3889, with discrepancy \(O_d(b^{-\theta}\log(2b))\); let \(\alpha=1/(100d)\) be its survival-tail excess on retained windows. Fix \(\kappa=\theta/2\) and make \(u_0\) smaller if necessary so that \(u_0(d+2)\le\kappa\alpha/4\). Choose \(0<\sigma_d<\min(c/(2d),\alpha/2,1/4)\). The joint Haar law has finite moment \(p=1+2\sigma_d<1+1/(3d)\) by [3880](../higher-mark-finite-haar-generator-mean-3880/theorem.md).

Cap both retained counts at \(M=b^\kappa\). Layer cake with the uniform event discrepancy bounds the difference of capped \(q\)-moments by \(O_d(b^{\kappa q-\theta}\log(2b))\). The retained arithmetic raw-minus-capped tail is at most
\[
 q\int_M^\infty x^{q-1}\Pr(G_b>x,\mathrm{retained})\,dx
 \ll_d b^{u_0(d+2)+\kappa(q-1-\alpha)}.
\]
The Haar tail costs \(O_d(M^{q-p})\). Its removed endpoint strip has weight probability \(O_d(b^{-u_0})\), so Hölder costs \(O_d(b^{-u_0(1-q/p)})\) there. All these exponents, together with the discarded arithmetic exponent, are bounded above by fixed negative numbers uniformly for \(q\in[1,1+\sigma_d]\). Reducing the smallest saving to absorb the logarithm proves the polynomial rate.

This transfer extends the finite-dimensional endpoint and moment arguments of [3977](../eight-mark-unrestricted-mean-convergence-3977/theorem.md), [3979](../nine-mark-unrestricted-mean-convergence-3979/theorem.md), and [3980](../ten-eleven-mark-arithmetic-mean-and-positive-moments-3980/theorem.md). Independent internal audits reconstructed the cap induction including the nested potential, the dimension-independent endpoint coverage, and the moment transfer. No external peer review or priority claim.
