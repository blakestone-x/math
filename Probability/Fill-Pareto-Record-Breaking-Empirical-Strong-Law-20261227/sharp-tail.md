# Sharp Weibull-scale tails of broken Pareto records in every dimension

2026-12-27. Candidate for independent mathematical/source audit; no settled priority, publication, or external validation. This is a separate tail theorem in the same program as the empirical strong-law manuscript; it does not assume that new theorem.

## 1. Exact source gap and result

James Allen Fill, *Breaking Multivariate Records*, Electronic Journal of Probability 28 (2023), DOI 10.1214/23-EJP968, arXiv:2109.14846v2 (8 March 2023), https://arxiv.org/pdf/2109.14846 and https://projecteuclid.org/journals/electronic-journal-of-probability/volume-28/issue-none/Breaking-multivariate-records/10.1214/23-EJP968.pdf. Its Theorem 1.3′ describes the exact limiting conditional distribution of the number of prior surviving Pareto records killed by a new record for independent continuous coordinates. Denote the limiting nonnegative integer variable by K_d. Section 4.2 p19 juxtaposes Theorems 4.4 and 4.5, giving respectively
\[
P(K_d\ge k)\le \exp[-\Omega(k^{(d-1)/(d^2+d-3)})],\qquad P(K_d\ge k)\ge \exp[-O(k^{1/(d-1)})].
\]
The author explicitly identifies the gap for every d≥3. Proposition 4.1 bounds all integer moments by a_d^r r^{(d+2-1/(d-1))r}; Remark 4.3(b) leaves the correct leading logarithmic coefficient unknown; the matching lower coefficient d−1 is explicitly prior in Remark 4.7(b), Eq. (4.13), following Theorem 4.5. In d=2 the exact geometric law is classical here, credited to Fill's 2021 paper and 2023 §6.

**Theorem.** For each fixed d≥2 there exist constants 0<c_d≤C_d<∞ and k_0(d) such that
\[
\exp[-C_d k^{1/(d-1)}]\le P(K_d\ge k)\le \exp[-c_d k^{1/(d-1)}]\qquad(k\ge k_0(d)).\tag{1}
\]
Consequently, as real r→∞,
\[
\log E K_d^r=(d-1)r\log r+O_d(r).\tag{2}
\]
The new result is the matching upper bound, hence the exact tail exponent and leading logarithmic high-moment coefficient; the lower coefficient d−1 is already given by Fill's Remark 4.7(b). The lower bound in (1) is Fill's Theorem 4.5, credited in full. Neither a leading constant in \(-\log P(K_d\ge k)/k^{1/(d-1)}\) nor the finer coefficient of r in (2) is claimed.

## 2. Exact Poisson representation and tail localization

Use Fill's Theorem 1.3′ directly: sample a standard exponential variable A; conditionally on A=a>0, take the homogeneous unit-rate Poisson process in the positive orthant with the entire coordinatewise lower box at corner (a^{1/d},…,a^{1/d}) removed. K_d counts the minima strictly above that corner, in coordinatewise order. By scaling all coordinates by a^{-1/d}, this equivalently is a rate-a Poisson process on \((0,\infty)^d\setminus(0,1)^d\), and we count its globally minimal points z satisfying all z_i>1. Here minimal means no other point having all coordinates smaller; null ties can be ignored by countable compact exhaustion.

For convenience transform each coordinate v_i=log z_i. The image conditional PPP has intensity
\[
a e^{\sum_i v_i}\,dv\quad\text{on }\mathbb R^d\setminus(-\infty,0)^d.\tag{3}
\]
The killed points of interest are the globally minimal atoms with all v_i>0. Coordinatewise comparisons are unchanged. Importantly, the process outside the nonnegative orthant remains available to dominate points near its faces; only the open negative orthant is removed.

We shall localize K to the box \([0,L)^d\), L positive integer. For each killed candidate z>1 coordinatewise, the lower box has volume ∏z_i; the removed region contributes volume exactly 1. Conditional Mecke formula gives expected number of minimal candidates in D⊂(1,∞)^d equal to
\[
a\int_D \exp[-a(\prod_i z_i-1)]\,dz.
\]
Average over A with density e^{-a} to obtain
\[
E\,\#\{\text{killed }z\in D\}=\int_D\frac{dz}{(\prod_i z_i)^2}.\tag{4}
\]
This also proves K_d finite almost surely and mean 1; it is an elementary restatement of Fill's prior first-moment calculation, not a novelty claim. In v coordinates the measure in (4) is \(\exp(-\sum_i v_i)dv\) on \((0,\infty)^d\). Thus
\[
P(\exists\text{ killed point with }\max_i v_i\ge L)\le d e^{-L}.\tag{5}
\]
All possible coordinate hyperplanes at integer values and all pair ties have zero Poisson mass almost surely. Half-open cells would work regardless; the null boundaries simplify the argument.

## 3. A deterministic count of strict-coordinate antichains

Write \(I_L=\{0,\ldots,L-1\}^d\). Call S⊂I_L a strict-coordinate antichain if there are no distinct m,n with m_i<n_i for every i. This is weaker than an antichain under the ordinary coordinatewise partial order: equal coordinates are allowed, and ignoring this distinction would make an unjustified count.

**Lemma.** The number of strict-coordinate antichains in \(I_L\) is at most \(\exp(b_d L^{d-1})\) for a constant b_d depending only on d.

Proof. Given S, form its ordinary downset
\[
D(S)=\{m\in I_L:\exists n\in S,\ m_i\le n_i\ \forall i\}.
\]
If \(m\in S\), then either \(m+\mathbf1\notin I_L\), or \(m+\mathbf1\notin D(S)\); otherwise some n∈S satisfies n_i≥m_i+1 in all coordinates, forbidden. Hence S lies in
\[
\partial_{\rm diag}D:=\{m\in D:m+\mathbf1\notin D\},
\]
where D is viewed as a subset of the whole integer lattice. Partition I_L into diagonal chains \(m+t\mathbf1\), t integer, each starting at a unique point with min_i m_i=0. There are \(L^d-(L-1)^d\le dL^{d-1}\) chains. The intersection of an ordinary downset with any chain is an initial interval, hence at most one point of \(\partial_{\rm diag}D\) belongs to each chain. Thus \(|\partial_{\rm diag}D|\le dL^{d-1}\).

It remains to count ordinary downsets. For each fixed values of the last d−2 indices (one empty tuple when d=2), a downset has a two-dimensional downset slice in the first two coordinates. Such a slice corresponds to a nonincreasing sequence of L integer heights from 0 through L, so there are exactly \(\binom{2L}{L}\le4^L\) possibilities. Forgetting the mutual monotonicity constraints between slices only overcounts. Therefore the number of D is at most \((4^L)^{L^{d-2}}=4^{L^{d-1}}\). For each D, at most \(2^{dL^{d-1}}\) subsets of its diagonal boundary are candidates for S. Summing over D proves the lemma with \(b_d=\log 4+d\log 2\). The empty S is allowed. ∎

In particular this elementary count avoids the much larger \(L^{O(L^{d-1})}\) bound from width alone; that logarithmic loss would weaken the target scale.

## 4. Independent Poisson costs of occupied cells and empty predecessors

For \(m\in\mathbb Z^d\) let \(C_m=\prod_i[m_i,m_i+1)\). Conditional on A=a, let \(N_m\) be the number of Poisson atoms in \(C_m\), retaining only the process domain (3). If at least one coordinate of m is nonnegative, the entire cell is in the domain up to null boundary, and
\[
\lambda_m:=E[N_m\mid A=a]=a(e-1)^d e^{\sum_i m_i}.\tag{6}
\]
Otherwise it is in the removed negative orthant and \(N_m=0\). Cell counts are conditionally independent.

Consider the random set S of cells in I_L containing at least one killed point. Because every point in \(C_m\) is strictly lower in every coordinate than every point in \(C_n\) when \(m_i<n_i\) all i, two such occupied cells cannot coexist. This is a strict-coordinate antichain in exactly the previous lemma's sense. No restriction on equal coordinate indices is asserted.

For each \(m\in S\setminus\{0\}\), the diagonal predecessor \(C_{m-\mathbf1}\) must be empty, since every point there would strictly dominate every point in \(C_m\). Even if m has some zero coordinates, because m≠0 at least one coordinate is ≥1, so its predecessor has at least one nonnegative coordinate. It is therefore an actual full cell in domain (3), not a partially removed or deterministic-empty cell. Its Poisson mean is exactly
\[
\lambda_{m-\mathbf1}=e^{-d}\lambda_m.
\]
The sole exceptional occupied candidate is m=0, whose predecessor is entirely removed.

Now fix any deterministic strict-coordinate antichain S'⊂I_L excluding 0. All \(C_m\) and all \(C_{m-\mathbf1}\) for \(m\in S'\) are pairwise distinct. Indeed the predecessor map is injective, and if \(m-\mathbf1=n\in S'\), then n_i<m_i all i, violating the antichain condition. No boundary overlap exists for half-open cells; conditional Poisson independence therefore holds for all these 2|S'| counts. This argument uses only the adjacency of deterministic cells, not independence of the random killed cells.

Choose a fixed θ_d>0 with \(e^{\theta_d}-1\le e^{-d}\), for instance \(\theta_d=\log(1+e^{-d})\). Exponential Markov and the conditional Poisson mgf give for every t≥0:
\[
\begin{aligned}
&P\left(\sum_{m\in S'}N_m\ge t,\ N_{m-\mathbf1}=0\ \forall m\in S'\mid A=a\right)\\
&\quad\le e^{-\theta_dt}\prod_{m\in S'}\exp[\lambda_m(e^{\theta_d}-1)-\lambda_{m-\mathbf1}]
\le e^{-\theta_dt}.
\end{aligned}
\tag{7}
\]
This bound is uniform for every a>0, and includes S' empty (trivial when t=0). It is crucial to charge emptiness in genuinely disjoint predecessor cells, rather than assume the events that different candidates are minimal are independent.

The exceptional cell \(C_0\) has \(N_0\mid A=a\sim\mathrm{Poisson}(ca)\), \(c=(e-1)^d\). Mixing over A Exp(1) yields \(E e^{\rho N_0}=[1-c(e^\rho-1)]^{-1}\) for \(c(e^\rho-1)<1\). In particular there is \(\rho_d>0\) such that \(Ee^{\rho_dN_0}=2\). This treats boundary effects without introducing any fake empty-box cost. No independence between \(N_0\) and the other events is needed.

## 5. Sharp tail probability

Let \(K_L\) count killed points in \([0,L)^d\). If \(K_L\ge k\), then either \(N_0\ge k/2\) or the killed points in all other cells number at least k/2. In the latter case, take S' to be the (random) set of their occupied cells. It is a strict-coordinate antichain excluding 0; \(\sum_{m\in S'}N_m\ge k/2\), and all predecessor cells are empty. A union bound over deterministic S' and (7), after mixing any a, yields
\[
P(K_L\ge k)\le 2e^{-\rho_d k/2}+\exp(b_d L^{d-1}-\theta_d k/2).\tag{8}
\]
No coupling or independence between origin and non-origin events is required. Together with (5) this gives
\[
P(K_d\ge k)\le d e^{-L}+2e^{-\rho_d k/2}+\exp(b_d L^{d-1}-\theta_d k/2).\tag{9}
\]
Choose \(L=\lfloor(\theta_d k/(4b_d))^{1/(d-1)}\rfloor\) for large k. Then the final exponent is at most \(-\theta_d k/4\). For some constants depending only on d, all three summands are bounded by fixed prefactors times \(\exp[-c k^{1/(d-1)}]\); absorb prefactors by decreasing c for sufficiently large k. This is the new upper bound in (1). Apply Fill's Theorem4.5 for the previously known matching lower bound. No change to the original law or assumption needed.

For d=2, the proof gives the right exponential scale and not the exact geometric decay constant \(\log 2\), which is already known. For every fixed d≥3, (9) closes the stated gap at the power-of-k scale.

## 6. Exact leading coefficient of high moments

Write β=1/(d−1). From the upper bound in (1), increasing a fixed prefactor to extend it to all x≥0, the layer-cake identity and substitution \(u=c x^\beta\) yield for real r>0
\[
E K_d^r \le C r\int_0^\infty x^{r-1}e^{-c x^\beta}\,dx
= C c^{-r/\beta}\Gamma(1+r/\beta).
\]
Stirling gives \(\log E K_d^r\le(r/\beta)\log r+O_d(r)\). For the matching lower bound, repeating Fill's prior Remark 4.7(b), Eq. (4.13), choose integer \(k_r=\lceil r^{1/\beta}\rceil\); (1) gives
\[
E K_d^r\ge k_r^r P(K_d\ge k_r)\ge k_r^r e^{-C_d k_r^\beta}.
\]
Here \(\log k_r=(1/\beta)\log r+O(1)\) and \(k_r^\beta=O(r)\). Thus (2), the exact leading logarithmic coefficient, follows. This also proves that \(E\exp(tK_d^\beta)\) is finite for all sufficiently small positive t and infinite for all sufficiently large t, without claiming the precise threshold value.

## 7. Prior and scope caution

Direct source 2023 §4.2 explicitly leaves gap; Proposition4.1 and Remarks4.3(b),4.7(b) are the original high-moment gap (the lower coefficient d−1 is prior Eq.4.13). Earlier bivariate exact distribution, general marginal law and first-moment displacement integration, and all lower bounds are fully prior. Ao Sun's JHU dissertation *Studies in Multivariate Pareto Records* (indexed 2025), chapter 6, https://jscholarship.library.jhu.edu/server/api/core/bitstreams/7ca48c8a-5406-49b2-979f-adf49c725f4d/content#page=160, proves unit-cube marginal convergence by Poissonization, §6.4 conditional moment convergence, and dependent Dirichlet analogue; this is relevant prior for Poissonization and marginal moments but does not establish a new high-moment growth exponent in the directly indexed excerpts. Full thesis extraction via search was unavailable (indexed physical pages 159–174 substantive), hence priority remains provisional. Focused title/source ID, tail exponent/antichain, conventional and specialist archive indexed searches found original competing bounds, no exact matching upper theorem. Current live math repository search exact 2109.14846 no results before freeze; internal concurrent empirical strong-law manuscript and separate variance/CLT effort concern distinct questions in same program. Classical Mecke, Poisson mgf and elementary downset/path count are not novel tools. The candidate advance is their specific combination of strict log-cell antichains and disjoint predecessor emptiness costs, yielding the original sharp tail-power gap and moment growth without asymptotic geometry estimates. No uniform-in-d constants, finite-n conditional tail, exact tail rate constant, samplewise max record law, or fluctuation claim.