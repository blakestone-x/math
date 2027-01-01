# A common confining weight makes heat-kernel comparison and weighted heat-semigroup comparison equivalent

## Abstract

The Krejčiřík–Zuazua weighted heat-semigroup comparison and the Fraas–Krejčiřík–Pinchover local heat-kernel comparison were formulated as distinct conjectures, and the 2012 problem sheet explicitly noted the lack of a direct relation. We prove a bridge for nonnegative selfadjoint local elliptic heat semigroups with positive continuous kernels and local parabolic Harnack inequalities. For any finite family of such operators on one connected domain, a single smooth weight \(w_*\geq1\) can be chosen so that, for every heavier locally bounded weight \(w\geq w_*\), the squared \(L^2(w\,dx)\to L^2(dx)\) norm of each heat semigroup is comparable, by time-independent positive constants, to its diagonal heat kernel at time \(2t\) at one fixed interior point. Consequently, the local uniform heat-kernel ratio tends to zero if and only if the weighted semigroup norm ratio tends to zero for any (equivalently every) weight in this explicit sufficient class. In particular the heat-kernel conjecture implies the existential weighted-norm conjecture within this elliptic setting. The converse for an arbitrary existential weight is not asserted. The theorem uses only local Harnack chains, monotonicity of the diagonal selfadjoint heat kernel, a weighted Hilbert-Schmidt estimate, and a fixed compactly supported input lower bound. It extends the earlier compact-support \(L^1\to\) local \(L^\infty\) comparison of Fraas–Krejčiřík–Pinchover to the precise global weighted \(L^2\) setting and gives two-sided comparability for each operator separately.

## 1. Source questions and precise new statement

In [1] (2010, final conjecture), Krejčiřík and Zuazua ask whether for a critical and a subcritical nonnegative selfadjoint operator, there is a positive weight \(w\) for which
\[
\frac{\|e^{-tH_+}\|_{L^2(w\,dx)\to L^2(dx)}}
{\|e^{-tH_0}\|_{L^2(w\,dx)\to L^2(dx)}}\longrightarrow0.
\tag{1}
\]
Fraas, Krejčiřík and Pinchover [2], Conjecture 1, ask the analogous local uniform heat-kernel ratio
\[
k_+(t,x,y)/k_0(t,x,y)\longrightarrow0
\tag{2}
\]
for critical/subcritical elliptic operators. Krejčiřík's 2012 and 2015 workshop problem sheets [3,4] explicitly distinguish (1) and (2), the latter with additional elliptic hypotheses. Sheet [3] notes that no direct relation was known. In [2], equation (8) states the weighted-norm conjecture, while Remark 3 proves a related **compact input \(L^1\) to local output \(L^\infty\)** comparison under their preceding kernel theorem. We credit that direct prior; it is not the global weighted \(L^2\to L^2\) comparison established here.

We will derive a statement that does not require criticality or subcriticality: these hypotheses determine which ratio one hopes tends to zero, but are unnecessary for the bridge. Let \(\Omega\) be a connected open subset of \(\mathbb R^d\); the same result applies to a connected smooth manifold with a common smooth positive density and a compact exhaustion. Fix \(o\in\Omega\). Let \(H_i\), \(i=1,\ldots,m\), be a finite family of nonnegative selfadjoint operators on the common \(L^2(\Omega,dx)\), with continuous strictly positive symmetric heat kernels \(k_i(t,x,y)\) for \(t>0\). We assume the pointwise semigroup identity and the following local parabolic Harnack-chain property for positive solutions of the corresponding heat equation: for every compact \(K\Subset\Omega\) containing \(o\), there are constants \(C_{i,K}\geq1,\tau_{i,K}>0,T_{i,K}>0\) such that for all \(x\in K\), \(t\geq T_{i,K}\), and \(y\in\Omega\),
\[
k_i(t,x,y)\leq C_{i,K} k_i(t+\tau_{i,K},o,y),\qquad
k_i(t,o,y)\leq C_{i,K} k_i(t+\tau_{i,K},x,y).
\tag{3}
\]
This is the ordinary local parabolic Harnack inequality chained along a finite family of interior cylinders connecting \(K\) to \(o\), applied to the positive function \((t,x)\mapsto k_i(t,x,y)\). In particular it holds for real locally uniformly elliptic symmetric divergence-form Schrödinger operators with smooth coefficients and locally bounded potential, positive Dirichlet or minimal heat kernels, and the usual Friedrichs realization whenever the bottom is nonnegative. No uniform global ellipticity, global heat-kernel bounds, or volume constraints are required. Stating (3) explicitly avoids assuming a Harnack property merely from the abstract existence of a heat kernel.

For positive \(w\), use the convention
\[
\|f\|_{L^2(w\,dx)}^2=\int_\Omega w(x)|f(x)|^2dx.
\]
We use weights that are at least 1 and locally bounded above; in particular smooth finite weights satisfy the local requirement.

**Theorem 1 (common-weight norm–diagonal comparability).** Under the hypotheses above there is a single smooth finite \(w_*:\Omega\to[1,\infty)\) such that for every measurable locally bounded \(w\geq w_*\) and each \(i\), there exist constants \(0<c_{i,w}\leq C_{i,w}<\infty\) and \(T<\infty\) with
\[
c_{i,w}\,k_i(2t,o,o)
\ \leq\ 
\|e^{-tH_i}\|_{L^2(w\,dx)\to L^2(dx)}^2
\ \leq\ 
C_{i,w}\,k_i(2t,o,o)
\qquad(t\geq T).
\tag{4}
\]
One can choose \(w_*\) by domination of a locally bounded explicit diagonal-kernel envelope, independently of any limit ratio or criticality assumption. The same \(w_*\) works for all operators in the finite family. The pointwise inequality \(w\geq w_*\) gives a sufficient class of weights; we make no comparability assertion for arbitrary positive weights.

**Corollary 2 (precise relation of the conjectures).** For a pair \(H_0,H_+\) as above and every such weight \(w\geq w_*\), the following are equivalent:
* the local uniform ratio (2) tends to zero;
* the diagonal ratio \(k_+(t,o,o)/k_0(t,o,o)\) tends to zero;
* the weighted norm ratio (1) tends to zero for this weight.

Thus if (2) holds for a critical/subcritical elliptic pair, (1) holds with an explicitly constructible smooth weight (and every heavier locally bounded weight). If (2) fails, none of the weights in the above sufficient class can make (1) tend to zero. This does not establish failure of the existence of *some other*, less confining weight, so no converse implication for the unrestricted existential formulation is claimed. In particular the earlier separate abstract norm counterexamples [5,7] and the spatially local heat-kernel counterexample of Jin [6] remain distinct.

## 2. Diagonal monotonicity and compact two-variable comparisons

We recall one simple spectral consequence of nonnegativity. For a fixed \(x\in\Omega\), symmetry and the semigroup identity give
\[
k_i(t,x,x)=\|k_i(t/2,x,\cdot)\|_2^2.
\tag{5}
\]
The right side is finite by the pointwise kernel assumption. For \(s\geq0\), \(k_i((t+s)/2,x,\cdot)=e^{-sH_i/2} k_i(t/2,x,\cdot)\) in \(L^2\), again by semigroup identity, first for positive functions and then in \(L^2\). Since \(H_i\geq0\), its semigroup is contractive. Thus
\[
k_i(t+s,x,x)\leq k_i(t,x,x)\qquad(t>0,s\geq0).
\tag{6}
\]
No long-time ratio limit theorem is used.

Fix a compact \(K\Subset\Omega\) with \(o\in K\). Use (3) first on the first variable, then by symmetry on the second, to obtain for \(x,y\in K\) and \(t\) large,
\[
k_i(t,x,y)\leq C_{i,K}^2 k_i(t+2\tau_{i,K},o,o)
\leq C_{i,K}^2 k_i(t,o,o).
\tag{7}
\]
For the reverse comparison apply both reverse Harnack inequalities starting at \(t-2\tau_{i,K}\) (large enough), producing
\[
k_i(t-2\tau_{i,K},o,o)\leq C_{i,K}^2 k_i(t,x,y).
\]
By (6) the left side is at least \(k_i(t,o,o)\). Hence there exist positive compact-dependent constants, uniform at large times, such that
\[
c_{i,K} k_i(t,o,o)\leq k_i(t,x,y)
\leq C'_{i,K} k_i(t,o,o)\quad(x,y\in K,t\geq T'_{i,K}).
\tag{8}
\]
This comparison uses a fixed additive delay from the Harnack chain, not an assumed convergence of \(k_i(t+s,o,o)/k_i(t,o,o)\).

In particular the ratio on any compact subset of \(\Omega\times\Omega\) is bounded above and below by constant multiples of the diagonal ratio at \(o\), by applying (8) for both kernels to a common compact containing the two coordinate projections and \(o\). Thus local uniform limit zero and diagonal limit zero are equivalent. The same estimates show that if the diagonal ratio has positive limsup or infinite limsup, the ratio at every fixed pair of points has corresponding positive limsup or infinite limsup (up to constants); we make no claim of equality of limits when they are nonzero.

For the weight construction define the envelopes
\[
B_i(x)=\sup_{s\geq1}\frac{k_i(s,x,x)}{k_i(s,o,o)}.
\tag{9}
\]
Every \(B_i\) is finite and locally bounded: for a fixed compact, (8) gives a uniform bound at all sufficiently large \(s\). For the remaining finite compact time interval starting at 1, continuity and strict positivity of the denominator give another uniform bound. The supremum in (9) may be taken over rational \(s\geq1\) by continuity, so \(B_i\) is measurable. Put \(B=1+\sum_i B_i\). This is a single positive finite locally bounded envelope for all the operators.

## 3. Construction of a common smooth weight

Take a smooth locally finite partition of unity \((\eta_j)_{j\geq1}\) subordinate to a countable relatively compact open cover of \(\Omega\); each support \(K_j=\operatorname{supp}\eta_j\Subset\Omega\) has finite measure and \(B\) is bounded on it. Choose positive constants \(a_j\) with
\[
a_j\geq 2^j\bigl(1+\int_{K_j}B(x)\,dx\bigr).
\]
Define
\[
w_*(x)=1+\sum_{j\geq1}a_j\eta_j(x).
\tag{10}
\]
The sum is locally finite, so this is smooth, finite and at least 1. Because \(w_*\geq a_j\eta_j\), on the set where \(\eta_j>0\) one has \(\eta_j/w_*\leq1/a_j\). By Tonelli and the partition identity,
\[
\int_\Omega \frac{B}{w_*}
=\sum_j\int_\Omega\frac{B\eta_j}{w_*}
\leq\sum_j a_j^{-1}\int_{K_j}B
\leq \sum_j2^{-j}<\infty.
\tag{11}
\]
Thus for every weight \(w\geq w_*\),
\[
\int_\Omega w^{-1}B_i<\infty
\tag{12}
\]
for all \(i\). This is the actual sufficient weight condition needed for the upper norm estimate. The lower estimate only needs that one fixed compactly supported test lies in \(L^2(w\,dx)\); local boundedness of \(w\) suffices. Consequently (4) in fact holds for any \(w\geq1\) satisfying (12) and this local test condition, not only for the cofinal class \(w\geq w_*\).

## 4. Weighted upper and lower norm estimates

Let \(w\geq w_*\) be locally bounded. The map \(f\mapsto \sqrt w f\) is the isometry from \(L^2(w\,dx)\) onto unweighted \(L^2\), with inverse given by multiplication \(M_w=w^{-1/2}\), a bounded operator since \(w\geq1\). Thus the norm in (4) equals \(\|e^{-tH_i}M_w\|_{2\to2}\). Its kernel is \(k_i(t,x,y)w(y)^{-1/2}\). For \(t\geq1/2\), (5),(9),(12) give the Hilbert-Schmidt estimate
\[
\begin{aligned}
\|e^{-tH_i}M_w\|_{2\to2}^2
&\leq\|e^{-tH_i}M_w\|_{\mathrm{HS}}^2\\
&=\int_\Omega w(y)^{-1}\left(\int_\Omega k_i(t,x,y)^2\,dx\right)dy\\
&=\int_\Omega w(y)^{-1}k_i(2t,y,y)\,dy\\
&\leq k_i(2t,o,o)\int_\Omega w(y)^{-1} B_i(y)\,dy.
\end{aligned}
\tag{13}
\]
The integrals are of nonnegative functions and Tonelli is applicable. Their finiteness proves the kernel is genuinely Hilbert-Schmidt; one may identify it with the bounded semigroup times multiplication by testing compactly supported \(L^2\) functions and then density. This proves the upper bound in (4) with the explicit constant from (12).

For the lower bound, fix a nonzero nonnegative \(f\in C_c^\infty(\Omega)\), common to all operators, and choose a compact \(K\Subset\Omega\) containing its support and \(o\). Its weighted norm is positive and finite by local boundedness. Selfadjointness and the semigroup identity give
\[
\begin{aligned}
\|e^{-tH_i}f\|_2^2
&=\langle f,e^{-2tH_i}f\rangle\\
&=\int_\Omega\int_\Omega f(x)k_i(2t,x,y)f(y)\,dx\,dy\\
&\geq c_{i,K}\,k_i(2t,o,o)
\left(\int_\Omega f(x)\,dx\right)^2
\end{aligned}
\tag{14}
\]
for large \(t\), by the lower half of (8) and positivity of the test. Divide by \(\|f\|_{L^2(w\,dx)}^2\) to lower bound the squared weighted operator norm, obtaining (4). Constants may depend on \(i,w\) and the fixed test, but not on time. Since the operator family is finite there is one time threshold large enough for all. This proves Theorem 1.

Taking ratios in (4) gives the two-sided comparison
\[
c_w\left[\frac{k_+(2t,o,o)}{k_0(2t,o,o)}\right]^{1/2}
\leq
\frac{\|e^{-tH_+}\|_{L^2(w\,dx)\to L^2(dx)}}
{\|e^{-tH_0}\|_{L^2(w\,dx)\to L^2(dx)}}
\leq
C_w\left[\frac{k_+(2t,o,o)}{k_0(2t,o,o)}\right]^{1/2}
\tag{15}
\]
with \(0<c_w\leq C_w<\infty\). Time rescaling \(s=2t\) does not affect convergence to zero or limsup positivity. Combined with (8), this proves Corollary 2. In particular an infinite diagonal ratio limsup implies an infinite weighted norm ratio limsup for every weight in our sufficient class.

## 5. Scope, relation to earlier counterexamples

The abstract selfadjoint conjecture (1) without local ellipticity/positivity/Harnack hypotheses is not reduced to the kernel conjecture by this theorem. The previous bounded nonlocal counterexamples [5,7] to the existential norm conjecture for every weight have different scope, and are not re-proved here. In particular He [7] constructs a commuting bounded nonnegative pair on the half-line with every admissible weight detecting a common sequence of ratio-one times, and expressly addresses the abstract norm conjecture rather than the local elliptic heat-kernel formulation. The present result uses only the existence of positive finite continuous symmetric kernels and (3), so it cannot be applied merely to arbitrary selfadjoint operators or even to abstract kernels without such local comparison.

The prior smooth local heat-kernel counterexample [6] (Jin, Thm. 1.1) has infinite diagonal ratio on the line, with smooth bounded real potentials and nonnegative operators. Conditional on the already stated hypotheses of that construction (the positive kernels satisfy standard parabolic Harnack), equation (15) shows an infinite norm-ratio limsup for each weight in a sufficient cofinal class of smooth confining weights. This is not a disproof of the existence of a different successful weight for that pair. In particular we make no first smooth heat-kernel counterexample claim. Instead we identify a direct and exact implication from the local kernel question to the weighted norm question in the affirmative case, and a precise common class for equivalence of ratio decay or failure. Stronger universal equivalence for arbitrary existential weights is not established.

The weight is generally noncanonical and can grow arbitrarily fast at infinity or near an open-domain boundary; the theorem imposes no rate or simple closed formula for that growth beyond the envelope construction. The original conjecture (1) allows a positive weight without a specified growth rate, so this choice is legitimate for its existential direction. For fixed prescribed Gaussian, polynomial, or other weights, separate quantitative estimates are needed unless (12) can be checked.

## References

[1] D. Krejčiřík and E. Zuazua, *The Hardy inequality and the heat equation in twisted tubes*, J. Math. Pures Appl. 94 (2010), 277–303, final Conjecture, https://arxiv.org/abs/0906.3359 .

[2] M. Fraas, D. Krejčiřík, Y. Pinchover, *On some strong ratio limit theorems for heat kernels*, Discrete Contin. Dyn. Syst. A 28 (2010), 495–509, https://arxiv.org/abs/0912.4337v3 . Equation (8), Theorem 3.1 and Remark 3 (printed preprint p. 10) are the precise weighted-conjecture and compact/local norm-comparison antecedents.

[3] D. Krejčiřík, *Large-time behaviour of the heat equation: subcriticality versus criticality*, 2012 OTAMP problem sheet, https://nsa.fjfi.cvut.cz/problems/02_OTAMP_2012/2012-03/2012-03_OTAMP_Krejcirik.pdf .

[4] D. Krejčiřík, *Large-time behavior of the heat equation: subcriticality versus criticality*, 2015 AIM problem sheet 2015-18, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-18/2015-18_AIM_Krejcirik_2.pdf .

[5] Prior repository result, *Critical versus subcritical heat-semigroup decay: the literal operator conjecture fails for every weight*, https://github.com/blakestone-x/math/blob/cf8f73e5886e96389c74cefd12924f7cc4590226/Analysis/Krejcirik-Zuazua-Abstract-Critical-Subcritical-Heat-Semigroup-Counterexample-20261228/Proof.md . Bounded nonlocal counterexample to the abstract existential weighted norm formulation, explicitly excluding the local elliptic heat-kernel theorem.

[6] K. Jin, *A smooth counterexample to critical–subcritical heat-kernel comparison*, 15 October 2026, Theorem 1.1, https://raw.githubusercontent.com/MColbrook/AIM/24edaadc6bb272737d8da0745c662c992db07b22/research/solutions/217-critical-subcritical-heat-ratio/paper/main.tex . The original local heat-kernel counterexample is credited, not independently re-audited or claimed as new here.

[7] Z. He, *A critical–subcritical pair with no common weight yielding a vanishing norm ratio*, WRS-P001505 v1, https://worldresearchstate.com/research/papers/WRS-P001505/v/1/paper.pdf . Actual abstract and construction establish the earlier bounded nonlocal every-weight result; no first abstract disproof is claimed here.

## Review scope

Current exact primary retrieval confirms [2], Remark 3 gives a compact-input/local-output norm comparison in a different pair of spaces; [3] explicitly distinguishes the two conjectures. The present theorem gives simultaneous comparability with each diagonal kernel and a global common weighted \(L^2\) norm implication, not an unconditional solution of the elliptic existential norm conjecture. Independent cold mathematical reviews, followed by a full integrated proof audit, reconstructed the Harnack comparison, integral weight construction and both operator norm bounds. The scoped live raw registry (14,045 WRS and 5,295 AIRR records), current primary sources, and current own tree at main snapshot 50ef4f118 identified earlier abstract and heat-kernel counterexamples, explicitly credited, and distinct compact/local comparison theorems; no exact cofinal common-weight global L² comparison antecedent was identified.
