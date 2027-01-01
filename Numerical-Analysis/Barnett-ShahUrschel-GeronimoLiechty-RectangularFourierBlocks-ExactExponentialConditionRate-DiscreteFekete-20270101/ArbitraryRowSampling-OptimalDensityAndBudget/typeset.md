# Exact exponential conditioning of Fourier matrices with arbitrary asymptotic row sampling densities

Blake Stone — January 1, 2027

## Abstract

For a Fourier matrix with a contiguous block of columns of positive limiting width fraction \(\beta\), sample arbitrary distinct rows, not necessarily adjacent or distributed periodically. Suppose only that their normalized empirical measure on the circle has a weak limit \(\sigma\) of mass greater than \(\beta\). We show that the exact exponential condition-number rate exists and is determined solely by this macroscopic sampling density. It equals the oscillation at a specified equilibrium level of the logarithmic potential of the mass-\(\beta\) energy maximizer dominated by \(\sigma\). The result holds even when the support of \(\sigma\) is disconnected, has arbitrarily many components, or when the individual sampling sets have rare outliers or holes. In particular the rate vanishes exactly when the limiting row density dominates the uniform density of total mass \(\beta\). For arbitrary microscopic thinning with constant macroscopic fraction \(\gamma\) on an arc of fractional length \(\alpha\), the rate is explicitly
\[
 \gamma\int_0^{\beta/\gamma}
       \operatorname{artanh}\!\left(
        \frac{\cos(\pi\alpha/2)}{\cos(\pi u/2)}\right)\,du,
 \qquad 0<\beta<\gamma\alpha .
\]
The proof extends our contiguous-block theorem via discrete Fekete interpolation, and establishes two further facts specific to the logarithmic kernel on a circle: the constrained maximizer has the full support of the cap measure, and any global potential maximum above its equilibrium level must be visible to the limiting missing-row measure. This removes any assumption of a connected sample domain or of a separate Hausdorff limit of holes.

## 1. Statement and exact scope

Let \(\mathbb T=\{e^{i\theta}\}\), with normalized Haar measure \(h(d\theta)=d\theta/(2\pi)\). For each \(N\), choose an arbitrary row subset \(A_N\) of the \(N\)-th roots of unity \(G_N\). We also permit rotating the whole grid by a common angle, since that amounts to column phases. Let
\[
 V_N=(z^j)_{z\in A_N,\ 0\le j<n_N}
\]
be the unnormalized contiguous-column Fourier submatrix; arbitrary cyclic shifts of the column interval again only insert unit row phases. Assume
\[
 \sigma_N=N^{-1}\sum_{z\in A_N}\delta_z\ \Longrightarrow\ \sigma,\qquad
 n_N/N\to\beta,\qquad
                     0<\beta<\sigma(\mathbb T)=\alpha_0\le 1 .       \tag{1}
\]
The total mass is written \(\alpha_0\) to distinguish it from the geometric arc length used later. The limit is finite and \(0\le\sigma\le h\). The latter follows from the corresponding weak convergence of the full grid measures and the inequality of measures at each finite \(N\). Thus no additional regularity of the row density is assumed. In particular an arbitrary measurable density between 0 and 1 with respect to \(h\) is permitted.

For such a cap measure, let \(\mu=\mu_{\sigma,\beta}\) be the unique maximizer
\[
 I(\mu)=\iint\log|z-w|\,d\mu(z)\,d\mu(w)
     \quad\text{over}\quad 0\le\mu\le\sigma,\quad \mu(\mathbb T)=\beta .
                                                                    \tag{2}
\]
The logarithmic potential convention is
\[
 U(z)=\int\log|z-w|\,d\mu(w),\qquad z\in\mathbb T.
\]
We justify existence and uniqueness below and prove it has a common equilibrium level
\[
 \ell=\min_{\operatorname{supp}\mu}U
              =\max_{\operatorname{supp}(\sigma-\mu)}U.            \tag{3}
\]

**Theorem 1 (arbitrary row sampling).** Under (1),
\[
               \lim_{N\to\infty} N^{-1}\log\kappa_2(V_N)
                         =\max_{z\in\mathbb T}U(z)-\ell.             \tag{4}
\]
The same rate is the limit of \(-N^{-1}\log\sigma_{\min}(N^{-1/2}V_N)\). Its value is nonnegative, and equals zero if and only if
\[
                              \sigma\ge\beta h.                     \tag{5}
\]
Furthermore the right-hand side of (4) is nonincreasing under increasing the cap measure \(\sigma\) in the sense of measures (at fixed \(\beta\)). The condition number is well-defined for all sufficiently large \(N\), since there are more rows than columns and the nodes give a full-column-rank Vandermonde matrix.

In (4) the maximum is over the whole circle, not merely the support of \(\sigma\). No separate assumption on the Hausdorff limit of the missing rows is imposed. Equation (5) concerns the exponential scale only; it does not claim bounded condition numbers in the zero-rate case.

**Theorem 2 (uniform macroscopic thinning).** If
\[
  \sigma(d\theta)=\gamma\mathbf 1_{[-\pi a,\pi a]}(\theta)
                                      \frac{d\theta}{2\pi},
 \qquad 0<a<1,\quad 0<\gamma\le1,\quad 0<\beta<\gamma a,
\]
then
\[
   \lim_{N\to\infty} N^{-1}\log\kappa_2(V_N)
          =\gamma\,{\cal L}(a,\beta/\gamma)
          =\gamma\int_0^{\beta/\gamma}
            \operatorname{artanh}\!\left(
              \frac{\cos(\pi a/2)}{\cos(\pi u/2)}\right)\,du.       \tag{6}
\]
Here \({\cal L}\) is the exact contiguous-block rate in [P]. The finite rows need not be inside the stated arc or have a thinning pattern with uniformly bounded gaps; only the weak limit in (1) is assumed. The theorem includes the extreme case of arbitrary sublinear modifications to a uniformly thinned arc.

The square Vandermonde logarithmic-potential framework of Shah–Urschel [SU], their explicit nonsquare open discussion, and Geronimo–Liechty's [GL] constrained discrete orthogonal polynomial equilibrium (including their Section 1.3 variable-density constraint discussion) are closely related prior work. We also rely on the exact finite-cardinal and uniform logarithmic cutoff argument of [P]. The additional conclusions here are the full sample-density-only rate for arbitrary row subsets with more rows than columns, its zero-exponent classification, and the explicit all-uniform-thinning specialization.

## 2. Fekete reduction and arbitrary cap recovery

At each \(N\) choose \(n_N\) distinct nodes \(S_N\subset A_N\) maximizing the modulus of the Vandermonde determinant, and set \(\mu_N=N^{-1}\sum_{z\in S_N}\delta_z\). Exactly as in [P, Section 2], each corresponding cardinal polynomial
\[
 L_{N,i}(z)=\prod_{w\in S_N,\ w\ne z_i}\frac{z-w}{z_i-w},
                          \qquad z_i\in S_N
\]
has norm one in the maximum norm on the full sampled set \(A_N\), by a determinant replacement. Interpolation at \(S_N\), and Parseval on the full grid \(G_N\), give
\[
 \log\kappa_2(V_N)
  =\log\max_{z_i\in S_N,\ z\in G_N}|L_{N,i}(z)|+O(\log N).          \tag{7}
\]
The normalized largest singular value lies between \(\sqrt{|A_N|/N}\) and one. These facts use only the fact that the rows are distinct points from the same Fourier grid, not that they form an arc. No exponentially large sum over square subsets is needed.

Write
\[
 U_N^*(z)=N^{-1}\sum_{w\in S_N,\ w\ne z}\log|z-w|,
                           \qquad z\in G_N.
\]
The uniform separation estimates of [P, Section 3.1] depend only on the full grid: the \(k\)-th neighbor on either side has chord distance at least \(4k/N\) for \(1\le k\le N/2\). In particular for any grid subset and center the absolute log singularity truncated to chord radius \(\delta\in(0,1/2)\), with the coincident point omitted, has normalized sum at most
\[
             C\delta(1+|\log\delta|)+C\log(N+1)/N.
\]
The same bound without the last term holds for integrals against any measure dominated by \(h\). With a clipped continuous kernel, weak convergence of measures gives uniform convergence of the clipped potentials on the whole circle (finite-net uniform continuity). Remove the clipping using this bound, including the omitted diagonal \(O(H/N)\) for cutoff level \(H\). Therefore whenever \(\mu_N\to\mu\) weakly along a subsequence,
\[
 \sup_{z\in G_N}|U_N^*(z)-U(z)|\to0,\qquad
 N^{-2}\sum_{\substack{z,w\in S_N\\z\ne w}}\log|z-w|\to I(\mu).
                                                                    \tag{8}
\]
These statements hold for arbitrary grid subsets; the second follows from the same bound summed over the selected centers and divided by \(N\). They also show that \(U\) is continuous on the circle.

The weak limit of any selected subsequence satisfies \(0\le\mu\le\sigma\) and has mass \(\beta\). To prove it maximizes (2) we need to approximate any feasible target \(\nu\) by actual subsets of these arbitrary available rows.

**Lemma 1 (recovery with a variable row density).** For any measure \(0\le\nu\le\sigma\) with mass \(\beta\), there exist \(n_N\)-point subsets \(T_N\subset A_N\) such that \(N^{-1}\sum_{z\in T_N}\delta_z\to\nu\) weakly.

*Proof.* For a fixed integer \(r\), partition the circle into \(r\) half-open arcs of equal lengths. Boundary points have zero mass under \(\sigma,\nu\), since both are dominated by \(h\). Thus if \(a_{N,j}\) is the number of available nodes in the \(j\)-th arc \(I_j\), then \(a_{N,j}/N\to\sigma(I_j)\). Select exactly
\[
               \min\{a_{N,j},\lfloor N\nu(I_j)\rfloor\}
\]
arbitrary available nodes there. This is feasible and its normalized count tends to \(\nu(I_j)\), because \(\nu(I_j)\le\sigma(I_j)\). For every fixed \(r\) the sum of all \(r\) absolute normalized count errors tends to zero. Choose a deterministic diagonal sequence \(r=r(N)\to\infty\) slowly enough that this sum is at most \(1/r(N)\) for all large \(N\); this is possible by first choosing a threshold \(N_r\) for each fixed \(r\), then taking increasing thresholds. The diameter of every cell tends to zero. For any continuous test function, the discrepancy between its empirical integral and \(\nu\)'s integral is bounded by its modulus of continuity at that diameter times a constant, plus its supremum times the count-error sum. This proves weak convergence and total count \(\beta N+o(N)\). Add or remove \(o(N)\) available points to reach precisely \(n_N\) points, using \(\sigma(\mathbb T)>\beta>0\) for the room to add or remove. The normalized measure changes by \(o(1)\) in total variation. \(\square\)

These recovery subsets obey the same separation bound (8). Comparing their off-diagonal energies with the maximum determinant energy, passing to the limit, proves every subsequential limit of \(\mu_N\) maximizes (2). There is a unique maximizer, by strict concavity: for any finite signed difference \(\eta\) of equal-mass feasible measures, the bounded Haar densities permit the convergent Fourier identity
\[
 I(\eta)=-\sum_{k=1}^\infty \frac{|\int e^{ik\theta}d\eta|^2}{k}\le0,
\]
with equality only for \(\eta=0\). The proof is the \(L^2\) logarithmic Fourier expansion or the corresponding Abel regularization as in [P, Section 3.3]. Existence follows from a subsequential weak limit. Thus every selected Fekete sequence has \(\mu_N\to\mu_{\sigma,\beta}\) and (8) holds for the full sequence.

## 3. The full-support property and the exact equilibrium level

We prove the following structural facts rather than imposing a connectedness assumption on the sample measure.

**Lemma 2.** Let \(\mu\) be the constrained maximizer in (2) with \(0<\beta<\sigma(\mathbb T)\). Then
\[
 \operatorname{supp}\mu=\operatorname{supp}\sigma,\qquad
 \min_{\operatorname{supp}\mu}U
                  =\max_{\operatorname{supp}(\sigma-\mu)}U.
                                                                    \tag{9}
\]

*Proof.* Define the unselected available measure \(\sigma_N-\mu_N\), which converges weakly to \(\sigma-\mu\), a positive measure of positive mass. Let \(z\in\operatorname{supp}\mu\) and \(w\in\operatorname{supp}(\sigma-\mu)\). By weak convergence and the definition of support, choose sequences \(z_N\in S_N\), \(w_N\in A_N\setminus S_N\) tending respectively to \(z,w\): use balls of successively shrinking radii, each having positive limiting mass. These sequences always consist of distinct points at each \(N\). The replacement bound \(|L_{N,i}(w_N)|\le1\) at \(z_i=z_N\) yields
\[
 U_N^*(z_N)\ge U_N^*(w_N)-N^{-1}\log|w_N-z_N|.
\]
The last log term is uniformly \(O(\log N/N)\) by lattice separation. Continuity and (8) imply \(U(z)\ge U(w)\). In particular, writing
\[
       I_-= \min_{\operatorname{supp}\mu} U,\qquad
       I_+= \max_{\operatorname{supp}(\sigma-\mu)} U,
\]
we have \(I_-\ge I_+\). This comparison can also be derived variationally by shifting a small amount of mass from selected to nonsaturated regions, but the discrete proof is sufficient and avoids any regularity hypotheses.

Suppose there were a point of \(\operatorname{supp}\sigma\) outside \(\operatorname{supp}\mu\). It would lie in an open connected component \(J\) of the complement of \(\operatorname{supp}\mu\) on the circle. Since \(\beta>0\) and \(\mu\) has bounded density, its support is nonempty with more than one point. Thus \(J\) can be expressed as an open angle interval of length strictly smaller than \(2\pi\), with both endpoints in \(\operatorname{supp}\mu\). On \(J\) there is no selected mass, and the log chord kernel has second derivative
\(-\frac14\csc^2((\theta-\phi)/2)\) in the first angle, for all mass points. Differentiation under the integral is justified on any compact subinterval of \(J\). It gives \(U''(\theta)<0\) throughout \(J\) because the total selected mass is positive. By continuity at the endpoints, strict concavity implies \(U(\theta)>I_-\) at *every* interior point of \(J\): both endpoint values are at least \(I_-\), and the graph lies strictly above their chord. On the other hand, every point of \(\operatorname{supp}\sigma\) in \(J\) belongs to the support of \(\sigma-\mu\) there (the measures agree locally), hence has \(U\le I_+\le I_-\). Contradiction. Thus \(\operatorname{supp}\sigma\subset\operatorname{supp}\mu\), and the reverse inclusion follows from \(\mu\le\sigma\).

The support of the nonzero measure \(\sigma-\mu\) is now a nonempty subset of \(\operatorname{supp}\mu\). At any point in this support, \(U\ge I_-\) and \(U\le I_+\le I_-\). Hence \(I_+=I_-\), giving (9), even for disconnected or highly irregular support. \(\square\)

Consequently (3) defines a common level \(\ell\) and every available-but-unselected limiting support point has potential exactly \(\ell\). Let \(d_N=\min_{z_i\in S_N}U_N^*(z_i)\). By selecting points near a minimizer in \(\operatorname{supp}\mu\) and using (8), \(\limsup d_N\le\ell\). By selecting unselected available nodes near any point of \(\operatorname{supp}(\sigma-\mu)\), the same uniform determinant comparison gives \(d_N\ge U_N^*(w_N)-O(\log N/N)\to\ell\) along the lower bound. Thus
\[
                                d_N\to\ell.                  \tag{10}
\]

This full-support conclusion is special to the strictly concave log chord potential on a missing angular interval. It does not require the support of \(\sigma\) itself to contain any interval.

## 4. The missing-row maximum and the density-only theorem

For \(z\in G_N\setminus A_N\) (a missing row), \(z\notin S_N\). Uniformly in the selected index and this grid point,
\[
 N^{-1}\log |L_{N,i}(z)|=U_N^*(z)-U_N^*(z_i)
                                      -N^{-1}\log|z-z_i|,
\]
with the last term \(O(\log N/N)\). On the available rows the largest cardinal norm is exactly one. Therefore (7), (8), and (10) already give the asymptotic identity
\[
 N^{-1}\log\kappa_2(V_N)
     =\max\{0,\ \max_{z\in G_N\setminus A_N}U(z)-\ell\}+o(1), \tag{11}
\]
with the missing-row term omitted when the set is empty. It would appear that an additional geometric assumption on the limit of the missing sets is needed. The following second support argument shows that it is not.

**Lemma 3 (visibility of a strict potential maximum).** If \(\max_{\mathbb T}U>\ell\), every global maximizer belongs to \(\operatorname{supp}(h-\sigma)\).

*Proof.* Let \(z_*\) be such a maximizer, and suppose it were outside the support of \(h-\sigma\). Then on some open angular interval around \(z_*\), the measures \(\sigma\) and \(h\) agree (since \(0\le\sigma\le h\)). Shrink the interval so that \(U>\ell\) everywhere there, by continuity. By the comparison in Lemma 2, the support of \(\sigma-\mu\) lies in the level set \(U=\ell\). Thus \(\sigma-\mu\) vanishes on this shrunken interval; consequently \(\mu=\sigma=h\) there. The full-circle Haar logarithmic potential is identically zero, by its zero mean logarithmic kernel or direct rotation invariance and \(\int_0^\pi\log(2\sin\theta)d\theta=0\). Hence
\[
                              U_\mu=-U_{h-\mu}.
\]
The measure \(h-\mu\) is nonnegative, has positive mass \(1-\beta\), and vanishes on the interval because \(\mu=h\) there. Its potential is strictly concave on that interval by the same negative second-derivative formula as in Lemma 2. Therefore \(U_\mu\) is strictly convex there. It cannot attain a maximum at its interior point \(z_*\). Contradiction. \(\square\)

The missing-row normalized empirical measures are the full grid measures minus \(\sigma_N\), so converge weakly to \(h-\sigma\). If the global maximum of \(U\) is strictly above \(\ell\), Lemma 3 shows there are missing points tending to a global maximizer, by the same positive support-mass argument as before. In that case the maximum in (11) converges to the global maximum of \(U\) (its upper bound is automatic). If the global maximum equals \(\ell\), the right side of (11) is \(o(1)\) irrespective of the missing sets, even if they are empty. The global maximum cannot be below \(\ell\) since \(\ell\) is a value of \(U\). Thus (11) proves (4) in all cases, including when \(\alpha_0=1\), and the normalized smallest singular value assertion follows from the largest singular value bounds following (7).

To see the exact zero-rate criterion, first if \(\sigma\ge\beta h\), the constant-density measure \(\beta h\) is feasible in (2), has energy zero, and is uniquely maximizing: every other measure of mass \(\beta\) is \(\beta h+\eta\) with \(\eta\) a nonzero signed zero-mass measure, so \(I(\beta h+\eta)=I(\eta)<0\) by the Fourier identity. Its potential is identically zero, giving \(\ell=0\) and the rate zero.

Conversely, if the rate is zero, then \(\max U=\ell\), while \(U\ge\ell\) on \(\operatorname{supp}\mu\). Therefore \(U=\ell\) on \(\operatorname{supp}\mu\) and \(I(\mu)=\beta\ell\). Integration of the potential against \(h\) has value zero by the Haar potential identity and Fubini (uniform log integrability for the bounded densities), hence \(0\le\ell\) since \(U\le\ell\) on the circle. But \(I(\mu)\le0\) by its decomposition \(\mu=\beta h+\eta\), with equality exactly for uniform \(\mu\). Thus \(\ell=0\), \(I(\mu)=0\), and \(\mu=\beta h\). Since \(\mu\le\sigma\), (5) follows. This also proves that any macroscopic density deficit below the column fraction on a positive-measure set causes strictly exponential ill-conditioning, despite arbitrary microscopic distribution.

Finally the monotonicity under increasing cap follows constructively. If \(\sigma_1\le\sigma_2\le h\), with both masses greater than \(\beta\), choose actual grid samples converging to \(\sigma_2\) by the same fixed-partition diagonal rounding construction as Lemma 1 applied to the full grid and desired mass \(\sigma_2(\mathbb T)\). From those samples choose subsets converging to \(\sigma_1\), by the same cell count argument (if the total masses are equal, the measures agree and nothing is required). For both use the same column counts \(n_N\). Adding rows cannot decrease the smallest singular value, because every vector's output squared norm increases. The normalized largest singular values have logarithms \(o(N)\). Apply (4) to the two nested arrays to obtain monotonicity for the limiting function, independent of the specific approximating samples. This proves every assertion of Theorem 1.

## 5. Explicit uniform macroscopic thinning

Suppose \(\sigma=\gamma h|_{[-\pi a,\pi a]}\) as in Theorem 2. Rescaling the feasible measures in (2) by \(1/\gamma\) transforms this problem exactly into the full arc cap problem of mass \(v=\beta/\gamma<a\); its energy is multiplied by \(\gamma^2\). Thus the unique maximizing measure is \(\gamma\mu_{a,v}\) of [P] and its potential and common level are multiplied by \(\gamma\). To apply (4) we need that the maximum of the full arc equilibrium potential is at the antipode of the arc center, not just the maximum over the complementary arc. We prove this additional fact explicitly from the density [GL] rather than assume it.

Fix \(a\in(0,1)\), put \(A=\sin(\pi a/2)\), and for \(0<u<a\) set
\[
 B(u)^2=A^2-(1-A^2)\tan^2(\pi u/2).
\]
The density derivative in [P, equations (9)–(15)], derived directly from Geronimo–Liechty's explicit constrained density, is
\[
  \frac{d}{du}\mu_{a,u}(d\theta)
      =d\eta_u(\theta)
      =\frac{\cos(\theta/2)\mathbf1_{|\sin(\theta/2)|<B(u)}}
             {2\pi\sqrt{B(u)^2-\sin^2(\theta/2)}}\,d\theta .        \tag{12}
\]
In particular \(\mu_{a,v}=\int_0^v\eta_u\,du\) as a measure, since the density starts at zero and increases according to (12) before saturating, then remains constant. This equality follows pointwise almost everywhere by the integrable derivative calculation in [P], and integration/Tonelli gives the measure identity. Each \(\eta_u\) is a symmetric probability measure, with its mass integral verified by \(s=\sin(\theta/2)\), then \(s=B\sin t\). In that substitution its pushforward under \(x=\cos\theta=1-2s^2\) is the ordinary arcsine distribution on \([1-2B^2,1]\).

The elementary identity
\[
 |e^{i\phi}-e^{i\theta}|\ |e^{i\phi}-e^{-i\theta}|
                          = 2|\cos\phi-\cos\theta|
\]
implies that the potential of the symmetric \(\eta_u\) at \(e^{i\phi}\) is one half of \(\log2\) plus one half of the real-line logarithmic potential of this arcsine distribution evaluated at \(x=\cos\phi\). The real-line arcsine logarithmic potential is constant on its supporting interval and increases strictly as the evaluation point moves outward on either side. To verify this standard fact directly, shift and rescale to \([-1,1]\) and write \(x=\cos t\) in the interval. The average of \(\log|x-\cos s|\) for \(0\le s\le\pi\) is \(-\log2\) there, by the chord-product identity and the constant Haar logarithmic potential. For \(x<-1\) the derivative of this log integral is \(\int (x-y)^{-1}d\eta(y)<0\), and for \(x>1\) it is positive; continuity at the endpoints follows by the explicit arcsine integral or by the integrable logarithmic singularity after \(y=\cos s\). The affine rescaling only adds a constant. In our case \(x=\cos\phi\) decreases from 1 to \(-1\) for \(0\le\phi\le\pi\); hence the potential of every \(\eta_u\) is nondecreasing in \(\phi\) and is maximal at \(\pi\).

Integrating (12) shows that the same is true for the potential of \(\mu_{a,v}\). The interchange of integration is legitimate even for the logarithmic kernel: the integral of its absolute value against \(\int_0^v\eta_u\,du=\mu_{a,v}\) is finite because the latter has bounded density; apply Tonelli to the absolute integrand. Thus its maximum is at \(\pi\). The common equilibrium level is its potential at zero by the nonempty central band in [GL]. Consequently the difference in (4) is \(\gamma[U_{\mu_{a,v}}(\pi)-U_{\mu_{a,v}}(0)]\), namely \(\gamma{\cal L}(a,v)\) by [P]. The explicit integral (6) follows.

An illustrative special case is \(\gamma=1\) with any \(o(N)\) row deletions, insertions or boundary perturbations from a contiguous arc; the exact exponent is unchanged. More generally whenever two sequences of available rows have normalized empirical measures with the same weak limit, the theorem gives the same exponent, with no constraint on the maximum size of a microscopic sampling gap. The zero criterion (5) also shows that a uniform macroscopic row density on the *entire* circle of any fraction \(\gamma>\beta\) gives rate zero even if the samples contain holes of growing size but vanishing total fractional mass. We emphasize this does not give a uniform bound on the condition number itself or on a finite-\(N\) prefactor.

## 6. Optimal row design within a fixed allowed arc at any row budget

There is a useful complementary formulation of the preceding results. Fix a sampling arc of fractional length \(a\in(0,1)\) and column width \(\beta<a\). Let the available row set be the full contiguous arc grid from [P], with size \(aN+o(N)\). For row budgets \(m_N\) satisfying \(n_N\le m_N\le\) the available size and \(m_N/N\to\alpha_0\in[\beta,a]\), optimize conditioning over all \(m_N\)-element subsets of those available rows.

**Corollary 3.** The optimal exponential condition-number rate over these subsets is exactly \({\cal L}(a,\beta)\), independent of the prescribed larger row budget \(\alpha_0\). In fact for \(\beta<\alpha_0\le a\) an explicit sufficient sampling density attaining the optimum is
\[
 \sigma_{\rm opt}=\mu_{a,\beta}
             +\frac{\alpha_0-\beta}{a-\beta}
                      \left(h|_{[-\pi a,\pi a]}-\mu_{a,\beta}\right).       \tag{13}
\]
Here the explicit density of \(\mu_{a,\beta}\) was given in [P, (9)–(10)] from [GL]. Thus even sparse row budgets achieve the full-arc exponent when the rows are distributed appropriately, unlike uniform thinning in general.

First the full row matrix has no smaller smallest singular value than any of its row submatrices. In unitary normalization their largest singular values are bounded above by one and below by \(\sqrt{m_N/N}\), uniformly positive for our budgets for large \(N\). So the exponential condition rate of any candidate submatrix is no smaller than that of the full arc, namely \({\cal L}(a,\beta)\) by [P]. This lower bound also applies to the best subset at each \(N\), not just fixed weakly convergent sample sequences.

For \(\alpha_0>\beta\), the density in (13) has mass \(\alpha_0\) and lies between \(\mu_{a,\beta}\) and the full arc cap. It is feasible as a sampling limit by the explicit cumulative rounding procedure of [P, Section 3.2] (or the variable-density cell recovery of Lemma 1 with the full arc measure and target (13), followed by \(o(N)\) adjustments to the exact prescribed count). Its constrained mass-\(\beta\) energy maximizer is exactly \(\mu_{a,\beta}\): this measure is feasible and already uniquely maximizes energy under the larger full arc constraint. By Theorem 1 its exact condition exponent is the oscillation of that same potential minus the same common level. Section 5 shows the maximum is at the antipode; the common level is its central-band value, so the rate is \({\cal L}(a,\beta)\). The argument includes the fully sampled limit \(\alpha_0=a\).

At the boundary budget \(\alpha_0=\beta\), there is also a simple constructive existence proof even though Theorem 1 requires strictly more rows than columns in the limit. For each \(N\), choose a determinant-maximizing square \(n_N\)-row Fekete subset of the full allowed arc, and add any \(m_N-n_N\) available rows. The square Fekete submatrix has condition exponent equal to that of the full row matrix: by cardinal interpolation, the squared-subset and full-row maximum-norm amplification factors are each between the same \(D_N\) and \(n_N D_N\) used in [P, (5)], and Parseval adds only polynomial factors. Adding rows cannot worsen this exponent because of singular-value monotonicity and the uniform largest singular value bounds. The previous full-arc lower bound proves matching equality, including the exactly square case. Alternatively one can implement the endpoint using deterministic cumulative rounding for the density \(\mu_{a,\beta}\) itself. The resulting square sample sets converge weakly to that measure and remain within the allowed arc. The uniform lattice potential estimate (8) applies; potential minimum on the allowed arc is the central band value by the full-cap formula [GL, (2.13)] and the positive central-band density. Thus the selected-node minimum converges to this level, while the unselected antipodal grid point gives the global maximum, as established for the potential in Section 5. The same cardinal estimates for this square sample set then yield the identical exponent. Add the \(o(N)\) extra rows if necessary. This gives an explicit macroscopic optimal sampling design even at the smallest admissible budget.

The corollary is about the exponential order of exact conditioning and gives sufficient optimal densities; we do not assert that every optimal density has form (13), nor that the finite minimizer itself is a Fekete set or that the rounding scheme minimizes a finite-size prefactor.

## 7. Sources and limits

[P] Blake Stone, *Exact exponential condition-number rate of every rectangular contiguous Fourier block*, January 1, 2027. Companion paper: determinant-maximizing cardinal interpolation, separated logarithmic cutoff, Geronimo–Liechty density, and exact explicit rectangular rate. Immutable reference: https://github.com/blakestone-x/math/blob/474decd4bac4ca89fde35f333cb35a03b3e5b864/Numerical-Analysis/Barnett-ShahUrschel-GeronimoLiechty-RectangularFourierBlocks-ExactExponentialConditionRate-DiscreteFekete-20270101/paper.md . Sections 2–5 and equations (9)–(16) supply the previously proved uniform-grid tools and the explicit density derivative used here.

[B] A. H. Barnett, *How exponentially ill-conditioned are contiguous submatrices of the Fourier matrix?*, SIAM Review 64 (2022), 105–131; arXiv:2004.09643v3, https://arxiv.org/abs/2004.09643 . Section 5.3 asks for the universal contiguous shape rate and diagonal spike; arbitrary row patterns were not given an exact rate there.

[SU] R. Shah and J. Urschel, *On the exponential rate of the condition number of Fourier submatrices and Vandermonde matrices*, arXiv:2604.15135v3, https://arxiv.org/html/2604.15135v3 . Theorem 1.5 gives the square Vandermonde-like potential framework, while their Remark 1.4 explicitly discusses the remaining nonsquare regime. Their Section 2 cardinal interpolation estimates and square theorem are prior. We do not claim the general square potential characterization or classical cardinal interpolation as new.

[GL] J. S. Geronimo and K. Liechty, *The Fourier extension method and discrete orthogonal polynomials on an arc of the circle*, Advances in Mathematics 365 (2020) 107064, arXiv:1901.03453v2, https://arxiv.org/pdf/1901.03453v2 . Proposition 2.1 gives the explicit cap density used in [P]; their Section 1.3 discusses variable cap densities for nonequispaced Fourier extension nodes and the same constrained equilibrium principle. This is a close prior and is fully credited. Here we determine the rectangular matrix condition-number rate for arbitrary weak limits of actual subsets of Fourier-grid rows, using constrained energy recovery, full-support and missing-row maximum arguments. We make no first assertion about the use of constrained equilibrium measures for discrete orthogonal polynomials.

Targeted current primary searches for arbitrary deterministic Fourier-row sampling, rectangular constrained logarithmic-potential conditioning and variable cap densities recovered [SU], [GL], clustered Vandermonde work and computational Fourier extension, but no matching general result with arbitrary weak sample-density limits and criterion (5). Raw WRS and AIRR exact source/name/Fekete queries were zero in the preceding parent paper; own exact IDs likewise zero. We do not claim arbitrary non-grid node sets without a replacement for the Parseval and lattice separation estimates; nor arbitrary frequency-column patterns, finite-size prefactors or numerical algorithms for computing the generic constrained density.