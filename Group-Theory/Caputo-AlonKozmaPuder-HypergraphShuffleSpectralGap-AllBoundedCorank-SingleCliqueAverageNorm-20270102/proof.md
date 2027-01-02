# The weighted Aldous–Caputo conjecture for every fixed co-rank in sufficiently large dimension

## Abstract

We prove the weighted Aldous–Caputo conjecture whenever every hyperedge on n vertices omits at most K vertices, for arbitrary nonnegative rates, provided n≥2K². For K=3 the conclusion already holds for n≥8, and for K≤2 it holds for every n. The new ingredient is an adapted norm on the two-row representation indexed by (n−2,2): average its harmonic pair function over an L-set, then choose L to maximize L times the largest absolute average. This captures the missing cancellation in the disjoint-support terms of the direct maximum-entry comparison. Combined with the preceding deepest-layer comparison, it controls every irreducible. No restriction on the edge-rate distribution is used. In particular the conjecture holds whenever the maximum omitted edge size is at most √(n/2), and for all sufficiently large terms of any sequence having co-rank o(√n). The general conjecture with small or unrestricted hyperedges remains open.

## 1. Statement and exact relation to earlier results

For a finite-dimensional unitary representation ρ of S_n, a subset E of [n], and a nonnegative rate w_E, write

$$P_E^\rho=\frac1{|S(E)|}\sum_{\pi\in S(E)}\rho(\pi),\qquad M_\rho=\sum_E w_E P_E^\rho.$$

The projection is onto the S(E)-fixed subspace. The heat-bath generator is the total rate times the identity minus M_ρ. The Aldous–Caputo assertion, as formulated in Conjectures 1.2 and 1.2′ of Alon–Kozma–Puder [AKP], is equivalent to

$$\lambda_{\max}(M_\rho)\le\lambda_{\max}(M_V)\tag{1}$$

for every nontrivial irreducible ρ, where V is the standard representation on the coordinate-sum-zero subspace of R^n. Any normalization with the additional factor |E| is absorbed in w_E. Empty or singleton edges can be removed since they contribute nothing to the generator. Disconnected hypergraphs cause no problem for (1), since both generator comparison sides are nonnegative and the standard minimum vanishes.

We call K a co-rank bound if n−|E|≤K for every positive-rate edge. Write j=n−λ_1 for the deficiency of the irreducible partition λ.

**Theorem 1.** For each K≥4 and n≥2K², (1) holds for every co-rank-K hypergraph on n vertices, with arbitrary nonnegative edge rates.

**Theorem 2.** If K=3, (1) holds for all n≥8. For K≤2 it holds for every n, as does the co-rank-3 case with n≤4.

Consequently for every fixed finite co-rank bound, the conjecture holds for all sufficiently large orders. More generally it holds along any sequence with co-rank bound o(√n) for sufficiently large n. No theorem for all n=5,6,7 in co-rank three or growing K above the displayed threshold is asserted.

We use our preceding result [D], *The Aldous–Caputo hypergraph shuffle conjecture for arbitrary weighted co-rank two, and a deepest-sector comparison theorem*. Its Theorem 1 proves (1) for every deficiency-j irreducible when K≤j, and Theorem 3 proves (1) for every deficiency j≥3 when n≥4K². Its Corollary 2 proves the complete weighted co-rank-two conjecture for all orders. That paper credits the earlier all-hook theorem and co-rank-two partial resolution [E] of Eriksson (December 2026), including the explicitly unresolved weighted regime of that paper. We import the preceding exact representation bounds and the known hook theorem; the new task is precisely the remaining two-row partition (n−2,2). The full bounded-co-rank conclusion here is not the previous all-deepest-layer result: that left this partition as the sole potential obstruction. [AKP] previously covers co-rank one, among other classes. [E] covers unweighted co-rank two, all weighted n=4 and a degree-dominant weighted regime, among other results, and does not claim the present all-bounded-co-rank assertion. No first claim for the graph, hook or co-rank-one cases is made.

## 2. Harmonic pairs and exact averaging

For n≥4 realize the irreducible (n−2,2) as the real space H of functions on unordered pairs, regarded as symmetric arrays f_{ij}=f_{ji}, with f_{ii}=0 and

$$\sum_{j\ne i} f_{ij}=0\quad(i=1,\ldots,n).\tag{2}$$

For completeness the permutation module on unordered pairs is the tabloid module for shape (n−2,2). The corresponding Specht polytabloids, alternating in the two columns of height two, give pair coordinates on four vertices of the form +ij,+ab,−ia,−jb up to relabeling, and have every row sum zero. Thus the irreducible Specht module sits inside H. The n row-sum maps are independent for n≥3: a dependency would require scalars c_i+c_j=0 for every pair, hence c_i=0 by any triple. The dimension of H is binom(n,2)−n=n(n−3)/2, exactly the Specht dimension by the hook-length formula. This identifies H with the indicated irreducible. Alternatively its occurrence and dimension follow from the elementary two-row Young rule. Use counting inner product on unordered pairs. The action is simultaneous permutation of indices. Each P_E preserves (2).

Let T=[n] minus E, k=|T| and m=n−k. If k<2 then P_E is zero on H by branching (or by invariance and (2)). When k≥2 and m≥2, put F=P_E f. For i,j∈T we have F_{ij}=f_{ij}. For i∈T,x∈E all F_{ix} are equal as x varies and (2) gives

$$F_{ix}=-\frac1m\sum_{j\in T\setminus\{i\}}f_{ij}.\tag{3}$$

All F_{xy}, x,y distinct in E, have one common value. Apply (2) to x∈E and use (3):

$$F_{xy}=\frac{2}{m(m-1)}\sum_{\{i,j\}\subset T}f_{ij}.\tag{4}$$

No assumption of nonnegative f is used; these identities hold exactly with their displayed signs.

For every integer l≥2 and l-set S define

$$g_l(S)=\frac1{\binom l2}\sum_{\{i,j\}\subset S} f_{ij},\qquad A_l=\max_{|S|=l}|g_l(S)|.$$

In particular A_2 is the largest absolute pair entry. This linear map to functions on l-sets is equivariant. Applying it to P_E f is the same as applying the shuffle projection to g_l. We will refer to the former value as g_l(P_E f)(S) to distinguish it from g_l(S).

The standard-sector comparison uses the unit vector

$$u_S=\frac{1_S-(l/n)\mathbf1}{\sqrt{l(n-l)/n}}.$$

For a fixed E put a=|S∩T| and s=l−a. As the projection averages the coordinates of E and fixes those of T,

$$R_l(S,T):=\langle u_S,P_E^V u_S\rangle
=1-\frac{n s(m-s)}{l(n-l)m}.\tag{5}$$

In particular this is 1 for a=l, and is lk/[(n−l)m] for a=0. For intermediate a it has the useful lower bounds

$$R_l(S,T)\ge \frac al-\frac{s}{n-l},\qquad
R_l(S,T)\ge\frac{a(n-l)}{ln}.\tag{6}$$

For the first bound substitute s=l−a and simplify the difference from a/l:
R_l−a/l=−s(lm−ns)/(l(n−l)m)≥−s/(n−l), since s≥0. The second follows from the unchanged a coordinates in S∩T, each equal to (n−l)/n before normalization.

## 3. The adapted clique-average maximum norm

Fix K≥2 with n>K+1. Let f≠0 be a real eigenvector of M_H with λ=λ_max(M_H)≥0. The real eigenvector exists because this is a real symmetric positive semidefinite operator. Choose L∈{2,...,K} maximizing L A_L; this maximum is positive because A_2>0. In particular A_L>0 and

$$A_l\le\frac{L}{l} A_L\quad(2\le l\le K).\tag{7}$$

Choose an L-set S with |g_L(S)|=A_L. Multiplying the eigenvector equation by the equivariant averaging map and evaluating at S, followed by the triangle inequality, gives

$$\lambda\le\sum_{E:k\ge2}w_E\,|g_L(P_E f)(S)|/A_L.\tag{8}$$

We now bound the summands by R_L(S,T) by elementary inequalities for sufficiently large n. Denote a=|S∩T| and s=L−a. For a vertex set B let Q(B)=Σ_{unordered pairs⊂B} f_{ij}, unnormalized, with Q(B)=0 when |B|<2. By (7),

$$|Q(B)|\le\frac L2 (|B|-1)_+ A_L\quad(|B|\le K).\tag{9}$$

Fix E, let a=|S∩T| and s=L−a. Write A=S∩T. Summing (3) over the cross pairs inside S gives minus s/m times the sum of rows indexed by A, over entries in T. That row sum is Q(T)+Q(A)−Q(T minus A), because the pairs within A are counted twice and the pairs joining A to T minus A once. The binom(s,2) remaining pairs have common value (4). Consequently the full unnormalized projected sum is exactly

$$\binom L2 g_L(P_E f)(S)=
 (1-s/m)Q(A)+(s/m)Q(T\setminus A)
 -\frac{s(m-s)}{m(m-1)}Q(T).\tag{10}$$

This retains the signs from the deletion constraints before applying absolute values. Notice that n≥2K² implies m≥n−K≥K, so s≤m.

If a=L then s=0 and all pairs are fixed, giving absolute ratio 1=R_L.

If a=0 formula (4) directly gives
$$\frac{|g_L(P_E f)(S)|}{A_L}\le
\frac{k(k-1)}{m(m-1)}\frac{A_k}{A_L}
\le\frac{L(k-1)}{m(m-1)}.$$
This is at most R_L=Lk/[(n−L)m] precisely whenever n≥k(k+1)−(k−1)L, which holds since n≥2K².

For 1≤a<L, applying (9) to the three terms of (10) gives

$$\begin{split}
\frac{|g_L(P_E f)(S)|}{A_L}
&\le \frac{1}{L-1}\left[(1-s/m)(a-1)
 +\frac{s}{m}(k-a-1)_+
 +\frac{s(m-s)}{m(m-1)}(k-1)\right]\\
&\le \frac{a-1}{L-1}+\frac{2s(k-a)}{m(L-1)}.
\end{split}\tag{11}$$

For the last step, because s≥1 the ratio (m−s)/(m−1) is at most 1. If k=a, the resulting bracket (k−a−1)_+−(a−1)+(k−1) is zero. Otherwise this bracket is 2(k−a)−1≤2(k−a).

On the standard side, the exact identity (5) gives

$$R_L-\frac{a-1}{L-1}
=\frac{s}{L(L-1)}-\frac{s(Lm-ns)}{L(n-L)m}
\ge\frac{s}{L(L-1)}-\frac{sa}{L(n-L)},\tag{11a}$$

where Lm−ns=am−sk≤am. Comparing (11) and (11a), it suffices that

$$\frac1L\ge\frac{a(L-1)}{L(n-L)}+\frac{2(k-a)}m.$$

The right side is at most (2k−a)/(n−K)≤(2K−1)/(n−K). For n≥2K², this is at most 1/K≤1/L. Thus every term in (8) is bounded by its corresponding standard Rayleigh contribution. All weights are nonnegative and terms k<2 have nonnegative standard contributions, proving (1) in H.

### 3.1 The higher deficiencies at the same threshold

We strengthen the earlier large-order bound of [D, Theorem 3] from n≥4K² to n≥2K² using its same deletion identity and maximum-coordinate argument. For each deficiency j≥3,j≤K, its bound at tuple support S of size j against an edge omitting k≥j vertices is

$$C=\frac{\binom{k-j+d}{d}}{\binom m d},\qquad
R=1-\frac{nd(m-d)}{j(n-j)m},\qquad d=|S\cap E|.$$

For d=0 they agree. If 1≤d<j, the unchanged coordinates give R≥(n−K)/(Kn), while C≤(K/(n−2K+1))^d≤K/(n−2K+1). The latter is at most (n−K)/(Kn): indeed this is equivalent to
K²/n≤(1−K/n)(1−(2K−1)/n).
For n≥2K² and K≥3 the left side is at most 1/2, while the right is at least (1−1/(2K))(1−1/K)≥5/9>1/2.

If d=j, we have R=jk/[(n−j)m]≥jk/n². Further n−k−j+1≥n−2K+1≥2n/3, and 3k/(2n)≤1, so

$$C\le \left(\frac{3k}{2n}\right)^j
\le\frac{27k^3}{8n^3}\le\frac{27k}{16n^2}
\le\frac{jk}{n^2}\le R.$$

We used n≥2K²≥2k² and j≥3. Edges with k<j vanish on this irreducible. Thus the earlier proof applies term by term at the new threshold. Deficiencies j>K vanish identically by branching.

**Proof of Theorem 1.** When K≥4 and n≥2K², every irreducible with j≥3 is covered by §3.1; the only deficiency-two irreducibles are H=(n−2,2), just proved, and the hook (n−2,1,1), covered by the prior hook theorem [E]. Deficiency one is V itself. Thus (1) holds for every nontrivial irreducible. ∎

## 4. The sharper co-rank-three theorem

For K=3 we can choose between pair and triple averages using the exact coefficients and signs in (3)–(4). This proves (1) in H already for n≥8. Write m=n−3≥5 throughout this section; for k=3 the E-size is m, and for k=2 it is m'=m+1. Put A=A_2>0 and B=A_3. Work with the same eigenfunction f.

### 4.1 Pair maximum when the triple maximum is small

If

$$B\le\frac{m-1}{m+1}A,\tag{12}$$

choose a maximizing pair S (l=2), with absolute f-value A. The terms k<2 vanish and the k=2 terms are covered by the pairwise scalar comparison of [D, Theorem 1, proof]. That comparison applies at every S and E individually (not just at a maximizing coordinate). For k=3:
- If a=2 then S is fixed and R_2=1.
- If a=1, (3) gives the absolute ratio ≤2/m. By (5) with s=1, R_2=(m²+3)/[2m(m+1)]≥2/m, since m²−4m−1≥0 for m≥5.
- If a=0, (4),(12) give absolute ratio ≤6B/[m(m−1)A]≤6/[m(m+1)], exactly R_2 by (5).
Evaluating the eigenvector equation at this maximizing pair, and summing all the pointwise inequalities, proves (1).

### 4.2 Triple maximum in the remaining regime

If (12) fails, then B>0 and r=A/B<(m+1)/(m−1)≤3/2. Choose a maximizing triple S. Evaluate the equivariant eigenvector equation there as in (8), now with l=3 and A_l=B. We check all intersections for k=3 and k=2, retaining the signs in (3) and (4) before the triangle inequality.

First k=3. If a=3 the ratio is 1. If a=0, (4) bounds the ratio by 6/[m(m−1)]≤9/m²=R_3, since m≥3.

If a=2, denote S∩T={i,j}, T={i,j,k_0}, and the third point of S by x∈E. Substituting (3) into the three-pair average gives

$$g_3(P_Ef)(S)=\frac13\left[(1-2/m)f_{ij}
 -\frac{f_{ik_0}+f_{jk_0}}m\right].$$

Since 1−2/m≥0, the sum of the absolute coefficients inside the brackets is 1. The ratio is at most r/3≤1/2. Formula (5) gives R_3=2/3−2/(3m)+1/m²≥2/3−2/15>1/2.

If a=1, let S∩T={i}, T={i,j,k_0}, and let the other two vertices of S lie in E. From (3),(4),

$$g_3(P_E f)(S)
=\frac{2}{3m(m-1)}
\left[-(m-2)(f_{ij}+f_{ik_0})+f_{jk_0}\right].$$

Its absolute ratio is at most 2(2m−3)r/[3m(m−1)]≤(2m−3)/[m(m−1)]. The standard value is

$$R_3=\frac13-\frac2{3m}+\frac4{m^2}.\tag{13}$$

At m=5 the two bounds are 7/20 and 9/25, respectively, with 7/20<9/25. For m≥6, the ratio bound (2m−3)/[m(m−1)] is decreasing in integer m and at m=6 is 3/10. (It equals 3/m−1/(m−1), whose difference between successive integer arguments is negative for m≥3.) By minimizing the quadratic in 1/m, (13) is at least 11/36>3/10. This establishes the remaining k=3 comparison.

Now k=2. Here m'=n−2=m+1≥6, and T has one pair {i,j}. If a=0 all three pairs have the common value (4), giving absolute ratio ≤2r/[m'(m'−1)]≤3/[m'(m'−1)], which is at most R_3=6/[(n−3)m']=6/[(m'−1)m'].

If a=1, direct substitution into the three-pair average gives

$$g_3(P_E f)(S)=-\frac{2(m'-2)}{3m'(m'-1)}f_{ij}.$$

The ratio is at most (m'−2)/[m'(m'−1)]≤1/m'≤1/6, while the unchanged-coordinate bound (6) is R_3≥(n−3)/(3n)≥5/24.

If a=2, the average is (1−2/m')f_{ij}/3 by (3). The ratio is at most (1−2/m')/2=1/2−1/m'. The first bound in (6) gives R_3≥2/3−1/(n−3)=2/3−1/m. For m=5 this exceeds 1/2−1/6. For m≥6 it is at least 1/2. These are all the cases because k=2. Terms k<2 vanish by branching. Consequently the triple-max eigenvector comparison establishes (1) in H also when (12) fails.

**Proof of Theorem 2.** For n≥8 and K=3, j=3 is the deepest nonvanishing layer and is covered by [D, Theorem 1]; j>3 gives zero projections by branching. For j=2 the hook is prior and the remaining H is covered by either §4.1 or §4.2. For j=1 there is nothing to prove. For K≤2 use [D, Corollary 2]. For n≤4 co-rank three adds at most singleton or empty edges to co-rank two; these do not change the generator. ∎

## 5. Interpretation and limits

The main comparison does not claim estimates for co-rank almost n. It controls the remaining two-row sector for n≥2K² and closes the entire conjecture in that range. The proof uses an adapted supremum norm on a finite family of equivariant averages, not a conjectural operator monotonicity. Crucially the averaging degree L depends on the eigenfunction but not on the edge being compared. This makes one single standard-sector test u_S cover every edge simultaneously. For K=3 the separate signed coefficient calculation reduces the order threshold to 8. We have not solved the small remaining orders n=5,6,7 in co-rank three, nor established the claimed inequality for general unrestricted hypergraphs.

## References

[AKP] G. Alon, G. Kozma and D. Puder, *On the Aldous–Caputo Spectral Gap Conjecture for Hypergraphs*, arXiv:2311.02505v2, https://arxiv.org/abs/2311.02505 . Exact Conjectures 1.2 and 1.2′ and the co-rank-one theorem.

[E] L. Eriksson, *Hook-Sector Resolution, Co-Rank-2 Thresholds, Rank-3 Octopus Identities, and Exact Farkas Obstructions for the Aldous-Caputo Hypergraph Spectral Gap Conjecture*, AIRR ARR-2026-7DMZ0NSP2N8AFTVA, December 2026, actual full primary PDF https://airr.science/papers/ARR-2026-7DMZ0NSP2N8AFTVA/ARR-2026-7DMZ0NSP2N8AFTVA-v1.pdf . Prior hook theorem and partial co-rank-two regime explicitly credited.

[D] The immediately preceding manuscript, *The Aldous–Caputo hypergraph shuffle conjecture for arbitrary weighted co-rank two, and a deepest-sector comparison theorem*, January 2, 2027. Theorems 1 and 3, Corollary 2. Immutable repository proof: https://github.com/blakestone-x/math/blob/01ca0af0c534b9881e3b2a75e6913d8aa845757e/Group-Theory/Caputo-AlonKozmaPuder-Eriksson-HypergraphShuffleSpectralGap-AllWeightedCorankTwo-DeepestSectorDomination-20270102/proof.md .

Classical representation-theoretic inputs: G. James and A. Kerber, *The Representation Theory of the Symmetric Group*, Addison-Wesley, 1981 (Specht modules, hook-length formula and branching). The prior graph spectral-gap theorem is P. Caputo, T. M. Liggett and T. Richthammer, JAMS 23 (2010), 831–851.

Our other ingredients are the explicit formulas (2)–(6) and the scalar inequalities in Sections 3–4. The direct current-prior lane checked the exact Eriksson full paper and fresh targeted literature for all fixed co-ranks, finding no matching theorem. The Alon–Puder wreath transfer arXiv:2605.22101 is a distinct consequence mechanism, not claimed here. The final own-repository and independent proof audits are recorded below.


## Independent audit and current-prior receipt

The exact 17,370-byte strengthened mathematics was independently cold-audited by both the combinatorics and prior-work lanes. Both reconstructed the signed three-clique identity, the sharper scalar inequality at n≥2K², the higher-deficiency deletion improvement at the same threshold, and every signed co-rank-three case n≥8. Only duplicate equation numbering was edited subsequently. The live full raw registry scans at 01:30–01:35 UTC on January 2, 2027 covered 14,045 WRS and 5,303 AIRR records. The only direct nearby result was the exact Eriksson partial co-rank-two and hook theorem, for which the full primary paper was parsed. Current direct literature also includes P. Caputo, M. Quattropani and F. Sau, *Aldous' spectral gap phenomena in stochastic exchange models*, arXiv:2609.10450v1, https://arxiv.org/html/2609.10450v1 . Its introduction distinguishes the still-open general hypergraph interchange conjecture from its own KMP and continuous-spin stochastic exchange two-particle theorem, which is not the present model. The targeted fixed and bounded co-rank searches returned no matching all-weight theorem. The full own tree `4ea4497ea2cdf40ee436847e4b7c8e2143a4d8ad` prior to [D] contained no corresponding hypergraph interchange result. The two closely related results [D] and this companion are explicitly distinguished. This is a scoped current-prior screen, not an assertion of priority against unindexed work.

The Director also independently reconstructed the complete strengthened manuscript, including the signed identity, higher-deficiency inequalities and all co-rank-three cases, before release. The preceding co-rank-two proof is pinned above. No mathematical changes were made.
