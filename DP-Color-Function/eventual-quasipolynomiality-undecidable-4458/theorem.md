# Undecidability of eventual quasipolynomiality of ordinary DP-color functions

**Theorem (independently internally audited).** There is no algorithm that, given a finite connected simple graph G, decides whether its ordinary minimum DP-color function is eventually quasipolynomial. This is separate from [eventual chromatic equality undecidability](../eventual-chromatic-equality-undecidable-4456/theorem.md) (undecidability of eventual chromatic equality) and uses a direct Turing reduction from Bridson–Wilton's undecidability of whether a finitely presented group has a nontrivial finite quotient (arXiv:1401.2273 Theorem A). In the negative outputs the ordinary generating sequence is also nonrational/natural-boundary/not D-finite by the earlier general corollary.

## 1. Input and effective graph for one generator

Input a finite presentation Γ=<x_1,...,x_r | R_1,...,R_t>. If no generators, finite quotient answer trivial. For each chosen generator a=x_i, set Λ=Γ×C_2, with central involution b and c=ab. We construct a graph G_a effectively, of clique fundamental group Λ.

Base cactus uses three separated sets of gadgets connected by neutral long bridges:
(A) one even 4cycle voltage c;
(B) a balanced star consisting of two odd 7cycles with voltages a,b sharing just one root;
(C) a two-profile cubic optimizer with odd L=9, d0=8, cutoff R=3d0=24, described in §3.
Include cycles longer than R+1 for every presentation generator of Λ, with generator voltages, to make base voltage map onto Λ. Other cycles carry their prescribed words in original generators. Thus a finite triangle-free connected cactus B.

Complete to exact clique π1=Λ by the long-collar locality construction (finite presentation suffices, as in [direct finite quotient forcing](../residually-finite-classification-4450/quotient-forcing.md)). Crucially **duplicate each relation disk sufficiently many times** as in [eventual chromatic equality undecidability](../eventual-chromatic-equality-undecidable-4456/theorem.md), with the same base relator and disjoint interiors, taking J>C times the number of base 4cycles. That flatness proof applies to this arbitrary cactus base: every nonnull simple cycle≤4 is a bare base 4cycle, by short-cycle projection geometry; longer cycles do not affect the rank2/3 forcing comparison. Consequently every large-q minimizing full cover is flat even if Λ not permutation-stable. This construction depends effectively only on finite presentation and gadgets; no word problem decisions. On exact actions low-rank normalized log coefficients through R match base's up to action-independent factors by the collar theorem. All coefficient/remainder bounds uniform over exact actions, because fixed graph, finitely many edge subsets and all normalized fixed counts in [0,1].

For any exact Λ-action write u_a=Fix(a)/q etc. Let t=1/q and A_j=((q−1)^j−(−1)^j)/q, so A_j~q^(j−1). A single voltage j-cycle has normalized action-dependent factor 1+(−1)^j u_g/A_j (standard cycle propagation). Bridge factors action-independent.

## 2. Enforce the two-profile face without removing any orbit

Suppose there exists a finite quotient of Γ in which a is nonidentity. Choose such quotient Q_a and let m=|Q_a|. Two pure Λ-actions exist:
- type A of size2: Γ acts trivially, b swaps labels. Then a fixes all, b,c none.
- type B of size m: Γ acts through regular action of Q_a, b identity. Then a,c fix none, b all.
Their disjoint unions give feasible actions along q multiples lcm(2,m), with label fraction r_A in type A approaching any target real in [0,1] at grid step lcm(2,m)/q.

All comparisons below along this progression, so a feasible face action is always available. In log normalized proper count, gadget (A) contributes exactly log(1+u_c/A_4). If u_c>0, its positive gap against any face action is ≥constant q^−4 for large q: u_c≥1/q, A_4~q³. Gadget (B) dependence starts at rank6; gadget (C) starts at rank8 (every nonnull base cycle in C length≥9); long generators beyond R. Uniform tail beyond R. Hence all sufficiently-large minimizing actions on progression must have u_c=0. This comparison requires no orbit-size bound or removal; the integer gap of at least one fixed label dominates all later ranks because of length separation.

Given u_c=0, the fixed-label sets of a,b are disjoint: any common fixed label fixed by their product c. Thus u_a+u_b≤1. Balanced-star gadget (B) conditional count at root label x is (A_7−δ_a(x))(A_7−δ_b(x)), where δ_g=indicator g fixes x. Its total normalized action factor is then 1−(u_a+u_b)/A_7 (joint term zero). If u_a+u_b<1, deficit ≥1/q, log gap against face action ≥constant q^−7, since A_7~q^6. Gadget (C) starts at rank8, so cannot compensate. Hence every minimizing action satisfies exactly
 u_c=0, u_a=r, u_b=1−r, Fix(a)∩Fix(b)=∅.
On this face gadgets (A),(B) action-independent. Note we need only marginal and joint profiles for a,b, not that actual action reduces to the two finite representatives. The feasible representatives suffice to approximate any r, while all other face actions have the same relevant low-rank coefficients by the next section.

## 3. Exact two-profile cubic optimizer, effective with arbitrary group actions

Use L=9,d0=8, A=A_L. A monochromatic star of m voltage-g odd L-cycles sharing one root has normalized action factor
 1+[(1−1/A)^m−1] u_g,
affine in r on face. Its first slope at rank d0 is −m for g=a, +m for g=b (since u_a=r,u_b=1−r). Cubic log coefficient at rank3d0 is one third of cube of that slope, because bracket affine, its first nonconstant term rank d0, and only cubic log power can contribute degree3 at that rank.
Take two separate unary a-cycles and one monochromatic star of two b-cycles, disjoint. Rank d0 slope −2+2=0; rank3d0 cubic coefficient (−1−1+8)/3=2>0. No other cubic term before that rank. Lower linear/quadratic terms can be canceled exactly as follows (same marked-star formula as earlier audited two-face selector; here finite type assumptions unnecessary).

A longer unary cycle of length k+1, k>d0, voltage a or b gives first variable linear slope ±1 at rank k, either sign. Its cubic starts 3k>3d0. For quadratic corrections use balanced L-star modules (one a and one b cycle sharing root). On face, exactly one mark fixed at each root so conditional count C0=A(A−1) constant. Mark a vertex on a selected cycle g one edge from root. The audited exact transfer-matrix formula gives its conditional count
 N_x=C0+D(δ_g(x)−u_g), D/C0~−q^(−d0),
and total count P0=q C0. To recall derivation: for the two paths from root to mark of lengths s=1,L−1, B=A_sA_(L−s) and H=(−1)^s A_(L−s)+(−1)^(L−s)A_s, qB+H=A. Other star cycle's root weight W_y=C0/[A−δ_g(y)] because exactly one of a,b fixed. W_{g x}=W_x; matrix product for two paths gives N_x=B Σ_y W_y+[H−δ_g(x)]W_x. Algebra yields D=−q B C0/[A(A−1)], hence asymptotic. This argument holds for any action, not only finite-group orbit faces.

Join two such marked modules by a neutral path of length d≥0 (d=0 identify marked vertices). Normalized action-dependent bracket after q-only factor is
 1+(-1)^d q² DD' Cov(δ_g,δ_g')/[P0²(q−1)^d].
For same mark covariance r(1−r); for opposite mark −r(1−r), since δ_aδ_b=0 and exhaust. Thus either quadratic sign at rank 2d0+d, exact rational leading slope. The entire bracket correction degree≤2 in r at every coefficient, and log powers beyond first start rank≥4d0, so no cubic through 3d0. Every balanced module individually has constant total count on face.

For each k=d0+1,...,3d0, scale current disjoint union by positive integers as needed to match rational coefficients, cancel quadratic term with pair helpers when k≥2d0, then linear with unary helpers. At final k set linear coefficient to negative cubic coefficient and cancel quadratic. Earlier coefficients untouched, cubic positive C scaled never annihilated. Thus first variable log coefficient exactly C(r³−r) at rank 3d0, all earlier constant rational. All gadgets finite and effective: coefficients are exact polynomial/rational-function expansions of known finite cycle formulas. This is same algebraic cancellation as 4415/4422/1116 and uses only a,b marginal and joint profiles, no other group words in the optimizer's relevant exact formulas.

## 4. Negative if a survives a finite quotient

By §2 all minima along q multiples lcm(2,m) lie on face. By §3 and collar locality, first variable log coefficient at rank24 has exact continuous objective C(r³−r) with uniform remainder O(q^−25). Feasible representative grid approaches r=1/√3, giving upper bound tending to −2C/(3√3), and all face actions have objective at least that continuous minimum. Thus optimized coefficient converges to this irrational value (plus rational action-independent term). Passing from log to normalized count preserves it, all earlier coefficients rational. An eventual quasipolynomial constituent on multiples of lcm(2,m, alleged period) has rational coefficients by interpolation of integer values, contradiction. Therefore G_a is non-eventually-quasipolynomial whenever a has nontrivial image in any finite quotient of Γ.

Nothing in this direction requires Γ or Λ to have a finite largest quotient; exact flatness for this constructed graph follows from redundant disks.

## 5. Affirmative case and undecidability

If Γ has no nontrivial finite quotient, every finite Λ=Γ×C2 action kills Γ, so factors through C2. All sufficiently-large minima of G_a are flat, hence exact C2-action minima. The audited cyclic prime-power positive profile criterion gives eventual quasipolynomiality: its proof needs only that exact minimizing actions come from this finite group and all such actions realizable, which holds via quotient Λ→C2. It does not require that π1 itself literally equal C2 when all finite actions factor through it.

Given any input finite presentation Γ, compute G_a for each listed generator. If Γ has no nontrivial finite quotient, all G_a eventually quasipolynomial. If Γ has a nontrivial finite quotient, at least one generator survives, hence its G_a not eventually quasipolynomial. A purported decision algorithm on finite connected simple graphs would resolve existence of nontrivial finite quotient by finitely many calls. This contradicts Bridson–Wilton's Theorem A (arXiv:1401.2273, Invent. Math. 202 (2015), 839–874). Thus full undecidability. This is a Turing reduction, not asserted many-one reduction. Distinguish from undecidability of eventual equality in [eventual chromatic equality undecidability](../eventual-chromatic-equality-undecidable-4456/theorem.md), and from eventual polynomiality recognition (not settled by this theorem).

Prior art: primary original DP eventual-polynomial question Halberg et al. arXiv:2012.12897; ordinary minimum not dual. Two independent internal cold audits passed the staged constraints, arbitrary-action marked-module algebra, collar locality for repeated finite actions, irrational coefficient and Turing reduction. The redundant-disc flatness lemma was independently audited in the preceding equality result. External review and priority remain outstanding.

**Affirmative branch without a profile theorem.** When Γ has no nontrivial finite quotient, all exact actions factor through C₂; a fixes every label, c=b. Write f=Fix(b), so f≡q mod 2. The even square term log(1+(f/q)/A₄) forces f=q mod 2 for large q, since increasing by at least two has a gap of order q⁻⁴ and the remaining action-dependent terms start rank six. Once f is fixed, all subgroup fixed counts in the inclusion-exclusion formula are either q or f. Thus the minimum is polynomial in q on each parity. This directly verifies the affirmative branch even without invoking the general profile criterion.
