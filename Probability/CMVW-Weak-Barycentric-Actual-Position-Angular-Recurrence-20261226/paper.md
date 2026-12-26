# Actual-position angular recurrence in all transient weak barycentric-interaction regimes
Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: af7fec7ab70d2bfd1188eaa778ab9bbaf4d50316270b07ed70540973be6a466b.

## 1. Source and theorem
F. Comets, M. V. Menshikov, S. Volkov, A. R. Wade, *Random walk with barycentric self-interaction*, J. Stat. Phys. 143 (2011), 855–888, DOI 10.1007/s10955-011-0218-7, arXiv:1003.3121v2, https://arxiv.org/pdf/1003.3121v2 . Section 2.4, printed p.12, explicitly raises angular behavior at \(\beta\ge1\), suggesting absence of a limiting direction, contrasting Theorem 2.2 (strong repulsion). Their Theorem 2.1 classifies the barycentric displacement \(Y_n=X_n-G_n\) rather than the actual position \(X_n\). Here we prove a stronger angular statement for the actual position in **every transient displacement regime with \(d\ge2,\beta\ge1\)**, under the original assumptions (A1),(A2), including non-Markov increments. We do not claim the remaining recurrent displacement regimes, the actual-position recurrence/transience equivalence, or the one-dimensional angular claim. The latter is inapplicable to a disconnected zero-dimensional sphere; source Theorem 2.3 already controls one-dimensional transient displacement.

Let \(X_1\) be deterministic, \(G_n=n^{-1}\sum_{i=1}^n X_i\), \(Y_n=X_n-G_n\) and \(\Delta_n=X_{n+1}-X_n\). Assume bounded increments and directional ellipticity as in (A1), and uniformly in \(n\) as \(|Y_n|\to\infty\),
\[
\mathbb E_n\Delta_n=\rho |Y_n|^{-\beta}\widehat Y_n+
O(|Y_n|^{-\beta}(\log|Y_n|)^{-2}),
\qquad
\mathbb E_n[\Delta_n\Delta_n^T]=\sigma^2 I+o((\log|Y_n|)^{-1}),
\tag{1}
\]
with \(\sigma^2>0\); these are their equations (2.2),(2.5),(2.6). Conditional expectations refer to the source filtration, not just current state. Assume either \(\beta=1\) and \(\rho>(2-d)\sigma^2/2\), or \(\beta>1,d\ge3\).

**Theorem.** For every nonempty relatively open set \(O\subset\mathbb S^{d-1}\) and every \(L>0\), almost surely there are infinitely many integers \(n\) with
\[
X_n\ne0,\qquad \widehat X_n\in O,\qquad |X_n|>L\sqrt n.
\tag{2}
\]
The assertion holds simultaneously for all such \(O,L\). Thus the entire unit sphere is the cluster set of directions of the actual positions and, along every angular neighborhood, the diffusive-scale normalized radius has unbounded limsup. It does not follow that \(|X_n|\to\infty\); no such claim is made. The result in particular establishes the angular nonconvergence conjectured in §2.4 throughout all transient displacement regimes in dimensions at least two.

## 2. Moment estimates and transient radial preparation
Write \(b_n=\mathbb E_n\Delta_n\), \(v_n=\mathbb E_n|\Delta_n|^2\), \(r_n=|Y_n|\). The exact barycentric identities are
\[
Y_{n+1}=\frac n{n+1}(Y_n+\Delta_n),\qquad
G_{n+1}-G_n=\frac{Y_{n+1}}n.
\tag{3}
\]
In particular \(Y_1=0\). Put \(a_n=2Y_n\cdot b_n+v_n\). By bounded increments and (1) with \(\beta\ge1\), there is a deterministic \(C\) with \(|a_n|\le C\) for all \(n\). As \(|Y_n|\to\infty\),
\[
a_n\longrightarrow a_*:=2\rho\,{\bf1}_{\{\beta=1\}}+d\sigma^2
\tag{4}
\]
in the uniform asymptotic sense of (1). In our parameter regimes \(a_*>2\sigma^2>0\). Choose a fixed radius \(R_0\) and \(c_0>0\) such that \(a_n\ge c_0\) whenever \(r_n\ge R_0\). Theorem 2.1 of the source gives \(r_n\to\infty\) almost surely.

We record basic global and conditional estimates. From (3) and the bound on \(a_n\),
\[
\mathbb E_n r_{n+1}^2\le r_n^2+C.
\tag{5}
\]
Likewise
\[
\mathbb E_n r_{n+1}^4\le r_n^4+C_1(r_n^2+1).
\tag{6}
\]
Indeed expand \(|Y+\Delta|^4=r^4+2r^2(2Y\cdot\Delta+|\Delta|^2)+(2Y\cdot\Delta+|\Delta|^2)^2\). Conditional expectation of the linear term is bounded above by \(2Cr^2\), and the last term is bounded by \(C'(r^2+1)\) by the jump bound. Multiplying by \((n/(n+1))^4\le1\) yields (6); the original expected fourth power is nonnegative.

Iteration gives \(\mathbb E r_n^2=O(n)\). By the sum representation in (3) and Minkowski,
\[
\|G_n\|_{L^2}\le |X_1|+\sum_{k=1}^{n-1}\frac{\|Y_{k+1}\|_{L^2}}k
=O(\sqrt n),\qquad
\|X_n\|_{L^2}=O(\sqrt n).
\tag{7}
\]
For a starting state at time \(n\) satisfying \(|X_n|,r_n\le M\sqrt n\), iteration of (5),(6) over \(n\le k\le2n\) gives conditional estimates
\[
\mathbb E_n r_k^2\le C_M n,\qquad
\mathbb E_n r_k^4\le C_M n^2,\qquad
\mathbb E_n|X_k|^2+\mathbb E_n|G_k|^2\le C_M n.
\tag{8}
\]
The last follows by conditional Minkowski in the sum of increments \(Y_{k+1}/k\) and \(|G_n|\le 2M\sqrt n\). All constants only depend on fixed \(M\) and original process bounds, not history.

Define
\[
q_n=\mathbb P\{\exists k\ge n:r_k<R_0\mid\mathcal F_n\}.
\]
The future events decrease in \(n\), so \(q_n\) is a bounded nonnegative supermartingale. Its expectations tend to zero by transience; hence \(q_n\to0\) almost surely by supermartingale convergence. Fix \(\delta>0\) small enough that \(c_0-(c_0+C)\delta\ge c_0/2\). On \(\{q_n\le\delta\}\), for each \(k\ge n\),
\[
\mathbb E_n a_k\ge c_0-(c_0+C)\mathbb P_n(r_k<R_0)\ge c_0/2.
\]
The exact identity
\[
\mathbb E_k[(k+1)^2 r_{k+1}^2]=k^2r_k^2+k^2a_k
\]
then implies
\[
\mathbb E_n r_{2n}^2 \ge (4n^2)^{-1}(c_0/2)\sum_{k=n}^{2n-1}k^2
\ge c_0 n/8.
\tag{9}
\]
Combining (9) with (8), conditional Paley–Zygmund (or conditional Cauchy–Schwarz applied to \(r_{2n}^2\) above threshold) gives
\[
\mathbb P_n\{r_{2n}\ge\sqrt{c_0/16}\sqrt n\}\ge p_M>0
\tag{10}
\]
on the good initial-state event \(D_n(M)=\{|X_n|,r_n\le M\sqrt n,\ q_n\le\delta\}\). Indeed the expectation of \(r_{2n}^2\) contributed above threshold \(c_0n/16\) is at least \(c_0n/16\), and its square is at most \(C_M n^2\) times that probability. Choose \(M'\) sufficiently large that conditional Markov's inequality from (8) places both \(|X_{2n}|\) and \(r_{2n}\) below \(M'\sqrt n\), except on probability at most \(p_M/2\). Thus for suitable constants \(0<\ell_M<K_M<\infty\) (rescale by \(\sqrt{2n}\)), on \(D_n(M)\),
\[
\mathbb P_n\{\ell_M\le |Y_{2n}|/\sqrt{2n}\le K_M,\quad |X_{2n}|/\sqrt{2n}\le K_M\}\ge p_M/2.
\tag{11}
\]
This preparation uses the source transience theorem, not an unproved uniform hitting estimate.

## 3. Conditional finite-horizon steering away from zero
We establish a general uniform steering lemma tailored to the present assumptions.

**Lemma.** Suppose (1), bounded increments and \(d\ge2,\beta\ge1\). Fix \(0<\ell<K<\infty\), a nonempty open angular set \(O\), and target \(D>0\). Then there exist \(p>0\), \(N\) such that for all \(n\ge N\), almost surely on
\[
S_n=\{\ell\le|Y_n|/\sqrt n\le K,\ |X_n|/\sqrt n\le K\},
\]
\[
\mathbb P_n\{X_{2n}\ne0,\widehat X_{2n}\in O,\ |X_{2n}|>D\sqrt n\}\ge p.
\tag{12}
\]
The same holds for arbitrary history-dependent increments satisfying the uniform source assumptions; no conditional Markov transition law is needed.

*Proof.* Set \(\gamma=\rho{\bf1}_{\{\beta=1\}}\). Consider times \(s=k/n\in[1,2]\), scaled coordinates \(y_k=Y_k/\sqrt n\), \(g_k=G_k/\sqrt n\). For fixed \(0<r<R<\infty\), while \(r\le|y_k|\le R\), the conditional mean increment from (3) has the uniform expansion
\[
\mathbb E_k(y_{k+1}-y_k)
=\frac1n\big(\gamma y_k/|y_k|^2-y_k/(k/n)\big)+o(n^{-1}).
\tag{13}
\]
For \(\beta=1\), the scaled mean term follows from (1): \(b_k/\sqrt n=(\rho/n)y_k/|y_k|^2+O(n^{-1}(\log n)^{-2})\) on this fixed annulus. For \(\beta>1\) it is \(O(n^{-(1+\beta)/2})=o(1/n)\). The scalar contraction \(k/(k+1)\) causes only \(O(n^{-2})\) changes in (13), uniformly on \([1,2]\). The centered random increment has covariance
\[
\mathbb E_k[\xi_{k,n}\xi_{k,n}^{T}]=\sigma^2 I/n+o(n^{-1}),
\quad \xi_{k,n}=\frac{k}{k+1}\frac{\Delta_k-b_k}{\sqrt n},
\tag{14}
\]
and norm bounded by \(2B/\sqrt n\) where \(B\) bounds jumps. The subtraction of \(b_k b_k^T=O(n^{-1})\) before division by \(n\) is negligible. These are deterministic uniform errors on every fixed annulus, including arbitrary histories and conditional laws after a starting-time event.

For clarity, prove a localized conditional weak-limit statement sufficient for (12). Suppose there were a sequence \(n_j\to\infty\) and events \(A_j\in\mathcal F_{n_j}\) of positive probability on which the starting scaled state is in \(S_{n_j}\) and the conditional success probability in (12) is at most \(\varepsilon_j\downarrow0\). Such a sequence exists if the claimed eventual uniform positive lower bound fails. By partitioning the compact set of starting pairs \((y,g)\), where \(\ell\le|y|\le K\) and \(|g|\le2K\), into finitely many sets of diameter at most \(1/j\), keep a positive-probability portion of \(A_j\) in a single such set. Along a subsequence the starting pair converges uniformly on these restricted events to deterministic \((y_0,g_0)\) in that compact set. Work under probability laws \(\mathbb P(\cdot\mid A_j)\). Every future conditional mean or covariance relative to the evolving filtration retains the same version on \(A_j\), since this event is measurable at the start. Thus all original martingale and uniform estimate properties hold under these possibly changing probability laws. This device avoids assumptions about regular conditional probability kernels for the full histories.

Fix the limiting pair and choose a bounded piecewise \(C^1\) path \(y_*(s)\) on \([1,2]\) with \(y_*(1)=y_0\), staying above radius \(\ell\). One explicit construction is to choose a direction \(e\in O\) and rotate \(y_0\) along a spherical arc of radius \(|y_0|\) to \(|y_0|e\) on \([1,5/4]\), and then increase its magnitude along \(e\) to a sufficiently large finite number \(H\) at time 2. A piecewise smooth spherical arc exists for all starting directions because \(d\ge2\), including antipodes. Let
\[
g_*(s)=g_0+\int_1^s y_*(u)/u\,du,\qquad x_*(2)=g_*(2)+y_*(2).
\]
The component of \(g_*(2)\) perpendicular to \(e\) has norm at most \(|g_0|+|y_0|\log(5/4)\), independent of \(H\), while the later radial segment adds only nonnegative magnitude in direction \(e\). Therefore \(H\) can be chosen so that \(x_*(2)\) lies strictly inside the desired cone, and has norm strictly larger than \(D\). In this construction the angular target includes \(e\) in its relative interior, so the desired terminal condition is open in \(\mathbb R^d\).

Choose an annulus \(r<|y|<R\) containing the entire path \(y_*\) in its interior, with \(r>0,R<\infty\). Define a globally Lipschitz drift \(\widetilde b(s,y)\) by smoothly modifying the singular term of \(\gamma y/|y|^2-y/s\) below radius \(r/2\), keeping the drift unchanged on the closed annulus and retaining the linear term. Extend each scaled discrete process artificially after the first discrete exit from \(r<|y|<R\) (not before or at its exit step): the artificial increment has drift \(n^{-1}\widetilde b(k/n,y_k)\) and independent additive centered noise of covariance exactly \(\sigma^2 I/n\), bounded by \(C/\sqrt n\), for example uniformly chosen signed coordinate vector with length \(\sigma\sqrt d/\sqrt n\). Before and on the exit step the exact original recursion is used. On a product probability space the additional noises are independent, and the extended filtration contains original past and artificial noises when revealed. Thus this global extension has uniformly bounded centered noise, accumulated mean drift equal to the Euler discretization of \(\widetilde b\) plus deterministic uniform \(o(1)\) over the horizon, and bracket matrix converging uniformly to \((s-1)\sigma^2 I\). The jumps of the original centered scaled martingale satisfy the same bound before exit by (14). The martingale functional central limit theorem (Lindeberg is automatic from bounded \(O(n^{-1/2})\) martingale increments; predictable covariance converges uniformly as in (14)) therefore yields, under the conditional laws \(\mathbb P(\cdot\mid A_j)\), convergence of its noise path to \(\sigma B(s-1)\), standard \(d\)-dimensional Brownian motion. Here the limit is deterministic in its covariance, and no independence between the starting histories and future noises is assumed or required.

The globally Lipschitz additive-noise integral equation
\[
y(s)=y_0+\int_1^s\widetilde b(u,y(u))du+\sigma B(s-1)
\tag{15}
\]
has a unique solution and a continuous map from continuous noise paths (uniform metric) and initial state to solution by Gronwall. Its Euler approximation converges along converging continuous noise paths: the global Lipschitz and linear-growth bounds yield uniform solution size bounds, the mesh oscillations go to zero, and the resulting Riemann integral error goes to zero uniformly by continuity in time on \([1,2]\). Equivalently, apply Gronwall to the linearly interpolated sum equation, whose remainder goes to zero in probability by these bounds and continuity of the limiting noise; the exact mean error before exit has deterministic total \(o(1)\), after exit zero. Hence the artificially extended scaled \(y\)-path converges to (15) in law with continuous limit. Also define its artificial \(g\)-path by the exact sum \(g_{k+1}-g_k=y_{k+1}/k\); it agrees with the true \(g\) before and on the exit step, and its Riemann sums converge jointly to \(g(s)=g_0+\int_1^s y(u)/u\,du\). These facts establish the requisite local diffusion limit without any assertion about behavior of (15) at the origin, or outside the chosen annulus for the true process.

For the target path, the deterministic continuous driving function
\[
h(s)=\sigma^{-1}\left[y_*(s)-y_0-\int_1^s\widetilde b(u,y_*(u))\,du\right],\qquad h(1)=0,
\]
is piecewise \(C^1\). Brownian motion has positive probability of being uniformly within any positive distance of this function (the elementary full support of Wiener measure, or Cameron–Martin theorem plus Brownian small-ball positivity). By continuous dependence in (15), there exists a positive-probability open tube around \(y_*\) for the limiting diffusion such that all its paths remain strictly within the selected annulus and their terminal \(g(2)+y(2)\) meets the strict cone and norm target. Weak convergence and the open-set inequality give a strictly positive liminf of this same tube event for the artificially extended paths. One may shrink the uniform tube radius to ensure its closure stays in the annulus and terminal target interior, by compactness of the deterministic path and the strict inequalities. On that event the original process was never stopped, since the first exit would produce a grid value outside the tube. The true \(X_{2n}/\sqrt n\) is then the artificial terminal sum. This contradicts the success probability at most \(\varepsilon_j\) under the chosen starting event laws \(A_j\). The asserted eventual uniform lower bound is proved. \(\square\)

## 4. Infinite angular visits from conditional lower probabilities
Fix \(O\) and \(L>0\). Apply the preparation (11) and then steering (12) at time \(2n\) with \(\ell=\ell_M,K=K_M\), \(D=\sqrt2 L\), to get a deterministic \(c_{M,O,L}>0\) such that on \(D_n(M)\), for all sufficiently large \(n\),
\[
\mathbb P_n\{\widehat X_{4n}\in O,\ |X_{4n}|>L\sqrt{4n}\}\ge c_{M,O,L}.
\tag{16}
\]
Indeed on the interior event (11), \(\mathbb P_{2n}\) of the target is at least \(p\); conditional tower property bounds (16) below by \(p p_M/2\). The steering norm threshold \(D\sqrt{2n}=\sqrt2 L\sqrt{2n}=L\sqrt{4n}\) is exact.

It remains important to show why mere unconditional tightness in (7) suffices; we do not assert that a fixed \(M\) bounds all scaled starting states pathwise. Suppose there is an integer \(N_0\) with event \(A=\{\hbox{no target visit at any }k\ge N_0\}\) of positive probability \(a>0\). By (7) choose \(M<\infty\) so large that
\[
\sup_n\mathbb P\{|X_n|>M\sqrt n\text{ or }r_n>M\sqrt n\}<a/4.
\]
Because \(q_n\to0\) almost surely, for all sufficiently large \(n\), \(\mathbb P(q_n>\delta)<a/4\). Thus \(\mathbb P(A\cap D_n(M))\ge a/2\) for every sufficiently large \(n\). But for \(4n\ge N_0\) the target at \(4n\) is incompatible with \(A\). Formula (16) bounds \(\mathbb P(A\mid\mathcal F_n)\le1-c_{M,O,L}\) on \(D_n(M)\). Since \(A\in\mathcal F_\infty\), bounded martingale convergence gives \(\mathbb P(A\mid\mathcal F_n)\to1_A\) almost surely. Consequently
\[
\mathbb P(A\cap D_n(M))\le
\mathbb P(A\cap\{\mathbb P(A\mid\mathcal F_n)\le1-c_{M,O,L}\})\longrightarrow0,
\]
contradiction. Hence every \(N_0\) has probability zero of no target hit thereafter, proving infinitely many visits. Intersect the resulting probability-one statements over a countable topological basis of nonempty spherical neighborhoods and all positive integer \(L\). Every nonempty relatively open \(O\) contains a basis neighborhood and every \(L>0\) is below some positive integer; this gives simultaneity, and the full cluster sphere follows by choosing nested neighborhoods and increasingly late visits. All assertions concern the actual position rather than just the displacement.

## 5. Prior, limitations and proof dependencies
- Primary arXiv:1003.3121v2, pp.7–8 source assumptions (A1),(A2), Theorem2.1, source §2.4 p.12 directly verified. The transience of \(Y\) is essential; it certifies \(q_n\to0\) and positivity of the large-radius radial drift used in (9). The unresolved angular question is answered here in these transient regimes, not all recurrent regimes.
- Related prior central-origin biased random walks have no limiting direction under critical drift, as discussed e.g. Wade's angular asymptotics lectures; those walks replace the barycentre by a fixed origin, and cannot directly settle this position-versus-barycentre problem. Here both the current position and the running centre are tracked on each scaled dyadic block.
- Live repository search exact source ID at indexed main 6b5b4ebbe56b51d32b324c769f2873df7ce03d89 found the separate December23 CMVW reverse-transience counterexample using a compactly shifted attractive drift with \(\beta=0\), not an angular theorem. This prior packet is explicitly distinct and not claimed anew. Direct ordinary searches around source, author and current preprints found the original angular question and related centrally biased walks or excluded-volume barycentric walks, including aiXiv:261208.000004 (a different planar excluded-volume model with superdiffusive scaling/direction), no exact actual-position theorem for the present weak transient radial model. This is not exhaustive priority certification.
- Standard martingale functional CLT, Brownian path support, additive-noise Lipschitz ODE, Paley–Zygmund, and martingale convergence are classical inputs. We explicitly avoid a global singular diffusion claim, an invariance principle for arbitrary initial laws near zero, or any assertion that a bounded-in-probability state stays in a fixed compact rescaled region forever.
- Source d=1 excluded because spherical rotation through a nonzero path is unavailable and the source already has a direction mechanism when displacement is transient. No result claimed for \(\beta<1\), for all recurrent displacement regimes, for a critical recurrent threshold \(\rho=\rho_0\), or for actual-position transience. Independent cold mathematical audits passed; priority remains provisional.
