# Weak tangent hulls determine all semiclassical minimum-modulus limits for bounded complex potentials

January 2, 2027. Mathematical manuscript.

## Abstract

For arbitrary bounded measurable complex potentials on Euclidean space, we characterize all subsequential fixed-parameter semiclassical minimum-modulus and extended resolvent-norm limits by compact hulls of local weak-* blow-ups. No pointwise regularity is needed. The lower bound is a uniform localization at a long length in scaled coordinates followed by Rellich compactness. The converse is a graph correction that cancels the oscillatory zero-order potential error: weak-* convergence, although insufficient to pass directly to residual norms, suffices after applying a compactly localized free resolvent to that error. As consequences we give a sharp convexification example for every prescribed finite alphabet of complex potentials, with exact full semiclassical limiting norm equal to the reciprocal distance to the convexified value rays, and a different fixed binary potential on the line for which the minimum modulus has no full limit. In the binary example the exact scalar cluster interval at every spectral parameter is computed, by alternating averaging and resolved-interface scales. In particular a bounded potential taking only the values \(+i,-i\) can have vanishing-residual semiclassical pseudomodes on real energies, off its pointwise symbol range, and can also exhibit positive residual bounds along a different subsequence. These results concern fixed spectral parameters and arbitrary bounded measurable coefficients; smooth bracket-driven exponential pseudomodes are not asserted.

## 1. Definitions and principal results

Let \(V\in L^\infty(\mathbb R^d;\mathbb C)\), and throughout
\[
 P_h(V)=-h^2\Delta+V,\qquad D(P_h)=H^2(\mathbb R^d).
\]
For a closed densely defined operator \(A\), \(m(A)=\inf_{\|u\|=1,u\in D(A)}\|Au\|\). For this family coordinate conjugation \(C\) satisfies
\((P_h(V)-z)^*=C(P_h(V)-z)C\); hence the adjoint has the same minimum modulus. Therefore \(m(P_h-z)>0\) is equivalent to bounded invertibility, and we have the identity
\[
       \|(P_h(V)-z)^{-1}\|_{\rm ext}=1/m(P_h(V)-z),
 \tag{1}
\]
where the left side is \(+\infty\) at a noninvertible point. Indeed a positive minimum modulus gives closed range and trivial kernel, and the corresponding adjoint inequality gives dense range. This applies to all bounded-potential tangent operators as well.

Fix \(M\geq\|V\|_\infty\). Let
\(\mathscr B_M=\{W\in L^\infty(\mathbb R^d;\mathbb C):\|W\|_\infty\leq M\}\),
with its local weak-* topology: integration against all compactly supported \(L^1\) tests. On this bounded ball it equals the ordinary weak-* topology against all \(L^1\) tests, by truncation, and is compact metrizable by Banach–Alaoglu and separability of \(L^1\). It is immaterial which compatible metric we choose. Translation by any fixed vector is continuous for this topology, by translating the tests.

For \(h>0\), the **weak tangent hull** is
\[
       K_h(V)=\overline{\{V(x+h\,\cdot):x\in\mathbb R^d\}}
                     ^{\ \mathrm{weak-*\,local}}\subset\mathscr B_M .
 \tag{2}
\]
It is nonempty, compact, and invariant under all translations in its argument, since a translation of the argument merely changes the center \(x\). All Hausdorff distances between subsets below are measured in a fixed compatible compact metric on \(\mathscr B_M\).

For any nonempty compact translation-invariant subset \(K\subset\mathscr B_M\) define
\[
      F_K(z)=\inf_{W\in K}m(-\Delta+W-z).
 \tag{3}
\]
In particular no regularity of \(W\) other than bounded measurability is implicit.

**Theorem 1 (exact hull continuity and all cluster functions).**
1. For every \(h>0\) and \(z\in\mathbb C\),
\[
             m(P_h(V)-z)= F_{K_h(V)}(z).
 \tag{4}
\]
2. If \(K_n\) are nonempty compact translation-invariant subsets of \(\mathscr B_M\) converging in Hausdorff distance to \(K\), then
\[
                F_{K_n}\to F_K
        \quad\text{locally uniformly on }\mathbb C.
 \tag{5}
\]
Here the limiting set remains invariant and compact.
3. For any sequence \(h_n\downarrow0\), each Hausdorff subsequential limit \(K\) of \(K_{h_n}(V)\) gives the exact locally uniform subsequential limit \(F_K\) of the minimum-modulus functions, and these are all locally uniform subsequential limits. The corresponding extended resolvent-norm functions converge pointwise to \(1/F_K(z)\), uniformly on compact sets where \(F_K>0\).

An equivalent fixed-parameter formulation is the following. Write \(\mathcal T(h_n,V)\) for the set of all weak-* local limits of \(V(x_{n_j}+h_{n_j}\cdot)\) along subsequences and arbitrary centers \(x_{n_j}\). Then
\[
   \liminf_{n\to\infty}m(P_{h_n}(V)-z)
     =\inf_{W\in\mathcal T(h_n,V)}m(-\Delta+W-z).
 \tag{6}
\]
The left side here is a **liminf**; no single tangent profile along one subsequence is asserted to determine the full limit.

**Theorem 2 (universal sharp range bounds).** Set \(E=\operatorname{ess\,ran}V\), a compact subset of \(\mathbb C\), and
\[
  R_{\rm sym}=E+[0,\infty),\qquad
  R_{\rm conv}=\operatorname{conv}(E)+[0,\infty).
\]
These sets are closed. For every \(z\),
\[
 \operatorname{dist}(z,R_{\rm conv})\leq
 \liminf_{h\downarrow0}m(P_h(V)-z)
 \leq\limsup_{h\downarrow0}m(P_h(V)-z)
 \leq\operatorname{dist}(z,R_{\rm sym}).
 \tag{7}
\]

**Theorem 3 (exact finite-alphabet convexification).** Let \(v_1,\ldots,v_r\in\mathbb C\) be arbitrary fixed finitely many values, \(r\geq1\). In every dimension \(d\geq1\) there exists a fixed bounded measurable \(V\), taking exactly those values essentially and equal to \(v_1\) outside a compact set, such that
\[
  \lim_{h\downarrow0}m(P_h(V)-z)
       =\operatorname{dist}
          (z,\operatorname{conv}\{v_1,\ldots,v_r\}+[0,\infty))
 \tag{8}
\]
locally uniformly for \(z\in\mathbb C\). In particular (8) can be zero in an open region of spectral parameters not contained in the original pointwise value rays. The equality is a full limit for this fixed potential, not just along selected homogenizing scales.

**Theorem 4 (binary nonconvergence, exact cluster interval).** There is a fixed bounded measurable \(V:\mathbb R\to\{i,-i\}\), equal to \(i\) outside a compact interval, with both values attained on positive-measure sets, for which the scalar cluster set of \(m(P_h(V)-z)\) as \(h\downarrow0\), for every fixed \(z\), is exactly
\[
 \left[
   \operatorname{dist}\bigl(z,[0,\infty)+i[-1,1]\bigr),\
   m(A_{\rm step}-z)
 \right],
 \qquad A_{\rm step}=-d^2/dy^2+i\,\operatorname{sgn}y .
 \tag{9}
\]
In particular for every real \(z\geq0\) the lower endpoint is zero and the upper endpoint is strictly positive. Thus neither the minimum modulus nor the extended resolvent norm need have a full limit for arbitrary bounded measurable potentials, even for a binary compactly supported perturbation.

Context: Krejčiřík's 2015 problem [K] asks generally about semiclassical pseudomodes for discontinuous potentials. Our earlier frozen-interface companion [FI] identifies exact constant/step limits for regulated line potentials and finite smooth disjoint interfaces, excluding uncontrolled accumulating jumps; the present theorem removes regularity via weak tangent profiles and explains that a full limit in this generality is false. Single-step spectrum and nonnormal resolvent behavior are prior [HK,ND], and are not claimed as new. Classical weak homogenization and localization techniques are ingredients; the exact minimum-modulus hull law and counterexample scope are the assertions here.

## 2. Uniform graph bounds and localization lemma

For \(W\in\mathscr B_M\), write \(A_W(z)=-\Delta+W-z\) on \(H^2\). Uniformly for \(z\) in a compact set, normalized approximate minimum-modulus vectors have bounded \(H^2\)-norm. Indeed
\[
       \|\Delta u\|_2\leq\|A_W(z)u\|_2+(M+|z|)\|u\|_2,
       \qquad
       \|\nabla u\|_2^2\leq\|u\|_2\|\Delta u\|_2.
 \tag{10}
\]
By Plancherel the \(L^2\) norm of the collection of all second derivatives is \(\|\Delta u\|_2\). A fixed normalized compact smooth graph-core test provides a uniform upper bound on \(m(A_W(z))\). Thus any collection of normalized near-minimizers with residual within one of the infimum has a common \(H^2\) bound.

**Lemma 1 (uniform long-box localization).** For every compact \(S\subset\mathbb C\) there are constants \(C,C_d\) depending only on \(S,M,d\) such that for any \(W\in\mathscr B_M\), \(z\in S\), and \(R\geq1\) there are a center \(a\in\mathbb R^d\) and a normalized \(u\in H^2\) supported in the ball of radius \(C_dR\) about \(a\) satisfying
\[
         \|A_W(z)u\|_2\leq m(A_W(z))+C/R,\qquad
         \|u\|_{H^2}\leq C .
 \tag{11}
\]
The aperture and constants do not depend on the regularity or oscillation scale of \(W\).

*Proof.* Choose a normalized near-minimizer \(v\) within \(1/R\) of \(m(A_W(z))\), with the bounds (10). Use a smooth real quadratic partition \(\sum_j\chi_j^2=1\) of translates of a fixed cube bump at scale \(R\), normalized by the square-root square sum. It has bounded overlap and derivative square sums bounded by \(C_1R^{-2}\) and \(C_2R^{-4}\) for first and second derivatives. The exact commutator formula
\[
 A_W(z)(\chi_j v)=\chi_j A_W(z)v
                   -2\nabla\chi_j\cdot\nabla v
                   -(\Delta\chi_j)v
\]
implies, in the direct-sum Hilbert norm,
\[
 \left(\sum_j\|A_W(z)\chi_jv\|^2\right)^{1/2}
 \leq\|A_W(z)v\|+C R^{-1}\|\nabla v\|+C R^{-2}\|v\|
 \leq m(A_W(z))+C/R .
\]
The sum of squared input norms equals one. Consequently some nonzero localized input has residual-to-norm ratio no more than the displayed bound plus \(1/R\), say; otherwise every weighted squared ratio would be strictly larger. Normalize that input. Its support lies in a fixed-size cube times \(R\), and (10) reapplied to its residual gives the same uniform \(H^2\) bound after normalization. This proves the lemma. \(\square\)

## 3. Weak-* stability of the upper minimum modulus

This is the essential graph-correction step. Mere weak convergence of the potential does not by itself give convergence of \(\|(A_{W_n}-z)\phi\|\) on a fixed test.

**Lemma 2.** If \(W_n\to W\) weak-* locally in \(\mathscr B_M\), then for every \(z\in\mathbb C\)
\[
        \limsup_n m(A_{W_n}(z))\leq m(A_W(z)).
 \tag{12}
\]

*Proof.* Fix a normalized \(\phi\in C_c^\infty\), so that it suffices to approximate the residual of \(A_W(z)\phi\). The functions
\(f_n=(W-W_n)\phi\)
are bounded in \(L^2\), supported in one fixed compact set \(K_0\), and converge weakly in \(L^2\) to zero: for a test \(g\in L^2\), \(\phi\bar g\in L^1\) has compact support, so the weak-* assumption applies. Define the graph correction
\[
               w_n=(-\Delta+1)^{-1}f_n.
 \tag{13}
\]
Then \(w_n\in H^2\) and \(w_n\to0\) strongly in global \(L^2\). Indeed the bounded free resolvent \(R_0=(-\Delta+1)^{-1}\) maps \(L^2\) into \(H^2\) by Fourier multiplication. For a fixed bounded ball \(B\) containing \(K_0\), \(1_{K_0}R_0\) is compact on \(L^2\): restrict the \(H^2\)-bounded image to \(B\), use the compact Rellich embedding of \(H^2(B)\) into \(L^2(B)\), then multiply by \(1_{K_0}\) and identify with a global zero extension. As \(R_0\) is self-adjoint, its adjoint \(R_0 1_{K_0}\) is also compact. Since \(f_n=1_{K_0}f_n\) is weakly null, (13) has the required strong convergence.

A direct calculation on the true domain gives
\[
  A_{W_n}(z)(\phi+w_n)
       =A_W(z)\phi+(W_n-z-1) w_n.
 \tag{14}
\]
Indeed \(-\Delta w_n=f_n-w_n\) in \(L^2\), which exactly cancels the difference of potentials acting on \(\phi\). The second term in (14) tends strongly to zero, and \(\|\phi+w_n\|\to1\). Therefore \(\limsup m(A_{W_n}(z))\leq\|A_W(z)\phi\|\). Infimize over compact smooth tests, which are a graph core because \(W\in L^\infty\). \(\square\)

The correction is not a perturbative expansion in the amplitude of \(V\). It works even when \(W_n-W\) is bounded away from zero in norm, because the compactly localized inverse damps the weakly oscillatory source. In particular it captures genuine averaging of rapidly alternating bounded coefficients.

For the lower compactness argument we also record the complementary fact: if \(W_n\to W\) weak-* locally and \(u_n\rightharpoonup u\) weakly in \(H^2\), strongly in \(L^2\), with all \(u_n\) supported in a fixed compact set, then
\[
             A_{W_n}(z)u_n\rightharpoonup A_W(z)u
                       \quad\text{weakly in }L^2 .
 \tag{15}
\]
The Laplacian term follows from weak \(H^2\) convergence. For the potential term, \(W_n(u_n-u)\to0\) strongly in \(L^2\) by uniform boundedness, and \(W_nu\rightharpoonup Wu\) because \(u\bar g\in L^1\) for each \(g\in L^2\). This proves (15).

## 4. Proof of the hull law

### 4.1. Exact equality at each scale

Dilation and translation give, for every \(x\),
\[
       m(P_h(V)-z)=m(-\Delta+V(x+h\,\cdot)-z).
 \tag{16}
\]
Indeed the unitary dilation transporting physical \(y\) to \(x+h\,y'\) normalizes the \(L^2\)-norm by \(h^{d/2}\) and removes \(h^2\) from the Laplacian. This proves one inequality in (4) because all such potentials belong to \(K_h(V)\). For its converse take any \(W\) in the closure (2) and a sequence of translating centers giving weak-* convergence to \(W\). By (12) the common values in (16) are no larger than \(m(A_W(z))\). Infimizing over \(W\in K_h(V)\) proves (4).

### 4.2. Continuity on compact invariant hulls

A Hausdorff limit \(K\) of nonempty compact subsets of a compact metric space is nonempty compact, and it is translation-invariant if all approximating subsets are: for \(W\in K\) choose \(W_n\in K_n\) tending weak-* to \(W\); their translates belong to \(K_n\) and converge to the translate of \(W\), which must lie in \(K\). Apply also inverse translations.

Fix \(z\). For any \(W\in K\), choose \(W_n\in K_n\) tending to it by Hausdorff convergence. From (12),
\[
     \limsup_n F_{K_n}(z)\leq
        \limsup_n m(A_{W_n}(z))\leq m(A_W(z)).
\]
Infimize over \(W\in K\) to obtain the upper bound for (5).

For the lower bound, take a subsequence realizing the lower limit of \(F_{K_n}(z)\). Choose \(W_n\in K_n\) with \(m(A_{W_n}(z))\leq F_{K_n}(z)+1/n\). Fix \(R\geq1\); the localization lemma gives normalized \(u_n\) supported in a ball of radius \(C_dR\) about some center \(a_n\), with the error \(C/R\) and uniform \(H^2\) bounds in (11). Translate both \(W_n\) and \(u_n\) to bring the support to the same fixed ball. By invariance the translated potential \(\widetilde W_n\) is still in \(K_n\). Compactness of the weak-* ball and the Hausdorff assumption allow a further subsequence with \(\widetilde W_n\to W\in K\). The translated vectors have a subsequence converging weakly in \(H^2\) and strongly in \(L^2\), by Rellich on a fixed larger ball (and zero outside the support), to a normalized \(u\). By (15) and weak lower semicontinuity of the norm,
\[
 \begin{split}
      F_K(z)&\leq m(A_W(z))\leq\|A_W(z)u\|\\
       &\leq\liminf_n\|A_{\widetilde W_n}(z)\widetilde u_n\|
             \leq \liminf_n F_{K_n}(z)+C/R .
 \end{split}
\]
The choice of \(W,u\) may depend on \(R\), which is harmless since the bound is on the fixed infimum \(F_K(z)\). Now let \(R\to\infty\).

For each \(W\) the minimum modulus \(m(A_W(z))\) is 1-Lipschitz in \(z\) by the triangle inequality on normalized domain vectors; so are all infima \(F_K\). Pointwise convergence just established implies locally uniform convergence by a finite net on each compact subset of \(\mathbb C\). This proves (5).

### 4.3. All subsequences and the liminf formulation

The hyperspace of nonempty compact subsets of a compact metric space is compact in Hausdorff distance. This classical fact can be seen by finite nets at scales \(1/j\) and a diagonal subsequence recording which net neighborhoods intersect each compact subset. Thus any sequence \(h_n\downarrow0\) has a subsequence whose hulls \(K_{h_n}(V)\) converge in all those distances to a compact invariant \(K\). Equations (4)–(5) give its limit function \(F_K\). Conversely any locally uniform cluster limit along a subsequence equals \(F_K\) for a further Hausdorff convergent hull subsequence, so the collection described in Theorem 1 is exact. Equation (1) yields the extended norm conclusions, including uniform convergence of the finite reciprocals on compact sets where their limiting denominator is positive.

For (6), the set \(\mathcal T(h_n,V)\) is exactly the union of all compact Hausdorff cluster limits \(K\) of \(K_{h_n}(V)\). To check one inclusion, take a sequence of realized blowups converging to \(W\); choose a further Hausdorff convergent subsequence of the associated hulls, which contains \(W\) by closedness of the limit. For the other, if \(W\) belongs to a Hausdorff limit \(K\), choose \(W_{n_j}\in K_{h_{n_j}}(V)\) approximating \(W\); by definition of closure choose an actual translating center with compatible-metric distance at most \(1/j\) from \(W_{n_j}\). Then these realized blowups converge to \(W\). It follows from the exact cluster-function description that the original liminf is the infimum of \(F_K(z)\) over all hull limit sets, which is precisely the right side of (6). This arguments uses all relevant subsequences, not an interchange of arbitrary limits.

## 5. Numerical-range lower bound and value-ray upper bound

The essential range \(E\) is nonempty compact and \(V(x)\in E\) almost everywhere. On any normalized \(u\in H^2\), the complex number
\[
        \langle P_h(V)u,u\rangle
             =h^2\|\nabla u\|^2+\int V(x)|u(x)|^2\,dx
\]
belongs to \(R_{\rm conv}\), because the latter integral is a barycenter of the essential values. Hence
\[
       \|(P_h(V)-z)u\|\geq|\langle(P_h(V)-z)u,u\rangle|
                             \geq\operatorname{dist}(z,R_{\rm conv}).
\]
This lower bound holds for every \(h\).

For the upper bound use Lebesgue points. At almost every \(x\), dilation about \(x\) satisfies \(V(x+h\,\cdot)\to V(x)\) strongly on bounded sets in \(L^1\), by the Lebesgue differentiation theorem, and hence weak-* locally by the boundedness (or by approximation of \(L^1\) tests by bounded tests). This holds as \(h\downarrow0\) over the whole range. Thus (12) and (16) imply
\[
     \limsup_{h\downarrow0}m(P_h(V)-z)
         \leq m(-\Delta+V(x)-z)
         =\operatorname{dist}(z,V(x)+[0,\infty))
\]
at such a point. The values at Lebesgue points are dense in \(E\): each positive-radius neighborhood of an essential value is hit on a positive-measure set and the non-Lebesgue points form a null set. Infimize to prove (7). The sets \(R_{\rm sym}\) and \(R_{\rm conv}\) are closed because \(E\) and its finite-dimensional convex hull are compact and the nonnegative real ray is closed; a convergent sum sequence has bounded ray parameters.

These inequalities also show why a symbol-range-only conclusion is insufficient for arbitrary bounded discontinuous potentials: the left and right distances may be very different. The hull law tells exactly which extra profiles appear.

## 6. Periodic averaging lemma

We use the following elementary weak-* averaging fact. Let \(b\) be a bounded complex-valued, integrable, one-periodic function with mean \(\bar b\). Its zero-mean primitive
\[
        B(s)=\int_0^s(b(r)-\bar b)\,dr
\]
extends to a bounded one-periodic absolutely continuous function, of supremum at most \(2\|b\|_\infty\). For any shift \(\theta\), period \(\varepsilon>0\), and \(\varphi\in C_c^1(\mathbb R)\),
\[
 \left|\int [b(y/\varepsilon+\theta)-\bar b]\varphi(y)\,dy\right|
       \leq 2\varepsilon\|b\|_\infty\|\varphi'\|_1 .
 \tag{17}
\]
This follows by writing the bracket as the distribution derivative of
\(\varepsilon B(y/\varepsilon+\theta)\) and integrating by parts. The estimate is uniform over the shape of the periodic function and shifts, for bounded amplitudes. By density it proves weak-* local convergence to the mean whenever \(\varepsilon\downarrow0\), even for varying \(b\) and \(\theta\) if the means converge. In higher dimension, if the profile depends only on \(y_1\), apply (17) to the integral of the test in the other coordinates and use the same density. The conclusion is local, so it remains true when the periodic formula holds on each fixed bounded test region for all sufficiently large indices, even if it is changed outside expanding regions.

## 7. Exact convexification by a fixed finite alphabet

We prove Theorem 3 both constructively and for the full \(h\to0\) limit. For \(r=1\) the constant potential suffices. Suppose \(r\geq2\), and put \(L_m=2^{-m}\), \(m\geq2\). Choose disjoint intervals
\[
              I_m=[L_m,\tfrac32 L_m]
\]
on the positive first coordinate axis. They accumulate only at zero and their length is \(L_m/2\). In dimension \(d>1\) take the disjoint boxes \(I_m\times[-L_m,L_m]^{d-1}\). Let \(\mathcal G_m\) be the rational simplex grid
\[
     \left\{\left(j_1/m,\ldots,j_r/m\right):
               j_i\in\mathbb Z_{\geq0},\ \sum_i j_i=m\right\}.
\]
Its cardinality \(N_m\) is at most \((m+1)^r\). Divide \(I_m\) into \(N_m\) equal consecutive subintervals \(I_{m,\omega}\), \(\omega\in\mathcal G_m\); their common length is
\[
         \ell_m= L_m/(2N_m)\geq 2^{-m-1}(m+1)^{-r}.
\]
In each subinterval define \(V\) periodically in its first coordinate, with period
\[
         p_m=\ell_m/2^{m^2},
\]
and with values \(v_j\) for consecutive fractions \(\omega_j\) of each period. Thus its average over one period is exactly \(w_\omega=\sum_j\omega_j v_j\). In higher dimension use this same first-coordinate pattern throughout the transverse box. Set \(V=v_1\) everywhere else; endpoint conventions do not matter. This is one fixed measurable bounded potential, equal to \(v_1\) outside a fixed compact box. Every prescribed value occurs on positive-measure sets because the grid includes its corresponding vertex.

Fix \(w\in\operatorname{conv}\{v_j\}\). As \(h\downarrow0\), set
\[
      m=m(h)=\left\lceil 2\sqrt{\log_2(1/h)}\right\rceil
\]
for sufficiently small \(h\), and choose \(\omega(h)\in\mathcal G_{m(h)}\) with \(w_{\omega(h)}\to w\), possible by elementary approximation of simplex coordinates. Choose \(x_h\) at the midpoint of that subinterval and at zero transverse coordinates. The scale inequalities are
\[
      p_{m(h)}/h\longrightarrow0,\qquad
      \ell_{m(h)}/h\longrightarrow\infty,\qquad
      L_{m(h)}/h\longrightarrow\infty .
 \tag{18}
\]
For the first, \(p_m\leq 2^{-m^2}\) and \(m^2\geq4\log_2(1/h)\), so \(p_m/h\leq h^3\). For the second use the lower bound on \(\ell_m\) and \(m=O(\sqrt{\log(1/h)})\); taking logarithms gives the asserted divergence. The last is immediate.

On any fixed bounded region in rescaled coordinates \(y\), the function \(V(x_h+h y)\) therefore lies entirely in the chosen subinterval and transverse box for all sufficiently small \(h\). It is locally periodic in \(y_1\) with period \(p_m/h\to0\), bounded amplitude, and mean tending to \(w\). By (17) it converges weak-* locally to the constant \(w\) over the full \(h\downarrow0\) range. Thus (12), (16), and the constant Fourier symbol formula give
\[
        \limsup_{h\downarrow0}m(P_h(V)-z)
                 \leq \operatorname{dist}(z,w+[0,\infty)).
\]
Infimize over all convex combinations \(w\). Combine with the numerical-range lower bound from §5, whose convex value set is exactly \(\operatorname{conv}\{v_j\}\), to prove (8) pointwise. The same 1-Lipschitz argument as in §4 proves local uniformity.

For example take \(v_1=i,v_2=-i\). The original value rays are the two horizontal half-lines at imaginary parts \(\pm1\). For this fixed potential the limiting minimum modulus vanishes on their entire closed vertical convex half-strip. Every real \(z\geq0\) admits normalized vanishing-residual semiclassical quasimodes despite positive distance from the original rays. This is not a claim that \(\sigma(P_h)\) itself fills the strip for each \(h\); it is a minimum-modulus/pseudospectral statement. It illustrates the need for weak profile averaging rather than a pointwise frozen-value rule in arbitrary bounded measurable data.

## 8. Exact nonconvergence for a fixed binary potential

We now construct a different binary potential in dimension one. Its oscillation scales are intentionally separated, so some semiclassical scales average many periods and others resolve every remaining macroscopic jump.

### 8.1. Construction

Choose a sequence \(f_j\in(0,1)\) such that every \(f\in[0,1]\) is a subsequential limit \(f_j\) with \(j\to\infty\). For example enumerate successively the interior points of rational grids of denominator \(2,3,4,\ldots\) in increasing grid order. Set \(L_1=1/4\). Given \(L_j\), choose an integer \(N_j\geq j^4+2\), put \(p_j=L_j/N_j\) and
\[
       \eta_j=\min_{1\leq k\leq j} p_k\min\{f_k,1-f_k\}.
\]
Then choose \(L_{j+1}>0\) so small that
\[
    L_{j+1}\leq L_j/10,\qquad
    L_{j+1}\leq \eta_j/(j+1)^4 .
 \tag{19}
\]
This positive recursive choice is always possible. Let \(I_j=[L_j,2L_j]\); the blocks are pairwise disjoint and accumulate only at zero. In each \(I_j\), repeat \(N_j\) times the binary period \(p_j\) whose first fraction \(f_j\) has potential \(+i\) and remaining fraction \(1-f_j\) has potential \(-i\). Elsewhere set \(V=i\). Thus \(V\) is a single fixed bounded function equal to \(i\) outside \([0,1/2]\), with both values on positive-measure sets.

There are two relevant scales:
\[
    a_j=\sqrt{L_jp_j},\qquad
    b_j=\sqrt{\eta_jL_{j+1}} .
 \tag{20}
\]
They both tend to zero, and
\[
  p_j/a_j\to0,\quad L_j/a_j\to\infty;\qquad
  b_j/\eta_j\to0,\quad L_{j+1}/b_j\to0 .
 \tag{21}
\]
The first pair follows from \(N_j\to\infty\), the second from (19).

### 8.2. Averaging subsequences: exact lower cluster endpoint

Fix \(f\in[0,1]\) and choose a subsequence \(f_j\to f\). Center the scale-\(a_j\) blow-up at the midpoint of \(I_j\). On any fixed bounded rescaled interval it lies entirely within that block for large \(j\), with period \(p_j/a_j\to0\) and mean \(w_j=i(2f_j-1)\to w=i(2f-1)\). Lemma (17) proves that the local weak-* tangent profile is exactly the constant \(w\). By (12) and (16),
\[
        \limsup_{\text{that subsequence}}
              m(P_{a_j}(V)-z)\leq\operatorname{dist}(z,w+[0,\infty)).
\]
For every fixed \(z\), infimize over \(f\in[0,1]\); this shows that the liminf over **all** \(h\downarrow0\) is no larger than the distance to the closed convex half-strip in (9). The general numerical-range inequality gives the reverse bound. Hence this lower cluster endpoint is exact, for every \(z\).

In particular at real \(z\geq0\), choosing a subsequence \(f_j\to1/2\) yields a constant zero profile and minimum modulus tending to zero.

### 8.3. Resolved-jump subsequences: exact upper cluster endpoint

At scale \(b_j\), remove the tail of the construction, replacing \(V\) by \(V^{(j)}\) that uses only blocks \(I_1,\ldots,I_j\) and equals \(i\) elsewhere. The discarded tail is supported in \([0,2L_{j+1}]\), irrespective of the infinitely many periods it contains. Consequently for arbitrary translating centers \(x_j\), the scaled difference
\[
        V(x_j+b_j y)-V^{(j)}(x_j+b_j y)
\]
is uniformly bounded and supported on an interval of length at most \(2L_{j+1}/b_j\to0\) in the whole rescaled line. In particular it tends to zero against every fixed compactly supported \(L^1\) test by absolute continuity of that integral, uniformly in the translating center.

The genuine jump locations of \(V^{(j)}\) have mutual separation at least \(\eta_j\). Within block \(I_k\) this follows from the two positive segment lengths \(f_kp_k,(1-f_k)p_k\), with a whole number of periods and the end jump to the background \(i\). The first period begins with \(+i\), so at the start of the block there is no additional closer jump. Between two adjacent blocks the gap is at least \(L_k-2L_{k+1}\geq(4/5)L_k\) for the larger block, whereas \(\eta_j\leq p_k\min(f_k,1-f_k)\leq L_k/2\). Thus separation holds across blocks as well.

By (21), on every bounded rescaled interval there is at most one of these old jumps for all sufficiently large \(j\), uniformly in centers. It follows that any local weak-* subsequential limit of \(V^{(j)}(x_j+b_j\cdot)\), and hence of the original blowups, is either the constant \(+i\) or \(-i\), or a single step between them with a finite translated jump location. Here is a detailed subsequence argument. For each \(j\), take the old jump closest to \(x_j\) if one exists, express its translated coordinate as \(r_j=(\text{jump}-x_j)/b_j\), and extract a subsequence on which \(r_j\) tends to a finite real number or to \(\pm\infty\), in the extended line, and the nearest-side/orientation labels are fixed (there are finitely many possibilities). If it tends to a finite number, all other old jumps escape every bounded interval by the separation ratio, so the rescaled potential converges pointwise away from that single point, hence weak-* locally, to the indicated step. If the nearest point tends in modulus to infinity, all old jumps escape every bounded interval, and the local profile is a constant after fixing the binary value. If none exists the profile is trivially constant. Combined with the vanishing tail, this gives the stated classification for every sequence of centers. If weak-* convergence was already assumed on the original subsequence, passing further does not change its limit.

Conversely both constants and an ordinary single step do occur as profiles along the entire \(b_j\) sequence: simply fix a point strictly inside a fixed positive or negative segment of the first block, or fix an actual jump in that first block, respectively. Therefore the set \(\mathcal T(b_j,V)\) consists exactly of these constants and all single-step translates/orientations (all translations can be realized by centers displaced by a fixed multiple of \(b_j\); both orientations occur in the first block since \(N_1\geq2\)). Their minimum moduli are invariant under translation and reflection, and the step minimum is no greater than the two constant minima by the elementary long-plane-wave tests on either side. Equation (6) now gives
\[
       \liminf_{j\to\infty}m(P_{b_j}(V)-z)
                    =m(A_{\rm step}-z).
 \tag{22}
\]
On the other hand an actual fixed jump persists as a weak-* step profile for the whole \(h\downarrow0\) range, since it has constant values on its two neighboring intervals of fixed positive length. Equation (12) and (16) imply
\[
        \limsup_{h\downarrow0}m(P_h(V)-z)
                  \leq m(A_{\rm step}-z).
 \tag{23}
\]
Combining (22) and (23) proves equality throughout: the \(b_j\) sequence itself converges to this upper endpoint, and this is the limsup over all small \(h\).

### 8.4. Positivity of the step endpoint off the two rays

For completeness, for each \(z\notin(i+[0,\infty))\cup(-i+[0,\infty))\), the one-step operator has bounded inverse and hence positive minimum modulus, a classical result in [HK] and [ND]. Its elementary formula is as follows. Choose \(p_+=\sqrt{i-z}\), \(p_-=\sqrt{-i-z}\) with positive real parts; they exist precisely off the respective rays. On the two half-lines let \(R_D\) be the direct sum of the Dirichlet constant resolvents, and let
\[
     g(y)=
      \begin{cases}e^{-p_+y},&y>0,\\ e^{p_-y},&y<0.\end{cases}
\]
Then
\[
 (A_{\rm step}-z)^{-1}f
      =R_D f+\frac{g}{p_++p_-}\int_{\mathbb R}g(y)f(y)\,dy .
 \tag{24}
\]
Indeed the homogeneous term provides the common trace at zero; the jump of its derivative cancels the jump of the two constant Dirichlet solutions by the displayed integral. The functions and derivatives match, so the solution belongs globally to \(H^2\); uniqueness follows because \(p_++p_-\ne0\). The formula is bounded because \(g\in L^2\) and the half-line resolvents are bounded. This argument in particular proves \(m(A_{\rm step}-z)>0\) for all real \(z\geq0\), since those real points avoid the two rays. Equation (24) is included for self-contained verification, not originality.

### 8.5. All intermediate scalar cluster values

For fixed bounded \(V\) and \(z\), the function
\[
              h\longmapsto m(P_h(V)-z)
\]
is continuous on \((0,\infty)\). One proof uses a fixed compact interval of strictly positive \(h\)'s. On it, normalized near-minimizers have uniformly bounded \(\|\Delta u\|_2\), because
\(h^2\|\Delta u\|\leq \|(P_h-z)u\|+(M+|z|)\|u\|\)
and there is a uniform upper bound on \(m(P_h-z)\) by one fixed normalized smooth test. For a near-minimizer at \(h\), the residual at \(h'\) differs by at most \(|h'^2-h^2|\|\Delta u\|\), uniformly bounded by a constant times \(|h'^2-h^2|\) on that compact interval. Using this in each direction after taking near-minimizing error to zero gives continuity.

A bounded continuous real function on \((0,h_0]\) has as its scalar cluster set at zero the entire closed interval between its liminf and limsup: the endpoints are attained along sequences, and any strict intermediate value is obtained arbitrarily near zero by the intermediate value theorem between a sufficiently small point below and a point above that value. We have established the two endpoints in §§8.2 and 8.3, and these are exactly those in (9). This proves Theorem 4. Notice that the construction and both endpoint formulas hold for **every spectral parameter \(z\)**; the particular averaging subsequence achieving the lower endpoint may depend on \(z\), as is correct for a scalar cluster set. The positive upper endpoint on the real half-axis gives genuine nonconvergence.

## 9. Relation to frozen interfaces and scope

For a regulated function on the line, or for a piecewise continuous potential with finitely many disjoint compact smooth interfaces and limits at infinity, every local weak-* tangent along a vanishing scale is a constant or a single flat step (up to translation), allowing for centers that drift from a jump by a scaled distance. Conversely all actual local models persist as tangent profiles. In those classes the hull law therefore agrees with the exact frozen-interface limit in [FI]. One must retain the step moduli, not just the two constant ray distances, because a step resolvent can be strongly nonnormal even outside the rays. Corners and multiple interfaces may produce additional conical tangent profiles; no assertion about their individual spectrum is needed for the universal hull theorem.

The finite-alphabet example shows that arbitrary oscillatory microstructure can attain the full numerical-range lower bound as the semiclassical minimum modulus. The nonconvergence example shows that arbitrary bounded measurability does not imply existence of a single limit function; the entire weak tangent hull cluster data are the correct replacement. These phenomena are not captured by choosing a single pointwise potential value, even though every Lebesgue-point constant contributes one possible profile.

The original AIM question concerns discontinuous potentials broadly. Our conclusions are exact on the fixed-parameter minimum-modulus level. They do not classify exponential pseudomodes, eigenvalue distributions, high-energy parameter paths \(z_h\to\infty\), or resolvent behavior for unbounded potentials.

## References

[K] David Krejčiřík, *Semiclassical pseudomodes of Schrödinger operators with discontinuous potentials*, AIM 2015 open problem 2015-17, actual source https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-17/2015-17_AIM_Krejcirik_1.pdf .

[HK] Raphaël Henry and David Krejčiřík, *Pseudospectra of the Schrödinger operator with a discontinuous complex potential*, J. Spectral Theory 7 (2017), DOI https://doi.org/10.4171/JST/174 , https://arxiv.org/abs/1503.02478. The elementary imaginary sign step is analyzed there; its bounded inverse off the two rays is prior.

[ND] Tho Nguyen Duc, *Schrödinger operator with a complex steplike potential*, J. Differential Equations 416 (2025), https://arxiv.org/abs/2310.15056 . Actual Theorems 2.4 and 2.7 concern the exact single-step spectrum and its sharp high-energy resolvent. No first step-model result is asserted.

[FI] Companion manuscript *Exact semiclassical minimum-modulus limits at discontinuous potential interfaces*, January 2, 2027. Exact regulated-line and finite smooth disjoint-interface limiting moduli, Hölder rate, local quartic determinant, and high-energy step-coefficient supremum. Immutable public companion: https://github.com/blakestone-x/math/blob/be6d1f61789b63e7fa3d5812995d8a420ebcb8c0/Mathematical-Physics/KrejcirikHenryNguyenDuc-DiscontinuousSemiclassicalSchrodinger-ExactFrozenInterfaceResolventLimit-RegulatedSmoothInterfaces-20270102/proof.md . The arbitrary bounded-potential theorem here is independently proved and does not rely on this companion's results.

The free resolvent mapping into \(H^2\), Rellich compactness of restrictions, weak-* compactness of bounded \(L^\infty=(L^1)^*\) balls, Lebesgue differentiation, and compactness of the hyperspace of a compact metric space are classical tools. All symmetry-specific, minimum-modulus localization, graph-correction, and oscillatory counterexample steps are explicit in this paper.

## Final independent verification and scoped current receipt (2027-01-02, 11:33 UTC)

All three independent mathematical reconstructions (director, discovery, prior lane) passed the exact 36,924-byte mathematical core: uniform long-box localization, weak-* potential product with strong compact vectors, localized free-resolvent compact graph correction, translation-invariant hull Hausdorff continuity and exact cluster/liminf quantifiers, full-range periodic finite-alphabet convexification, binary tail removal including block edges and varying duty fractions, and exact scalar nonconvergence interval. No mathematical gap was identified; no Lean or external peer-review claim. Actual [HK] and [ND] fixed-step antecedents and immutable [FI] companion are fully credited. Fresh live WRS14,045/AIRR5,377 full record checks at 11:23 UTC for semiclassical tangent/blowup, weak-* profile, limit operator and pseudospectrum aliases yielded no matching result. Focused current primary searches of weak-* tangent, minimum modulus and semiclassical spectral/limit-operator theory found adjacent Rieffel spectral dynamics, discrete subword spectral approximation, and the exact step prior but no matching arbitrary bounded continuous-space weak-* hull minimum-modulus theorem or exact finite-alphabet/nonconvergence examples. Scoped GREEN, not conclusive external priority. No broad full-limit claim for arbitrary V.
