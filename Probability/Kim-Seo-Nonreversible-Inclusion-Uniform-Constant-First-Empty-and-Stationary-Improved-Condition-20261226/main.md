# Uniform constant-time first-site extinction in nonreversible inclusion processes

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `67d98b2f3c574219d15ec96aa33d2c9adc7d7769ad807332ab328d0fb2085af8`. No external review or settled priority.

Internally audited theorem, 26 December 2026. No priority or external verification claim.

## 1. Exact source, result and scope

S. Kim and I. Seo, *Condensation and metastable behavior of non-reversible inclusion processes*, Communications in Mathematical Physics 382 (2021) 1343–1401, DOI 10.1007/s00220-021-04016-y, arXiv:2007.05202. Section 2 Definition 2.2 Eq(2.1) specifies continuous-time jump rates
\[
\eta\longrightarrow\eta-e_i+e_j
\quad\text{at rate }\eta_i(d_N+\eta_j)r(i,j).
\]
The space \(S\) is fixed finite, \(\sum_i\eta_i=N\), and \(d_N>0\) tends to zero. Their condition (UP), Eq(3.9), assumes all distinct-pair rates strictly positive. Theorem3.18 (printed p21), under \(d_N N^2/(\log N)^2\to0\), gives the uniform mean upper \(C N\) for the hitting time of \(\mathcal U_N=\{\eta:\min_i\eta_i\le\delta\log N\}\). The paragraph following explicitly identifies first empty-site nucleation and expects an \(O(\log N)\) scale as future research.

**Theorem.** Fix a finite set \(S\) with \(|S|=s\ge2\), and any rates \(r(i,j)>0\) for distinct \(i,j\), not necessarily reversible or with uniform stationary measure. There exist \(d_*>0\) and finite \(C,c>0\) depending only on these fixed rates and \(s\), such that for every \(N\ge1\) and every \(0\le d_N\le d_*\), the first-empty-site time
\[
T_0=\inf\{t\ge0:\min_{i\in S}\eta_i(t)=0\}
\]
satisfies
\[
\sup_{\eta\in H_N}E_\eta T_0\le C,\qquad
\sup_{\eta\in H_N}P_\eta(T_0>t)\le 2e^{-ct},\quad t\ge0.
\]
Thus the source's first-empty nucleation and Theorem3.18 smaller threshold both have uniform \(O(1)\) expected time in their original time normalization, stronger than the suggested \(O(\log N)\) upper and needing no restriction on the rate of convergence \(d_N\to0\). A fixed symmetric complete-support example has a lower bound of strictly positive order one when started from approximately equal occupancy; hence the universal constant upper scale cannot be replaced by \(o(1)\) for the whole class (not a lower bound for every fixed nonreversible rate matrix). The theorem concerns first empty site only, not stationary condensation on a sole site, not simultaneous clearing of all but one site, and not the conditional metastable dynamics. In particular Kim–Seo Remark3.16 for full stationary condensation under \(d_N\log N\to0\) is not resolved by this argument alone.

Primary source directly checked Dec26 2026: PDF index6 lines186–196 Eq(2.1); §3.3 PDF index19 lines781–803 condition (UP) and stationary open remark; PDF index20 Theorem3.18 and nucleation paragraph. The source uses the unscaled original generator, not a rescaled \(N^{-1}\) or \(N^{-2}\) clock.

## 2. A minimax vector for the antisymmetric interaction

Put \(A_{ij}=r(j,i)-r(i,j)\), \(A_{ii}=0\); it is real antisymmetric. By the finite minimax theorem its zero-sum matrix game has value zero: for every probability vector \(x\), \(x^\mathsf T A x=0\), so \(\min_x\max_y x^\mathsf T A y\ge0\) and \(\max_y\min_x x^\mathsf T A y\le0\); equality by minimax. Consequently there exists a probability vector \(w\) such that
\[
w^\mathsf T A\le0
\]
coordinatewise. This is a standard game-theoretic fact, not claimed new.

We can arrange that either \(w\) is nonpure (at least two strictly positive coordinates), or \(w=e_i\) and \(A_{ij}<0\) for at least one index \(j\ne i\). Indeed if a minimizer is pure \(e_i\) and row \(i\) has no strict negative, that entire row is zero. By antisymmetry the entire column is zero as well. Choose any minimax vector on the nonempty complement \(S\setminus\{i\}\), which exists by the same antisymmetry or is the singleton vector. Extend by zero at \(i\); it still satisfies the global inequalities because the omitted column is zero. Its average with \(e_i\) is nonpure and admissible. We henceforth use one such fixed \(w\). No lower bound on each weight is needed for zero coordinates; all constants may depend on the fixed chosen vector.

## 3. Strictly concave geometric-mean Lyapunov function

Set \(\alpha_i=w_i/2\), so \(\sum_i\alpha_i=1/2\). On states with all coordinates positive, define
\[
g(\eta)=\prod_{i:w_i>0}(\eta_i/N)^{\alpha_i}.
\]
Use the continuous nonnegative extension to the closed simplex, with coordinates of coefficient zero ignored. Then \(0\le g\le1\). For derivative calculations inside the positive orthant,
\[
\partial_i g=g\,\alpha_i/\eta_i,\qquad
v^\mathsf T D^2g\,v
=g\left[\left(\sum_i\alpha_i v_i/\eta_i\right)^2-
\sum_i\alpha_i v_i^2/\eta_i^2\right].
\]
Weighted Cauchy–Schwarz and \(\sum_i\alpha_i=1/2\) imply
\[
v^\mathsf T D^2g\,v\le-\tfrac12g\sum_i\alpha_i v_i^2/\eta_i^2.       \tag{1}
\]
This extra strict concavity even for a pure minimax vector is the reason to halve the weights.

Suppose every \(\eta_i\ge2\). A jump from \(i\) to \(j\) moves by \(v=e_j-e_i\); along the segment \(\eta+t v\), \(0\le t\le1\), each coordinate differs by at most one, so it is between \(\eta_k/2\) and \(3\eta_k/2\). In particular \(g(\eta+t v)\ge2^{-1/2}g(\eta)\), and reciprocal squares are at least \(4/(9\eta_k^2)\). Taylor with integral remainder, using (1), yields a fixed \(c_0>0\) such that
\[
g(\eta+v)-g(\eta)\le g(\eta)
\left[\alpha_j/\eta_j-\alpha_i/\eta_i
-c_0(\alpha_i/\eta_i^2+\alpha_j/\eta_j^2)\right].                \tag{2}
\]
For example any \(c_0\le1/(9\sqrt2)\) works by integrating the weight \(1-t\) over \([0,1]\). In addition, concavity alone gives the same inequality omitting the last negative term. These estimates are inequalities for exact discrete jumps, with no asymptotic Taylor remainder.

Let \(r_{\min}=\min_{i\ne j}r(i,j)>0\), \(r_{\max}=\max_{i\ne j}r(i,j)<\infty\). Split the inclusion generator into the \(d_N=0\) interaction \(L^{(0)}\) and the linear immigration/diffusion contribution \(d_N L^{(1)}\) (here \(L^{(1)}\) has rate \(\eta_i r(i,j)\)). Summing the first-order interaction term of (2) over ordered pairs,
\[
\sum_{i\ne j}\eta_i\eta_j r(i,j)
(\alpha_j/\eta_j-\alpha_i/\eta_i)
=\sum_{i,j}\alpha_i A_{ij}\eta_j
=\tfrac12 w^\mathsf T A\eta\le0.                              \tag{3}
\]
Its negative quadratic correction is bounded above by
\[
-c_0\sum_{i\ne j}\eta_i\eta_j r(i,j)
(\alpha_i/\eta_i^2+\alpha_j/\eta_j^2)
\le-c_0 r_{\min}\sum_i w_i(N-\eta_i)/\eta_i.                    \tag{4}
\]
Indeed each ordered sum contributes \(r_{\min}\sum_i\alpha_i(N-\eta_i)/\eta_i\); there are two such sums, yielding \(\sum w_i\).

For the linear part use concavity and drop all negative first derivatives:
\[
L^{(1)}g(\eta)
\le g(\eta)\sum_{i\ne j}\eta_i r(i,j)\alpha_j/\eta_j
\le \tfrac12 r_{\max}g(\eta)\sum_j w_j(N-\eta_j)/\eta_j.
\]
Choose \(d_*>0\) at most \(c_0 r_{\min}/r_{\max}\), so the positive contribution \(d_N L^{(1)}\) uses at most half the bound in (4). Combining,
\[
L_Ng(\eta)\le g(\eta)\left[
\tfrac12 w^\mathsf T A\eta-c_1\sum_i w_i(N-\eta_i)/\eta_i
\right],\quad c_1=c_0r_{\min}/2>0,                              \tag{5}
\]
on the entire all-counts-at-least-two region, uniformly in \(N,d_N\).

We show that the right side of (5) is bounded above by \(-c_2<0\) uniformly in that region. Put \(x_i=\eta_i/N\), \(G=\prod_{i:w_i>0} x_i^{w_i}\), so \(g=\sqrt G\). Weighted arithmetic-geometric mean gives \(G\sum_i w_i/x_i\ge1\), and hence
\[
g\sum_i w_i(1-x_i)/x_i
= \sqrt G\big(\sum_i w_i/x_i-1\big)
\ge G^{-1/2}-G^{1/2}.                                         \tag{6}
\]
If \(w\) is nonpure, weighted AM–GM applied to \(x_i/w_i\) on positive weights shows
\[
G\le\prod_{i:w_i>0}w_i^{w_i}<1
\]
since their assigned \(x_i\) sum is at most one. Thus (6) is bounded below by a strictly positive constant depending only on \(w\). Equation (3) supplies the remaining sign.

If \(w=e_i\), then \(G=x_i\). When \(x_i\le1/2\), (6) is again bounded below by a fixed positive constant. When \(x_i>1/2\), use our selection of \(w\) to choose \(j\ne i\) with \(A_{ij}<0\). All row entries are nonpositive, so
\[
\tfrac12g\, w^\mathsf T A\eta
\le-\tfrac12 \sqrt{x_i}|A_{ij}|\eta_j
\le-|A_{ij}|/\sqrt2,
\]
using \(\eta_j\ge2\). This gives the desired negative constant in all cases. We have proved
\[
L_N g\le -c_2\quad\text{whenever }\min_i\eta_i\ge2.             \tag{7}
\]

## 4. From drift bound to a uniform first-empty estimate

Let \(T_1=\inf\{t\ge0:\min_i\eta_i(t)\le1\}\). If the initial state is in this set, the time is zero. Otherwise before \(T_1\) all coordinates are at least two and no extinction can be skipped by a single jump. This finite continuous-time chain is nonexplosive for each fixed \(N\), and \(g\) is bounded. Dynkin's formula stopped at \(t\wedge T_1\), using (7) and nonnegativity, implies
\[
0\le E_\eta g(\eta(t\wedge T_1))
\le g(\eta)-c_2 E_\eta(t\wedge T_1).
\]
Monotone convergence yields
\[
\sup_\eta E_\eta T_1\le1/c_2.                                   \tag{8}
\]
This controls actual continuous time without any large-\(N\) scaling.

If no site is yet empty at \(T_1\), choose a site \(i\) with \(\eta_i=1\) by a deterministic tie rule. Wait until either some site empties or the chosen site's count changes. Denote this waiting time by \(\sigma\). Until \(\sigma\), the chosen site has count one, and its incoming and outgoing hazard rates are respectively
\[
b_i=(d_N+1)\sum_{j\ne i}\eta_j r(j,i)
\le(1+d_*)r_{\max}(N-1),
\]
\[
a_i=\sum_{j\ne i}(d_N+\eta_j) r(i,j)
\ge r_{\min}(N-1).
\]
Both are valid despite jumps at other sites. A downward jump from the chosen site makes it empty, so the stopped process has killing hazard at least \(r_{\min}(N-1)\) as long as it runs. Thus \(E\sigma\le [r_{\min}(N-1)]^{-1}\) for \(N\ge2\): rigorously, the survival probability solves the elementary finite-chain stopped-generator inequality with derivative at most \(-r_{\min}(N-1)\) times survival, hence exponential bound. Equivalently use the compensated counting process and integrate its hazard up to \(\sigma\). The probability that the terminal event is a chosen-site upward jump without any empty site is at most \(1-p_*\), where
\[
p_*=\frac{r_{\min}}{r_{\min}+(1+d_*)r_{\max}}>0.
\]
To justify without assuming independent hazards, let \(p_-\) and \(p_+\) be probabilities of terminal downward and upward jumps of the chosen site, counting only while no site has yet emptied. The hazard identities \(p_-=E\int_0^\sigma a_i(t)dt\), \(p_+\le E\int_0^\sigma b_i(t)dt\) follow from counting-process compensation; the latter is inequality if an upward jump also empties another site, which is a successful terminal event. The bound \(b_i\le[(1-p_*)/p_*]a_i\) gives \(p_+\le[(1-p_*)/p_*]p_-\). Since \(p_-+p_+\le1\), failure probability \(p_+\le1-p_*\). Any other terminal empty event is success. This does not require the chosen site's marginal count to be Markovian.

On failure the chosen site has changed from one to two and no site is empty; restart (8), which also allows other singleton sites already present (then \(T_1=0\)). Starting from an arbitrary state, repeat these attempts until an empty site first appears, using the strong Markov property. Conditional success probability is at least \(p_*\) at every attempt, and conditional expected total duration of each attempt (including return to \(T_1\)) is at most \(1/c_2+1/r_{\min}\). Thus the probability of needing attempt k is at most \((1-p_*)^{k-1}\). Tonelli and conditional expectation give
\[
\sup_{\eta\in H_N}E_\eta T_0
\le (1/c_2+1/r_{\min})/p_*=:C.
\]
If \(N=1\) and \(s\ge2\), an empty site exists initially; likewise for \(N<s\). All cases covered. For every initial state, Markov's inequality gives \(P(T_0>2C)\le1/2\). Apply the Markov property at deterministic multiples of \(2C\) to obtain \(P(T_0>2C k)\le2^{-k}\). Therefore \(P(T_0>t)\le2\exp[-(\log2)t/(2C)]\), as asserted. Since \(T_0\) implies the source threshold event \(\mathcal U_N\) for any \(\delta>0\) and \(N\ge1\), its expected hitting time is bounded by the same constant.

## 5. A matching order-one example for the class

Take any \(s\ge2\), fixed symmetric complete-support rates \(r(i,j)=1\) for \(i\ne j\), and approximately equal initial occupancies, so \(x_i(0)=\eta_i(0)/N\ge1/(2s)\) for all i at all large N. This example is within the source and may take, say, \(d_N=1/N\).

In fractions \(x_i(t)=\eta_i(t)/N\), exact first-order drift of the interaction cancels by symmetry, and linear part gives
\[
L_N x_i=d_N(1-s x_i),
\]
so its absolute drift is bounded uniformly for \(d_N\le d_*\). The martingale \(M_i=x_i(t)-x_i(0)-\int_0^t L_N x_i(\eta(u))du\) has predictable quadratic variation rate at most
\[
N^{-2}\sum_{j\ne i}[\eta_i(d_N+\eta_j)+\eta_j(d_N+\eta_i)]
\le C_s(1+d_*)
\]
uniformly. Thus for any fixed small t>0, the drift motion up to t is \(O(t)\) and Doob's maximal inequality bounds the probability of martingale excursion of size \(1/(8s)\) before t by \(C_s' t\). Choose t_0>0 small enough that all coordinate drift magnitudes up to t_0 are at most \(1/(8s)\) and union of the s martingale excursions has probability at most 1/2. On the complementary event, every fraction stays at least \(1/(2s)-1/(4s)=1/(4s)\) through time \(t_0\), so \(P(T_0>t_0)\ge1/2\) and \(E T_0\ge t_0/2>0\). The source’s level \(\delta\log N/N\) also lies below \(1/(4s)\) for large N, giving the same positive lower bound for \(\tau_{\mathcal U_N}\). This establishes optimal order one as a uniform class-wide upper scale, not optimization of a constant and not a fixed-rate lower bound for all asymmetric models.

## 6. Prior and limitations

The zero-sum game minimax theorem, geometric-mean concavity and finite Markov martingale methods are standard prior tools. Carinci–Giardinà–Redig (2019) work on reversible and uniform-invariant-measure inclusion processes and fast/slow diffusion nucleation, explicitly credited in the Kim–Seo source discussion; the present claim is an exact uniform expected first-empty estimate under arbitrary positive complete-support rates including nonreversible, nonuniform-invariant systems. Conventional exact source/title/name/nucleation searches and live GitHub source ID 2007.05202 returned no matching solution, but specialist archive coverage remains provisional. We do not claim the full stationary condensation problem, or the first use of replicator/minimax Lyapunov functions in interacting population models. No external submission or outreach.