# Exponential order of width of the tree homomorphism-domination poset

Answer on exponential growth order to Behague–Crudele–Noel–Simbaqueba's explicit width-asymptotics direction in §8 of *Sidorenko-Type Inequalities for Pairs of Trees*, arXiv:2305.16542v2, https://arxiv.org/html/2305.16542v2 (lines 1030–1031). This supersedes the stretched-exponential lower. It uses a constant-size rooted switch and the fourth-order coefficient of a two-point kernel, not a growing gadget. All trees in the resulting antichain have the same degree sequence **and the entire same distance histogram** (including odd paths). No claim about sharp exponential base or height.

**Theorem.** Let W_n be the width of the normalized homomorphism-domination poset on n-vertex unlabeled trees. Then
\[
 \exp((\log 2/40-o(1))n)\le W_n\le4^{\,n-1}.
\]
In particular \(W_n=\exp(\Theta(n))\). The lower bound is within one degree-sequence class and one full path-count profile.

## 1. Two-point rooted message expansion

On the two-point uniform probability space let f=±1, and consider
\[
 W_{\epsilon,\delta}(x,y)=1+\delta f(x)f(y)+\epsilon(f(x)+f(y)),
 \qquad |\delta|<1.
\]
For sufficiently small epsilon this is strictly positive. Scaling by any common factor making W≤1 does not affect comparison of equal-edge-count trees. For a rooted tree R write its conditional rooted homomorphism density, with root image x fixed, as
\[
 F_R(x)=A_R(\epsilon,\delta)+B_R(\epsilon,\delta)f(x).
\]
Root averaging gives A_R=t(R,W), independent of its root choice. At epsilon=0 the kernel has row mean one, so leaf induction gives A_R=1, B_R=0. Replacing epsilon by minus epsilon is equivalent to flipping all host signs, hence A_R is even and B_R odd in epsilon. Write
\[
 A_R=1+\epsilon^2 a_R(\delta)+O(\epsilon^4),\qquad
 B_R=\epsilon b_R(\delta)+\epsilon^3 c_R(\delta)+O(\epsilon^5).
\]
The kernel operator sends A+B f to (A+epsilon B)+(epsilon A+delta B)f. Thus for a child subtree C its contribution to its parent's message has expansions
\[
 X=1+\epsilon^2 x_2+O(\epsilon^4),\quad
 Y=\epsilon y_1+\epsilon^3 y_3+O(\epsilon^5),
\]
where \(x_2=a_C+b_C,\ y_1=1+\delta b_C,\ y_3=a_C+\delta c_C\).
Combine one child at a time, starting partial product coefficients a=b=c=0. Since multiplication of two messages is \((A X+B Y)+(A Y+B X)f\), the exact truncated coefficient recurrence is
\[
 a\leftarrow a+x_2+b y_1,\qquad
 b\leftarrow b+y_1,\qquad
 c\leftarrow c+y_3+a y_1+b x_2,
 \tag{1}
\]
all right-hand sides using the old values. In particular first-order recurrence shows
\[
 b_R(\delta)=\sum_{v\ne r}\delta^{\operatorname{dist}(r,v)-1}.
 \tag{2}
\]

## 2. A constant switch: only the rooted cubic term distinguishes it

Take the same unrooted spider J with three arms of lengths 2,3,4 (ten vertices). Root variant A at the vertex distance two on the length-four arm from the hub. Root variant B at distance one on the length-two arm from the hub. Their depth histogram agrees:
\[
 D(z)=1+2z+2z^2+2z^3+2z^4+z^5.
\]
This follows by walking the respective paths to the hub and remaining arm ends. Both root degrees equal two; both unrooted trees are exactly the same, so A_A=A_B as polynomials, not merely through a given order. By (2), b_A=b_B=2+2δ+2δ²+2δ³+δ⁴.

Applying recurrence (1) gives
\[
 c_A=14+24δ+24δ^2+16δ^3+6δ^4,\qquad
 c_B=14+20δ+20δ^2+16δ^3+10δ^4+4δ^5.
\]
Thus their rooted odd-message difference has cubic coefficient
\[
 d(δ)=c_A-c_B=4δ+4δ^2-4δ^4-4δ^5,
 \quad B_A-B_B=\epsilon^3 d(δ)+O(\epsilon^5).
 \tag{3}
\]
The following intermediate table makes all arithmetic reproducible. Arrays give coefficients of δ^0,δ^1,… in a,b,c respectively (empty means zero). Let P_j be the path of j edges rooted at an endpoint:
- P0: [],[],[].
- P1: [],[1],[].
- P2: [1],[1,1],[].
- P3: [2,1],[1,1,1],[1].
- P4: [3,2,1],[1,1,1,1],[2,2].
For A, the hub subtree toward the root has children P2,P1, hence [4,3,2,1], [2,2,1], [4,4,2]. The one intervening vertex has that hub as single child, giving [6,5,3,1], [1,2,2,1], [4,7,6,3]. Root A has this vertex and P1 as children, giving [9,9,8,6,3,1], [2,2,2,2,1], [14,24,24,16,6].
For B, the hub subtree has children P3,P2, giving [6,5,4,3,2,1], [2,2,2,1], [8,10,9,6,2]. Root B has that hub and P0 as children, giving [9,9,8,6,3,1], [2,2,2,2,1], [14,20,20,16,10,4].
All entries follow the displayed recurrence with no floating computations. In particular the least nonzero power in d(δ) is δ^1 with coefficient4, an odd exponent.

## 3. A backbone with exponentially many independent switches

Let the backbone be a path of vertices 0,…,L. At every vertex identify the root of one gadget copy, using either rooted A or rooted B. There are 10(L+1) vertices total. At positions i even with 0≤i<L/2 let the gadget type vary; all others fix type B. Let I be this set of positions, of cardinality k=L/4+O(1). Restrict to assignments η_i∈{0,1} on I with exactly floor(k/2) copies of A (η=1). To pad to an arbitrary n≥10(L+1), attach r extra leaves at far-right backbone vertex L, identically for all choices; choose L=floor(n/10)−1 and 0≤r<10.

All resulting trees have the same degree sequence since each rooted gadget is the same unrooted tree with root degree two, and backbone degrees and padding identical. Their full pair-distance histograms are identical as well: each internal gadget is the same unrooted tree; distances between different gadgets depend only on backbone separation and the two root depths, whose histograms agree; and distances to the padding use the same root-depth distributions.

We show all distinct assignments in this fixed-weight family are incomparable. Compare two choices η,η′ by telescoping single site replacements. At site i, the rest of the tree is a rooted outside tree O_i sharing only the root i with the gadget. Hence the total homomorphism density is exactly E_x[F_gadget(x) F_{O_i}(x)] by conditional factorization. If one swaps B to A, A_A=A_B exactly and the change is exactly
\[
 (B_A-B_B)\,B_{O_i}.
\]
By (2), (3) this equals
\[
 \epsilon^4 d(\delta)b_{O_i}(\delta)+O(\epsilon^6).
\]
All outside first-order coefficients are independent of every other gadget choice because their rooted depth histograms agree. Thus telescoping all sites yields the **complete** coefficient difference at order four,
\[
 t(T_\eta,W_{\epsilon,\delta})-t(T_{\eta'},W_{\epsilon,\delta})
 =\epsilon^4 d(\delta)\sum_{i\in I}(\eta_i-\eta'_i)b_{O_i}(\delta)
 +O(\epsilon^6).
 \tag{4}
\]
There are no lower-order terms or missing cross terms: the site replacement identity is exact, the even rooted component is unchanged at every order, and the odd replacement begins at ε³ while outside odd component begins at ε. Simultaneous gadget changes are fully accounted for by telescoping, and cannot affect b_out because it depends solely on depths.

For each site i, vertices of another gadget at backbone position j≠i have distance |i−j|+depth from i. Their contribution to (2) is \(\delta^{|i-j|-1}D(\delta)\). The r padding leaves distance L−i+1 give \(r\delta^{L-i}\). Therefore
\[
 b_{O_i}(\delta)=D(\delta)\frac{2-\delta^i-\delta^{L-i}}{1-\delta}
                       +r\delta^{L-i}.
\]
Put h_i=η_i−η'_i. Their sum is zero by the fixed-weight restriction. Let i0 be the smallest index with h_i≠0. This index is even. All reflected exponents L−i exceed L/2, whereas all variable indices i are less than L/2. Using D(0)=1, the lowest nonzero term in Σ h_i b_out,i is thus precisely −h_i0 δ^{i0}; no other term can cancel it. In (4), the product with d(δ) starts with −4h_i0 δ^{i0+1}, of odd degree. The entire ε⁴ coefficient is a nonzero polynomial and has opposite signs at sufficiently small positive and negative δ. For each such δ choose epsilon sufficiently small nonzero so the leading fourth-order term dominates the O(ε⁶) remainder and the kernel stays positive. Scaling gives two nonnegative graphons with strict opposite comparisons. Since all sources have equal edge count, neither dominates the other. Equivalence with finite-graph comparisons follows by the standard graphon approximation noted in BCNS §8 (or by taking rational parameters, rational two-block weights scaled below one, and finite simple equitable blowups with internal regular block graphs and biregular cross blocks, which reproduce tree densities).

Thus all assignments of the fixed weight are a genuine antichain of distinct unlabeled trees (strict incomparability also certifies nonisomorphism). Its size is
\[
 \binom{k}{\lfloor k/2\rfloor}\ge 2^k/(k+1).
\]
With L=floor(n/10)−1, k=n/40+O(1). This proves the lower bound. The upper bound follows since forgetting root and planar order from plane rooted trees on n vertices is surjective onto unlabeled trees; the former are counted by Catalan number C_{n−1}≤4^{n−1}. QED.

## 4. Scope and prior gate

The width's exponential growth order is settled, not its exact base. No height conclusion asserted. The smaller gadget theorem gives a simpler second-order incomparability test but only stretched-exponential construction. Here the switch is rooted but globally the identical unrooted spider, and all path profiles remain identical; fourth-order rooted messages distinguish placement. Targeted December22 searches for BCNS width and antichains in normalized homomorphism-domination order found original paper and unrelated existence-of-homomorphism posets (a different order), no matching exponential width result. Standard plane-tree Catalan enumeration and finite graphon approximation credited. Independent internal cold audit passed; exact recurrence table can be independently recomputed by the small polynomial algorithm above. No external peer review.


Independent internal proof reconstruction verified the rooted recurrence, strict two-graphon witnesses, padding, and uniform antichain bound. [Review manuscript](manuscript/review.pdf).