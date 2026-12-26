# A quantitative slow phase for the varying-laziness cycle sandpile

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [varying-independent-audit.md](varying-independent-audit.md), [varying-formal-audit.md](varying-formal-audit.md). Frozen pre-status SHA-256 cf18c1b9740ea56fa991bb08b61fd1bfc14384b45b2892fbce1a448815269fea. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). 

Status: exact candidate extension of the fixed-p proof, pending independent audit of both. One coherent Melchionna program, no separate inflated solve count.

Primary source A. Melchionna, *Stochastic Sandpile on a Cycle*, J. Phys. A 55 (2022), 195001, arXiv:2112.10243, https://arxiv.org/pdf/2112.10243, Corollary 1 printed p.2 proves \(T_n=O_{\mathbb P}(n^3)\) uniformly over deterministic initial n-particle configurations if \(\limsup_n (1-p_n)\log n<2\). The next page explicitly asks for polynomial stabilization for constant laziness. That fast theorem is prior and credited, not contradicted here. The separate fixed-p manuscript gives exponential lower bound for each constant p in (0,1) on initial configurations with linear number of unstable vertices, by a hidden-null parity ARWD-inspired construction. Prior CFT arXiv:2410.18905 Theorem 1.3 gives nonlazy exponential stabilization lower bound at near-one Poisson density on tori; their Proposition 4.1 and Section 5 supply the half-toppling/ARWD conceptual precursor. HHRR arXiv:2212.08293 infinite nonlazy active phase likewise credited. Conventional exact source and varying positive laziness searches found the primary source and its thesis, these nonlazy results and different instruction laws, not an exact matching slow criterion; priority provisional. Live exact source ID 2112.10243 still absent at main38edef497cdeb942935f4a575e3af140f8fe8482 immediately after fixed-p freeze.

## 1. Theorem

Take the same n-cycle, initially n particles, two independent lazy moves per legal toppling with per-particle holding probability p_n in (0,1). Assume the number of initially unstable vertices is at least c0 n for fixed c0>0. Define
\[
\alpha_n=\frac{p_n(1-p_n)}{1+p_n},\qquad A=\liminf_n\alpha_n\log n.
\]
If A>2, then for every \(\beta\in(2/A,1)\) (with 2/infinity=0), there are constants c>0 and n0 such that for every n>=n0,
\[
\mathbb P\left(T_n<\exp(c n^{1-\beta})\right)\le\exp(-c n^{1-\beta}). \tag{S}
\]
The constants can depend on beta,A and c0, as well as the eventual lower bound in the liminf, but not on n or the particular qualifying initial configuration. The same conclusion holds when the n particles initially choose independent uniform vertices, by the fixed-p paper's initial unstable-count concentration argument.

In particular if p_n->1 and \(B=\liminf(1-p_n)\log n>4\), then A=B/2>2 and (S) holds for every beta in (4/B,1). This is a genuine stretched-exponential slow phase on the same logarithmic scale as source's fast theorem (known fast <2, proved slow >4 here). The gap 2<=B<=4, including endpoints, is explicitly left open. No claim of a sharp transition between 2 and 4. If \(\alpha_n\log n\to\infty\), the stronger form
\[
\mathbb P(T_n<\exp(n^{1-o(1)}))\le\exp(-n^{1-o(1)}) \tag{S'}
\]
means that there is a deterministic \(r_n=n^{1-o(1)}\) for which \(\mathbb P(T_n<e^{r_n})\le e^{-r_n}\). One explicit choice is \(r_n=c n/\lceil\exp(C/\alpha_n)\rceil\) with universal C sufficiently large and c depending on c0. For p_n->1 this includes the entire regime \((1-p_n)\log n\to\infty\); for p_n->0, (S) applies when \(\liminf p_n\log n>2\). Fixed p is covered by (S') (indeed gives a pure exponential with constants depending on p), but the separate exact theorem already handles it.

## 2. Dependence on the fixed-laziness proof

For each fixed n, the proof in Sections2–4 of the companion *Constant-laziness stochastic sandpile on a cycle has exponentially long stabilization, not polynomial time* is a finite exact coupling and applies to p=p_n without any limiting uniformity assumption. It constructs a legal half-instruction sequence:
- fill the holes by mobile-excess half-walks, then mark the initially unstable sites active (all occupancies one);
- at each macro-step choose one active vertex, reveal its parity, thin an odd event with conditional probability to exactly \(\zeta_n=p_n/(1+p_n)\), inspect one fresh lazy instruction; a null launch consumes that instruction and sleeps, a nonnull launch continues a legal first-return loop;
- every other loop-visited vertex has two particles while mobile is present, can consume a whole hidden geometric-null-plus-direction group, and is marked active at the end; the starting site sleeps.
The proof of conditional independent parity refresh and unused stack freshness is not asymptotic. Hence the probability of a successful nonnull loop conditional on visible history is exactly \(\alpha_n=\zeta_n(1-p_n)\). A successful loop's nonnull skeleton is simple symmetric random walk up to first positive return, its starting site sleeps, and it wakes all other visited sites. If K_t counts active flags just before macro-step t and W_t the newly awakened sites, then \(\Delta K_t=W_t-1\); loss is at most one. All actual occupancies remain one at macro endpoints. A legal sequence of H half-instructions implies T_n>=H/2, as initial companion's elementary least-action proof against an even true odometer establishes; the half-steps count includes nulls. Telescoping the active count over L_steps macro-steps shows H>=L_steps-n, so proving that flags persist for that many steps suffices. These are exact finite-n facts, independent of how p_n varies.

The genuinely new ingredient here is a weighted cyclic prefix rule and explicit n-dependent exponential supermartingale constant from the harmonic tail.

## 3. Weighted circular selection rule and n-dependent lower law

Fix 0<delta<min(c0,1/2), to be chosen small enough depending on beta,A below, and h_n=floor(delta n). Whenever 1<=K_t<=h_n, choose an active x such that every clockwise prefix of r successors (1<=r<=n-1) has at least (1-delta)r asleep vertices. This is the same circular minimum-prefix lemma, now with weights +delta on asleep and -(1-delta) on active. Total weight delta n-K_t>=0. Rotate a list to start with an active, so the first sum is strictly negative. Choose the first global minimum among the n terminal partial sums; it is strictly below initial zero and ends at an active site. The cyclic successors have all nonnegative prefix sums by global minimality before wrap and nonnegative total after wrap. A prefix of r with S sleepers has weight delta S-(1-delta)(r-S)=S-(1-delta)r, hence satisfies the claimed density. Choose the first such x in a fixed site order; the rule is history measurable. For K_t>h_n choose any active.

The launched symmetric walk has clockwise first step and visits vertex of clockwise distance \(r\le n-1\) before returning to x with probability exactly 1/(2r), by gambler's ruin on 0,...,r started at 1. It visits all intervening vertices and awakens at least (1-delta)r sleepers. For j>=1 set \(d_j=\lceil j/(1-\delta)\rceil\). Then whenever d_j<=n-1,
\[
\mathbb P(W_t\ge j\mid\mathcal F_t)\ge\frac{\alpha_n}{2d_j}
\quad\text{if }1\le K_t\le h_n. \tag{1}
\]
For a chosen cutoff positive integer R_n satisfying \(d_{R_n}\le n-1\), introduce the bounded comparison law Z_n with tails \(\mathbb P(Z_n\ge j)=\alpha_n/(2d_j)\) for 1<=j<=R_n and zero for j>R_n. These are nonincreasing in j and at most1, so they define a probability law on {0,...,R_n}. By (1), W_t conditionally stochastically dominates Z_n in the low-active region. The mean satisfies
\[
m_n:=\mathbb E Z_n=\frac{\alpha_n}{2}\sum_{j=1}^{R_n}\frac1{\lceil j/(1-\delta)\rceil}
\ge \frac{\alpha_n(1-\delta)}2(\log R_n-C), \tag{2}
\]
since \(\lceil j/(1-\delta)\rceil\le(j+1-\delta)/(1-\delta)\) and the shifted harmonic sum differs from log R_n by a bounded absolute constant (e.g. compare to sum 1/(j+1)). Also \(Z_n^2\le R_n Z_n\).

Now for A>2 and beta in (2/A,1), select delta small enough (still <c0,1/2) that \(\beta(1-\delta)A/2>1\). When A=infinity any fixed positive beta with delta<1 suffices. Choose \(R_n=\lfloor n^\beta\rfloor\), then \(d_{R_n}\le n-1\) eventually and \(\log R_n=\beta\log n+o(1)\). In (2), to address the additive C term without assuming alpha_n->0, use \((\log R_n-C)/\log n\to\beta\) and positivity of alpha_n: the liminf of m_n is at least \((1-\delta)\beta A/2>1\). Thus some eta>0 has \(m_n\ge1+\eta\) for all sufficiently large n.

## 4. Exponential supermartingale with parameter of order 1/R_n

Fix a small constant t0 in (0,1), chosen so that \((1-t_0/2)(1+\eta)>1\), and let \(\theta_n=t_0/R_n\). Using \(e^{-x}\le1-x+x^2/2\) for x>=0 and \(Z_n^2\le R_nZ_n\),
\[
\begin{aligned}
e^{\theta_n}\mathbb E e^{-\theta_n Z_n}
&\le e^{\theta_n}[1-\theta_n m_n+\theta_n^2R_nm_n/2]\\
&=e^{\theta_n}[1-\theta_n m_n(1-t_0/2)]\\
&\le \exp\{\theta_n[1-m_n(1-t_0/2)]\}\le1.
\end{aligned}
\]
The bracket is positive since \(\theta_n m_n\le t_0<1\); last step uses 1-x<=e^{-x}. By stochastic domination and the decreasing exponential function, this gives the exact conditional bound
\[
\mathbb E(e^{-\theta_n K_{t+1}}\mid\mathcal F_t)\le e^{-\theta_n K_t}
\]
throughout \(1\le K_t\le h_n\).

Starting in that region at K_t=k, optional stopping at the first hit of 0 or exit above h_n (truncate by deterministic finite horizon, then take its limit) bounds conditional probability of hitting0 before exit by \(e^{-\theta_n k}\). Since initial \(K_0\ge c_0n>h_n\), every entry into the low-active region comes from above and occurs at exactly h_n (loss <=1). For deterministic L_steps, conditional excursion bound and a union over at most L_steps candidate entries therefore yield
\[
\mathbb P(\text{extinction of flags by }L_{\rm steps})
\le L_{\rm steps}e^{-\theta_n h_n}.
\]
If the process never enters the region there is no extinction; if it enters and never exits nor dies the event is similarly absent. The bound does not require finite excursion duration or independence of excursions.

For sufficiently large n, \(h_n\ge\delta n/2\), and \(\theta_n h_n\ge t_0\delta n/(2R_n)\). Choose \(b=t_0\delta/8>0\), \(L_{\rm steps}=\lfloor\exp(b n/R_n)\rfloor\). Then the failure probability is at most \(\exp(-3b n/R_n)\). On success complete at least L_steps macro-steps, hence at least L_steps-n legal half-instructions. Since R_n=floor(n^beta), n/R_n>=n^{1-beta} and \(\exp(bn/R_n)\) grows faster than n, we have \(T_n\ge(L_{\rm steps}-n)/2\ge \exp(b n/(2R_n))\) for all sufficiently large n. Taking any sufficiently small c<=b/2 gives (S) with the same threshold and error exponent conventions. Conditioning on initial iid occupancies with linear number of unstable vertices transfers (S) since the exceptional starting probability is \(e^{-cn}\), smaller than the stretched exponential after adjusting constants.

## 5. Superlogarithmic regime

If \(\alpha_n\log n\to\infty\), choose any fixed delta<min(c0,1/2) and sufficiently large fixed C such that from (2), \(R_n=\lceil\exp(C/\alpha_n)\rceil\) ensures \(m_n\ge2\) for all n (enlarge C for the absolute harmonic correction and note \(\alpha_n\le1\)). Then \(\log R_n=O(1/\alpha_n)=o(\log n)\), so \(R_n=n^{o(1)}\), d_{R_n}<=n-1 eventually. With eta=1 and fixed t0 small, the same excursion proof gives for a constant c>0
\[
\mathbb P(T_n<\exp(c n/R_n))\le\exp(-c n/R_n).
\]
This is the precise assertion (S').

Finally, for p_n->1, \(\alpha_n/(1-p_n)=p_n/(1+p_n)\to1/2\). Therefore the liminf condition A>2 becomes B>4 exactly as stated, and \(\alpha_n\log n\to\infty\) is equivalent to \((1-p_n)\log n\to\infty\). For p_n->0, the analogous factor \(\alpha_n/p_n\to1\). No uniform conclusion is made outside these regimes, and this proof leaves the source's fast/slow threshold gap unresolved.
