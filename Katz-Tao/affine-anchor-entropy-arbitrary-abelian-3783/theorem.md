# K8 for arbitrary input laws and affine anchors with independent noise

Let G be a discrete abelian group, n=8, m=28, N=36, A=(Y,T) a G^N-valued random vector, X an arbitrary G-valued anchor, all of finite joint entropy. The 145-weight row system consists of R_i=X+λ_i(A), where the core λ consists of 0,Y_i,Y_i+Y_j of weights 1,1,6/7, and each edge e has four satellite forms T_e+∑_{j in F}Y_j, F⊂e, weight 1. For any fixed integer-linear L on G^N set Z=X−L(A) (an affine constant is harmless). Then
sum_i w_i H(R_i) ≥ 4H(A|Z)+H(Z|A)
=4H(A)+H(X|A)−4I(A;Z).
In particular the full fixed-weight target holds for X=L(A)+Z whenever Z is independent of A, with arbitrary A and arbitrary noise. No marginal, fiber uniformity, prime, or rank restriction on L. Does not establish nonaffine deterministic anchors or unrestricted K8.

Both sides are Shannon entropies; no uniformly distributed variables are assumed. The proof was independently reconstructed, including the dimension-two case, the vector matroid allocation, and the reduction to primary group components. No external peer review or formal verification.

## Rank/weight lemma over an arbitrary field

Consider the coefficient forms B_i=L+λ_i on F^36 for arbitrary scalar-linear L. One can reserve nonnegative weights δ_i≤w_i of total 1 so that the remaining weights satisfy
sum_{i:B_i|V≠0}(w_i−δ_i) ≥4 dim V
for every vector subspace V. Reserve globally vanishing row weights first, then fill to total 1 from the core. On the whole F^36 globally vanishing row weight is ≤1: all original rows distinct, so at most one B_i is zero. Their weights are ≤1.

### Core graph estimate

Given an d-dimensional subspace of the Y coordinates, let v_i be its eight coordinate forms, spanning dimension d. When the anchor on it is −t, with t in this span, the core rows vanish at t=0 (empty row), v_i=t, or v_i+v_j=t. For 1≤d≤7, the active weight is at least 4d+1; for d=8 the active weight is ≥32, with equality or near-equality explained by the at most one globally vanishing core row in that eight-dimensional calculation.

For 3≤d≤7 write e=8−d and select d independent coordinate forms. The dependent coordinates contribute ≤e vanishing singleton rows. Among independent coordinates at most one singleton or one pair can match a nonzero t; at t=0 none can. Each dependent coordinate can make at most one vanishing pair with an independent coordinate. There are ≤e(e−1)/2 dependent-dependent pairs. When t≠0 the total vanishing weight is ≤e+1+(6/7)(e(e+1)/2+1); for t=0 it is ≤1+e+(6/7)e(e+1)/2. Both are ≤4e for 1≤e≤5 (check e=1,…,5; for the larger bound these values are 26/7,45/7,10,101/7,138/7). Thus active weight ≥33−4e=4d+1.

For d=1,2 and t=0, if s is the number of nonzero coordinate forms, the s active singles and pairs between zero/nonzero give active weight ≥s+(6/7)s(8−s). For d≤s≤7 this is ≥4d+1 by concavity and the endpoints. At s=8 the singles suffice for d=1; for d=2 select two independent coordinates. Their pair and at least one of their pairs with any third coordinate are active, giving weight >9. For t≠0, write l for the number of v_i equal to t. The active empty/single rows and pairs among these l give ≥9−l+(6/7)binom(l,2). This is ≥5 for all l, and ≥9 except l=1,2,3. For d=2, l=2,3, choose a form independent of t; its pairs with the l copies of t are active. For l=1 there are at least two active pairs not counted in the lower bound: if at least two outside forms are nonzero, pair each with t; otherwise the unique nonzero outside form must be independent of t and pairs actively both with t and a zero outside form. This gives >9.

### Full graph rank

For V≤F^36 put d=dim pr_Y(V), W=ker(pr_Y|V), h=dim W. Then dim V=d+h.

If L|W=0, on V the core factors through the d-dimensional Y projection. Each satellite coordinate nonzero on W gives four active rows, so satellite active weight ≥4h. If 1≤d≤7 the core adds ≥4d+1. If d=8 and V is proper, then either more than h satellite coordinates are nonzero on W, yielding four extra, or exactly h are, with h<28. In the latter case choose an edge outside that support; its four rows factor through the full Y projection and are distinct there, so at least three are active in addition to the 4h. Core ≥32 suffices. If d=0, all core rows are zero on V and no slack is needed because reserved weights outside the core are globally zero.

If L|W≠0, all core 33 weight is active. Let W0=ker(L|W), and S its satellite support, with |S|≥h−1. Edges in S each give four active rows. If |S|≥h, or there is e outside S with (L+T_e)|W≠0, satellites give ≥4h. Otherwise |S|=h−1 and every outside edge has base L+T_e zero on W. If d≤7 then the core alone has weight ≥4d+5, enough for one slack beyond 4(d+h) after adding weight 4(h−1). If d=8, each of the 28−(h−1) outside edges has four distinct forms when factored through the full Y projection; at least three are active per edge. Overall active weight ≥33+4(h−1)+3(29−h)=4(d+h)+3(28−h). This has ≥3 slack whenever V is proper (d=8 implies h<28). On the whole V active weight automatically equals 145 minus globally zero weights; reserving δ makes its remaining active weight exactly 144. On all proper V except d=0,L|W=0 there is at least one unit slack and we removed at most one. In the exception all reserved weights are zero when restricted to V. Rank lemma proved.

## Row entropy by vector matroid bases

Put c_i=(w_i−δ_i)/4; total is 36. For a collection I, apply rank lemma to the annihilator V of the span of its rows, so ∑_{i∈I} c_i≤rank(span I). Therefore c is in the basis convex hull of the row matroid. For completeness order any costs in nonincreasing order. The greedy basis adds each row if independent and has selected prefix sizes equal to prefix ranks. Summation by parts compares its cost to c using the prefix inequalities and equal totals, even for signed costs. The greedy cost is at least cost of c for each linear cost, so separation proves the assertion (classical Edmonds greedy/base polytope, https://doi.org/10.1007/BF01584082).

Use field Q for torsion-free G or F_p for p-primary G. An integer matrix for a selected basis has nonzero determinant over the first field or determinant prime to p in the second. Its map on G^36 is injective by the adjugate identity. Thus for every basis the joint entropy of its rows B_i(A) equals H(A), and sum of row entropies is no smaller. Average bases to obtain ∑(w_i−δ_i)H(B_i(A))≥4H(A); also valid under conditioning. Since R_i=B_i(A)+Z, the remaining row weights pay ≥4H(A|Z) by conditioning on Z. Reserved weights total 1 and pay ≥H(Z|A) by conditioning on A. No independence assumption used for this intermediate inequality.

For finite-support joint laws on a general discrete abelian group, their supports generate a finitely generated group (constant affine shifts can first be absorbed into Z). Split the latter into a torsion-free component and finitely many primary components. Factor row entropy by component, conditioning instead on all previous A,Z components, which determine the previous row outputs. On each component apply the same result conditionally, with component-specific δ and bases, obtaining
∑_j 4H(A_j|A_<j,Z_≤j)+H(Z_j|A_≤j,Z_<j)
≥4H(A|Z)+H(Z|A)
by adding the full opposite vector to the conditions and using chain rule. For arbitrary finite-entropy countably supported joint laws, truncate to growing finite events E. Conditional joint and marginal entropies converge to their original values: for a finite-entropy variable U, the decomposition by E gives H(U)−H(E)≤P(E)H(U|E)+P(E^c)H(U|E^c)≤H(U), and the last summand tends to zero because it is bounded by the sum of −p(u)log p(u) times P(E^c|U=u) plus P(E^c)log(1/P(E^c)) (from the conditional probability formula and the conditional Bernoulli entropy bound). Thus conditional entropies converge by differences; the row left side bounds the truncated row side times P(E) by conditioning. This proves the claim on all discrete abelian groups.

Prior scope: [Pohoata–Zakharov, Generalized Arithmetic Kakeya](https://arxiv.org/abs/2411.13395) provides the broader nonlinear arithmetic Kakeya setting. The basis polytope and positive rank-to-entropy principle are classical, not claimed new. The graph-weight lemma and its use with a separately reserved noise unit are the additions over 3690 and 3774. In particular those established uniform marginals/fibers or conditional entropy ratios; this theorem allows arbitrary A, but restricts the anchor for zero loss, so no unrestricted claim. No external review or priority claim.
