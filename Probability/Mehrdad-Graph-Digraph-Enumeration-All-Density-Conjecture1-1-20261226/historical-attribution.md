# Historical Mehrdad conjectures and stronger weighted-tree convergence — attribution addendum, 26 Dec 2026

Companion to exact candidate frozen source, 16865B SHA6701bd21910f5897a78ad832160e859f71a47510ce92b2f7d25f149cd161b51a. This records additional consequences of the SAME counting theorem, not independent new proof discoveries.

## Precise historical sources (directly inspected)

Behzad Mehrdad, *Trees in Random Sparse Graphs with a Given Degree Sequence*, arXiv:1401.0220v1 submitted December 31, 2013; v3 February 21, 2014, and v4 November 8, 2026.

- https://arxiv.org/pdf/1401.0220v1 PDF p9 (lines 657–741): Conjecture 2.18 (entropy enumeration), Conjecture 2.19 (weighted tree-probability comparison), Remark 2.20 states 2.18 implies 2.19. Same numbering in https://arxiv.org/pdf/1401.0220v3 PDF p9 (lines 652–736).
- https://arxiv.org/pdf/1401.0220v4 PDF p5–6 (lines 311–344): renumbered as Conjecture 2.13 and Conjecture 2.14, Proposition 2.15 explicitly establishes the implication and a more flexible bound. Thus the new Nov 1 2026 paper 2611.02191's reference to historical Conjecture 2.18 is correct; do not identify current v4's Definition 2.18 with it.
- v4 Definition 2.6 and Assumption 2.5, PDF p4 lines 206–216: strict graphic of type epsilon means strict graphicality and even total degree at least n^{1+epsilon}. In this earlier paper their letter M is total degree, not edge count. Below let L=sum_i d_i=2M, where M retains our current paper's edge count notation.

## Exact consequences

Write G(d) for number of simple graphs, g*(d)=H_1(p^e)=maximum independent-edge entropy at expected degree d, pi=P_beta(deg=d). The new elementary count theorem combined with Mehrdad 2611.02191 Theorem 6.1 gives
  -log pi <= (n/2) log(7e) + (3n/2) log(1+2M/n) + n log(1+4M/n)
             = O(n log(2+M/n)).
Since M<=n(n−1)/2 and n>=2, this is <=eta n log n with an absolute eta, hence v1–v3 Conjecture 2.18 / v4 Conjecture 2.13 holds, in fact for all strict graphical degree sequences (the entropy result can also handle boundary faces by the cited identity, but not needed for historical conjecture). The upper bound G<=exp(g*) is the author's elementary identity pi<=1. Source 2026 Theorem 6.1 uses real-stable elementary symmetric row polynomials, cloning columns by linear averaging and Gurvits capacity, Darroch one-dimensional probability at mean, weak duality; inspected PDF pp5–7 and no obvious obstruction found, though we rely on the source theorem and distinguish it from our elementary main comparison proof.

For the second conjecture preserve the exact statistic from historical paper:
  L_g(k,d)=(1/L) sum_{(s,T)} |p_g(s,T)-p^e(s,T)|/psi(s,T,d),
where the sums and B-function psi are those of author's §2.2, p_g probabilities under uniform prescribed-degree graphs, and p^e probabilities under independent entropy maximizer. The author v4 Proposition 2.15 gives, for strict graphical d with L>=n and pi>=exp(-K_0),
  L_g(k,d) <= C_k( sqrt[(K_0+log L)/L] + n/L).
Direct proof located v4 §3.6 PDF p16 lines 1754–1766, using earlier Props 3.12 and 3.9. Under type epsilon, L>=n^{1+epsilon} implies L>=n. Substitute K_0=O(n log n) and L<=n² to recover exactly v1–v3 Conjecture 2.19 / v4 Conjecture 2.14 with upper C_k sqrt(n log n/L).

In fact substitute the sharper new bound K_0=O(n log(2+L/n)). Since log L<=2log n=O(n), and n/L<=sqrt(n/L) for L>=n, the same cited Proposition 2.15 implies for every strictly graphical d, L>=n,
  L_g(k,d) <= C'_k sqrt[(n/L) log(2+L/n)].
This tends to zero whenever average degree L/n tends to infinity, without the older type-epsilon power growth hypothesis, maximum degree constraints or tameness. It is a quantitative weighted tree comparison, not convergence of every motif or an arbitrary local weak limit. It complements the unrestricted-density cut metric convergence in primary manuscript. Both historical conjectures were already linked by the author's implication; the new contribution is the shared uniform counting lower bound and the sharper substitution, not independent unrelated proofs.

## Priority

Direct GitHub local exact arXiv1401.0220 and 2611.02191 search on Dec26 returned zero. Current v4 November8 2026 still calls the bound open and gives only dense and very sparse unconditional cases; Mezhrdad's 2026 companion 2611.02187 *An L log L theory of sparse graph convergence* still describes transfer to the beta-model under an entropy probability lower bound. Indexed searches exact original IDs, author and historical/current conjecture numbers found original versions and unrelated references, no matching stronger general result. Independent prior lane direct WRS 12,635-version full-text gate exact 2611 02191, Mehrdad Euler circuit, degree sequence graph digraph enumeration Mehrdad, undirected directed degree sequence enumeration lower, graph degree sequence count Euler circuit pairing all zero; one degree sequences Mehrdad page unrelated Bennett bounds. Historical-identifier WRS and AIProofWatch gate requested separately. Companion cited but not publicly located [11] and [12] via exact title indexed search; no resolved claims from them inferred. Priority remains provisional and no external acceptance or formalization claimed.


**Attribution and scope:** This is a direct mathematical consequence of the parent theorem and the older source Proposition 2.15. Require graphical (in particular even total degree) and strict inequalities; the historical growth conditions are satisfied where stated. Exact version numbering and implication independently checked. The older priority search was not completed; do not count these as independent original resolutions or claim priority.
