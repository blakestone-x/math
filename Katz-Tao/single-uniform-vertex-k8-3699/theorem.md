# A uniform vertex suffices for uniform satellites in the 145-weight K8 inequality

Let G be a finite abelian group, let L=log|G|, n=8, m=28, and N=n+m=36. The arbitrary joint variables are an anchor X, a vertex vector Y=(Y_1,...,Y_8) and a satellite vector T=(T_e) indexed by the edges of K8. All individual variables take values in G. Use exactly the rows and weights of [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md): X+sum_{i in F}Y_i for |F|≤2, with weights 1 for |F|≤1 and 6/7 for |F|=2, and X+T_e+sum_{i in F}Y_i for F⊆e with unit weights. Their total weight is 4N+1=145.

**Theorem.** If T is jointly uniform on G^28 and at least one Y_i conditional on T is uniform on G (the other vertex marginals and their joint dependence may be arbitrary), then
\[
 \sum_a w_a H(R_a)\ \ge\ 4H(Y,T)+H(X\mid Y,T).
\]
The anchor may be arbitrarily coupled with both vectors. In particular, independent jointly uniform satellites and arbitrarily correlated vertices with at least one uniform marginal satisfy the bound. The conditional uniformity formulation additionally allows the joint law of Y given T to depend on T, e.g., two coordinates can change from equal to independent according to a satellite value, provided individual conditional marginal distributions stay uniform.

## Full entropy-profile criterion

Define
\[
 \Delta_T=28L-H(T),\qquad \Delta_Y=8L-H(Y\mid T),\qquad
 \Delta_j=L-\mathbb E_\pi H(Y_{\pi(j)}\mid T,Y_{\pi(1)},\ldots,Y_{\pi(j-1)}),
\]
where π is a uniformly random permutation of the eight vertices. Then the following sufficient condition holds without assuming uniformity of any marginal:
\[
 \sum_{j=1}^8(5-j)\Delta_j\ \le\ \Delta_T/7.
\]
There is also a deterministic-order variant: use any fixed π in the same formula and omit the expectation. A convenient symmetric sufficient test is \(\Delta_T\ge28\Delta_1\). If T is jointly uniform and a subset of at least four vertex coordinates is jointly uniform conditional on T, the deterministic test applies, with these coordinates placed first and all remaining conditional vertex distributions arbitrary. The condition can permit some nonuniform vertex marginals: with T independent uniform, let Y_1=Y_2 be a nonuniform fair bit in a ternary group and take the other six vertices uniform and independent jointly of this pair and T. Placing those other six first makes the deterministic test immediate.

**Proof.** For a binary row family, the weighted trie of 3690 inductively bounds the sum of row entropies below by the final anchor entropy times the maximum leaf weight, plus a paid conditional entropy for every split. Two subfamilies have maximum weights a,b and the anchors at their final branches differ by the coordinate being revealed. Conditional subadditivity and the bijection (X,X+T)↔(X,T) pay \(\min(a,b)H(T\mid\mathrm{earlier})\), leaving the new shared anchor's conditional entropy with weight \(\max(a,b)\). A unary node uses conditioning. The total split weight telescopes to sum of leaf weights minus maximum leaf weight, by \(\min(a,b)+\max(a,b)=a+b\).

Order all T coordinates before Y, and split backward, with a specified order π within Y. The split weight on Y_{\pi(j)} is 9−j: each fixed suffix with zero or one later vertex allows branching across Y_{\pi(j)}, with a unit satellite face available on both branches, and a longer suffix cannot branch because no row has more than two vertices. The split weight on each T_e is 3+6/7=27/7: the four branches come from the four F⊆e, and the only paid branch with less than unit weight is F=e, whose T_e=0 counterpart is just the weight-6/7 core pair. Keeping the anchor weight 1 and switching to deficits yields
\[
 \sum_a w_a[L-H(R_a)]\le
 L-H(X\mid Y,T)+(27/7)\Delta_T+
 \sum_{j=1}^8(9-j)[L-H(Y_{\pi(j)}\mid T,Y_{\pi(<j)})].
\]
Since the desired entropy bound is precisely total deficit at most \(L-H(X\mid Y,T)+4(\Delta_T+\Delta_Y)\), this proves the deterministic sufficient test and, after averaging, its symmetric version.

The averaged sequence \(\Delta_j\) is nondecreasing: choose a common target coordinate uniformly and couple uniform conditioning subsets of the other seven vertices of sizes j−1 and j by adding one index, then use that conditioning reduces entropy. Chain rule gives \(\sum_j\Delta_j=\Delta_Y\). On indices 2,…,8 the weights 7,…,1 decrease and have mean 4. The reverse Chebyshev sum inequality gives \(\sum_{j=2}^8(9-j)\Delta_j\le 4\sum_{j=2}^8\Delta_j\); this follows by summing \(((9-i)-(9-j))(\Delta_i-\Delta_j)\le0\) over indices in that range. Hence the full vertex sum is at most \(4\Delta_Y+4\Delta_1\). The theorem follows from \(\Delta_1=\Delta_T=0\), and the convenient symmetric criterion follows by compensating \(4\Delta_1\) against the unused \(\Delta_T/7\).

### Greedy order: one uniform conditional vertex is enough

Choose the order deterministically, at each step taking a remaining vertex of largest conditional entropy given T and previously chosen vertices. Its conditional entropy sequence is nonincreasing: conditioning on the chosen vertex cannot raise any remaining candidate's entropy, and none exceeded the previous maximum. The corresponding ordered deficit sequence is therefore nondecreasing, with first deficit \(\delta_{\min}=\min_i[L-H(Y_i\mid T)]\). Apply the same reverse Chebyshev argument to the last seven positions of the fixed-order trie bound:
\[
 \sum_{j=1}^8(9-j)[L-H(Y_{\pi(j)}\mid T,Y_{\pi(<j)})]
 \le 4\Delta_Y+4\delta_{\min}.
\]
Consequently \(\Delta_T\ge28\delta_{\min}\) is a sufficient test. If T is jointly uniform and any one vertex is uniform conditional on T, then both sides are zero and the theorem applies without restriction on the other seven vertex marginals. This greedy choice is made from the conditional entropies averaged over the conditioning data; the coordinate order does not depend on realized values. The earlier symmetric sufficient test remains true but is weaker; the general fixed-order deficit criterion can still give additional cases.

## Strictly new marginal examples and limits of scope

For odd prime p, let Y_1=⋯=Y_8=U uniform on \(\mathbb F_p\), and let T be independent jointly uniform. Then \(H(Y\mid T)=L\) whereas \(H(T)=28L\), so 3690's old entropy-ratio criterion fails. The factor-one cube-compatible-affine mixture theorem of 3690 does not cover it either: every constituent flat must lie inside this support, and if a flat varies U it has a basis vector with core evaluations 0,c,2c for nonzero c, which are distinct in odd characteristic. If it does not vary U, then all core restrictions coincide with combined weight 33, so the required maximum collision weight 1 is impossible. The unrelated old dense-syndrome example is not needed. This new proof uses only entropy and works also in composite-order abelian groups without a linear-flat assumption.

No unconditional result for arbitrary vertex marginals with independent uniform satellites is claimed. In particular this original-coordinate criterion can fail on iid nonuniform vertices, as already shown by the exact trie-order barrier in 3690. The inequality may nevertheless hold on those marginals by a different argument. No unrestricted n=8 claim, no historical priority claim. The n=7 native inequality is known and not part of the new claim.


## Additional arbitrary-vertex test using anchor entropy

Assume only that T is jointly uniform on G^28 and independent of Y. Write \(v_0=H(X\mid Y)\), \(v=H(X\mid Y,T)\). Conditionally on any value of Y, use the unit-weight uniform-cube deficit inequality from 3690 with directions \(\varnothing,\{e\}\) in the satellite coordinates. If \(\delta_e=L-H(X+T_e\mid Y)\), condition then average to obtain
\[
 L-v_0+\sum_e\delta_e\le L-v,\qquad \sum_e\delta_e\le v_0-v .
\]
Each of the four satellite rows for e, conditioned on Y, is a translate of \(X+T_e\). Conditioning can only lower its entropy, so the total satellite entropy is at least \(4mL-4(v_0-v)\). Every core row conditioned on Y is a translate of X; the total core weight is 33, so its contribution is at least \(33v_0\). Consequently
\[
 \sum_a w_a H(R_a)\ge 4mL+29v_0+4v.
\]
This proves the target for arbitrary Y if \(29v_0+3v\ge4H(Y)\), independently of the vertex-profile criterion. For example when \(H(X\mid Y)=L\) and \(H(Y)\le(29/4)L\), the test holds even if \(v=0\). \(I(X;T\mid Y)=0\) separately suffices by the known weighted core entropy bound, since all satellite rows then have entropy L. No intermediate anchor regime is assumed solved.


A stronger version of this optional test uses \(J=v_0-v=I(X;T\mid Y)\) and \(S=\sum_e I(X;T_e\mid Y)\). The relation \(H(X+T_e\mid Y)\ge H(X+T_e\mid X,Y)=L-I(X;T_e\mid Y)\) gives satellite total at least \(4mL-4S\). The core also has the independent bound \(4H(Y)+v_0\): in its own weighted trie, vertex charges are \(1+(6/7)(8-j)\), and symmetrized conditional entropies and charges are both decreasing, with mean charge 4. Combining these with the preceding core bound gives a sufficient test
\[
4S\le J+\max\{0,32v_0-4H(Y)\}.
\]
In particular \(4S\le J\) is sufficient for all vertex marginals, and holds whenever every individual satellite carries no information about the anchor given Y, even if their full vector carries information. The special case \(S\le J/4\) is analogous to the empty-active-set total-correlation term in [3673](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sparse-and-redundant-satellite-k8-3673/theorem.md); credit that argument conceptually, but do not infer its weighted conclusion from a max-row theorem. The bound above pays precisely the original pair weights. Since \(S\le J\) by conditional independence of T given Y, the new sufficient criterion is at least as strong as the first simpler anchor test.


## Full anchor freedom for arbitrary laws on one or two repeated vertex variables

Assume T is independent of Y and jointly uniform. Suppose the eight coordinates of Y are, up to known fixed translations, copies of at most two random variables U,V; neither independence nor uniformity of U,V is required. Then the 145-weight target holds for *every* anchor.

For two nonempty groups, write r≥s≥1 for their sizes, r+s=8, and q=6/7. Aggregating identical entropies (fixed translations are immaterial) gives core weights 1,r,s,q binom(r,2),qrs,q binom(s,2) on the tests X, X+U, X+V, X+2U, X+U+V, X+2V. Build disjoint fractional pair weights totaling four units for each difference U and V. Put weight x on the pair (X+V,X+U+V), and y on (X+U,X+U+V), with x=0, y=r−4 unless s=2, when x=1/7 and y=2+1/7. Then y−x=r−4 in every case. Pair the remaining weight r−y of X+U with X+2U. This is possible because r−y≤4≤q binom(r,2). Pair the remaining weight s−x of X+V with X+2V and, if needed, a part of the unit weight on X. For s=1 this uses one unit of X, for s=2 it uses one, for s=3 it uses 3/7, and for s=4 it uses zero. The shared X+U+V capacity is also adequate: x+y is at most 3, while qrs≥6. Thus difference U gets weight (r−y)+x=4 and V gets (s−x)+y=4. All pairs have combined row weight 16, leaving 17 of the 33 core weights.

If a pair of tests differs by U, its entropy sum is at least \(H(U)+v_0\), since the pair determines U, and conditioning its first test on Y gives \(v_0=H(X\mid Y)\). Symmetrically for V, and each unused row has entropy at least v_0. Hence core entropy is at least \(4(H(U)+H(V))+25v_0\ge 4H(Y)+25v_0\). The uniform-T conditional estimate above gives satellite entropy at least \(4mL-4(v_0-v)\), so the claimed target follows, with nonnegative surplus at least \(21v_0+3v\). For one nonempty group all vertices are copies of U. Pair four units of X+U with X+2U (their capacities 8 and 24 suffice), yielding core at least \(4H(U)+29v_0\), which is more than enough. No assumption about the order of group elements is used: each pair difference is the relevant U or V even at characteristic two.


### An explicit nonlinear example for the single-satellite information test

Take \(G=\mathbb F_3\), independent vertices of law \((1/2,1/4,1/4)\), and independent uniform satellites also independent of the vertices. Enumerate the 28 satellite coordinates and let
\[
X=\sum_{e=1}^{26}T_e^2+T_{27}+T_{28}.
\]
Each individual satellite conveys no information about \(X\), because at least one of the other two linear uniform summands remains, so \(S=0\). Every satellite can change this anchor, and the first 26 occur nonlinearly. Here \(J=v_0=L=\log 3,\ v=0,\ 4H(Y)=48\log2\). The simpler \(29v_0+3v\) test fails since \(29\log3<48\log2\); so do the uniform-vertex and greedy deficit tests. The earlier factor-one affine mixture criterion cannot cover this example: to avoid merging the weighted empty and singleton projections, every constituent affine flat must vary each \(Y_i\), forcing each one-coordinate marginal to be uniform over this prime field, contrary to the given marginal. Likewise the former entropy-ratio condition fails. Thus the individual-information criterion covers a genuinely different regime, not the unrestricted K8 inequality.
