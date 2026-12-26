# Heavy-tailed Markov matrices: bulk disk and exact outlier process

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `7a52319b66aad18fca6827811a173567180f3c0880bafe15a31a4485526b4f2b`. No external peer review or settled priority. The original BCCP Lemma 2.2, equation (2.4), already establishes the Poisson–Dirichlet intensity tail γ[(1−w)/w]^α, so its density is explicitly credited to that prior; the independent Mecke verification is included for reproduction.

Internally audited theorem; comprehensive priority confirmation remains provisional. Source: C. Bordenave, P. Caputo, D. Chafaï, D. Piras, Spectrum of large random Markov chains: heavy-tailed weights on the oriented complete graph, arXiv:1610.01836, Random Matrices Theory Appl. 6 (2017), 1750006, DOI 10.1142/S201032631750006X. Remark 1.3 printed p. 3 asks for a containing disk of radius r_alpha in (0,1), tending to 1 and 0 at alpha→0 and 1, respectively, and stronger finite-matrix bound (1.10) on all nontrivial eigenvalues with probability tending to one. The first holds with containing radius sqrt(1-alpha), without identifying the minimal support radius; the second fails for every deterministic radius below one.

## Bulk theorem
Let M_n have iid rows, each an exchangeable random probability vector p. Put c_{r,n}=E sum_j p_j^r, and suppose c_{2,n}→c in (0,1). For fixed k,
\[
 n^{-1}E\|M_n^k\|_F^2=c_{2,n}^k+O_k(n^{-1}).
\]
The left is the annealed coincidence probability of two conditional-on-M independent walks, started at a common uniform vertex. Reveal rows only at departure. Until a destination is a previously visited label (including current labels), or two walkers at distinct source labels choose equal destinations, the active rows are fresh. Every next destination is marginally uniform by exchangeability, while draws from distinct fresh rows are independent. A union bound over all such collisions gives O_k(1/n). More formally couple to an ideal process drawing independent fresh rows at every time for every current cluster regardless of its label history; clusters split by equality of same-source destinations and never merge. The first offending collision is precisely where coupling can break. Conditional on the history before the next draws, each fresh sample hits a given previously seen label with probability 1/n, and samples from distinct rows coincide with probability 1/n. The ideal pair remains one cluster for k steps with probability c_{2,n}^k. The same construction with any fixed integer r walkers proves n^{-1}E sum_{ij}(M_n^k)_{ij}^r=c_{r,n}^k+O_{r,k}(n^-1). Two groups of r walkers from independent uniform roots give the second moment: coupling to two independent ideal processes fails with probability O_{r,k}(n^-1), including root coincidence. Consequently n^{-1}sum_{ij}(M_n^k)_{ij}^r−c_{r,n}^k→0 in L².

Schur triangularization yields sum_i |lambda_i(M_n)|^{2k}≤||M_n^k||_F². If the ESD converges to deterministic mu in probability, boundedness of eigenvalue moduli by 1 and the preceding bound yield int |z|^{2k}dmu≤c^k. All k imply support in the closed disk sqrt(c). Without convergence, the expected fraction outside any strictly larger radius tends to zero, by first taking n→infinity then k→infinity.

The source Theorem1.2 gives a.s. ESD convergence under its H1,H2. Its Lemma2.1 gives convergence of ranked row weights to PD(alpha,0), points summing to 1. Let nu_n=n Law(M_11), and nu the PD mean intensity. For continuous test functions compactly supported away from zero, the sums over weights are bounded and depend only on finitely many ranked coordinates, giving vague convergence nu_n→nu on (0,1]. Further x nu_n(dx) converges weakly as probability measures on [0,1] to x nu(dx): compactness of probabilities and vague agreement away from zero imply this since x nu has mass 1 and no atom at zero.

The intensity is
\[
 \nu(dw)=\frac{w^{-1-\alpha}(1-w)^{\alpha-1}}{\Gamma(\alpha)\Gamma(1-\alpha)}dw,\quad0<w<1.
\]
Indeed apply Mecke to the PPP with raw intensity alpha x^{-1-alpha}dx and total normalized weights. If S is the independent residual sum, substitute x=Sw/(1−w) for the inserted point. The resulting coefficient is alpha E S^{-alpha}; the Laplace transform exp(−Gamma(1−alpha)t^alpha) and negative-power Laplace integral give alpha E S^{-alpha}=1/[Gamma(alpha)Gamma(1−alpha)]. The beta integral gives
\[
 \int w^r\nu(dw)=\frac{\Gamma(r-\alpha)}{\Gamma(r)\Gamma(1-\alpha)}\quad(r\ge1).
\]
In particular c=1−alpha. Thus the containing radius sqrt(1−alpha) proves the first conjecture and both endpoint requirements.

## Outlier theorem: general assumptions and statement
Use the above exchangeable iid stochastic rows and assume nu_n→nu vaguely away from zero, x nu_n→x nu weakly on [0,1], x nu a probability measure carried on (0,1], nu diffuse, c=int x²nu in (0,1). All hold in the source model. Define independent Poisson point processes Pi_ell for integers ell≥1, with intensities
\[
 \rho_\ell=\ell^{-1}(\nu^{\otimes\ell})\circ[(w_i)\mapsto\prod_iw_i]^{-1}.
\]
Their weighted first and second moments are int w rho_ell=1/ell and int w²rho_ell=c^ell/ell. They are diffuse (restrict all factors away from zero and use Fubini) and locally finite on (0,1]. Delete one copy of the Perron eigenvalue 1 and let R_n be the largest remaining modulus. For each sqrt(c)<r<1,
\[
 \Pr(R_n\le r)\to \exp\left[-\sum_{\ell\ge1}\frac1\ell
 \int{\bf1}_{\prod_iw_i>r^\ell}\prod_i\nu(dw_i)\right].\tag{1}
\]
The series converges by the bound (c/r²)^ell/ell. More generally the eigenvalue counting process on |lambda|>sqrt(c) converges in law locally to the points of modulus w^{1/ell} at the ell-th roots of unity times that modulus, for every Pi_ell atom w with w^{1/ell}>sqrt(c), counting multiplicities.

## Analytic tightness
Let J=11^T/n, A=M−J. Since M1=1 and J has range span(1), in the adapted basis A annihilates this line and equals M on the quotient. Therefore exactly D_n(z)=det(I−zA)=det(I−zM)/(1−z), polynomially, and Tr A^k=Tr M^k−1. No irreducibility needed.

The centered exchangeable iid rows of A have covariance restricted to k columns C_I=sigma_n(I_k−11^T/n), sigma_n=(c_{2,n}−1/n)/(n−1), by computing the diagonal variance and using row sum zero for the off-diagonal covariance. Write a_{k,n} for the signed sum of principal k-minors. Cross terms of distinct principal subsets vanish by conditioning on a row appearing in one determinant only, which is centered and independent of all other rows. For each principal minor E det²=k! det C_I by the two determinant expansions and row independence. Hence, for 1≤k≤n,
\[
 E|a_{k,n}|^2=(n)_k\sigma_n^k(1-k/n)\le c_{2,n}^k.
\]
Here (n)_k≤n^k and n sigma_n≤c_{2,n} since c_{2,n}≤1. This holds even if sigma_n=0. a_{0,n}=1, and coefficients beyond degree n vanish. For every R<1/sqrt(c), Cauchy–Schwarz and geometric summation give
\[
 \lim_{K\to\infty}\limsup_n E\sum_{k>K}|a_{k,n}|R^k=0.
\]
In particular D_n is tight in the holomorphic compact-open topology on |z|<1/sqrt(c): on exhausting compact disks its expected sup norms are bounded. Markov and a union bound furnish deterministic simultaneous sup bounds with arbitrarily high probability; Montel makes the closed sets of such bounds compact.

## Trace limit
A simple directed cycle C of length ell is a cyclic list of distinct labels modulo rotation, orientation retained, including loops ell=1. Let W_C be the product of weights on its edges. For fixed k,
\[
 \operatorname{Tr}M_n^k-\sum_{\ell\mid k}\ell\sum_{|C|=\ell}W_C^{k/\ell}\to0\text{ in }L^1.\tag{2}
\]
Expand into equality patterns of closed walks. A pattern with v vertices and e distinct directed edges is strongly connected, every outdegree at least one, e≥v. Equality forces a simple directed cycle repeated, contributing ell possible starting vertices. For e>v, repeated-edge products are bounded above by products of the distinct weights in [0,1]. Within a row, exchangeability and total row sum one imply the expected product of q specified distinct entries is at most 1/(n)_q: the sum over ordered distinct q-tuples of the products is at most 1. By row independence each pattern has expected weight O_k(n^-e) and O_k(n^v) labelings, yielding o(1) for the finitely many remaining patterns.

We show convergence of simple-cycle mark processes for any fixed finite set of lengths, restricted to marks ≥delta>0, to the independent Pi_ell. Use mixed factorial moments of counts in disjoint continuity mark intervals. For ordered chosen cycles of lengths ell_1,...,ell_m with disjoint vertex sets, their number is (n)_{sum ell_j}/product ell_j. Distinct vertices use independent rows; the mark probabilities are integrals against products of nu_n/n, and converge after multiplying by n^{sum ell_j} to the corresponding nu integrals, by vague convergence on compact sets (product≥delta forces every factor≥delta). Thus the disjoint terms give exactly the limiting product of Poisson intensity masses. Distinct cycles sharing a vertex have at least one overlap-connected component of the union strongly connected with e>v: strong connectivity follows along the overlapping cycles, while e=v implies a unique simple cycle, impossible for distinct overlapping cycles. Each edge weight of the union is ≥delta when all its cycle marks are. Bound the indicator by delta^-e times the product of distinct weights, and use the row estimate above. Each overlap pattern contributes O(n^{v-e})=O(n^-1); there are finitely many. Hence mixed factorial moments converge to independent Poisson moments. The method of moments is valid since higher moments are bounded and the limit independent Poisson vector has a finite mgf near zero. By subdivision into continuity intervals, this proves convergence of the finite-length point processes on compact sets and consequently the sums of continuous functions there.

Small marks are uniformly negligible for trace contributions: for q≥1,
\[
 E\sum_{|C|=\ell:W_C\le\delta}W_C^q
 =\frac{(n)_\ell}{\ell n^\ell}\int_{\prod w_i\le\delta}(\prod w_i)^q\prod_i\nu_n(dw_i)
 \le\frac1\ell (x\nu_n)^{\otimes\ell}\{\prod w_i\le\delta\}.
\]
The limsup n then delta↓0 vanishes by weak probability convergence and no mass at zero. The PPP version follows by Campbell. Combining with (2) gives joint finite-vector trace convergence to
\[
 T_k=\sum_{\ell\mid k}\ell\sum_{w\in\Pi_\ell}w^{k/\ell},
\]
finite almost surely by first moment bounds.

## Canonical product and exact zeros
Let B_ell=sum_{w in Pi_ell}w−1/ell, independent centered variables with variance c^ell/ell by Poisson integral moments. On the disk |z|<1/sqrt(c) define
\[
 D(z)=\exp(-\sum_{\ell\ge1}B_\ell z^\ell)
 \prod_{\ell\ge1}\prod_{w\in\Pi_\ell}(1-z^\ell w)\exp(z^\ell w).
\]
For any R in that disk,
\[
 E\sum_\ell |B_\ell|R^\ell\le\sum_\ell(R\sqrt c)^\ell/\sqrt\ell<\infty,\quad
 E\sum_{\ell,w}R^{2\ell}w^2=\sum_\ell(cR^2)^\ell/\ell<\infty.
\]
Simultaneously over countably many exhausting radii these prove almost sure normal convergence. For the product, all but finitely many u=z^ell w have sup modulus≤1/2 on each compact disk; |(1-u)e^u−1|≤C|u|², and the corresponding logs converge absolutely and uniformly. Therefore D is holomorphic with D(0)=1 and zeros precisely those of the individual factors, including multiplicity.

On |z|<1 the logarithmic expansion is absolutely convergent even for the uncentered series, because E sum_{ell,w}|z|^ell w/(1−|z|^ell)<infinity. It gives
\[
 \log D(z)=-\sum_{k\ge1}(T_k-1)z^k/k
\]
with log D(0)=0: compensated first-order terms contribute −sum_ell (sum_w w−1/ell) z^ell, and higher terms account for repeats. Newton identities make each Taylor coefficient of D_n a polynomial in its first finite trace vector, from log det(I−zA)=−sum_k Tr A^k z^k/k formally. Thus all joint finite Taylor coefficient limits are those of D. Analytic tightness proves D_n⇒D in compact-open topology: each subsequential limit is determined by these Taylor laws, since coefficient maps are continuous and partial Taylor sums converge on compact disks.

At any not-identically-zero holomorphic limit, local uniform convergence implies local convergence of zero-counting measures: cover the finitely many zeros near the compact test support by small disks with zero-free boundaries, apply Rouché with multiplicity, and the compact complement stays zero-free. Hence the continuous mapping theorem applies almost surely to D since D(0)=1. Inverting zeros yields the claimed eigenvalue outlier process, with no zero at z=0.

For sqrt(c)<r<1 the boundary |z|=1/r lies strictly inside the domain and has no limiting zero almost surely, since every rho_ell is diffuse and there are countably many ell. The event R_n≤r is exactly no zero in |z|<1/r. Its probability tends to the corresponding probability for D, which requires all Pi_ell to have no mark w>r^ell. Independent Poisson void probabilities and sum bound (c/r²)^ell/ell give (1).

In the source model nu has positive density throughout (0,1). For every r in (sqrt(1−alpha),1) the exponent is strictly negative by its ell=1 contribution, and finite. Thus the limiting probability in (1) is strictly between zero and one. For every deterministic r<1 choose r' in (max(r,sqrt(1−alpha)),1), giving liminf P(R_n>r)≥lim P(R_n>r')>0. This disproves (1.10), while the containing disk theorem holds. The strict outliers carry no limiting empirical mass. No claim about the minimal actual bulk radius, the exact boundary point process, or reversibly normalized undirected weights.

## Prior credit and limitations
The original source ranked-row Lemma2.1 and limiting-ESD Theorem1.2 are used essentially. The analytic characteristic-polynomial approach is adapted from Bordenave–Chafaï–García-Zelada arXiv:2012.05602 (PTRF 2022). Coste arXiv:2106.00593 establishes analogous Poisson-cycle reciprocal characteristic products for sparse independent-entry digraphs; Coste–Lambert–Zhu arXiv:2204.00524 (IMRN 2024) treats permutation-sum regular digraphs. François–Heiny–Hu arXiv:2608.28169 (2026) concerns L2-normalized independent rows with symmetric entries and related characteristic-polynomial laws; Heiny–Louvaris arXiv:2611.17064 concerns L2-normalized spectral support. These normalizations and questions differ from this L1 stochastic Perron-quotient setting. No novelty claimed for general determinant or Poisson-cycle methodology. Conventional exact-source, author, title, conjecture and problem searches found no identical settlement; the direct repository exact source ID search found no existing packet. Specialist priority coverage remains provisional and must be checked independently. Internal mathematical review only, no external acceptance or settled priority.
