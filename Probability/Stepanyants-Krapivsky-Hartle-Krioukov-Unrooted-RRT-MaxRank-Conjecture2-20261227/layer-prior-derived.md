# Both layer asymptotics in Stepanyants–Krapivsky–Hartle–Krioukov follow from prior branching-random-walk theorems

**Status:** prior-derived source answer, not a new underlying BRW theorem or a first-priority claim. Independent audit requested. Complements the separate unrooted maximum-rank candidate; does not address its proof. No publication action here.

## Primary source and statements

Stepanyants, Krapivsky, Hartle, Krioukov, *The rank and layer distributions in random recursive trees*, arXiv:2608.04303v2 (17 August 2026), https://arxiv.org/pdf/2608.04303v2 . Printed p. 3, Theorem 2, Eqs. (3)–(4), represents the limiting cumulative layer fraction by
\[
B_k=\bar\ell_k=\int_0^\infty s_k(y)e^{-y}dy,\qquad
s_0(y)=1,\quad s_{k+1}(y)=1-\exp\left(-\int_0^y s_k(u)du\right).
\]
The individual layer fraction is \(\ell_k=B_k-B_{k+1}\). Printed p. 4, Conjecture 1 Eq. (7), predicts \(\ell_k=\exp[-k/e-(3/(2e))\log k-O(1)]\). Printed p. 5, Conjecture 2 Eq. (9), predicts maximum layer \(L_n\) at \(e\log n-\frac32\log\log n\). Their Appendix A gives a traveling-wave heuristic and explicitly notes the remaining inference from cumulative to individual layer mass. The layer means simultaneous recursive removal of leaves; terminal isolated center, if present, is assigned the terminal round as necessary to stratify every vertex. A convention shifting the center's label by one makes no difference below.

We establish the exact two-term logarithmic order for the individual (not merely cumulative) layer fraction and tight fluctuations of the maximum layer; indeed the latter has a uniform exponential tail around the prescribed centering.

## Prior theorem precisely used

Louigi Addario-Berry and Kevin Ford, *Poisson–Dirichlet branching random walks*, Ann. Appl. Probab. 23 (2013), DOI 10.1214/12-AAP840, https://arxiv.org/pdf/1012.2544 . Theorems 1.1 and 1.2, printed p.3, concern the minimum displacement \(M_k\) in exponential-step branching random walks. This includes the precise infinite-offspring rate-one Poisson displacement process needed here (successive child displacements are partial sums of independent exponential(1) waiting times; their printed pp.3–4 identify the Poisson-weighted infinite tree and RRT). For its median \(m_k\),
\[
m_k=k/e+(3/(2e))\log k+O(1),\qquad
{\mathbb P}(M_k\le m_k-x)\le C_c e^{-cx}\quad(c<e,\ x\ge0).
\]
Corollary 1.3, printed p.4, also proves for RRT height \(H_j\)
\[
{\mathbb E}H_j=e\log j-\tfrac32\log\log j+O(1),\quad
{\mathbb P}(|H_j-{\mathbb E}H_j|\ge x)\le C_{c'}e^{-c'x}\quad(0<c'<1/(2e)).
\]
Their finite-size correction and uniform tails are prior results, not reproved here. Their Remark 2 also credits Aïdékon for BRW convergence in law. We do not need to invoke that convergence (infinite offspring requires particular care), nor assume a limiting traveling-wave profile.

## 1. Exact individual layer logarithmic tail (Conjecture 1)

Consider the branching random walk whose offspring displacements form an independent rate-one Poisson process on \((0,\infty)\) at each vertex; root displacement 0; \(M_k\) the infimum of total displacement at generation \(k\). This is equivalently the earliest generation-\(k\) birth in the Yule tree. It is attained, positive for \(k\ge1\), and finite almost surely, by the exponential waiting-time construction and nonexplosion of the Yule process. In particular \(M_{k+1}\ge M_k\) pathwise.

Put \(F_k(y)={\mathbb P}(M_k\le y)\) for \(y\ge0\). The Poisson marked-point void probability, conditional on offspring birth times and with independent descendant walks, gives
\[
F_0=1,\qquad F_{k+1}(y)=1-\exp[-\int_0^yF_k(y-u)du].
\]
This exactly matches source Eq. (4), so \(s_k=F_k\). Source Eq. (3) therefore gives \(B_k={\mathbb E}e^{-M_k}\) by Fubini, including \(k=0\).

The ABF left-tail estimate with any fixed \(1<c<e\) implies
\[
{\mathbb E}e^{m_k-M_k}\le 1+\int_0^\infty e^x{\mathbb P}(m_k-M_k>x)dx\le 1+C_c/(c-1).
\]
The lower expectation is at least \(1/2\) by the median property. Thus \(B_k\asymp e^{-m_k}\asymp e^{-k/e}k^{-3/(2e)}\), with universal constants.

Crucially, cumulative order alone does not imply the same individual mass order. Differentiate the exact recursion. For all \(k\ge0\),
\[
s_{k+1}'=(1-s_{k+1})s_k.
\]
Since \(s_{k+1}(0)=0\), \(0\le s_{k+1}\le1\), integration by parts against \(e^{-y}\) gives
\[
B_{k+1}=\int_0^\infty (1-s_{k+1})s_k e^{-y}dy,
\quad
\boxed{\ell_k=\int_0^\infty s_{k+1}(y)s_k(y)e^{-y}dy .}
\]
At \(y\ge m_{k+1}\) both factors are at least \(1/2\): one by the median property, the other by \(M_k\le M_{k+1}\). Hence
\[
\tfrac14 e^{-m_{k+1}}\le \ell_k\le B_k\le C e^{-m_k}.
\]
The median expansions for consecutive \(k\) imply the same order with constants. Consequently
\[
\boxed{\log\ell_k=-k/e-\tfrac{3}{2e}\log k+O(1).}
\]
This is exactly Eq. (7) at the precision claimed, with no traveling-wave convergence assumption. We do not claim the asymptotic multiplicative constant or \(\ell_k/B_k\) convergence. The source's Eq. (A14) to Eq. (7) gap is handled by the positive product identity, not an inference solely from cumulative asymptotics.

## 2. Maximum layer: exact diameter reduction and exponential fluctuation bounds (Conjecture 2, Eq. 9)

For a finite tree with diameter \(D\) measured in edges, simultaneous peeling of degree-one leaves (and the final isolated vertex if necessary) reduces every nontrivial remaining diameter by two until a single vertex or edge remains. To see this, a longest path has leaf endpoints, and its trimmed path survives. Conversely any nontrivial longest remaining path can be extended by one original removed neighbor at each end, since an endpoint in the trimmed tree had degree at least two originally. Thus the final nonempty round, numbered from zero, is \(\lfloor D/2\rfloor\). The terminal convention changes at most one. In particular \(L_n=\lfloor D_n/2\rfloor\) for the natural complete stripping convention.

Let \(a_n=e\log n-\frac32\log\log(n+1)\) for \(n\ge1\); this shifts the standard centering by a uniformly bounded amount and defines it at \(n=1\). The ABF height theorem gives
\[
{\mathbb P}(|H_n-a_n|>x)\le C e^{-c x}
\]
uniformly for \(n\ge1,x\ge0\), with suitable positive \(c,C\). Deterministically \(D_n\le2H_n\).

For a lower bound, cut the edge joining the first two arriving vertices. At each later insertion, component choice is proportional to current component size, beginning from sizes (1,1). The elementary Pólya urn law gives \(U\), the size of the component containing vertex 2, uniform on \(\{1,\ldots,n-1\}\). Conditional on all component membership choices the parent chosen inside that component is uniform; after relabeling by arrival order, each component is an RRT of its size. In fact their internal constructions are conditionally independent, although only the marginal laws are needed. The original tree has a path between deepest descendants of the roots of these components with length \(H_U+H_{n-U}+1\). Hence \(D_n\) is bounded below by this sum.

For \(1\le j\le n\), \(a_n-a_j\le e\log(n/j)\), due to the nonnegative subtracted loglog term. For uniform \(U\), \({\mathbb P}(\log(n/U)>x)\le 2e^{-x}\) for \(n\ge2\), and the same bound holds for \(n-U\). The conditional height concentration now gives uniform exponential tails for the negative deviation of \(D_n\) from \(2a_n\): by the displayed inequalities, \(2a_n-D_n\) is at most
\[
e\log(n/U)+e\log(n/(n-U))+(a_U-H_U)+(a_{n-U}-H_{n-U})-1.
\]
A union bound on four terms, each having exponentially decaying upper tail uniformly, suffices. The upper deviation follows from \(D_n\le2H_n\). Thus, for some absolute \(c,C>0\),
\[
{\mathbb P}(|D_n-2a_n|>x)\le Ce^{-cx},\qquad
{\mathbb P}(|L_n-a_n|>x)\le Ce^{-cx}.
\]
In particular \(L_n=e\log n-\frac32\log\log n+O_{\mathbb P}(1)\), its mean differs from that centering by \(O(1)\), and every fixed centered absolute moment is uniformly bounded. This proves Eq. (9), again purely as a consequence of prior height theory.

## Attribution and priority boundary

The two core BRW estimates and RRT height law are exactly Addario-Berry–Ford 2013 prior results. *Leaf Stripping on Uniform Attachment Trees*, arXiv:2410.06481, published Random Structures & Algorithms DOI 10.1002/rsa.70023, explicitly uses the same \(e\log n-\frac32\log\log(n+1)\) center and the equivalence with two edge-disjoint long root paths in its introduction, with ABF credited; see https://problab.ca/louigi/papers/leafstrip.pdf pp.2–3 and https://onlinelibrary.wiley.com/doi/full/10.1002/rsa.70023 . SKHK themselves already describe tree splitting and its conditional RRT property in §III.A printed p.7. Hence Eq. (9) is especially direct prior-derived, not an independent major discovery. Eq. (7) is an equally short consequence of exact SKHK recursion plus ABF, with the product identity supplying the individual-layer lower bound. We make no claim that the explicit conjunction of these deductions is absent from all prior literature.

Direct source and prior checks: SKHK exact arXiv v2 Eq. (7) and Eq. (9), ABF Theorems 1.1–1.2 Corollary 1.3, 2025 leaf-stripping article as above. The prior comparison is stronger and more useful than a negative novelty search. No new solved-problem count should be assigned to these two consequences independently; if grouped with the separate rank maximum proof, state the distinction explicitly. No external review or acceptance claimed.
