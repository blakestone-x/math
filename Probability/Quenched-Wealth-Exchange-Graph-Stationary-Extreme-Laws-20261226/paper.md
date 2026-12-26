# Quenched saving wealth-exchange dynamics: a graph-uniform stationary covariance bound, empirical Pareto law, extremes and condensation

Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact pre-audit source SHA256: 6d898f16c4b9e672d6bca38bcf26f3957c1aa872f7982e38d4057a885b5e18c8.

## 1. Exact sources and prior

A. Chatterjee, B. K. Chakrabarti, S. S. Manna, *Pareto law in a kinetic model of market with random saving propensity*, Physica A 335 (2004), 155–163, arXiv:cond-mat/0301289v3. Their quenched model fixes each agent's saving fraction over time, selects pairs, and uniformly divides the unsaved pool. They report numerical Pareto exponent approximately one for uniform propensities and discuss universality. Repetowicz, Hutzler, Richmond, *Dynamics of money and income distributions*, arXiv:cond-mat/0407770, Eq(2) gives the exact same transition; §2.2 Eq(17) and the three-agent Eq(21) discuss a scalar mean-field exponent equation (not an exact theorem for arbitrary quenched finite-system stationary distributions).

Material earlier work: P. K. Mohanty, *Generic features of the wealth distribution in ideal-gas-like markets*, Phys. Rev. E 74, 011117 (2006), arXiv:physics/0603141v2, Eq(6)–(10) gives inverse saving-defect stationary mean, a wealth-distribution prediction for different propensity densities including nonuniversal exponents, and for uniform savings the finite-cutoff logarithmic normalization. These mechanisms and formulas are explicitly credited; nonuniversal Pareto exponent and inverse saving mean alone are not new claims. Earlier simulations of individual-agent fluctuations and heterogeneous propensities are also credited. The present contribution is a graph-uniform **rigorous actual finite-system stationary covariance bound** and its exact annealed stationary empirical/extreme/condensation consequences. These require no independence assumption between stationary agent balances and no mean-field replacement.

Live GitHub exact source physics/0603141 and Chatterjee/saving-propensity searches returned zero, while digits-only 0407770 returned an unrelated numerical TSV. Ordinary source/title and heterogeneous stationary covariance, high-saver concentration and PD condensation searches returned the above prior and related economic models, no exact matching covariance/PPP/PD theorem. Direct public aiXiv search via standard HTTPS curl ("quenched saving propensity wealth exchange") returned 30 semantic matches, none mentioning the exact source/author or topic; negative search is provisional, not exhaustive. No claim of first theorem in all kinetic exchange systems.

## 2. Finite weighted network, theorem and exact assumptions

Fix N≥2, connected undirected interaction graph on [N] with symmetric positive finite edge rates c_{ij}=c_{ji}>0 on edges (zero otherwise). Quenched saving defects s_i=1−λ_i∈(0,1] are fixed. Total wealth W>0 is conserved, with nonnegative w_i. At a ring of edge {i,j}, update
\[
w_i'=(1-s_i)w_i+U(s_iw_i+s_jw_j),\qquad
w_j'=(1-s_j)w_j+(1-U)(s_iw_i+s_jw_j),
\tag{1}
\]
all other coordinates unchanged. U independent fresh Uniform[0,1]. This is original CCM on complete graph, and more generally any state-independent connected symmetric rate network. Equivalently use iid edges with probabilities proportional to c_{ij}, so continuous-time Poissonization does not change equilibrium.

We also prove the bound for edge-dependent fair split laws on [0,1] with E U=1/2 and \(a_*=\sup_{ij} E U_{ij}^2<1/2\). Marks independent fresh conditional on edge. In uniform case a_*=1/3. The graph/defects can vary arbitrarily with N or be conditioned on a random environment; no uniform mixing rate or degree bound required. No s_i=0, state-dependent trading-rate, debt, multiplicative return, or annealed propensity update.

Write
\[
v_i=1/s_i,\quad S=\sum_i v_i,\quad m=W/S,\quad y_i=s_iw_i/m,\quad D=\mathrm{diag}(s_i).
\]
At the unique stationary law,
\[
E[y_i\mid s,G]=1,\qquad
\boxed{\operatorname{Cov}(y\mid s,G)\preceq
\frac{2a_*}{1-2a_*}\left(D-\frac{\mathbf1\mathbf1^T}{S}\right).}
\tag{2}
\]
For U uniform, in particular \(\operatorname{Var}(y_i\mid s,G)\le2s_i\) and \(E y_i^2\le3\), uniformly over every graph, N, defects. Conditional mean \(Ew_i=m/s_i\) is the previously observed inverse-defect mean; new (2) controls actual random wealth around it. For fair edge-dependent laws the constants in later consequences depend only on a uniform upper bound a_*<1/2.

## 3. Existence, uniqueness and covariance proof

Updates (1) are nonnegative column-stochastic linear maps on the compact simplex \(\{w\ge0:\sum_iw_i=W\}\); Feller gives an invariant law by averaging iterates. For uniqueness and convergence for each fixed environment, choose a spanning tree, prescribe a finite list traversing all its edges in a fixed order N−1 times. For each listed edge there is positive chance U lies in a closed interval inside (0,1), since E U(1−U)=1/2−E U²>0. As the prescribed list finite, choose common interval [η,1−η] with positive probability for every listed edge. Every used column-stochastic matrix on this event has positive diagonal (incl s_i=1), both transfer directions on the chosen edge positive, and every positive entry needed for propagation bounded below by a fixed \(a>0\) depending on this finite environment. The product has all entries positive: reachability of each original vertex's contribution increases through each full spanning-tree sweep, so after N−1 sweeps reaches every vertex; already reached contributions persist via diagonal entries. Product lower entry bound at least a^{length}, reducing a if necessary. Dobrushin contraction in ℓ¹ for equal-total vectors then ≤1−N a^{length}<1: subtract from each column the same constant vector of entries a^{length}, leaving nonnegative common column sum. Other update products nonexpansive in ℓ¹. This favorable block occurs with fixed positive probability in independent disjoint blocks of the embedded edge/mark chain, thus infinitely often a.s. Coupling two initial states with common updates drives ℓ¹ distance to zero a.s. and in mean by bounded diameter. Existence, uniqueness, and convergence in law follow; continuous Poissonization tends to infinitely many jumps a.s. The same argument applies to each conditional environment without claiming environment-uniform rate.

For covariance, let \(L=\sum_{i<j}c_{ij}(e_i-e_j)(e_i-e_j)^T\) be weighted graph Laplacian and \(B=-DL/2\). A jump of the normalized vector y along edge ij is
\[
\Delta y=(s_i e_i-s_j e_j)\,Z,\qquad
Z=U y_j-(1-U)y_i.
\]
Here E(Z|y,ij)=(y_j−y_i)/2 by fairness. Summing rates yields drift \(By\). In stationarity \(B E y=0\), so connectedness gives E y constant; the exact constraint \(v^Ty=S\) gives that constant 1. Put x=y−1 and let Ξ=E xx^T, with x constrained by v^T x=0. All second moments finite at fixed environment by compact wealth simplex. Applying generator to xx^T gives the exact Lyapunov equation
\[
B\Xi+\Xi B^T+Q=0,\quad
Q=\sum_{i<j} c_{ij} E(Z_{ij}^2)\,D(e_i-e_j)(e_i-e_j)^T D.
\tag{3}
\]
This includes jump quadratic contribution, not just deterministic drift. Define \(A=\max_i E y_i^2\). For each fair edge, since y_i,y_j≥0 and U(1−U)≥0, conditional \(E[Z^2\mid y,ij]\le a_*(y_i^2+y_j^2)\), because E(1−U)²=E U²≤a_*. Thus \(Q\preceq2a_* A DLD\).

Set \(R=D-\mathbf1\mathbf1^T/S\). Weighted Cauchy–Schwarz gives R≽0, and Rv=0. Directly using L1=0,
\[
BR+RB^T=-DLD.
\tag{4}
\]
On the invariant subspace v^Tx=0, \(e^{tB}x\to0\) exponentially for this fixed environment, since D^{-1/2} B D^{1/2}=−D^{1/2}LD^{1/2}/2 is symmetric nonpositive with kernel spanned by D^{-1/2}1; transformed vectors D^{-1/2}x are orthogonal to that kernel. Columns of Ξ, R and Q lie in the invariant subspace (for Q each D(e_i−e_j) is orthogonal to v), so integrating (3)–(4) gives
\[
\Xi=\int_0^\infty e^{tB}Qe^{tB^T}\,dt
\preceq 2a_* A\int_0^\infty e^{tB}DLD e^{tB^T}\,dt
=2a_* A R .
\]
As \(A=1+\max_i\Xi_{ii}\) and R_{ii}=s_i−1/S≤1, it follows that \(A\le1+2a_*A\), or \(A\le(1-2a_*)^{-1}\). This proves (2), including uniform conditional concentration near maximal saving and the sharper matrix order. No assumptions on signs of individual off-diagonal covariances.

## 4. Actual stationary large-population conclusions

Let now v_1,…,v_N be iid, v_i≥1, with
\[
\Pr(v_i>u)\sim C u^{-\beta}\quad(u\to\infty),\quad C,\beta>0.
\tag{5}
\]
Equivalently P(s_i<z)∼C z^β at zero (using regular variation, endpoint conventions immaterial). Graphs may vary deterministically or depend measurably on defects, as long as they are connected finite symmetric rate networks; draw stationary wealth conditional on environment. All convergence here is joint in defect disorder and equilibrium draws, not a quenched deterministic extreme law. Define \(a_N=(CN)^{1/\beta}\), \(Y_i=w_i/m=v_i y_i\); wealth shares \(p_i=w_i/W=Y_i/S\) and exact \(\sum_iY_i=S\). From (2),
\[
E[Y_i\mid s,G]=v_i,\qquad
E[(Y_i-v_i)^2\mid s,G]\le C_0 v_i
\tag{6}
\]
with C_0=2 for uniform U. The following consequences hold.

### 4.1 Intermediate empirical Pareto counts and extreme point process, \(0<\beta<2\)

For any deterministic u_N→∞ with \(N\Pr(v_i>u_N)\to\infty\),
\[
\frac{\#\{i:Y_i>u_N\}}{N C u_N^{-\beta}}\longrightarrow1
\quad\text{in probability}.
\tag{7}
\]
The extreme process \(\sum_{i:Y_i>0}\delta_{Y_i/a_N}\) converges vaguely on (0,∞] to a Poisson point process with intensity \(\beta x^{-\beta-1}dx\) and no atom at infinity; in particular largest Y/a_N converges to Fréchet law \(\exp(-x^{-\beta})\) at x>0, and every fixed number of decreasing ranks jointly to the corresponding ordered Poisson points. Here Y is normalized by environment-specific m; raw wealth w or shares need the S normalizations below.

Proof of (7): fix 0<η<1. Misclassification of a low inverse defect v≤(1−η)u as Y>u has conditional probability ≤C_0 v/(η²u²). Summing and averaging defects gives expected count ≤C_η N E[v 1_{v≤u}]/u². For β<1 the truncated first moment is O(u^{1−β}); β=1 it is O(log u); β>1 finite. Each yields \(o(Nu^{-\beta})\) exactly for β<2. For v>(1+η)u, probability of Y≤u is ≤C_0 v/(v−u)^2≤C_η/v; expected count O(Nu^{-1-\beta}), also negligible. Binomial iid counts above (1±η)u concentrate by their diverging means. Bracket actual count between high-threshold defect count minus false negatives and low-threshold count plus false positives; normalized, they converge to (1±η)^−β. Then η→0 yields (7). No independence of actual wealths used.

Extreme process: conditional union bound from (6) gives probability of maximum discrepancy exceeding η a_N at most \(C_0S/(\eta^2 a_N^2)\) truncated by one. Under (5), for β<1 S/a_N tight (proof in §4.2); for β=1 S/(CN log N)→1 (§4.3); for β>1 S/N→E v finite by LLN. Thus S/a_N²→0 in probability for every β<2; bounded expectation of its truncation tends to zero. It follows \(\max_i|Y_i-v_i|/a_N\to0\) in probability. Classical iid rare-event Poisson convergence for \(\sum_i\delta_{v_i/a_N}\) follows directly from tail \(N\Pr(v/a_N>x)\to x^{-\beta}\), disjoint finite-interval counts multinomial and Laplace functional, also tight number above any positive threshold and tight maximum. Under vanishing coupled max perturbation, every continuous test compactly supported away zero changes integral by o_P(1), since number of points in its expanded support is tight and test uniformly continuous (for ∞ include one-point compactification, or truncate large points by tight maximum). This gives PPP, max and ordered finite ranks. No all-β≥2 extreme law is asserted.

### 4.2 Strong condensation \(0<\beta<1\): full ranked wealth shares PD(β,0)

For β≤1, S/N→∞ in probability, by truncated LLN for infinite-mean v. Equation (6) and Cauchy–Schwarz yield
\[
E\left[\sum_i\left|p_i-\frac{v_i}{S}\right|\middle|s,G\right]
\le\frac{\sqrt{C_0}\sum_i\sqrt{v_i}}S.
\tag{8}
\]
Split s_i≤ε and >ε. The RHS ≤√C_0(√ε+N/(√ε S)), since √v_i=v_i√s_i. First N→∞ then ε↓0; RHS uniformly bounded by √C_0 (v_i≥1), so tends to zero in expectation as well. Consequently true shares and normalized inverse defects differ in ℓ¹ by o_P(1).

For β<1 the iid scaled values v_i/a_N converge as a full decreasing ℓ¹ sequence to the decreasing atoms J_i of PPP intensity βx^{-β-1}dx, jointly with S/a_N→ distribution of \(\sum_i J_i\). Here is the standard truncation justification. Above any ε>0 the point-process convergence plus tight maximum gives sorted finite sequences convergence; ties of limiting PPP a.s. absent. Small-value mass expectation is \(N a_N^{-1}E[v1_{v≤ε a_N}]\le C'\epsilon^{1-\beta}\) for each fixed ε and large N, from integrated regular variation. Similarly PPP small mass has mean β ε^{1−β}/(1−β). Upper tail truncated in probability by tight maxima. Hence truncation yields convergence in ℓ¹ and sum, in particular S/a_N tight as used in §4.1. PPP sum positive and finite a.s. by infinite near-zero count but finite near-zero expected mass and finite number of atoms above one (max finite). Normalize, using continuity at sequences with positive finite sum. The law of ranked \((J_i/\sum J_j)\) is by definition Poisson–Dirichlet PD(β,0) (classical stable-subordinator normalized jumps, not a novelty claim). Decreasing rearrangement is ℓ¹-contractive for finite nonnegative sequences (match ordered entries, elementary pairwise uncrossing). Therefore (8) transfers full ranked ℓ¹ convergence to the actual equilibrium shares:
\[
(p_{(1)},p_{(2)},\ldots)\Rightarrow \mathrm{PD}(\beta,0).
\tag{9}
\]
This is graph-uniform actual stationary condensation, not just a statement for means.

### 4.3 Critical condensation β=1: logarithmic rank hierarchy and scaled PPP

For β=1, \(\Pr(v>u)\sim C/u\) and \(a_N=CN\). Truncate at N. The mean of \(v1_{v≤N}\) is asymptotic C log N, using tail integration minus the endpoint \(N\Pr(v>N)=O(1)\); its second moment O(N). Sum variance O(N²), so truncated sum /(CN log N)→1 in probability. The number of v>N is tight by Markov, and their maximum divided by N tight from tail union bound. The sum of v>N is therefore O_P(N), giving \(S/(CN\log N)\to1\). Combine with §4.1 extreme process to obtain
\[
\sum_{i:p_i>0}\delta_{(\log N)p_i}\Rightarrow
\operatorname{PPP}(x^{-2}\,dx),\qquad
(\log N)\max_i p_i\Rightarrow\text{Fréchet}(1).
\tag{10}
\]
In particular maximum share itself tends zero, yet wealth concentrates in sublinear ranks with exact hierarchy:
\[
\sum_{i=1}^{\lfloor N^\gamma\rfloor}p_{(i)}
\longrightarrow\gamma\qquad(0<\gamma<1).
\tag{11}
\]
For proof on normalized inverse defects, set \(u_N=N^{1-\theta}\), fixed θ∈(0,1). The sum of iid v in (u_N,N] has expectation \(CN\theta\log N(1+o(1))\), via integral of tail from u_N to N and endpoint terms O(N); variance O(N²) by bound at N. Add values >N with O_P(N) total as above. Thus total mass above u_N divided by S tends to θ. For 0<ε<min(γ,1−γ), threshold with θ=γ−ε has number above it of order N^{γ−ε}=o(N^γ) in probability by binomial mean; threshold θ=γ+ε has number ≫N^γ in probability by binomial concentration. The top \(\lfloor N^\gamma\rfloor\) sum is bracketed by sums above these thresholds, so its share tends to γ by ε↓0. Sorting and ℓ¹ discrepancy (8) transfer uniformly to true shares and prove (11).

### 4.4 Finite mean β>1

For every β>1, \(S/N\to\bar v=E v<\infty\). For 1<β<2, §4.1 yields extreme share process
\[
\sum_{i:p_i>0}\delta_{(N\bar v/a_N)p_i}
\Rightarrow\operatorname{PPP}(\beta x^{-\beta-1}dx).
\]
Also no vanishing fraction of agents carries positive mass in probability for **all β>1**. Indeed \(\sup_N E[N^{-1}\sum_i Y_i1_{Y_i>K}]\to0\) as K→∞: for any R, on v_i>R use conditional \(E Y_i=v_i\) and bound by \(E[v1_{v>R}]\), while on v_i≤R the uniform \(E[y_i²|s,G]\le (1-2a_*)^{-1}\) gives bound \(C R²/K\). Take K→∞ then R→∞. For top m_N=o(N) balances, sum \(Y_{(i)}\) for i≤m_N is at most \(K m_N+\sum_i Y_i1_{Y_i>K}\); use Markov and LLN for S/N>0 to see its mass fraction vanishes in probability. No extreme or intermediate-tail exact law β≥2 asserted.

## 5. Distinguish source formal scalar exponent

As an elementary source clarification, Eq(17) of Repetowicz–Hutzler–Richmond is equivalent after dividing by α+1 to
\[
E[( (1-\lambda) U)^\alpha+(\lambda+(1-\lambda) U)^\alpha]=1,
\]
where U uniform[0,1] independent of λ. The left side is continuous strictly decreasing in α>0 if λ<1 with positive probability, and equals one at α=1 by conservation. Hence that scalar mean-field equation has unique positive root 1 (if λ≡1 it is identically one). Likewise their Eq(21) uniform ternary split term is precisely expectation of one diagonal coefficient and two off-diagonal coefficients to the power α, with marginal split U~Beta(1,2); integrating reproduces the two rational terms in Eq21. Same strict argument covers any mixture with binary case. More generally for m-agent exchange with exchangeable fair fractions, coefficient expected sum one and all weights in [0,1], α=1 is the only possible positive root if any coefficient is interior with positive probability. This is the formal scalar equation, not a prediction for quenched actual wealth laws: α=1 there does not imply the latter universal tail across arbitrary propensity distributions. Mohanty already distinguished nonuniversal propensity tail predictions. Our new results (2),(7)–(11) concern actual equilibrium on finite networks followed by N→∞ and rigorously validate the inverse-defect mechanism in the stated tail regimes.

This is an idealized mathematical model, not an empirical economic or investment claim. No time-to-stationarity control uniform in N or saving defects, arbitrary state-dependent networks, β≥2 exact fluctuation-tail exponent, or empirical economic claim. All results are conditional-equilibrium then large-population, not a simultaneous dynamic limit. Two independently assigned cold mathematical audits passed; priority remains provisional.
