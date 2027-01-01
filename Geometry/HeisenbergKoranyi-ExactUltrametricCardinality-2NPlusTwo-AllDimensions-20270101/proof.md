# Exact ultrametric cardinality in the Korányi Heisenberg groups

## Statement and scope

Let n≥1 and write the Heisenberg group as H^n=C^n×R with group law
(z,t)(w,s)=(z+w,t+s+2 Im⟨z,w⟩), where ⟨z,w⟩=w* z is linear in its first variable. The Korányi (Cygan) metric is

$$d_K((z,t),(w,s))^4=|z-w|^4+(s-t-2\operatorname{Im}\langle z,w\rangle)^2.\tag{1}$$

The maximum cardinality of an ultrametric subset of (H^n,d_K) is exactly 2n+2, in every dimension n≥1.

More generally, any finite subset on which the kernel d_K^4 is strictly conditionally negative definite has cardinality at most 2n+2. Its points, considered as points of the ordinary real affine space R^{2n+1}, are affinely independent. Here strict conditional negative definiteness means ∑_{i,j}u_i u_j d_K(p_i,p_j)^4<0 for every nonzero real vector u with ∑_i u_i=0.

**Attribution and exact distinction.** Jiang, Cai and Yu, *Equilateral dimension of the Heisenberg group H^n*, arXiv:2609.06435v1 (September 2026), Theorem 1.1, Propositions 1.2–1.3, proved equilateral dimension exactly 2n+2 for all n. Their proof of Proposition 1.2 uses a Hermitian tensor-space inertia argument, and their Proposition 1.3 supplies explicit equilateral configurations attaining the lower bound. The present result extends the upper bound from equilateral sets to all ultrametric subsets, and more generally to strict negative type of the fourth-power kernel. It is not a claim to the equilateral theorem. For the original equilateral result when n=1, see Kim and Platis, *Equilateral dimension of the Heisenberg group*, arXiv:2111.14476.

Durand-Cartagena and Tyson, *Metric spaces with small rough angles and the rectifiability of rough self-contracted curves*, Open Question 5.2, ask about ultrametric subsets specifically for the Carnot–Carathéodory metric. The present result concerns the Korányi metric, not that different metric. Their question's finite-freeness aspect has a prior independent manuscript in this repository, Geometry/DurandCartagenaTyson-Heisenberg-ExactUltrametricFreeness-AllDimensions-20261231, at immutable commit aab96ed18485cbe74cd57607147ae0b219d219a0. The exact maximum cardinality for Carnot–Carathéodory subsets is not asserted here.

## Proof

### 1. Every positive power of an ultrametric is strictly conditionally negative definite

Let p_1,...,p_m be distinct points from a finite ultrametric space, and let q>0. The relation i~_r j iff d(p_i,p_j)^q≤r is an equivalence relation for every r≥0 by the ultrametric inequality. Write P_r for its partition. For real u_i with ∑u_i=0,

$$\sum_{i,j}u_i u_j\mathbf 1_{\{d(p_i,p_j)^q>r\}}=-\sum_{B\in\mathcal P_r}\left(\sum_{i\in B}u_i\right)^2.\tag{2}$$

This follows by replacing the indicator by one minus the indicator of being in the same equivalence class. Integrate (2) from r=0 to infinity. Each entry integrates to d(p_i,p_j)^q. For every r strictly below the least positive d(p_i,p_j)^q, the classes are singletons, and the integrand equals −∑u_i². Thus it is strictly negative for u≠0 with zero sum. The singleton configuration satisfies the condition vacuously.

### 2. The fourth-power Korányi identity obstructs all affine dependence

Write p_i=(z_i,t_i), a_i=|z_i|², and h_ij=⟨z_i,z_j⟩. Expansion of (1) gives

$$\begin{aligned}
d_K(p_i,p_j)^4={}&(a_i^2+t_i^2)+(a_j^2+t_j^2)+2a_i a_j-2t_i t_j\\
&-4(a_i+a_j)\operatorname{Re}h_{ij}-4(t_j-t_i)\operatorname{Im}h_{ij}+4|h_{ij}|^2.
\end{aligned}\tag{3}$$

Suppose there is a nonzero real affine dependence among the points in real coordinates:

$$\sum_i u_i=0,\quad \sum_i u_i z_i=0\text{ in }\mathbb C^n,\quad \sum_i u_i t_i=0\text{ in }\mathbb R.\tag{4}$$

Multiply (3) by u_i u_j and sum over i,j. The one-index terms vanish by the first equality in (4). The t_i t_j term vanishes by its last equality. The two terms involving Re h_ij with a_i or a_j vanish by the middle equality: for example their complex versions are inner products of ∑u_i a_i z_i with ∑u_i z_i, or the reverse. Likewise both terms involving Im h_ij and t_i or t_j vanish. Finally |h_ij|²=tr(z_i z_i* z_j z_j*). Therefore the exact residual is

$$\begin{aligned}
\sum_{i,j}u_i u_j d_K(p_i,p_j)^4
&=2\left(\sum_i u_i|z_i|^2\right)^2
+4\left\|\sum_i u_i z_i z_i^*\right\|_{\rm HS}^2\ge 0.
\end{aligned}\tag{5}$$

The matrix in the Hilbert–Schmidt norm is Hermitian, so its squared norm is exactly the trace of its square. Either strict conditional negative definiteness of the fourth-power kernel or the ultrametric hypothesis by Section 1 contradicts (5). Hence such a set is affinely independent in R^{2n+1}, and m≤2n+2. An infinite ultrametric subset is impossible as it would have a finite subset of cardinality 2n+3.

### 3. Sharpness

For every n≥1, Proposition 1.3 of Jiang–Cai–Yu gives a 2n+2-point equilateral set for precisely (1), after normalization by a Heisenberg dilation. An equilateral set is ultrametric, so the upper bound is attained. This proves the exact theorem.

As a self-contained check in H^1, choose four points (0,+1/√3), (0,−1/√3), (1,0), (e^{iφ},0), where sin²(φ/2)=1/12. The vertical pair has fourth-power distance 4/3; each vertical-horizontal pair has fourth-power distance 1+1/3=4/3. The horizontal pair has fourth-power distance 16 sin²(φ/2)=4/3. This verifies the same sharp four-point maximum without an imported construction in n=1.

### 4. An immediate embedding consequence

If a finite ultrametric space admits an isometric embedding into the Korányi H^n, then its number of points is at most 2n+2. In particular the minimum possible n for such an embedding of an m-point ultrametric is at least ceil((m−2)/2). This is a lower bound for general ultrametric spaces, not a claim that every m-point ultrametric embeds at that bound.

## Sources and audit

- Jiang–Cai–Yu, arXiv:2609.06435v1, https://arxiv.org/pdf/2609.06435v1. Actual 11-page primary read. Theorem 1.1 and Proposition 1.3 explicitly give 2n+2 all n; §3 Lemma 3.1 and proof of Proposition 1.2 use the (n+1,1) conjugate tensor inertia and equal off-diagonal entries. Full-text search for “ultrametric” returned no occurrences. This is the exact lower-bound antecedent and a different equilateral upper argument. 
- Kim–Platis, arXiv:2111.14476, https://arxiv.org/abs/2111.14476.
- Durand-Cartagena–Tyson, DOI 10.1112/jlms.70691, actual Open Question 5.2 concerns Carnot–Carathéodory.
- Own exact prior CC manuscript directly inspected at https://github.com/blakestone-x/math/tree/aab96ed18485cbe74cd57607147ae0b219d219a0/Geometry/DurandCartagenaTyson-Heisenberg-ExactUltrametricFreeness-AllDimensions-20261231. CC theorem intentionally removed from this standalone packet to avoid duplication.
- Mathematical kernel proof (1)–(5), including H^1 witness, independently cold HARD by root, comb, discovery in the previous combined 21,393-byte note. This extraction preserves that proof and replaces the lower-bound citation by the directly verified all-dimensional September 2026 primary.

- Final prior receipt (21:48 UTC, 1 January 2027): fresh direct current search found the exact Jiang–Cai–Yu equilateral paper, but no arbitrary-ultrametric or fourth-power strict-negative-type theorem. The parent independently checked broad Korányi plus ultrametric/cardinality/equilaterality/SRA aliases in the own repository, with zero competing paths, and cold reconstructed this extracted theorem. The prior scout checked live WRS 14,045 and AIRR 5,288 before the final extraction and found no competing exact aliases. Exact equilateral antecedent is explicitly incorporated, with no first-equilateral claim. No CC duplication. 

