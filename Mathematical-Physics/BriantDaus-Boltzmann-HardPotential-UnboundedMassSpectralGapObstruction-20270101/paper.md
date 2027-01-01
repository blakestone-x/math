# Hard-potential mass-range obstruction: supplement to the exact Maxwell sector theorem

Blake Stone — 1 January 2027

This short supplement is to be incorporated into the Maxwell companion after its independent audit. It does not modify the Maxwell formulas. It establishes a hard-potential mass-range necessity under a finite inverse moment, and a stronger one-sided heavy-mass obstruction without that moment. The compact-comparable-mass sufficiency is the already proved result in the Boltzmann companion [2]: https://github.com/blakestone-x/math/blob/2cc299a7f04573b5a7253f3fef2fb38e5a3fe8d5/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-ExactCollisionNetworkSpectralGapCriterion-20270101/paper.md.

## A. Hard-potential form and its domain at arbitrary masses

Use the species space, arbitrary positive finite masses, symmetric w with bounded total row degree \(d(s)\le D\), normalized Gaussian velocities and angular assumptions (1)–(4) of the Maxwell companion. For fixed \(0<\gamma\le1\), define the form of the actual hard-potential velocity linearization by inserting the physical relative-speed factor
\[
 \mu_{m,n}^{-\gamma/2}|W|^\gamma
 =|v-v_*|^\gamma
\tag{H1}
\]
in the Maxwell collision form (5). Denote the resulting nonnegative quadratic form by \(\mathcal D_\gamma\) and its associated gap modulo its actual nullspace by \(\lambda_\gamma\). We make no assumption here that \(\int m^{-\gamma/2}d\pi\) is finite. The maximal finite form is still densely defined and closed, as follows.

The collision measure in (H1) with weight w and the bounded angular profile, normalized Gaussian variables and spherical probability, is sigma-finite. Indeed the subsets on which both masses lie in \([1/M,M]\), for integer \(M\ge1\), exhaust the positive finite-mass pairs. On each subset the physical mass factor is bounded, the Gaussian relative-radius moment finite, and the weighted species pair mass at most \(D\). All four old and postcollision evaluation marginals on the species-velocity Hilbert space are absolutely continuous with respect to \(\pi\otimes G\). For the old coordinates this follows directly by Fubini: for fixed finite positive masses the weight is a finite-valued measurable density with respect to the normalized product of the Gaussian variables and angular measure; integrating such weighted measures preserves null sets in the old marginal. The postcollision marginals have the same property (indeed are equal to the corresponding old ones) by detailed balance at fixed Z and relative radius. This argument does not require the total collision measure or its marginal densities to have finite integrals globally. The difference operator into the collision \(L^2\) space is closed by the same subsequence proof as [2, §5]: if \(h_j\to h\) in the species-velocity \(L^2\) and their differences converge in the collision \(L^2\), take a subsequence with almost-everywhere convergence of the four evaluated functions by these marginal absolute continuities, and a further almost-everywhere convergent subsequence of the differences. The limits agree. Its squared norm form is closed.

For denseness, take a bounded measurable species coefficient f supported where \(m(s)\in[1/M,M]\), and a smooth compactly supported velocity function \(\phi\). For \(h_s(X)=f(s)\phi(X)\), use the normalized collision coordinates in (3)–(4):
\[
 |h_s(X')-h_s(X)|\le 2\|f\|_\infty\|\nabla\phi\|_\infty
 1_{\{m(s)\in[1/M,M]\}} b|W|,\qquad
 |h_t(Y')-h_t(Y)|\le C\,1_{\{m(t)\in[1/M,M]\}}a|W|.
\tag{H2}
\]
Here a,b are the scalar mass coefficients, not the angular profile. On the first term,
\[
 \mu_{m,n}^{-\gamma/2} b^2
 =m^{-\gamma/2}\left(\frac{n}{m+n}\right)^{1-\gamma/2}
 \le m^{-\gamma/2},
\tag{H3}
\]
and symmetrically the second is bounded by \(n^{-\gamma/2}\). Consequently the squared difference times (H1), integrated in normalized Gaussian and angular probability, is at most a constant times the two compact mass-band indicators (with factor \(M^{\gamma/2}\)), using the fixed Gaussian moment of \(|W|^{2+\gamma}\). Bounded total row degree gives finite full form. Finite linear combinations of these product tests are dense in \(\mathcal H\), by approximation of species \(L^2\) functions by bounded functions and restriction to increasing compact mass bands, and approximation of Gaussian velocity \(L^2\) by smooth compactly supported functions. Thus the form is densely defined, giving the canonical nonnegative self-adjoint operator by the closed-form representation theorem.

The actual hard-potential kernel is identical to the Maxwell kernel described in Theorem 1 of the companion, because the weight (H1) is strictly positive and finite almost everywhere in the underlying collision measure: \(W=0\) is Gaussian-null for each pair. A zero collision difference for one form is therefore a zero difference for the other; zero-form functions are automatically in each maximal finite form domain. In particular a pure degree-four radial normalized Gaussian Hermite mode on active species is orthogonal to the full hard kernel, even with arbitrary masses or disconnected components.

## B. Uniform radial fourth-order test

Define the nonzero radial fourth-degree Gaussian Hermite polynomial
\[
 H_4(X)=|X|^4-10|X|^2+15.
\tag{H4}
\]
It is orthogonal under G to constants and \(|X|^2\), since in dimension three \(E|X|^2=3,\ E|X|^4=15,\ E|X|^6=105\). By parity and rotational invariance it is orthogonal to the other lower-degree polynomials, so it is exactly in the radial fourth chaos. The collision preserves \(|X|^2+|Y|^2\), and the individual squared-radius transfers satisfy
\[
 |X'|^2-|X|^2=2ab Z\cdot(W'-W),\qquad
 |Y'|^2-|Y|^2=-2ab Z\cdot(W'-W)
\tag{H5}
\]
with \(W'=|W|\omega'\). Therefore
\[
 |H_4(X')-H_4(X)|
 \le C ab\,|Z|\,|W|(1+|Z|^2+|W|^2)
\tag{H6}
\]
uniformly in all mass ratios and collision directions. Indeed the difference of H4 is the squared-radius difference times \(|X'|^2+|X|^2-10\), whose absolute value is bounded by \(C(1+|Z|^2+|W|^2)\) using the orthogonal transformations and \(|W'|=|W|\). Use \(|W'-W|\le2|W|\) in (H5). The same bound holds for H4 of Y. For a test \(h_s(X)=F(s)H_4(X)\) supported on active species, combine (H6) for the two terms by the squared-sum bound and integrate with the hard factor and angular upper bound. The joint Z,W are independent standard Gaussians, so the required fixed polynomial moments including \(|W|^\gamma\) are finite independent of masses. This proves the uniform upper estimate
\[
 \mathcal D_\gamma(FH_4)
 \le C_{\gamma,B}\int_{S_+}\widehat d_\gamma(s)|F(s)|^2\,d\pi(s),
 \quad
 \widehat d_\gamma(s)=\int w(s,t)\delta(s,t)\mu_{m(s),m(t)}^{-\gamma/2}\,d\pi(t).
\tag{H7}
\]
The estimate is valid in extended form; if the right side is finite the test lies in the maximal finite form domain. Its unweighted squared residual norm is precisely \(\|H_4\|_0^2\|F\|_{L^2(\pi|_{S_+})}^2\) by the kernel result above. Thus localization of F on positive-measure sets of nearly minimal \(\widehat d_\gamma\) yields
\[
 \lambda_\gamma\le C'_{\gamma,B}\,
  \operatorname{ess\,inf}_{s\in S_+}\widehat d_\gamma(s).
\tag{H8}
\]
These tests have finite form because the effective degree is finite at almost every active species and is bounded on the chosen sets, as also follows from the next inequality.

To see the mass dependence, with \(r=m/n\) one has
\[
 \delta\mu_{m,n}^{-\gamma/2}
   = n^{-\gamma/2} r^{1-\gamma/2}(1+r)^{\gamma/2-2}.
\tag{H9}
\]
The function of r on the right (after \(n^{-\gamma/2}\)) is bounded on \((0,\infty)\) and tends to zero at both ends, since \(1-\gamma/2>0\) and its exponent at infinity is \(-1\). By symmetry it is also bounded above by \(C_\gamma m^{-\gamma/2}\), for arbitrary n. Consequently
\[
 \widehat d_\gamma(s)\le C_\gamma D\,m(s)^{-\gamma/2}.
\tag{H10}
\]
In particular if the essential mass upper bound on active species is infinite and \(\gamma>0\), the hard-potential velocity spectral gap is zero, without any mass moment assumption or upper bound on individual w beyond the row bound. This sharp obstruction covers a general collision network, not just complete pair interactions.

Finally suppose the individual strengths are uniformly bounded above \(w(s,t)\le w_+\), and
\[
 \int_S m(t)^{-\gamma/2}\,d\pi(t)<\infty .
\tag{H11}
\]
The dominating function in (H9) is then integrable in t. For each fixed partner mass n, its value tends to zero as \(m\downarrow0\) or \(m\to\infty\). Dominated convergence in t yields
\[
 \int_S \delta(m,m(t))\mu_{m,m(t)}^{-\gamma/2}\,d\pi(t)\to0
 \quad\text{at both mass extremes}.
\tag{H12}
\]
Since \(\widehat d_\gamma(s)\) is at most \(w_+\) times this expression at \(m=m(s)\), an essential lower mass bound zero on active species also forces zero hard velocity gap. In particular in the complete uniformly comparable pair-strength model \(0<w_-\le w\le w_+\), under the angular overlap assumption and finite inverse moment (H11), the hard-potential gap is positive **if and only if** the mass distribution lies in an essentially compact positive interval. Necessity is precisely (H8),(H12), and sufficiency is the proved weighted coercivity theorem of [2]. At \(\gamma=0\) the full exact Maxwell result already gives the same compact-range equivalence without any moment assumption.

We do not claim that essential lower mass bound zero must imply zero hard-potential gap when the negative moment (H11) is infinite: small partner masses can create very large physical collision rates, and (H12) then need not follow. We also do not claim an exact hard-potential finite-chaos reduction, since the relative-speed factor destroys exact Hermite invariance. The result is a rigorous obstruction and complete mass-range criterion in the specified inverse-moment complete-strength regime, not a theorem about the nonlinear or spatially inhomogeneous kinetic equation.
