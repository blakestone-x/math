# Exact panel-multiset preservation in signed tree domination and PSD reflection-cone necessary condition

Dec22, 12:04 checkpoint. Applies to all trees whose branching degrees are odd (no even degree≥4), exploiting their exact quadratic local dual. Substantially strengthens normalized degree preservation to full unrooted component types after cutting every degree-2 join. Primary BCNS arXiv:2305.16542v2 signed relation §8; novelty provisional.

## Panel decomposition

For any finite connected tree T with only odd branching degrees, split each degree-2 vertex into two separate leaf endpoints (one for each incident original edge), preserving every edge. The resulting forest consists of full odd-branching trees with no degree-2 vertices, including possibly single edges. Call these unrooted trees panels and let ρ_T(P) be multiplicity of panel isomorphism type P. Panel count is n2(T)+1, and Σ_P e(P)ρ_T(P)=e(T). This is canonical and independent of rooting; splitting consecutive degree2 vertices yields intermediate single-edge panels. Panel-type variables y_P below are formal real or positive quantities, not a single host's densities.

## Theorem 1. Exact normalized panel distribution preservation, unrestricted signed order

If H has only odd branching degrees and signed-dominates arbitrary connected tree J of positive edge count, then J has only odd branching degrees (previous normalized degree rigidity) and
ρ_H/e(H)=ρ_J/e(J)
coordinatewise over all panel isomorphism types. Thus every panel type appears in both with the same edge-normalized multiplicity. In particular if J has no degree-2 vertices at all, then every panel of H is isomorphic to J, so H is formed by joining copies of J via identification of chosen leaves to create degree2 vertices. This is necessary, not sufficient for comparison.

### Proof

By previous odd-branching SDP theorem, root source and target at leaves. Define x_i edge-output variables from distinct proper descendant rooted input types H_i, p_i child input monomials, q_ij skew exchanges. Let E=e(H),m=e(J),a=E/m≥1, positive-source gate or identity as usual. The exact +1 tangent certificate yields globally nonnegative polynomial
P=x_A−a x_B+a−1−lambda·q,
where x_A,x_B are the unique branch outputs of source/target leaf roots (H and J with root leaf deleted). Every p_i degree 0,1, or positive even because original proper descendant vertices degree1,2,or odd branching. Therefore every q term degree1,2 or odd≥3. Global nonnegative P must have every higher odd coefficient zero (highest odd degree would contradict opposite-ray sign), so P ordinary degree≤2.

Each monomial in x represents a rooted tree obtained by adjoining a new root to its multiset of rooted branch types; forgetting root gives a free-tree isomorphism class. Constant represents trivial vertex and assign evaluation1. Each q has two monomials representing same free-tree class (edge join of its two input types, rooted at opposing endpoints), so contributes zero class-sum. Define formal linear evaluation Φ_y on these monomials sending any nonconstant rooted monomial's free class T to y^ρ_T=product of y_P over panels, with Φ_y(1)=1. All involved monomial free classes (including q edge joins) have only odd branching degrees, because they arise by adding one parent edge to each input root (children counts even≥2 or1 or0), or are H,J. For P only degree≤2, there is simple direct substitution: set
x_i = y^ρ_(H_i^+),
where H_i^+ is rooted type H_i with a new parent leaf. A linear monomial indeed represents H_i^+; a quadratic x_i x_j represents the tree gluing these two leaf-rooted trees at their new leaves (creating degree2 vertex). Splitting this new vertex restores the two original panel forests, so its panel vector sums those of H_i^+ and H_j^+. Hence for quadratic P this substitution equals Φ_y(P) exactly, including squares and constants.

By universal pointwise nonnegativity and class conservation,
0≤P(x(y))=Φ_y(P)=y^ρ_H−a y^ρ_J+a−1
for every positive y. If ρ_J is not proportional to ρ_H, choose real log-direction s with ρ_H·s=0 and ρ_J·s>0 (linear independence), set y_P=t^(s_P), t→infinity. Source monomial stays1, target diverges; contradiction. If proportional, the equality Σ e(P)ρ_T(P)=e(T) forces proportionality factor m/E. This proves exact normalized panel preservation. No relation to graphon panel-independence conjectures assumed.

Consequences: all signed comparisons in this degree class lie within a single normalized panel distribution fiber. In particular panel counts generate an integer divisor obstruction potentially far stronger than branch-degree counts. For any target no-unary full panel J, source decomposes into exactly E/m copies of that same full tree. This is a new necessary structural decomposition, not automatic sufficiency of arbitrary gluing.

## Theorem 2. Necessary PSD panel reflection-cone order

In PSD signed comparison under the same source degree class, exact normalized panel equality need not be forced by the argument because edge-pairing correction trace remains. But the following finite explicit cone condition is necessary.

Use same rooted input list for H,J (leaf roots). For each output tree O_i=H_i^+ (new parent leaf), its panel decomposition contains a unique distinguished panel P_i containing that parent leaf. Regard P_i as rooted at that leaf and delete it to obtain rooted half L_i (root the leaf's former neighbor; if P_i is single edge, L_i single vertex). Let δ_i=ρ_(O_i)−e_{P_i} be nonnegative vector of other panel counts (e_P here denotes unit coordinate vector indexed by panel type, not edge count). For each pair i,j define full no-unary tree Q_ij formed by joining roots of L_i,L_j by one edge, retaining their remaining structures. Let R be distinct rooted half types among L_i. Enlarge the panel coordinate list to include all Q_ij and all source/target/output panels. For every unordered distinct pair L_i,L_j define reflection vector
v_ij = e_(Q_ii)+e_(Q_jj)−2 e_(Q_ij).
Duplicate half types can be merged when forming these vectors. Then PSD domination implies
ρ_H/E − ρ_J/m ∈ cone{v_ij: distinct L_i,L_j}.
This is a finite linear feasibility condition, necessary only. It describes allowed normalized panel shifts as conic combinations of replacing two equal mixed half-join panels by their two symmetric reflected variants.

### Proof

Use exact PSD tangent dual P=x_A−a x_B+a−1−lambda·q−tr(M Bmat), M PSD, and as before cancel all odd high-degree terms so P quadratic globally nonnegative. Apply same monomial class evaluation Φ_y and substitution x_i=y^ρ_(O_i). For trace term Φ_y(Bmat_ij)=y^ρ_(K_ij), where K_ij is free tree joining roots of input H_i,H_j with one edge (not the quadratic root gluing). Its panel forest consists of all other panels from O_i,O_j and one merged distinguished panel Q_ij: deleting the new parent leaves from O_i,O_j and joining their former neighbors restores original endpoint degrees after adding edge. All degree2 split points inside either output tree remain unchanged except the removed leaf endpoints; hence the panel containing the new edge is exactly edge join of the leaf-deleted distinguished panels. This works also when distinguished panel is single edge. Thus
Φ_y(Bmat_ij)= y^δ_i y^δ_j y_(Q_ij).
This is diagonal congruence by positive factors y^δ_i of matrix Y with entries y_(Q_ij). Repeated identical half types give repeated rows/cols of Y, so PSD of the matrix indexed by distinct half types suffices. For every positive y with Y PSD, Φ_y(trace M Bmat) = trace of product PSD matrices ≥0. As q class totals zero,
y^ρ_H−a y^ρ_J+a−1 ≥ P(x(y)) ≥0. (1)

Consider real exponent vector s on the finite panel list satisfying v_ij·s≥0 for all distinct pairs, i.e.
2 s_(Q_ij) ≤ s_(Q_ii)+s_(Q_jj).
These are logarithmic reflection inequalities. If strict for all distinct types, take y_P=t^(s_P), t large positive. Normalize Y by diagonal square roots of its positive diagonal. Every offdiagonal tends to0 because exponent s_(Qij)−(s_(Qii)+s_(Qjj))/2 negative, while diagonal1. Finitely many half types, so normalized Y strictly diagonally dominant and SPD for sufficiently large t.

A simultaneous strict s exists explicitly: put s0_P=|V(P)|² for panels that are symmetric across their centroid edge with identical rooted halves, and |V(P)|²−1/2 for all others. Every Q_ii is symmetric centroid-edge tree (join equal half copies). If rooted L_i,L_j have distinct sizes u,v, then
[s0(Q_ii)+s0(Q_jj)]/2−s0(Q_ij) ≥ 2(u²+v²)−(u+v)²=(u−v)²>0.
If equal sizes but nonisomorphic, Q_ij has unique balanced centroid edge with distinct rooted halves, not symmetric, so strict gap=1/2. Thus all inequalities strict. Edge-count vector e=(e(P)) satisfies all reflection inequalities with equality: e(Qij)=(e(Qii)+e(Qjj))/2, since edge join count additive in half vertex orders minus1.

Set d=ρ_H−aρ_J. Suppose some weakly feasible exponent s has d·s<0. Mix in sufficiently small positive amount of s0 to make all reflection inequalities strict preserving negativity. Then add arbitrary sufficiently large positive multiple of edge-count vector e to s: reflection strictness unaffected, d·e=E−a m=0, and now ρ_J·s>0. For y=t^s as t→infinity we have Y PSD and equation (1); but target exponent ρ_J·s positive and aρ_J·s>ρ_H·s. To obtain direct contradiction we need source growth exponent vs target exponent, NOT source normalized: d·s<0 means ρ_H·s<a ρ_J·s; tangent compares raw monomials, so use a final adjustment by edge-count vector to set ρ_J·s to a small POSITIVE value ε while retaining d·s<0. This is possible by adding arbitrary real multiple of e, with no effect on feasible reflection or d·s. Then ρ_H·s=a ε+d·s<0 for ε sufficiently small, whereas target exponent ε>0. Consequently source monomial tends to0, target to infinity, contradiction. Thus every weakly feasible s has d·s≥0. By finite-dimensional Farkas cone duality, d lies in nonnegative conic hull of v_ij. Dividing by E gives asserted normalized panel difference. QED.

If all half types same (no distinct reflection vectors), condition simply forces exact panel equality (the cone zero), by the same argument with Y positive rank1 automatically.

## Scope and useful consequences

This is structural invariance/necessary order independent of solving the SDP numerically. For signed order, the panel multiset normalized by edge count is an exact conserved quantity, stronger than normalized odd-degree signature; for PSD order changes are constrained to finite cone generated by balanced half reflections. Neither theorem claims arbitrary panel-gluing is sufficient. For paths all panels single edge, consistency with known path comparison. For no-unary source, prior gcd degree rigidity already implies minimality; theorem provides alternate signed decomposition explanation. For one-unary source, signed panel theorem forces any no-unary target J to equal the common panel in symmetric case; PSD cone may allow other shifts but previous full class-sum proof excludes them.

Independent cold reconstruction passed both signed and PSD arguments, including the panel merge rule, strict separating exponents, and edge-count shift. External review outstanding.
