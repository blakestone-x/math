---
title: "Planar edge-reinforced walk at every finite initial weight: exponential localization and positive recurrent mixing chains"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

For the linearly edge-reinforced random walk (LERRW) on the square lattice, recurrence is known at every positive initial edge weight, whereas exponential localization of the mixing field is established in the strong-reinforcement regime. Basu, Dhar, Kozma and Velusamy (December 2026, arXiv:2612.47168, Remark 2) ask whether the recent all-coupling localization theorem of Wang and Zeng for the constant-weight \(H^{2|2}\) model extends to the gamma-distributed edge weights of LERRW. We prove that extension, in fact for arbitrary independent identically distributed positive couplings with a finite first moment. The proof anneals Wang–Zeng's effective-conductance differential inequality and Mermin–Wagner estimate over the couplings. An annular estimate tending to zero without any prescribed rate suffices by dyadic factorization to obtain faster-than-polynomial wired-ball decay. In the fractional-moment Simon–Lieb recursion, boundary couplings and the killed Green function are correlated; an exact monotone killing-parameter coupling gives the required negative correlation and an exponential bound. For LERRW with arbitrary fixed initial weight \(a>0\), this proves uniform-in-volume exponential localization of fractional stationary-measure ratios and positive recurrence of its infinite-volume quenched mixing chain. The same Green-function argument proves positive recurrence of the discrete-time mixing chain of a vertex-reinforced jump process with iid positive finite-mean couplings. For LERRW we obtain uniform-in-time annealed exponential spatial localization and the sharp first-return power exponent \(-1/2\) in two dimensions at every \(a>0\). The upper bound \(O_a((1+\log n)^2/\sqrt n)\) uses the existing adaptive-volume argument; the matching logarithmic lower bound uses a root change at the first crossing of a small stationary-ratio level. No exact two-dimensional return-tail equivalent is asserted.

## 1. Main results and priority scope

Let the ambient graph be the nearest-neighbor square lattice or the square torus of side \(2N+1\), with simple edges, \(N\ge2\). Write \(\operatorname{dist}\) for the ambient nearest-neighbor graph distance. On its edges assign independent identically distributed strictly positive finite random variables \(W_e\) such that
\[
\mathbb E W_e<\infty .
\tag{1}
\]
Conditionally on these couplings, let \(\beta\) have the usual \(H^{2|2}\) random-potential law. For any finite region \(D\) of the ambient graph, write
\[
H_D=2\operatorname{diag}(\beta_D)-W_{DD},\qquad
\widehat G_D=H_D^{-1}.
\]
The law of \(\beta_D\) is the standard finite-region marginal with killing parameter \(\eta_D(z)=\sum_{v\notin D}W_{zv}\). We recall its exact form below. Expectations in our results include both couplings and potential.

**Theorem 1 (random-coupling fractional localization).** For every \(0<s<1/2\) there exist constants \(C_s,c_s>0\), depending only on \(s\) and the edge-weight law, such that
\[
\mathbb E[\widehat G_D(x,y)^s]
\le C_s e^{-c_s\operatorname{dist}(x,y)}
\quad (x,y\in D)
\tag{2}
\]
uniformly over all finite regions \(D\) in the lattice and in all square tori \(N\ge2\). This includes disconnected \(D\) and, on a torus, \(D\) equal to the full torus. It also yields the same estimate for the increasing infinite-volume Dirichlet Green function on the lattice by monotone convergence. No lower bound on the couplings away from zero is required.

**Corollary 1A (random-weight VRJP).** For the vertex-reinforced jump process with the above iid couplings, the discrete-time sequence of visited vertices on \(\mathbb Z^2\) is, conditional on the coupling configuration for almost every such configuration, a mixture of irreducible positive recurrent reversible Markov chains. The assertion concerns the discrete jump sequence; no additional claim about continuous-time explosion or return-time integrability is needed. The proof appears in §7.

For LERRW on a torus started at \(o\), the initial weight of every edge is \(a>0\), and every traversal increases that edge weight by one. On a finite graph its law is a mixture of reversible random walks. Denote the (unnormalized or normalized) positive stationary weights of the mixing chain by \(\pi(x)\).

**Theorem 2 (uniform stationary-ratio localization at all \(a\)).** For every \(a>0\) and every \(0<s<1/2\), there exist \(C_{a,s},c_{a,s}>0\) such that on all these tori,
\[
\mathbb E_o\!\left[\left(\frac{\pi(x)}{\pi(o)}\right)^{s}\right]
\le C_{a,s} e^{-c_{a,s}\operatorname{dist}(o,x)} .
\tag{3}
\]
Here the expectation is under the mixing measure rooted at \(o\). In particular the conclusion of Angel–Crawford–Kozma's small-initial-weight fractional localization estimate [3, Theorem 2] needed in Basu–Dhar–Kozma–Velusamy [2, Lemmas 16 and 19] holds on square tori at every fixed \(a>0\).

**Theorem 3 (infinite walk).** On \(\mathbb Z^2\), LERRW started at \(o\), with any fixed \(a>0\), is a mixture of irreducible positive recurrent reversible random walks. There is a mixing environment whose stationary ratios satisfy (3) on the infinite lattice. Moreover
\[
\sup_{k\ge0}\mathbb P_o(X_k=x)\le C_a e^{-c_a|x-o|_1},
\qquad
\mathbb P_o(T_o^+\ge n)\le C_a\,\frac{(1+\log n)^2}{\sqrt n}
\quad(n\ge2).
\tag{4}
\]
Furthermore there exist \(b_a<\infty\) and \(c_a'>0\) such that, for all sufficiently large \(n\),
\[
\mathbb P_o(T_o^+\ge n)\ge \frac{c_a'}{\sqrt n(1+\log n)^{b_a}} .
\tag{4a}
\]
In particular,
\[
\lim_{n\to\infty}\frac{\log \mathbb P_o(T_o^+\ge n)}{\log n}=-\frac12.
\tag{4b}
\]
Constants may change between conclusions. Positive recurrence here is a statement about the quenched mixing chain, not about finiteness of the annealed first-return mean.

The main analytic input is Wang–Zeng [1, arXiv:2610.10982v2, October 22, 2026], Theorem 1, for **constant** coupling on \(\mathbb Z^2\), and specifically their exact arbitrary-graph effective-conductance estimates (Lemmas 8 and 10), Mermin–Wagner input (Lemma 11), block factorization (Lemma 13), and conditional Green estimate (27). Basu–Dhar–Kozma–Velusamy [2, December 29, 2026] explicitly speculate in Remark 2 that the analogous localization estimate holds at every \(a>0\) on \(\mathbb Z^2\), following [1], which would extend their small-\(a\) first-return upper bound. We address that gap by the random-coupling extension (2). The fixed-coupling model, small-\(a\) localization [3], the root-change identity, the finite-graph mixing representation [4], and the earlier adaptive-volume first-return argument [5] are antecedents. In particular [5] already obtains the logarithmic power two at sufficiently small \(a\); the new point in the last inequality of (4) is its extension to *all* \(a\), not the logarithmic improvement itself. Neither [2] nor [5] gives a matching two-dimensional logarithmic lower bound at all \(a\); (4a) is proved separately below.

## 2. Exact finite-graph ingredients

We use the conventions of [1, §3]. For any finite set \(D\), a symmetric nonnegative coupling matrix \(W_{DD}\) (off-diagonal in the original graph), and a nonnegative killing vector \(\eta_D\), the probability law \(\nu_D^{W,\eta}\) of \(\beta_D\) is supported on
\(2\operatorname{diag}(\beta_D)-W_{DD}>0\)
and has Laplace transform
\[
\begin{split}
\mathbb E_{\nu_D^{W,\eta}}
e^{-\sum_i\lambda_i\beta_i}
={}&\prod_i(1+\lambda_i)^{-1/2}\\
&\times\exp\left\{
-\sum_{\{i,j\}\subset D}W_{ij}
[\sqrt{(1+\lambda_i)(1+\lambda_j)}-1]
-\sum_i\eta_i(\sqrt{1+\lambda_i}-1)
\right\}.
\end{split}
\tag{5}
\]
Here \(\lambda_i\ge0\) and the edge sum is for original off-diagonal matrices; conditional effective matrices can also have diagonal terms, for which we use the general conditional law of [1]. For zero initial killing on a finite ambient graph, marginalizing to \(D\) gives exactly \(\eta_i=\sum_{j\notin D}W_{ij}\). The same formula defines the infinite-volume consistent marginals. In particular, conditionally on \(W\), restrictions to two sets with no connecting edge are independent, by factorization of (5), including their induced killing parameters.

All killed Green matrices have nonnegative entries: a positive definite symmetric matrix with nonpositive off-diagonals is an invertible M-matrix. The Schur complement conditional law is [1, Proposition 4, equations (15)–(17)]. In that law and more generally for deterministic nonnegative vectors \(p,q\), [1, equation (27)] gives
\[
\mathbb E_{\nu_D^{W,\eta}}
[(p^T H_D^{-1}q)^s]
\le K_s\|p\|_1^s\|q\|_1^s,\qquad
0<s<1/2,
\tag{6}
\]
with \(K_s=2^{-s}\Gamma(1/2-s)/\sqrt\pi\), uniformly in the region, coupling and nonnegative killing.

On a finite connected graph pinned at a vertex \(b\), put \(U_i=e^{u_i}=G(b,i)/G(b,b)\), so \(U_b=1\). In particular
\[
U_{D}=\widehat G_D W_{Db},\qquad D=V\setminus\{b\}.
\tag{7}
\]
The law of \(u\) is denoted by \(\mu_b^W\). Its Ward identity states \(\mathbb E_{\mu_b^W}U_i=1\), so for \(0\le t\le1\), \(\mathbb E_{\mu_b^W}U_i^t\le1\). These are [1, §3, equations (9), (23)–(24)]. We also use their monotonicity input [1, equation (84) and its proof, citing Poudevigne's Theorems 5–6]: increasing deterministic nonnegative edge weights reduces the expectation of a convex function of \(U_i\), hence **increases** the expectation of \(U_i^{1/2}\). For contractions we use Poudevigne-Auboiron [7, Theorem 5] directly: merging two vertices replaces their respective incident couplings to any remaining vertex by their sum. Its coupling leaves the pinned denominator \(G(b,b)\) unchanged and conditionally averages the numerator \(G(b,i)\), as is seen by taking the vector \(X^1=e_b\) and \(X^2=e_i\) in that theorem (the pin is not in a contracted layer). Jensen with \(-\sqrt{t}\) gives the comparison towards the contracted graph. This is valid for nonadjacent vertices too, since the pair coupling may initially be zero in the connected underlying graph; alternatively add a positive pair coupling tending to zero and use the finite law continuity. Iterating gives the layer comparison [1, equation (84)] for inherited arbitrary positive weights, adding parallel weights and deleting loops. We will use only these deterministic comparisons, then average over the independent couplings.

We detail the one place in the Green recursion where dependence of the coupling and the potential matters.

**Lemma 4 (monotone killing).** Fix the off-diagonal couplings on a finite region \(D\). For \(x,y\in D\) and \(s>0\), the function
\[
\eta\longmapsto
\mathbb E_{\nu_D^{W,\eta}}[\widehat G_D(x,y)^s]
\]
is nonincreasing coordinatewise whenever the expectations exist.

Indeed if \(\eta'\ge\eta\), the Laplace transform (5) identifies the law at \(\eta'\) with the law at \(\eta\) plus independent nonnegative increments in the coordinates, independent also of the original \(\beta\). The \(i\)-th extra increment has Laplace transform
\(\exp[-(\eta'_i-\eta_i)(\sqrt{1+\lambda}-1)]\).
This is the transform of a nonnegative variable: the exponent is the Lévy integral
\[
\sqrt{1+\lambda}-1
=\frac1{2\sqrt\pi}\int_0^\infty
(1-e^{-\lambda t})e^{-t}t^{-3/2}\,dt .
\]
For instance its nonnegative increment can be constructed as the limit of the Poisson jump sums on truncating the Lévy measure below a positive threshold, since \(\int_0^1 t\,t^{-3/2}dt<\infty\). Adding nonnegative values to \(\beta\) adds a nonnegative diagonal matrix to \(H_D\), preserving positive definiteness and the M-matrix property. Along this interpolation the derivative of the inverse is \(-H_D^{-1}(2\operatorname{diag}\Delta)H_D^{-1}\), entrywise nonpositive. This pathwise coupling proves the lemma. \(\square\)

## 3. Annealed annular bound

Use the exact square annular-block construction of [1, Definition 3 and §§5–6]. With lattice \(\ell^1\) radius \(r\ge32\) an integer, two boundary layers of a dyadic annulus are contracted to distinct vertices \(a,b\) (inner and outer), with the interior ordinary square-lattice edges unchanged. Parallel edge weights are added. All the geometrical properties used below are those of [1]: the interpolation cutoff \(f\) equal to one on the inner boundary and zero on the outer, linear in radial distance between \(5r/4\) and \(7r/4\), satisfies \(|\nabla f|\le2/r\), is constant across all boundary-incident edges, and has at most \(18r^2\) nonzero edge differences. Both endpoints of its nonzero differences are at \(\ell^1\) distance at least \(r/4-2\) from the inner and outer layers. In the block in which \(a,b\) are identified to one pin, the whole ball of radius \(\lfloor r/8\rfloor-1\) about any of these bulk endpoints is the original square-lattice geometry. These assertions follow directly by the displayed radial cutoff of [1, equation (61)].

For a realization of original independent couplings \(W_e\), first dominate them by \(A_e=1+W_e\), and on any contracted edge let \(A_e\) now denote the sum of those augmented original couplings represented by that edge. In particular \(A_e\ge1\). On the block consider the deterministic one-parameter weights \(w A_e\), \(1\le w\le2\), and write \(M_A(w)\) for the mean effective conductance between \(a,b\) defined in [1, Lemma 8, equations (30)–(32)]. Its construction uses the field on the block with \(a,b\) identified into a single pin, denoted here by \(\widetilde u\); put \(\widetilde U_i=e^{\widetilde u_i}\) at interior vertices and \(1\) at both boundary labels. The exact deterministic estimate [1, Lemma 10, equation (50)] is
\[
M_A(w)^2\le (w+1)M_A'(w)D_A(w),\quad
D_A(w)=\sum_e w A_e\,(\nabla_e f)^2\,
\mathbb E_{wA}[(\widetilde U_i\widetilde U_j)^{1/4}].
\tag{8}
\]
Here \(e=\{i,j\}\), and the expectation on the right is the merged-pin field; \(M_A'(w)\ge0\), \(M_A(w)>0\) on this connected graph. The general-weight form of the derivation of the derivative in [1, equations (56)–(59)] also gives
\[
0\le\partial_{W_e}M(W)\le1.
\tag{9}
\]
The upper bound follows directly in their proof from the conditional derivative expressions, bounded by one, for both internal and terminal-adjacent edges (equations (46), (55) and (58)). Thus \(M_A'(w)\le\sum_e A_e\). Also [1, Lemma 8, equation (31)] bounds \(M_A(w)\) by the total weights out of the inner terminal, so it is finite and integrably bounded at each \(w\) on a finite block. These facts justify differentiating the annealed mean
\[
m_r(w)=\mathbb E_A M_A(w)
\]
and give \(m_r'(w)=\mathbb E_A M_A'(w)\); continuity follows by domination of the continuous deterministic derivative on \([1,2]\). Taking square roots of (8) and then Cauchy–Schwarz across the couplings proves
\[
m_r(w)^2\le(w+1)m_r'(w)\,\mathbb E_A D_A(w).
\tag{10}
\]
This annealed differential inequality is the first extension beyond constant weights. It is important to average the squared inequality in this form, rather than incorrectly factor two correlated random quantities.

We now prove that the last factor in (10) tends to zero. Fix a bulk endpoint \(y\), put \(L=\lfloor r/8\rfloor\ge4\), and use the logarithmic cutoff \(v_y\) of [1, equation (71)],
\[
v_y(z)=\frac{[\log(L/(1+|z-y|_1))]_+}{\log L},\qquad v_y(\text{pin})=0.
\]
The support is inside the uncontracted bulk, so each nonzero gradient involves a single original iid coupling. For edges joining distance levels \(k,k+1\) from \(y\), its gradient magnitude is at most \(1/((k+1)\log L)\), and there are at most \(C(k+1)\) such edges, counting orientations.

Write
\[
S_y(w,A)=\sum_{i\to j}(w A_{ij}+1)(v_y(i)-v_y(j))^2 .
\]
Because only single original couplings contribute and \(w\in[1,2]\), the finite first moment and this edge-count bound give
\[
\sup_{1\le w\le2}\mathbb E_A S_y(w,A)
\le \frac{C(1+\mathbb EW_e)}{(\log L)^2}
 \sum_{k=0}^{L-2}(k+1)^{-1}
\le\frac{C'}{\log L}.
\tag{11}
\]
The bounds are uniform over the relevant bulk endpoints and annuli. Apply [1, Lemma 11, equation (66)] with its exponent \(1/2\) and \(q=2\), and set the shift amplitude \(\gamma=(\log L)^{1/4}\). As \(L\to\infty\), the maximum gradient is \(O(1/\log L)\), so \(4\gamma|\nabla v_y|\le1/2\) for all sufficiently large \(L\) as required. On each fixed realization of couplings the estimate is
\[
\mathbb E_{wA}[\widetilde U_y^{1/2}]
\le \exp[-\gamma/2+4\gamma^2 S_y(w,A)].
\tag{12}
\]
Separately, the Ward identity yields the uniform deterministic bound of one on the same expectation. On the event \(S_y(w,A)\le(\log L)^{-1/2}\), the positive term in (12) is at most four. By (11) the complementary coupling probability is \(O((\log L)^{-1/2})\), uniformly in \(w,y\). Therefore
\[
\sup_{w,y}
\mathbb E_A\mathbb E_{wA}[\widetilde U_y^{1/2}]
\le e^{-(\log L)^{1/4}/2+4}
+\frac{C'}{\sqrt{\log L}}
=:\delta_r\longrightarrow0.
\tag{13}
\]
This requires only a finite first moment, not a finite exponential moment or a deterministic upper bound on the weights.

For a bulk edge \(e=\{i,j\}\) with nonzero cutoff difference, set \(X_i(A)=\mathbb E_{wA}\widetilde U_i^{1/2}\), where \(0<X_i(A)\le1\) by Ward. Cauchy–Schwarz in the field gives
\(\mathbb E_{wA}[(\widetilde U_i\widetilde U_j)^{1/4}]\le(X_i X_j)^{1/2}\).
To weight by the random coupling, do not assume independence. For each fixed \(K>0\), split the coupling expectation at \(A_e=K\); since this edge is uncontracted, its law is that of a single augmented coupling. We have
\[
\mathbb E_A[A_e(X_i X_j)^{1/2}]
\le K(\mathbb E_A X_i)^{1/2}
+\mathbb E[A_e1_{\{A_e>K\}}]
\le K\sqrt{\delta_r}+\mathbb E[(1+W_e)1_{\{1+W_e>K\}}].
\tag{14}
\]
First let \(r\to\infty\) at fixed \(K\), then \(K\to\infty\), using finite mean. This gives convergence to zero uniformly in \(w\in[1,2]\) and in the relevant edges. The cutoff edge-count and difference bounds give \(\sum_e(\nabla_e f)^2\le72\), and \(w\le2\); therefore
\[
d_r:=\sup_{1\le w\le2}\mathbb E_A D_A(w)\longrightarrow0.
\tag{15}
\]
For each finite annulus \(d_r>0\) because there are nonzero cutoff differences and positive weights and fields. Together with (10) and positivity, \(m_r'(w)/m_r(w)^2\ge 1/(3d_r)\) throughout \([1,2]\). Integration yields \(m_r(1)\le3d_r\), since \(1/m_r(1)-1/m_r(2)\ge1/(3d_r)\) and the second reciprocal is nonnegative.

The deterministic bound [1, Lemma 8, equation (32)] on the original two-terminal field pinned at the outer terminal implies
\[
\mathbb E_{\mu_b^{A}}U_a^{1/2}\le C M_A(1)^{1/4}.
\]
Averaging and Jensen bound this by \(C m_r(1)^{1/4}\to0\). Finally the original weights \(W\) on the block are no larger than their augmented counterparts \(A\); by deterministic monotonicity of the half moment (§2), they satisfy the same upper bound. Thus there are numbers \(h_r\in(0,1]\), depending only on the common coupling law and \(r\), with \(h_r\to0\), such that
\[
\mathbb E_W\mathbb E_{\mu_b^W}U_a^{1/2}\le h_r
\qquad(r\ge32).
\tag{16}
\]
We may, for instance, replace the displayed positive upper bound by its minimum with the Ward bound one. The finite-mean conclusion requires no prescribed rate of decay for \(h_r\).

## 4. Wired square balls: faster than any polynomial

Let \(R=2^m r_0\) for fixed integer \(r_0\ge32\), \(m\ge1\). Wire the exterior of the lattice ball \(B(x,R)=\{y:|y-x|_1\le R\}\) into a pin \(b\), and put
\[
\Psi_{x,R}=(\widehat G_{B(x,R)}\eta_{B(x,R)})_x=U_x .
\]
The first equality is the Dirichlet Green representation of the pinned field from (7). We have, along \(R=2^m r_0\), decay faster than every power:
\[
\lim_{m\to\infty}
\frac{\log\mathbb E[\Psi_{x,R}^{1/2}]}{\log R}=-\infty
\tag{17}
\]
(with upper estimates sufficient in case the expectation is zero).
Indeed contract the same sequence of dyadic layers of this ball as in [1, §6.1]. The resulting chain consists of the initial ball and the annuli with radii \(2^j r_0\), \(j=0,\ldots,m-1\). For each deterministic choice of couplings, [1, Lemma 13] factorizes the relative fields between the shared terminal vertices; the half moment is the product of the corresponding block half moments as in [1, equation (81)]. The contraction upper bounds the original half moment by monotonicity, as in [1, equation (84)]. Conditional Ward bounds the initial-ball factor by one. Under independent original edge weights the couplings inherited by different blocks are independent: each original non-loop edge belongs to exactly one block, even if its endpoint is a shared terminal, and discarded loops do not enter the resulting fields. Therefore the expectation of the product of block half moments is the product of their expectations. By (16) the upper bound is \(\prod_{j=0}^{m-1}h_{2^jr_0}\). For any \(M>0\), all factors beyond a fixed index are at most \(e^{-M}\), since \(h_r\to0\); consequently the logarithm of the product divided by \(m\) tends to \(-\infty\). Since \(\log R=m\log2+\log r_0\), this proves (17). The same bound holds for any wired torus ball whose radius and incident edges do not wrap, because its local region, boundary edge weights and killing law coincide with those of the lattice. In particular for \(0<s<1/2\), Jensen implies
\[
Q_{R,s}:=\mathbb E[\Psi_{x,R}^{s}]=o(R^{-M})
\quad\text{for every }M>0
\tag{18}
\]
along these dyadic radii, uniformly in such balls and positions. This superpolynomial bound, rather than any prescribed rate in (16), is all that will be needed for the Green recursion.

## 5. Annealed Simon–Lieb recursion

We follow the Schur complement identity in [1, §6.2] but account for random coupling dependence.

Fix \(0<s<1/2\). For the time being take a dyadic \(R\) as in §4, and on tori restrict to side at least \(2R+5\), so the ball and all layers up to radius \(R+1\) do not wrap. Let \(D\) be an arbitrary finite region of the ambient lattice or such a torus. If \(x,y\in D\) have ambient distance at least \(R+2\), partition \(D\) into three disjoint sets
\[
A=D\cap B(x,R),\quad S=D\cap\{z:\operatorname{dist}(x,z)=R+1\},
\quad C=D\setminus(A\cup S).
\]
Here \(x\in A,y\in C\), and there is no edge joining \(A\) to \(C\). If no paths in \(D\) join \(x,y\), their Green entry is zero and it suffices to treat the remaining case. For this case the relevant middle layer \(S\) is nonempty.

Condition on all underlying couplings. Set \(\widehat G_A=(2\operatorname{diag}(\beta_A)-W_{AA})^{-1}\) and similarly \(\widehat G_C\). Schur complementation of \(A,C\) gives
\[
\widehat G_D(x,y)
=(\widehat G_A W_{AS}\,\check G_S\,W_{SC}\widehat G_C)_{xy},
\tag{19}
\]
where \(\check G_S\) is the inverse Schur complement on \(S\). Given \(\beta_A,\beta_C\), its law is the Green law of [1, Proposition 4], with nonnegative effective coupling matrix and nonnegative effective killing vector. Applying (6) conditionally, then using conditional independence of \(\beta_A,\beta_C\) (there are no edges between the two sets), gives exactly the analogue of [1, equation (90)]:
\[
\begin{split}
\mathbb E_\beta[\widehat G_D(x,y)^s\mid W]
\le K_s\,
&\mathbb E_\beta\left[\left(\sum_{\substack{u\in A\\v\in S}}
\widehat G_A(x,u)W_{uv}\right)^s\middle|W\right]\\
&\times\mathbb E_\beta\left[\left(\sum_{\substack{w\in S\\z\in C}}
W_{wz}\widehat G_C(z,y)\right)^s\middle|W\right].
\end{split}
\tag{20}
\]
We must not replace random \(W_{wz}\) by their means before controlling the dependence of the second factor.

The first factor on the right of (20) is a function only of couplings incident to \(A\), by its marginal Laplace law (5). The second is a function only of couplings incident to \(C\). These two edge sets are disjoint because \(A,C\) have no connecting edge. Consequently the factors are independent under the coupling law, and their product expectation factors. For the first factor, the nonnegative inverse comparison of a principal submatrix with the corresponding block of the full inverse ([1, the proof of (92)]) gives within the same ambient potential realization
\[
\sum_{u\in A,v\in S}\widehat G_A(x,u)W_{uv}
\le \Psi_{x,R}.
\tag{21}
\]
Indeed \(A\subset B(x,R)\), and the edges in the sum leave the radius-\(R\) ball for radius \(R+1\); all such weights are included in the full boundary killing of that ball. The principal inverse comparison follows also directly by Schur complementation and nonnegativity of the off-block inverse factors. Thus its annealed expectation to power \(s\) is at most \(Q_{R,s}\) from (18).

For the second factor, put \(\sigma_z=\sum_{w\in S}W_{wz}\), with summands restricted to existing ambient edges. Subadditivity of \(t^s\) on \(\mathbb R_+\) bounds the field expression by \(\sum_z\sigma_z^s\widehat G_C(z,y)^s\). Conditional on the couplings internal to \(C\) and all other boundary couplings of \(C\), except those between \(S\) and \(C\), the latter independent edge variables enter the marginal \(C\)-potential law only through its killing parameters. Lemma 4 implies that
\(\mathbb E_\beta[\widehat G_C(z,y)^s\mid W]\)
is a coordinatewise nonincreasing function of these boundary weights. Meanwhile \(\sigma_z^s\) is coordinatewise nondecreasing. Independent random variables are associated: the covariance between an increasing and a decreasing integrable function is nonpositive. For this particular version, one can apply the one-variable identity
\(2\operatorname{Cov}(f(X),g(X))=\mathbb E[(f(X)-f(X'))(g(X)-g(X'))]\le0\)
with an independent copy, and induct on the independent coordinates by conditioning (conditional expectations retain the respective monotonicities). Truncation proves the same for the nonnegative integrable functions here, which are integrable by finite mean and (6). We obtain
\[
\mathbb E_W\mathbb E_\beta[\sigma_z^s\widehat G_C(z,y)^s\mid W]
\le \mathbb E[\sigma_z^s]\;\mathbb E[\widehat G_C(z,y)^s]
\le K_W\,\mathbb E[\widehat G_C(z,y)^s].
\tag{22}
\]
The first factor is independent of the previously conditioned internal and other boundary weights. The second inequality holds with \(K_W=4\mathbb E W_e^s\), because at most four terms occur in the sum defining \(\sigma_z\) and \(t^s\) is subadditive.

Combining (20)–(22) gives the annealed recursion
\[
\mathbb E[\widehat G_D(x,y)^s]
\le K_s K_W Q_{R,s}
\sum_{\substack{z\in C\\z\sim S}}\mathbb E[\widehat G_C(z,y)^s].
\tag{23}
\]
The set in the sum lies on the radius-\(R+2\) layer, with size at most \(4(R+2)\) (a harmless larger polynomial bound would suffice), and its \(z\)'s have distance from \(y\) at least \(\operatorname{dist}(x,y)-R-2\). This argument does not require \(D\) to contain a full ball. It also applies to the full torus with zero killing; the \(\eta=0\) case of the general conditional law is allowed.

Choose the fixed dyadic \(R\) large enough, depending on the coupling law and \(s\), that
\[
q_{R,s}:=4(R+2)K_s K_W Q_{R,s}<1 .
\]
This is possible by (18). Define \(F_s(d)\) as the supremum of \(\mathbb E\widehat G_D(x,y)^s\) over finite regions in the lattice and tori of side at least \(2R+5\), with distance at least \(d\) (an empty set has supremum zero). By (6), \(F_s(d)\le K_s\). Equation (23) gives
\(F_s(d)\le q_{R,s}F_s(d-R-2)\) for \(d\ge R+2\).
Iteration proves (2) on this class of graphs. Smaller tori have bounded diameter depending on \(R\), so (6) extends (2) to them by increasing the constant. On lattice regions \(\widehat G_D\) has the standard sample-wise increasing limit under exhaustion, by successive Schur complements in the consistent ambient \(\beta\)-field; monotone convergence gives the stated infinite-volume Dirichlet bound.

This completes Theorem 1. The independent edge variables were used twice in distinct ways: in the annealed annular product and the decoupling of the two sides of (20), and in the negative correlation in (22) that permits closing the constant-exponent recursion. No quenched uniform bound for arbitrary unbounded coupling realizations is claimed.

## 6. Pinned fields and stationary ratios for gamma couplings

Work on a square torus with pin \(o\), first with the independent finite-mean couplings of Theorem 1. The Sabot–Tarrès representation [4, Theorem 2] identifies the discrete jump sequence of VRJP conditional on its fixed finite-graph couplings with a mixture of Markov chains of random conductances
\[
c_{xy}=W_{xy}e^{u_x+u_y}=W_{xy}U_xU_y,\qquad
\pi(x)=\sum_{y\sim x}c_{xy},
\tag{24}
\]
where \(u\) is the \(H^{2|2}\) field pinned at \(o\) with the given conditional weights. We may take these \(\pi(x)\) without common normalization. If the couplings instead are iid \(\Gamma(a,1)\), the first representation theorem of [4] identifies the resulting annealed jump sequence with LERRW.

First we prove that for every \(0<t<1/2\),
\[
\mathbb E U_x^t\le C_t e^{-c_t\operatorname{dist}(o,x)}
\tag{25}
\]
uniformly in the torus. For \(x=o\) this is immediate. For other \(x\), let \(D=V\setminus\{o\}\). By (7) and subadditivity,
\[
U_x^t=\left(\sum_{z\sim o}W_{zo}\widehat G_D(x,z)\right)^t
\le\sum_{z\sim o}W_{zo}^t\widehat G_D(x,z)^t.
\]
Each crossing weight \(W_{zo}\) enters \(D\)'s potential law as a killing parameter, independently of the couplings inside \(D\). Lemma 4 and the same increasing/decreasing covariance argument as in (22) give
\[
\mathbb E[W_{zo}^t\widehat G_D(x,z)^t]
\le \mathbb E W_e^t\,\mathbb E\widehat G_D(x,z)^t.
\]
Use (2) and the triangle inequality with \(z\sim o\) to obtain (25). Only finite positive moments of order \(t<1\), implied by (1), have been used up to this point.

For the general iid finite-mean couplings, choosing \(0<h<1/6\), subadditivity and Hölder in (24) show
\[
\mathbb E[\pi(x)^h]\le
\sum_{y\sim x}
(\mathbb EW_{xy}^{3h})^{1/3}
(\mathbb E U_x^{3h})^{1/3}
(\mathbb E U_y^{3h})^{1/3}
\le C_h e^{-c_h\operatorname{dist}(o,x)}.
\tag{25a}
\]
This numerator estimate will suffice for positive recurrence of the random-weight VRJP mixing chain in §7.

For the stronger stationary-*ratio* estimate in Theorem 2 now specialize to the iid \(\Gamma(a,1)\) law. For a fixed neighbor \(v\) of \(o\), the field equation on \(D\) gives
\[
2\beta_v U_v=\sum_{y\sim v}W_{vy}U_y\ge W_{vo}
\qquad (U_o=1).
\]
Consequently
\[
\pi(o)\ge W_{ov}U_v\ge W_{ov}^2/(2\beta_v).
\tag{26}
\]
The one-coordinate derivative at zero of (5), or its Gamma/inverse-Gaussian marginal formula, yields
\(\mathbb E(2\beta_v\mid W)=1+\sum_{y\sim v}W_{vy}\)
on the full torus. For \(0<p\le1\), conditional Jensen gives
\[
\mathbb E[\pi(o)^{-p}]
\le\mathbb E\left[W_{ov}^{-2p}
\left(1+\sum_{y\sim v}W_{vy}\right)^p\right]<\infty
\quad (2p<a).
\tag{27}
\]
To see finiteness explicitly, use subadditivity of \(x^p\); other incident weights are independent of \(W_{ov}\) and have every positive moment, and the factor from \(W_{ov}\) itself is \(W_{ov}^{-p}\), integrable too. The Gamma law has finite negative moments of order strictly less than \(a\). The bound is uniform in torus size.

Choose \(s_a>0\) with \(2s_a\le1\), \(4s_a<a\), and \(6s_a<1/2\). By subadditivity, Cauchy–Schwarz using (27), and then Hölder with three factors,
\[
\begin{split}
\mathbb E\left[\left(\frac{\pi(x)}{\pi(o)}\right)^{s_a}\right]
&\le\sum_{y\sim x}\mathbb E[(W_{xy}U_xU_y)^{s_a}\pi(o)^{-s_a}]\\
&\le C\sum_{y\sim x}\left(\mathbb E W_{xy}^{6s_a}\right)^{1/6}
\left(\mathbb E U_x^{6s_a}\right)^{1/6}
\left(\mathbb E U_y^{6s_a}\right)^{1/6}\\
&\le C_a e^{-c_a\operatorname{dist}(o,x)}.
\end{split}
\]
In the second line the remaining factor \((\mathbb E\pi(o)^{-2s_a})^{1/2}\) was absorbed into the uniform constant. The last bound uses (25). This proves (3) for one sufficiently small exponent \(s_a>0\). For any \(0<s<s_a\) Jensen gives the same exponential estimate with adjusted constants. For \(s_a<s<1/2\), use the exact finite-torus root-change identity \(\mathbb E_o[(\pi(x)/\pi(o))^{1/2}]=1\) of [2, Lemma 18], recalled in §8 below. Hölder interpolation between \(s_a\) and \(1/2\) yields (3) for every \(0<s<1/2\). This proves Theorem 2 and in particular the all-\(a\) stationary ratio estimate needed for [2, Remark 2].

## 7. Infinite-volume positive recurrence and spatial localization

Here is a direct finite-volume passage not requiring an assumption of positive recurrence on the infinite lattice. Center the tori at \(o\), and periodize their positive random variables \((W_e,U_x)\) to the countable lattice edge and vertex index sets. For any fixed finite set of edges, the \(W\)'s are independent with the common coupling law once the torus is sufficiently large. For each fixed \(x\), (25) yields tightness of \(U_x\) at infinity. It is also tight away from zero uniformly in all sufficiently large tori: choose a fixed lattice nearest-neighbor simple path \(o=x_0,x_1,\ldots,x_m=x\). The finite pinned field equation implies
\[
U_{x_i}\ge \frac{W_{x_{i-1}x_i}}{2\beta_{x_i}}\,U_{x_{i-1}},
\qquad
U_x\ge\prod_{i=1}^m \frac{W_{x_{i-1}x_i}}{2\beta_{x_i}}.
\tag{28}
\]
Each edge weight along the path has a strictly positive common law and each \(\beta_{x_i}\) has uniformly bounded mean by the full-torus marginal formula used above. For a fixed \(m\), with probability arbitrarily close to one all these finitely many weights are bounded below by a fixed positive constant and all the potentials bounded above by a finite constant, by union bounds; (28) then gives a fixed strictly positive lower bound for \(U_x\). No independence in this lower-bound argument is needed. Thus all finite-coordinate marginals are tight on positive finite values. The product state space is Polish, and choosing a compact interval in each coordinate with summable probability errors proves tightness of the entire array. Take a subsequential limit \((W_e,U_x)\) on the lattice with all coordinates strictly positive and finite and \(U_o=1\). This tightness argument works for arbitrary iid positive finite-mean couplings: only positivity of the fixed local edge law and uniformly bounded first moments of \(\beta\) were used.

Define \(c_{xy},\pi(x)\) by (24) in this limit. By the finite-coordinate continuity of these positive weights and Portmanteau (or bounded truncations), (25a) implies
\[
\mathbb E\sum_{x\in\mathbb Z^2}\pi(x)^h<\infty .
\]
Consequently \(\sum_x\pi(x)<\infty\) almost surely, since \(0<h<1\) and a finite sum of \(h\)-powers implies summability of the nonnegative numbers. The mixing chain is therefore irreducible and positive recurrent for these general random weights.

The mixture statement holds conditionally on the infinite iid weights for almost every such configuration. Indeed for a fixed finite nearest-neighbor trajectory of the **discrete jump sequence** of VRJP, its probability conditional on weights depends only on the finite set of edges incident to its visited vertices. The successive exponential waiting times and weighted jump choices can be constructed recursively from these local weights, and any fixed number of jumps uses only finitely many finite rates. For sufficiently large tori the same conditional trajectory probabilities, and the joint probabilities after multiplication by any bounded continuous function of any finite set of edge-weight coordinates, equal those of the corresponding infinite-lattice jump sequence with iid weights. On the mixing representation side these expectations are of the same finite product of conductance-chain transition probabilities multiplied by the weight test, a bounded continuous function of finitely many positive array coordinates. They pass to the joint subsequential limit. A monotone class argument for the coupling coordinates and the countable family of finite path cylinders now gives equality of these joint laws, hence equality after disintegration conditional on the weight configuration almost surely. This proves Corollary 1A. No assertion about continuous-time explosion is required for the discrete sequence statement.

In the Gamma case, each stationary ratio is also a continuous function of finitely many positive coordinates; applying the stronger torus estimate (3) via the same Portmanteau argument gives the corresponding ratio estimate on the lattice. In particular, for any fixed \(0<s_a<1/2\),
\[
\mathbb E\sum_{x\in\mathbb Z^2}\left(\frac{\pi(x)}{\pi(o)}\right)^{s_a}<\infty.
\tag{29}
\]
As above, summability of the positive fractional powers implies summability of the stationary ratios almost surely.

The resulting mixture is the law of the infinite LERRW. Indeed for any fixed finite nearest-neighbor trajectory starting at \(o\), once the torus is sufficiently large the probability of that trajectory under the finite reinforced walk equals its probability under the lattice reinforced walk, because its used vertices and edges and all possible one-step neighbor choices are identical. Its probability conditional on the mixing conductance environment is a finite product of transition probabilities, which is a bounded continuous function of the finitely many relevant positive \(W,U\) coordinates. Along the subsequence these expectations converge to the corresponding infinite-chain mixture probabilities. Equality on all finite path cylinders gives the asserted representation. No prior infinite-volume uniqueness of the mixing fields is used.

For any reversible transition kernel and any integer \(k\ge0\), detailed balance implies
\[
p^k(o,x)\le \min\left(1,\frac{\pi(x)}{\pi(o)}\right).
\]
Indeed \(p^k(o,x)=\pi(x)p^k(x,o)/\pi(o)\) and the latter reverse probability is at most one. Consequently \(p^k(o,x)\le(\pi(x)/\pi(o))^{s_a}\) for \(0<s_a<1\). Take annealed expectations and use (3) to obtain the first part of (4), uniformly in \(k\). The same argument also shows an exponential tail for the stationary ratio of the infinite mixing environment almost surely: for any \(c<c_a/s_a\), the expectations of \(e^{s_a c|x|_1}(\pi(x)/\pi(o))^{s_a}\) are summable, so their sum is finite almost surely. We distinguish this quenched localization from an assertion that an irreducible positive recurrent chain remains within one fixed finite set forever.

## 8. First-return upper bound and the prior adaptive-volume argument

For completeness we give the short application of the existing return-time argument, with the new all-\(a\) localization input. On a finite torus, let \(T=T_o^+\). By Kac's formula and Markov's inequality for each fixed mixing environment,
\[
\mathbb P^\pi_o(T\ge n)\le
\min\left(1,\frac1n\sum_x\frac{\pi(x)}{\pi(o)}\right)
\le\sum_x\min\left(1,\frac{\pi(x)}{n\pi(o)}\right).
\tag{30}
\]
The second inequality is elementary subadditivity of \(t\mapsto\min(1,t)\). The exact root-change identity of Merkl–Rolles, recalled in [2, Lemma 18], says
\[
\mathbb E_o\sqrt{\frac{\pi(x)}{\pi(o)}}=1
\tag{31}
\]
when the sums of incident initial edge weights at \(o\) and \(x\) are equal, as on a constant-\(a\) square torus. This identity was already used in [2] and [5].

For vertices with \(\operatorname{dist}(o,x)\le L\), the expected summands in (30) are at most \(1/\sqrt n\) by (31) and \(\min(1,t)\le\sqrt t\). There are at most \(C(1+L)^2\) such vertices, uniformly in torus size. For the remaining vertices, \(\min(1,t)\le t^{s_a}\) and (3) give expected sum at most
\[
C_a n^{-s_a}\sum_{j>L}(1+j)e^{-c_a j}
\le C'_a n^{-s_a}e^{-c'_a L}.
\]
Choose \(L=K_a(1+\log n)\) with \(K_a\) large enough that the last bound is \(O(n^{-1/2})\). This proves the second inequality of (4) on all finite tori with constants independent of their size. For each fixed \(n\), the event \(T_o^+\ge n\) uses only the first \(n\) steps; its probability on a sufficiently large torus equals its probability in the lattice walk, so the same bound holds there. Equations (30)–(31) and the volume/adaptive split are explicitly earlier methods, including the repository antecedent [5]; the contribution here is the proof of the needed localization at every \(a>0\).

## 9. Matching logarithmic lower bound in two dimensions

We now prove (4a), distinct from the return upper-bound argument in §8. Work on a square torus large enough that all steps up to time \(n\) and the ray segment used below do not wrap. Write \(Q_v\) for the mixing measure on the conductance environment rooted at vertex \(v\) (under the same constant initial weight \(a\)). The exact root change between these measures, from [2, equation (30), proof of Lemma 18], is
\[
\frac{dQ_v}{dQ_o}=\left(\frac{\pi(v)}{\pi(o)}\right)^{1/2}.
\tag{32}
\]
Both the normalizing Gamma-factor ratio and its reciprocal equal one on the constant-initial-weight regular tori. This identity is for the law of the reversible conductance ratios; all the events used below are functions of this environment, independent of the arbitrary common scaling of the conductances.

We first bound the probability that a local transition probability is unusually small under \(Q_o\), with constants independent of both edge location and torus size. In the conditional gamma/field representation, the full equation for \(U_i=G(o,i)/G(o,o)\) is
\[
2\beta_i U_i-\sum_{j\sim i}W_{ij}U_j
=\frac{1_{\{i=o\}}}{G(o,o)}\ge0 .
\tag{33}
\]
For *every* ordered adjacent pair \(i,j\), including if either is the pin, this yields
\[
p(i,j)=\frac{W_{ij}U_j}{\sum_{z\sim i}W_{iz}U_z}
\ge \frac{W_{ij}U_j}{2\beta_i U_i}
\ge \frac{W_{ij}^2}{4\beta_i\beta_j}.
\tag{34}
\]
The second inequality uses the same full field equation at \(j\), where its left side is nonnegative even at the pin. The right side of (34) provides a uniform negative moment of the transition probability: for \(h>0\) with \(3h\le1\) and \(6h<a\), Hölder and the one-coordinate first-moment formula for \(\beta\) give
\[
\mathbb E_{Q_o}[p(i,j)^{-h}]
\le 4^h(\mathbb EW_{ij}^{-6h})^{1/3}
(\mathbb E\beta_i^{3h})^{1/3}
(\mathbb E\beta_j^{3h})^{1/3}
\le C_{a,h}.
\tag{35}
\]
This bound is an estimate on the conductance-chain transition probabilities themselves, even though the gamma/field construction was used to prove it.

Fix \(h>0\) as in (35). Choose a constant \(B>0\) such that \(Bh>1\), and put \(b_n=(1+\log n)^{-B}\). Take the consecutive nearest-neighbor vertices \(v_i=o+(i,0)\) for \(0\le i\le L=\lceil K\log n\rceil\), with \(v_0=o\) and \(K\) a fixed constant to be chosen. For a sufficiently large torus this is an embedded path with ambient distances \(i\). Put \(R_i=\pi(v_i)/\pi(o)\). By (3), with any fixed exponent \(s\in(0,1/2)\),
\[
Q_o(R_L>1/(2n))
\le C_{a,s}(2n)^s e^{-c_{a,s}L}
=o(1)
\tag{36}
\]
if \(K\) is large enough. Also, by (35) and a union bound over the \(2L\) ordered path edges,
\[
Q_o\big(\exists i\in\{1,\ldots,L\},\
\min(p(v_{i-1},v_i),p(v_i,v_{i-1}))<b_n\big)
\le 2L C_{a,h}\,b_n^h=o(1),
\tag{37}
\]
since \(L=O(\log n)\) and \(Bh>1\).
On the complementary high-probability event there is a first index \(j\in\{1,\ldots,L\}\) with \(R_j\le1/(2n)\), since \(R_0=1\) and (36) holds. Detailed balance and the lower transition bound imply
\[
R_j=R_{j-1}\,\frac{p(v_{j-1},v_j)}{p(v_j,v_{j-1})}
\ge R_{j-1}b_n>\frac{b_n}{2n}.
\tag{38}
\]
For each possible index \(j\), define the environment event \(E_j\) by: \(R_i>1/(2n)\) for \(i<j\), \(R_j\in[b_n/(2n),1/(2n)]\), and both directed transition probabilities on the first \(j\) path edges are at least \(b_n\). The high-probability event above is contained in \(\bigcup_{j\le L}E_j\), so for each sufficiently large \(n\) on every sufficiently large torus there exists a deterministic index \(j\le L\) (it may depend on \(n\) and the torus) such that
\[
Q_o(E_j)\ge \frac1{2L}.
\tag{39}
\]
The events use only stationary ratios and transition probabilities, so (32) applies without any need for an analogous root change identity for the auxiliary gamma variables.

Change the root of the mixing measure to \(v_j\). By (32) and the lower bound in the definition of \(E_j\),
\[
Q_{v_j}(E_j)=\mathbb E_{Q_o}[R_j^{1/2}1_{E_j}]
\ge \frac1{2L}\left(\frac{b_n}{2n}\right)^{1/2}.
\tag{40}
\]
For a fixed environment in \(E_j\), every preceding path vertex has stationary mass at least \(\pi(v_j)\), and every path edge conductance \(c_{v_i v_{i-1}}=\pi(v_i)p(v_i,v_{i-1})\) is at least \(\pi(v_j)b_n\). Thus the electrical resistance along this explicit path from \(v_j\) to \(o\) is at most \(j/(\pi(v_j)b_n)\). The effective resistance in the full undirected conductance network is no larger than that path resistance (Rayleigh monotonicity, or send unit current along the path in Thomson's principle). For the reversible Markov chain the probability of hitting \(o\) before returning to \(v_j\), when started at \(v_j\), equals the effective conductance between \(v_j,o\) divided by \(\pi(v_j)\). This follows directly by applying the harmonic voltage equation for the unit boundary potentials to the outgoing current at \(v_j\). We obtain the quenched lower bound
\[
\mathbb P_{v_j}^{\pi}(T_o<T_{v_j}^+)
\ge \frac{b_n}{j}.
\tag{41}
\]

Once the chain reaches \(o\), detailed balance at every integer time \(t\) gives
\[
p^t(o,v_j)=\frac{\pi(v_j)}{\pi(o)}p^t(v_j,o)\le R_j.
\]
The probability of visiting \(v_j\) in the next \(n\) steps from \(o\) is thus at most \(nR_j\le1/2\) by a union bound. By the strong Markov property at the first visit of \(o\), the event in (41) followed by avoidance of \(v_j\) for the next \(n\) steps guarantees a first return time at least \(n\) (even if the first visit to \(o\) occurs very late). Consequently, on \(E_j\),
\[
\mathbb P_{v_j}^{\pi}(T_{v_j}^+\ge n)\ge\frac{b_n}{2j}.
\tag{42}
\]
Average (42) under \(Q_{v_j}\), retaining only \(E_j\) and using (40), to obtain
\[
\mathbb P_{v_j}(T_{v_j}^+\ge n)
\ge\frac{b_n^{3/2}}{4\sqrt{2n}L^2}.
\tag{43}
\]
Here the left side is the annealed LERRW on the torus rooted at \(v_j\). It is exactly the corresponding probability for root \(o\) by translation invariance of the homogeneous torus reinforced model. For a torus radius exceeding \(n+L\), the event using the first \(n\) steps has exactly the same probability as in the lattice process; there is no wrap and all its local transitions are identical. All constants and probability errors leading to (43) are uniform in these large tori. Thus (43) is an infinite-lattice bound for every sufficiently large \(n\).

Since \(b_n=(1+\log n)^{-B}\) and \(L=O_a(\log n)\), (43) proves (4a) with \(b_a=2+3B/2\) for any choice of \(h,B\) as above. Combining (4a) with (4) proves (4b). In particular we do not infer an asymptotic coefficient, a precise logarithmic prefactor, or a matching constant-order \(\sqrt n\) tail lower bound. The essential new mechanism is the first crossing in the localized environment and subsequent root change; bounding typical conductance ratios alone without the retained path would not give the hitting lower bound.

## 10. Context and exact limitations

The proof supplies the localization estimate conjectured in [2, Remark 2], in the precise finite-torus form used by their return-time proof. It shows the unbounded Gamma-coupling extension of constant-weight \(H^{2|2}\) localization and, through the known mixing representation, positive recurrence of the planar LERRW mixing chain for every finite reinforcement parameter. The all-weight positivity problem for the discrete-time VRJP was explicitly described as a major open challenge by Disertori–Merkl–Rolles [6, §1.1, 2024]; the constant-weight localization theorem [1] is its separate antecedent. Our theorem addresses the random-coupling extension for both finite-mean iid VRJP couplings and the Gamma couplings corresponding to LERRW. We do not claim the original constant-weight theorem or the previously established ordinary recurrence of LERRW on \(\mathbb Z^2\).

The extension (2) concerns the Dirichlet Green function with iid positive finite-mean couplings. The abstract random-weight VRJP result concerns the discrete jump sequence. For the all-\(a\) stationary ratio and matching logarithmic return exponent, the Gamma negative-moment calculations in (27) and (35) are used. The return-tail theorem gives a logarithmic upper correction and matching power exponent, not a precise asymptotic equivalent or matching constant-order lower bound in two dimensions. No general dimension-three localization, deterministic upper bound for every unbounded realization, or statement at infinite initial weight \(a\) is asserted.

## References

[1] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2, October 22, 2026, https://arxiv.org/abs/2610.10982v2. Especially Proposition 4, Lemmas 8, 10, 11, 13, equations (27), (56)–(59), (61), (66), (81)–(84), (87)–(94).

[2] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, December 29, 2026, https://arxiv.org/abs/2612.47168v1. Theorem 2, Lemmas 16–19, in particular Remark 2 on printed p.23.

[3] O. Angel, N. Crawford and G. Kozma, *Localization for linearly edge reinforced random walks*, Duke Math. J. **163** (2014), 889–921, https://arxiv.org/abs/1203.4010. Small initial edge weights, Theorem 2.

[4] C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. **17** (2015), 2353–2378, https://arxiv.org/abs/1111.3991. Finite-graph independent Gamma mixture, pinned-field reversible representation.

[5] B. Stone, *Volume-adaptive first-return bounds for edge-reinforced random walks*, December 30, 2026, https://github.com/blakestone-x/math/tree/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Probability/Kelvin-BasuDharKozmaVelusamy-LERRW-Adaptive-Volume-Return-Bounds-20261230. Prior small-initial-weight adaptive split and logarithmic exponent improvement.

[6] M. Disertori, F. Merkl and S. W. W. Rolles, *Restrictions of some reinforced processes to subgraphs*, preprint November 8, 2024, https://api.newton.ac.uk/website/v0/events/preprints/NI24003, §1.1 (motivation).

[7] R. Poudevigne-Auboiron, *Monotonicity and phase transition for the VRJP and the ERRW*, J. Eur. Math. Soc. **26** (2024), 789–816, DOI 10.4171/JEMS/1298, https://arxiv.org/abs/1911.02181. Theorems 5–6 (arbitrary weighted finite-graph contraction and monotonicity).
