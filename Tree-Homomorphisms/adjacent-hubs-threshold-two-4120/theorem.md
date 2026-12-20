# Adjacent-hub cancellation raises the even-path threshold lower bound to two

**Theorem.** Let N(m) be the least universal edge threshold for domination of the m-edge path by trees, for odd m. Then liminf N(m)/m≥2. More quantitatively, for each fixed K>16 and every sufficiently large odd m, there is a tree H with E(H)=2m−K√m+O(1) edges that does not dominate the m-edge path. This supplies a c m+O(1) counterexample for each fixed 1<c<2 as well. No linear upper bound or sharpness is claimed.

Primary prior: Behague–Crudele–Noel–Simbaqueba, [arXiv:2305.16542v2](https://arxiv.org/html/2305.16542v2), Lemma 2.12 provides the non-domination dual; their Theorem 1.8 employs a single near-star at equal order. Batch 4110 used a reflected one-hub certificate to give √2. The present mechanism instead uses the adjacent colors of two hubs to cancel alternating signed arm costs over an arbitrarily long endpoint block.

Take H to have two adjacent hubs and attach n vertex-disjoint length-two arms to each. Then E=4n+1. Design an end perturbation to the weights of the m-edge path, starting with baseline vertex weights 1 and edge weights 0. Let a≥2, take 2a affected vertex positions and edge indices 0,…,2a−1, and use units 1/D for D=8a−4. For 0≤j<a set
```
v_(2j)   = −8(a−j)+4,
v_(2j+1) = −2.
```
For 0≤i≤2a−2 set e_i=4(a−ceil(i/2)), and set e_(2a−1)=2. All increments outside these listed positions vanish. Here edge i joins i and i+1. Vertex weights and edge weights are nonnegative, since v_0=−D is the worst decrement and e_i≥0.

For a walk of l steps let B_l(i) be its smallest total increment in integer units, counting every traversed edge and every destination vertex with multiplicity but not the start vertex. Then B_0=0 and B_(l+1)(i)=min over target neighbors j of {e_ij+v_j+B_l(j)}. For all affected even i=2j, B_1(i)=4(a−j)−2 (left and right give the same value except no left choice at i=0). For odd i=2j+1, B_1(i)=−4(a−j−1): the left value is $4-4(a-j)$ and the right value is four higher except at the last odd position, where the left value is zero and the right value is two. At i≥2a, B_1=0, since the edge into the final affected odd vertex cancels its −2.

Apply the recurrence again: at 0 the only choice gives 2; at an affected positive even i the left gives −2 and the right gives 2; at every affected odd i both choices give 2, including its possible rightward exit from the block. At i=2a the left and right choices give zero, and beyond the block B_2=0. Thus B_2 is 2 at i=0 or any affected odd i, −2 at affected positive even i, and zero thereafter. In particular B_2(i)+B_2(i+1)≥0 on every target edge.

In any homomorphism, the hub images are adjacent. The sum of all arm increments is therefore nonnegative, since each hub has the same n arms and each arm contributes at least B_2 of its hub's color divided by D. The connecting edge has nonnegative increment; hub vertices together cost no worse than −2 in actual units. Pad each affected edge by 2/n in actual weights. A hub at an affected position sends every arm's first edge along an affected edge, thereby paying at least 2 if this is needed. If neither hub is in the block, both hub increments vanish. This proves that the one-end perturbation adds a nonnegative cost for every homomorphism.

The v list sums to −4a²−2a and the e list to 4a²+2; the unpadded saving per end is (2a−2)/D. Padding costs 4a/n per end. Reflect and add the same perturbation at the other end. Take m≥4a so the modified vertex and edge support sets are disjoint. Both perturbations are individually harmless for every homomorphism, and hence every homomorphism still costs at least E+1. The final total weight is
```
m + a/(2a−1) + 8a/n.
```
Scaling by E/(E+1) puts every homomorphism above the dual floor E, and the total weight is below m precisely if a/(2a−1)+8a/n < m/E.

For the quantitative claim let a=⌊√m/8⌋ and n=⌊(2m−K√m)/4⌋. Then m≥4a and E=2m−K√m+O(1), while the displayed left side is 1/2+4/√m+O(1/m) and m/E=1/2+K/(4√m)+O(1/m). K>16 gives strict feasibility for all sufficiently large m. For any fixed c<2 choose a large enough so that a/(2a−1)<1/c, then n=⌊cm/4⌋ and large m. Lemma 2.12 proves non-domination. No numerical optimization is required for the integer formulas or either bound.

Independent internal audit reconstructed the symbolic minima and both weight totals. [An optional exact replay](check.cjs) checks 81,378 local recurrence values and 40,491 adjacent pairs. The mathematical proof does not depend on finite replay. No claim is made that two is the sharp asymptotic constant.

[Quantitative sequel](tapered-padding.md): tapering the endpoint padding yields the stronger explicit lower bound of twice the path length minus four times its square root, up to a bounded term.
