# Critical Gibbs spanning trees: complete probability spectrum, median rank and excess energy; supercritical rare-event and typical-energy scales

**Candidate companion, 25 December 2026.** Independent mathematical and priority audits required. This builds on the separate critical tree-agreement paper, not an independent first discovery of its agreement product. No complete answer at all intermediate inverse temperatures is asserted.

## 1. Model, motivation and results

On the complete graph \(K_n\), let \(m=\binom n2\), \(U_e\) be independent uniform \([0,1]\) labels, and \(M\) their almost surely unique minimum spanning tree. For a spanning tree \(T\), put \(H(T)=\sum_{e\in T}U_e\), \(\Delta(T)=H(T)-H(M)\ge0\),
\[
 Z_*(\beta)=\sum_T e^{-\beta\Delta(T)},\qquad
 Q_\beta(T)=e^{-\beta\Delta(T)}/Z_*(\beta),\qquad
 D_\beta=\sum_TQ_\beta(T)\Delta(T).
\]
Thus \(D_\beta\) is the conditional expected excess energy, a random variable of the label environment; \(\mathbb E D_\beta\) also averages over labels. Let \(k_{1/2}\) be the least integer such that the \(k_{1/2}\) most probable trees have total conditional Gibbs mass at least \(1/2\). For positive \(\beta\) this is the energy-ranked median count.

Primary questions: Makowiec–Salvi–Sun, arXiv:2410.16830, Question 6 on energy-ranked typical Gibbs count; Makowiec, doctoral dissertation *Observables of random spanning trees in random environment*, arXiv:2507.07702, Question 4.1.5 (printed p.48, PDF p.55) on the typical order of the conditional expected energy excess over the MST, and Question 5.4.5 (PDF p.86) on the energy-ranked count capturing any fixed mass 1−δ. Both thesis questions were directly checked against the PDF. Question 4.1.5 suggests an \(n^2/\beta^2\) scale above linear inverse temperature. We carefully distinguish this conditional random quantity from its annealed expectation. Kúsz, arXiv:2410.18269v2, Problem 2 and Lemma 3.2, asks about tree agreement thresholds and proves the essential conditional independent off-tree label law. Our separate critical law manuscript gives an exact Poisson product for the conditional probability of \(M\). Here we extract all conditional probabilities, energy distributions, ranked median, and their above-critical expectation/typical distinction.

**Theorem 1 (critical spectrum and median).** Suppose \(\beta_n/m\to c\in(0,\infty)\). Let \(\Pi\) be a rate-one Poisson point process on \((0,\infty)\). Almost surely its finite subsets \(S\) carry a discrete probability vector
\[
 p_S=\frac{\exp(-c\sum_{x\in S}x)}{\prod_{x\in\Pi}(1+e^{-cx})}.
\]
The decreasingly sorted full vector of tree probabilities \(Q_{\beta_n}(T)\), padded by zeros, converges in distribution in \(\ell^1\) to the decreasingly sorted vector \((p_S)\). In particular \(k_{1/2}\) converges in distribution to the median count of \((p_S)\). For every fixed target mass \(a\in(0,1)\), no cumulative mass of its first \(k\) coordinates equals exactly \(a\), almost surely, simultaneously for all finite \(k\) (with the probability-one event allowed to depend on \(a\)). Thus the same convergence holds for the rank capturing any fixed mass \(1-\delta\), answering in the critical regime the thesis's more general quantile question.

The conditional distribution of \(m\Delta(T)\) for \(T\sim Q_{\beta_n}\), as a random probability measure, converges in distribution for weak convergence of measures to the conditional distribution of
\[
 \sum_{x\in\Pi}xB_x,\qquad
 B_x\mid\Pi\ \text{independent Bernoulli}\left(\frac1{1+e^{cx}}\right).
\]
The count \(|T\setminus M|\) and the scaled excess converge jointly in conditional law to \((\sum_xB_x,\sum_x xB_x)\); in particular the annealed count is Poisson with mean \(\log 2/c\). The annealed energy limit is the compound Poisson law with intensity measure \(dx/(1+e^{cx})\); its atom at zero is \(2^{-1/c}\). Joint convergence of the probability vector and this random measure holds. Moreover
\[
 mD_{\beta_n}\ \Longrightarrow\ Y_c:=\sum_{x\in\Pi}\frac{x}{1+e^{cx}},
 \qquad
 m\,\mathbb E D_{\beta_n}\longrightarrow\frac{\pi^2}{12c^2}.
\]
The limit \(Y_c\) is finite, strictly positive and nondegenerate, with mean \(\pi^2/(12c^2)\).

For completeness, the previous sharp tree agreement threshold implies \(k_{1/2}\to\infty\) in probability if \(\beta_n/m\to0\) (when energy ordering selects some Gibbs ordering also at \(\beta=0\)), and \(k_{1/2}=1\) whp if \(\beta_n/m\to\infty\). Theorem 1 fills the critical regime for this rank question; it gives no growth rate for the diverging median below it.

**Theorem 2 (mean versus typical above criticality).** For every deterministic sequence with \(\liminf\beta_n/m>0\),
\[
 \mathbb E D_{\beta_n}\sim\frac{\pi^2 m}{12\beta_n^2}
 \sim\frac{\pi^2 n^2}{24\beta_n^2}.
\]
If \(c_n=\beta_n/m\to\infty\), there is a much smaller typical quenched scale:
\[
 \frac{-\log(\beta_n D_{\beta_n})}{c_n}\ \Longrightarrow\ \mathrm{Exp}(1),
 \qquad \frac{\beta_n^2}{m}D_{\beta_n}\longrightarrow0
 \quad\text{in probability}.
\]
No restriction on the rate at which \(c_n\) diverges is needed. The annealed estimate therefore does not describe the typical random conditional mean in the very-high-disorder regime; the latter is exponentially small on the \(c_n\) logarithmic scale. At finite positive critical ratios the conditional mean is instead of order \(m^{-1}\) in probability in the sense of a tight ratio and inverse ratio. This gives a partial answer and a correction to the literal typical-scale heuristic in the thesis, not the unresolved regimes \(n\ll\beta\ll n^2\).

## 2. Determinant, gaps and exact inputs

Give each edge an orientation. For \(e\notin M\), let \(P_M(e)\) be its tree path, \(f_e\) its unique maximum-label edge, \(t_e=U_{f_e}\), \(d_e=U_e-t_e>0\). Given \(\mathcal G=\sigma(M,(U_f)_{f\in M})\), the \(d_e\) are independent uniforms on \([0,1-t_e]\). This is Kúsz Lemma 3.2, from the MST cycle criterion.

In the weighted MST incidence basis, the relative matrix-tree theorem reads \(Z_*(\beta)=\det(I+A)\), where \(A=\sum_{e\notin M}u_eu_e^\mathsf T\) and \(u_e\) has entries \(\pm e^{-\beta(U_e-U_f)/2}\) along \(P_M(e)\), zero elsewhere. Let \(u_e^0\) retain only coordinate \(f_e\), \(A_0=\sum u_e^0(u_e^0)^\mathsf T\), \(q_e=e^{-\beta d_e}\), \(T_0=\sum_e q_e\), \(S=\sum_e\sum_{f\in P_M(e),f\ne f_e}e^{-\beta(t_e-U_f)}\), and \(T_1=\sum_e q_e\sum_{f\in P_M(e),f\ne f_e}e^{-\beta(t_e-U_f)}\). The matrices are positive semidefinite, so
\[
 |\log Z_*(\beta)-\log\det(I+A_0)|
 \le\|A-A_0\|_1\le2\sqrt{T_0T_1}+T_1,\quad
 \log Z_*(\beta)\le T_0+T_1. \tag{1}
\]
The first inequality integrates the derivative of log determinant on the matrix segment; the second expands rank-one terms and applies Cauchy–Schwarz.

We use the following exact already reconstructed inputs from the companion *Kúsz Problem 2: Exact Critical Tree Agreement, Poisson Product Law* (frozen review source 22605 bytes, SHA-256 cb1474286202432af2309e7f3aecbe3a1b8d4d58a30f09de47f4849db6c7adcf, 25 December 2026, Sections 3–6). These are substantive dependencies, not assumed consequences of convergence of the single agreement probability:
* If \(\beta/m\to c>0\), then \(S/m\to0\) in probability and indeed in \(L^1\). For the latter observe that the number of near rank-gap pairs \(j\le L\) divided by \(m\) is bounded by \(L\), and tends to zero in probability by the companion's rank-process lemma. The contribution of \(j>L\) has expected ratio bounded by a geometric tail plus an exponentially small rank-spacing error, independently of edge permutation. Then take \(L\to\infty\).
* At these ratios, \(\sum_{e\notin M}\delta_{m d_e}\Rightarrow\Pi\) in the local point-measure topology; for each fixed \(R\), the edges with \(m d_e\le R\) have distinct \(f_e\) with probability tending to one. This uses the conditional independent gap law and the vanishing largest assignment class \(\max_f|\{e:f_e=f\}|/m\to0\) in probability. The intensity is one here because we scale by \(m\), rather than \(n^2\).
* The earlier threshold-order paper gives conditional mass of \(M\) tending in probability to zero if \(\beta/m\to0\) and to one if \(\beta/m\to\infty\). These facts follow from the annealed agreement probabilities by boundedness and Markov.

For an estimate valid also at arbitrary diverging ratios, condition instead on the full permutation of edge ranks, which is independent of the sorted uniform labels \(V_j\). Given \(V_j=u\), the lower \(j-1\) labels are the sorted iid uniforms on \([0,u]\); hence \(\mathbb E\sum_{i<j}e^{-b(V_j-V_i)}=(j-1)\mathbb E[(1-e^{-bV_j})/(bV_j)]\le m/b\) by the beta density (zero for \(j=1\)). The MST/path/max-rank assignments depend only on that permutation, so
\[
 \mathbb ES_b\le m^2/b \tag{2}
\]
for every \(b>0\). The conditional gap formula and this rank estimate are applied in separate conditioning steps, not simultaneously.

For an important uniform endpoint bound put \(J=1-\max_{f\in M}U_f\), \(G=\{J\ge1/2\}\). For \(t\in(0,1/2]\) the cut union bound yields
\[
 \mathbb P(J<t)\le\sum_{k=1}^{\lfloor n/2\rfloor}\binom nk t^{k(n-k)}.
\]
Indeed if the graph of all labels at most \(1-t\) is connected, the MST uses only such labels. For each fixed \(r>0\), integrating this bound against \(rt^{-r-1}\) (plus the endpoint term \(2^rP(G^c)\)) gives \(\mathbb E[J^{-r};G^c]\le e^{-\eta_r n}\) for all sufficiently large \(n\): the \(k\)-term is bounded by a constant times \(\binom nk2^{-k(n-k)+r}(1+r/(k(n-k)-r))\), a geometric bound since \(k(n-k)\ge kn/2\). The same cut bound at fixed positive label threshold shows \(J\to1\) in probability. Consequently \(E J^{-r}\to1\) for every fixed \(r\), and these inverse moments are uniformly integrable for large \(n\).

For general \(b>0\), conditional gap integration and (2) imply
\[
 ET_0(b)\le(m/b)EJ^{-1},\qquad
 ET_1(b)\le 2m^2/b^2+(nm/b)E[J^{-1};G^c]. \tag{3}
\]
For the second inequality, on \(G\) use \(E(q_e\mid\mathcal G)\le2/b\) and \(ES_b\le m^2/b\); on \(G^c\) each inner sum is at most \(n\) and each conditional expectation at most \(1/(bJ)\). At critical ratio the stronger first input above improves (3) to \(ET_1\to0\). The \(G^c\) estimate tends to zero uniformly at all ratios bounded below, and is relative \(o(m/b)\) when \(b/m\to\infty\). This is crucial for extremely large \(b\), where a probability-only cut bound would not justify relative expectations.

## 3. Exact subset trees and probability-spectrum convergence

Fix finite \(R\), put \(E_R=\{e\notin M:m d_e\le R\}\), and consider the event that their \(f_e\) are distinct. Every subset \(S'\subset E_R\) gives a spanning tree
\[
 T_{S'}=M\setminus\{f_e:e\in S'\}\ \cup S'.
\]
To see this, express the inserted edge incidence vectors in the original tree incidence basis (oriented path entries \(0,\pm1\)). The submatrix with rows \(f_e\) and columns \(e\in S'\) is triangular with diagonal entries \(\pm1\), if both lists are ordered by \(t_e\): a row with \(t_h>t_e\) cannot lie on the maximum-\(t_e\) path. Its determinant is nonzero. Replacing basis columns by these inserted vectors thus leaves a basis; \(n-1\) independent graph incidence edges form a spanning tree. Distinct subsets yield distinct off-tree edge sets. Their excess energy equals \(\sum_{e\in S'}d_e\) exactly.

The restricted partition factor is \(Z_R=\prod_{e\in E_R}(1+q_e)\); its conditional Gibbs distribution is independent Bernoulli choices. The total mass of these subset trees is \(Z_R/Z_*\le1\). Their distinct assignment classes mean
\[
 0\le\log Z_*-\log Z_R
 \le\|A-A_0\|_1+\sum_{e\notin E_R}q_e.
\]
Here \(\log\det(I+A_0)=\sum_f\log(1+\sum_{e:f_e=f}q_e)\), and adding the far edges changes this sum by at most their total weights. Under the critical ratio (1),(3) and the strengthened \(ET_1=o(1)\) imply the nuclear difference tends to zero in probability. The far sum has expected bound
\[
 E\sum_{m d_e>R}e^{-\beta d_e}
 \le(m/\beta)EJ^{-1}\,e^{-(\beta/m)R}.
\]
This is simply conditional integration from \(R/m\) (or an empty interval). Thus the Gibbs mass outside these subset trees tends to zero in probability in the sequential limit \(n\to\infty\), \(R\to\infty\).

For each fixed \(R\), the local Poisson convergence also gives convergence of the restricted normalized sorted vector and its random energy measure: on finite point lists without boundary atoms, subset product probabilities and subset energy sums are continuous, with sorting continuous even at ties. The same finite subset formula also gives the joint off-tree count and energy measure (count equals subset cardinality). Their limit is the corresponding finite Poisson restriction. Because the probability of choosing any point beyond \(R\) is bounded by \(\sum_{x>R}e^{-cx}\to0\) almost surely, the limiting infinite restriction converges in total variation when indexed by finite subsets. The normalizing product is finite because \(\int_0^\infty e^{-cx}dx<\infty\), hence the Poisson sum is finite almost surely. Independent Bernoulli selections include only finitely many points almost surely.

For finite \(n\), replacing the full vector by the restricted normalized vector costs exactly \(2(1-Z_R/Z_*)\) in \(\ell^1\) when paired under their actual tree labels and padded by zeros. Sorting is nonexpansive in \(\ell^1\), by the elementary two-coordinate rearrangement inequality and finite truncation. The corresponding probability measures differ by total variation at most \(1-Z_R/Z_*\). The sequential bounds and restricted convergence therefore prove the claimed joint convergence in distribution by the bounded-Lipschitz test-function criterion on the product of \(\ell^1\) and weak probability-measure spaces. Poisson independent thinning then gives the stated annealed compound Poisson law. Its probability of no selected point is \(\exp[-\int_0^\infty dx/(1+e^{cx})]=2^{-1/c}\).

For fixed quantile continuity (including the median), write the Poisson points \(0<x_1<x_2<\cdots\). The top \(k\) raw subset weights depend only on the first \(k-1\) points: the empty set and first \(k-1\) singleton subsets already have larger weights than any subset containing \(x_j\) with \(j\ge k\). For \(k=1\), the numerator is 1. Conditional on these first \(k-1\) points (use \(x_0=0\)) and all increments strictly after \(x_k\), the increment \(x_k-x_{k-1}\) is independent exponential with continuous density. The denominator \(\prod_i(1+e^{-cx_i})\) is continuous and strictly decreasing in this increment, since all tail points shift by it; uniform convergence on compact increments follows by summable exponential weights. The numerator is fixed. Hence the top-\(k\) cumulative probability has no atom at any fixed \(a\in(0,1)\). Countable union gives simultaneous strict separation for that target. Since its rank is finite (total probability 1), it is locally constant in \(\ell^1\) at each strictly separated vector. This proves its convergence. Outside criticality the earlier mass threshold applies: all tree masses are bounded by the MST mass, so \(k_{1/2}\ge1/(2Q_\beta(M))\); conversely if \(Q_\beta(M)\ge1/2\), \(k_{1/2}=1\).

## 4. Critical mean excess via convexity

Set \(F_n(t)=\log Z_*(tm)\). For any finite collection of fixed positive \(t\)'s, the same point-process approximation in Section 3 gives joint convergence to \(F(t)=\sum_{x\in\Pi}\log(1+e^{-tx})\), using the same \(\Pi\) for all \(t\). Indeed the error in each finite-radius approximation is controlled by (1) and the far sum at its own \(t\), and all finite approximants use the common point process. Both \(F_n\) and \(F\) are convex differentiable for \(t>0\), with
\[
 -F_n'(t)=mD_{tm},\quad -F'(t)=\sum_{x\in\Pi}x/(1+e^{tx}).
\]
Differentiation of the infinite sum follows by almost sure summability of \(x e^{-a x}\) on every interval \(t\ge a>0\). If \(t_n=\beta_n/m\to c>0\), the derivative at \(t_n\) lies between the secants on \([c-2h,c-h]\) and \([c+h,c+2h]\), for \(0<h<c/3\) and sufficiently large \(n\). These secants converge jointly in law to the analogous \(F\) secants. Their limiting difference tends to zero almost surely as \(h\downarrow0\). Using the two-sided distribution function sandwich at continuity points, or bounded Lipschitz tests, proves \(-F_n'(t_n)\Rightarrow -F'(c)\). Independence of Poisson counts gives variance \(\int_0^\infty[x/(1+e^{cx})]^2dx>0\) for the latter, and it is positive a.s., because the PPP has infinitely many points.

For convergence of expectations, first \(ET_0(tm)\to1/t\) from the exact conditional mean \((1-e^{-tm(1-t_e)})/[tm(1-t_e)]\), uniform \(t_e\le1-J\to0\) in probability and uniform integrability of \(J^{-1}\). Further \(ET_1(tm)\to0\). The point approximation and far tail show \(T_0\Rightarrow\sum_{x\in\Pi}e^{-tx}\), with limiting expectation \(1/t\). Nonnegative variables converging in law with convergence of their finite means are uniformly integrable (use bounded truncations), so \(T_0+T_1\) is uniformly integrable too. Since \(0\le F_n(t)\le T_0+T_1\), convergence in law gives
\[
 EF_n(t)\to EF(t)=\int_0^\infty\log(1+e^{-tx})dx=\frac{\pi^2}{12t}.
\]
The integral evaluates by the power series on \(x>0\) and absolute convergence of integrated term magnitudes \(\sum j^{-2}/t\); the alternating zeta sum is \(\pi^2/12\). Differentiating expectations at finite \(n\) is legitimate because \(\Delta(T)\le n-1\); the deterministic convex functions \(EF_n\) satisfy the same secant bounds. The differentiable limit gives \(m E D_{\beta_n}\to\pi^2/(12c^2)\). This is also \(EY_c\), by the corresponding integral of \(x/(1+e^{cx})\). Hence the energy mean is not inferred merely from weak convergence of the energy distribution.

## 5. Supercritical free energy and annealed mean

Now suppose \(c_n=\beta_n/m\to\infty\). Work first with any \(b_n/m\to\infty\). By (3), \(ET_0(b_n)=O(m/b_n)\) while \(ET_1(b_n)=o(m/b_n)\). Cauchy–Schwarz in (1) gives expected error \(o(m/b_n)\).

Grouping multiple \(q_e\) at the same \(f\) changes \(\sum_e\log(1+q_e)\) downward by at most \(\sum_{\{e,h\}:e\ne h,f_e=f_h}q_e q_h\), unordered pairs: add one weight \(q\) to previous sum \(s\), and the difference of the two logarithms is \(\log((1+s)(1+q)/(1+s+q))\le sq\). Given \(\mathcal G\), distinct gaps are independent and their conditional means bounded by \(1/(b_nJ)\), hence the expected grouping error is at most \(m^2EJ^{-2}/(2b_n^2)=o(m/b_n)\). Therefore
\[
 E\log Z_*(b_n)=E\sum_e\log(1+e^{-b_n d_e})+o(m/b_n).
\]
Conditional integration expresses each summand as
\[
 \frac{1}{b_n(1-t_e)}
 \int_0^{b_n(1-t_e)}\log(1+e^{-x})dx .
\]
Uniformly in \(e\), on the high probability event \(J\to1\), its numerator integral tends to \(\pi^2/12\) and \(1-t_e\to1\). Dominating by \((\pi^2/12)J^{-1}\), with uniformly integrable inverse moments, and counting \(m-n+1\) off-tree edges gives
\[
 E\log Z_*(b_n)\sim \frac{m}{b_n}\frac{\pi^2}{12}.
\]
Apply this at \(b_n=t\beta_n\) for all fixed \(t>0\). The deterministic convex differentiable functions \(G_n(t)=(\beta_n/m) E\log Z_*(t\beta_n)\) converge pointwise to \(\pi^2/(12t)\); derivative secant sandwich at 1 yields \((\beta_n^2/m) E D_{\beta_n}\to\pi^2/12\). Together with Section 4 this holds whenever \(\liminf\beta_n/m>0\), since every subsequence has a subsubsequence with ratio tending to a finite positive value or infinity. This proof is valid even for superexponential inverse temperature sequences.

## 6. Typical supercritical logarithmic scale

Let \(d_*=\min_{e\notin M}d_e\), \(X_n=m d_*\). For fixed \(a\ge0\),
\[
 P(X_n>a\mid\mathcal G)=\prod_{e\notin M}(1-a/[m(1-t_e)])_+.
\]
Because \(J\to1\) in probability and \((m-n+1)/m\to1\), the conditional product tends in probability to \(e^{-a}\), by Taylor expansion with uniformly \(O(m^{-1})\) total quadratic remainder on \(G\). Thus \(X_n\Rightarrow \mathrm{Exp}(1)\).

The minimum off-tree gap swap is one valid tree. It contributes to \(D_{\beta_n}\) the amount \(d_*e^{-\beta_n d_*}/Z_*(\beta_n)\). Hence with \(c_n=\beta_n/m\),
\[
 \frac{\log(\beta_n D_{\beta_n})}{c_n}
 \ge -X_n+\frac{\log(c_nX_n)-\log Z_*(\beta_n)}{c_n}.
\]
The correction tends to zero in probability: \(X_n\) and its reciprocal are tight, \(\log c_n/c_n\to0\), and \(E\log Z_*(\beta_n)=O(1/c_n)\).

For the reverse inequality take fixed \(0<t<1\). Convexity of \(\log Z_*(b)\) and its nonnegativity imply \(\beta_n D_{\beta_n}\le\log Z_*(t\beta_n)/(1-t)\le\mathrm{Tr}(A(t\beta_n))/(1-t)\). For every fixed \(a\ge0\), bound the expectation of this trace on \(\{X_n\ge a\}\). Each summand has the factor \(e^{-t\beta_n d_e}\) times a nonnegative \(\mathcal G\)-measurable factor \(1+\sum_{f\ne f_e}e^{-t\beta_n(t_e-U_f)}\). On the event all \(d_e\ge a/m\), replace its indicator in each summand by the single indicator \(d_e\ge a/m\). Conditional integration yields upper bound \(e^{-tc_na}/[t\beta_n(1-t_e)]\). Using the same good/bad split and (2) as (3) gives
\[
 E[\mathrm{Tr}(A(t\beta_n));X_n\ge a]\le C_t c_n^{-1} e^{-tc_na}
\]
for all sufficiently large \(n\), with constant not depending on \(a\); no independence between this event and the matrix is required.

For any fixed \(\varepsilon>0\) choose \(K<\infty\) with \(P(X_n>K)\) eventually as small as desired. Partition \([0,K]\) into finitely many intervals \([a,a+\delta]\) of mesh \(\delta<\varepsilon/4\), choose \(t<1\) so \((1-t)K<\varepsilon/4\). If \(X_n\in[a,a+\delta]\) and \(\log(\beta_n D_{\beta_n})/c_n > -X_n+\varepsilon\), then the preceding bound by trace forces \(\mathrm{Tr}(A(t\beta_n))>(1-t)e^{c_n(-a-\delta+\varepsilon)}\). The probability of this event is at most \(C_t[(1-t)c_n]^{-1}e^{c_n((1-t)a+\delta-\varepsilon)}\to0\) by Markov. Sum the finitely many intervals and then send the tail tolerance to zero. This proves
\[
 \frac{\log(\beta_nD_{\beta_n})}{c_n}+X_n\longrightarrow0
 \quad\text{in probability}.
\]
The exponential limit follows. Also \(c_n\beta_nD_{\beta_n}\to0\) in probability: its logarithm divided by \(c_n\) converges in distribution to a strictly negative variable, and the threshold logarithm of any fixed positive constant divided by \(c_n\) tends to zero. Since \(c_n\beta_n=\beta_n^2/m\), this proves the typical-versus-annealed distinction.

## 7. Scope, dependencies, and audit targets

All assertions involve exact Gibbs trees in the iid uniform complete-graph model, not the algorithm discovery-order event; no almost-sure convergence across different environments is claimed. The critical Poisson/rank-isolation input is the exact separate critical manuscript, whose proof is not repeated; the remainder includes an independent derivation of \(L^1\) reinforcement, explicit matrix basis triangular swaps (also independently reconstructed by the critical agreement paper's author), and a median non-atom argument supplied in that independent reconstruction. The threshold-order and critical product results are prior internal companion dependencies. The new conclusions are the full ordered probability spectrum, conditional energy law, median rank distribution, quenched mean-excess law and annealed expectation, and logarithmic typical supercritical scale.

The key independent audit targets are: (i) exact isolated swaps for all subsets; (ii) joint local approximation and infinite-vector metric; (iii) strict median non-atom and convex derivative passages; (iv) inverse endpoint integrability at arbitrary temperature; (v) relative free energy error and grouping collision expectation; (vi) supercritical logarithmic lower single-swap and upper truncated-trace mesh. Priority check: direct WRS searches on 25 December 2026 for exact source 2507.07702, title/summary 'spanning tree Gibbs critical energy excess Poisson', 'spanning tree Gibbs rank critical subset', and full-text 'Makowiec random spanning tree excess pi squared' returned zero; companion critical Kúsz direct gate also returned no exact match. This is provisional, not a global novelty guarantee. Existing near-minimal spanning-tree scaling literature is a different optimization observable, and the Gibbs energy question must not be represented as completely answered outside the proved regimes. The repository should label these as internally audited only after independent checks; not Lean-verified or externally peer-reviewed.
