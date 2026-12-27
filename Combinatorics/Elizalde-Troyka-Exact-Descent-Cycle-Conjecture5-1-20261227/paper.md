# Uniform asymptotic independence of exact descent set and being an n-cycle: a chain-polytope proof of Elizalde–Troyka Conjecture 5.1

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Exact problem, source and prior

Sergi Elizalde and Justin M. Troyka, *Exact and asymptotic enumeration of cyclic permutations according to descent set*, J. Combin. Theory Ser. A 165 (2019), arXiv:1710.05103v3, direct https://arxiv.org/pdf/1710.05103. Section 5.1 Conjecture 5.1 (PDF page index 15, printed p16) asks whether, uniformly in nonempty proper I⊂[n−1],
\[
 \lim_{n\to\infty}\max_{\varnothing\ne I\subsetneq[n-1]}
 \left|\frac{n\beta_n^{\rm cyc}(I)}{\beta_n(I)}-1\right|=0.
\]
Here β_n(I) counts permutations of [n] with *exact* descent set I (not contained in I), and β_n^cyc(I) counts n-cycles with exact descent set I. Source Theorem3.1(c) gives the exact signed Möbius sum (derived from Gessel–Reutenauer); Theorem5.7 proves periodic descent sets, later §5.2 special high-count/alternation cases and almost all sets. These results and source exact formula are prior. We prove the entire uniform conjecture, with explicit order O(n^−1/2) (not claiming optimal rate), by comparing *each* compressed descent count to full count through a general finite poset stretching inequality.

Classical prior used: Richard P. Stanley, *Two poset polytopes*, Discrete Comput. Geom. 1 (1986), 9–23, order and chain polytopes, transfer map and volume e(P)/m!; we reproduce needed proof here. Also ordinary Stirling inequalities. No novelty claimed for these or the convex fiber-volume principle independently. Exact current live repository query "1710.05103 descent cycle asymptotic independence" returned no files; conventional exact-title/Conj5.1, authors' publication and current specialist indexed Hexagon/LeftToSolve/AIProofWatch/Clopen/GitHub searches found only source/special cases and no exact matching solution. Priority remains provisional; repeat direct specialty/repo gate before any release. No Lean, external acceptance, or first-priority claim.

## 2. Main theorem

There exists an absolute constant C<∞ such that for every n≥3 and every nonempty proper I⊂[n−1],
\[
 \left|\frac{n\beta_n^{\rm cyc}(I)}{\beta_n(I)}-1\right|
 \le \frac C{\sqrt n}. \tag{1}
\]
In particular the precise Conjecture5.1 follows. Its equivalent statement is that the relative error of conditional n-cycle probability compared to its unconditional probability 1/n tends to zero uniformly over all nontrivial exact descent patterns.

The two monotone patterns are necessarily excluded: the single increasing permutation is identity, the single decreasing permutation is reversal, neither an n-cycle for n≥3. No claim about arbitrary cycle-type independence or finite exact equality.

## 3. General linear extension stretching inequality

Let P be any m-element finite poset, e(P) its number of linear extensions, and P[d] the lexicographic chain blow-up by positive integer d: replace every vertex v with chain (v,1)<...<(v,d), and if u<v in P require every copy of u before every copy of v. Incomparable vertices in P impose no cross-chain relations. Then
\[
 e(P[d])\ \ge\ \frac{(dm)!}{d^{dm}(m!)^d}\, e(P)^d.
\tag{2}
\]
This includes equality for d=1; for m=1 the bound is 1≥d!/d^d, strict when d>1. No assumption on cover graph. Here is the complete elementary polytope proof.

The order polytope O(P) consists of z∈[0,1]^m with z_u≤z_v whenever u<v. Its volume e(P)/m! follows by partitioning the full unit cube into the m! equal-volume strict coordinate-order regions (ties null), and precisely those coordinate orderings consistent with P lie in O(P). Similarly vol O(P[d])=e(P[d])/(dm)!.

Set z_v=x_{v,d}, the top coordinate of each chain in O(P[d]). Then z∈O(P), and for its first d−1 coordinates, the joint allowable interval is
\[
 \max_{u<v}z_u\ \le x_{v,1}\le\cdots\le x_{v,d-1}\le z_v,
\]
where maximum of empty set is zero. For fixed z these fibers over different vertices independently vary, since every cross-poset relation is ensured by the predecessor **top** and successor **bottom** inequality. Their volume per vertex is (z_v−max_{u<v}z_u)^{d−1}/(d−1)!, including d=1 convention.

Define y_v=z_v−max_{u<v}z_u. This is Stanley's transfer map to chain polytope
\[
 C(P)=\{y_v\ge0:\ \sum_{v\in C}y_v\le1
                 \text{ for every totally ordered subset } C\subseteq P\}.
\]
For completeness, its inverse is recursive z_v=y_v+max_{u<v}z_u in any topological ordering of vertices, equivalently maximum weight sum of chain ending at v. Thus z∈O(P) iff y∈C(P), including boundaries. The finite piecewise-linear transfer has Jacobian determinant 1 on every full-dimensional linear region: in topological ordering each y_v is z_v minus one earlier coordinate or zero, triangular with unit diagonal. Boundaries of possible maximizer ties are finite unions of hyperplanes and null unless formulas coincide, in which case choose one. Hence it preserves Lebesgue volume. In particular vol C(P)=e(P)/m!, and integration of the fiber gives the exact formula
\[
 \frac{e(P[d])}{(dm)!}
 =\frac1{((d-1)!)^m}
    \int_{C(P)}\prod_{v\in P} y_v^{d-1}\,dy. \tag{3}
\]

Now use only convexity of C=C(P) and nonnegative coordinates. For d independent integration variables y^(1),...,y^(d) in C, sum z=Σ_{i=1}^d y^(i) lies in dC. Coordinate transformation from the d vectors to z and first d−1 vectors has absolute Jacobian determinant 1. For given z, relaxing constraints that each y^(i) lies in C to mere nonnegative coordinates gives fiber volume ∏_v z_v^{d−1}/(d−1)!: independently at each coordinate v, first d−1 nonnegative numbers sum to at most z_v, last coordinate determined. Therefore Fubini and dilation yield
\[
 \operatorname{vol}(C)^d
 \le \int_{dC}\prod_v\frac{z_v^{d-1}}{(d-1)!}\,dz
 = d^{dm}\int_C\prod_v\frac{y_v^{d-1}}{(d-1)!}\,dy.
\]
In the scaling last exponent m from volume and m(d−1) from product sum to dm. Substitute (3) and vol(C)=e(P)/m!, obtaining (2). This proof does not incorrectly identify P[d] with a Cartesian product or assert an injection of d independent extensions; the factor in (2) is crucial. It allows concentration losses yet suffices for the source conjecture.

We will also use the following simpler estimate if P is non-chain:
\[
 e(P[d])\ge {2d\choose d}. \tag{4}
\]
Indeed choose any coarse linear extension. Some consecutive pair of entries is incomparable in P; otherwise every adjacent pair in that total order would be comparable in increasing direction and transitivity would make P a chain. Replace each coarse vertex by its d consecutive copies in that extension, except interleave the two adjacent incomparable chains arbitrarily preserving their internal orders. All preceding blocks remain before both, and all subsequent blocks after both, so any comparability involving them remains satisfied. Exactly binom(2d,d) different interleavings result.

## 4. Comparison of compressed exact descent patterns

For J⊆[m−1], define oriented path poset P(J) on vertex positions 1,...,m with inequalities v_i<v_{i+1} if i∉J and v_i>v_{i+1} if i∈J, transitive closure. Every assignment of distinct values 1,...,m respecting these inequalities is a permutation with exact descent set J. Equivalently assign increasing ranks to a linear extension. Thus e(P(J))=β_m(J). The only chain cases are J=∅ or J=[m−1] (also m=1). Any nontrivial pattern has a turn at some vertex t with 2≤t≤m−1: the two incident path edges both orient into that vertex or both out.

For a turn, after deleting t, positions 1,...,t−1 and t+1,...,m are incomparable across the partition **in the induced subposet**: to be comparable would require a directed path in the original cover graph between them, and its unique path goes through the turn whose edges do not allow traversal across. Both parts nonempty. Thus e(P(J)−t) equals product of extensions of the two induced subposets times binom(m−1,t−1)≥m−1. Every linear extension of the induced subposet extends to a full extension of P(J): insert t after all predecessors and before all successors, possible because predecessors must precede successors even in induced subposet. Restriction is surjective, so
\[
 \beta_m(J)\ge m-1\quad(\varnothing\ne J\subsetneq[m-1]).
 \tag{5}
\]
This also proves lower β_n(I)≥n−1 for original nontrivial I.

Fix n, I⊂[n−1], d|n and m=n/d. Source notation I/d={i∈[m−1]:di∈I}. Partition n original positions into m consecutive blocks of length d. Each block has prescribed internal exact descent set given by restrictions of I to its internal positions. Choose once and for all a linear extension of its internal path poset (does not depend on chosen global extension). This assigns the d symbolic copies in block v to its d physical positions so that internal linear-extension rank increases exactly according to required internal inequalities.

Take any linear extension of P(I/d)[d]. Assign values 1,...,n to symbols by order of that extension, then transport copies to physical positions by these fixed internal bijections. Within each block values increasing along copy index enforce original internal ascents/descents. Across block boundary between original positions di and di+1, if di∈I then coarse relation block i>block i+1, so *all* ranks in ith block exceed all ranks in latter; physical boundary inequalities therefore descending as required. If di∉I coarse relation reversed, all lower and boundary ascending. There are no further adjacent inequalities. Thus exact descent set I, and from the resulting permutation we recover all symbolic ranks by inverse fixed block maps, hence original extension. This proves an injection, for every internal pattern,
\[
 \beta_n(I)\ \ge\ e(P(I/d)[d]).
 \tag{6}
\]
Combined with (2),(4),(5), for non-chain J=I/d and m≥3,
\[
 \frac{\beta_m(J)}{\beta_n(I)}\le
 \min\left\{
   \frac{d^{dm}(m!)^d}{(dm)!\,(m-1)^{d-1}},\
   \frac{m!}{\binom{2d}{d}}
 \right\}. \tag{7}
\]
For chain J the numerator is exactly 1, so if original I nontrivial the ratio≤1/(n−1), independent of d.

## 5. Möbius error summation, uniform rate

Original Elizalde–Troyka Theorem3.1(c), p.7 and Lemma5.3 proof p.17,
\[
 n\beta_n^{\rm cyc}(I)
 =\sum_{d\mid n}\mu(d)(-1)^{|I|-|I/d|}\beta_{n/d}(I/d).
\]
The term d=1 is β_n(I). Triangle inequality and |μ(d)|≤1 give exactly
\[
 \left|\frac{n\beta_n^{\rm cyc}(I)}{\beta_n(I)}-1\right|
 \le\sum_{\substack{d\mid n\\d\ge2}}\frac{\beta_m(I/d)}{\beta_n(I)},
 \quad m=n/d. \tag{8}
\]
We bound all terms uniformly, no cancellation assumptions.

All chain-compressed cases combined contribute at most τ(n)/(n−1)≤2√n/(n−1)=O(n^−1/2), since number of divisors paired below/above sqrt n is at most 2 sqrt n. This also includes m=1,2 automatically.

For non-chain compressed patterns, Stirling bounds (for positive integer k, sqrt(2πk)(k/e)^k≤k!≤sqrt(2πk)(k/e)^k exp(1/(12k))) give
\[
 \frac{d^{dm}(m!)^d}{(dm)!\,(m-1)^{d-1}}
 \le d^{-1/2}\exp(d/(12m))
     \left(\frac{\sqrt{2\pi m}}{m-1}\right)^{d-1}
 \le (6/\sqrt m)^{d-1}. \tag{9}
\]
Here d≥2 ⇒ d/(d−1)≤2; m≥3 ⇒ m/(m−1)≤3/2, so e^{1/(6m)} sqrt(2π) m/(m−1)<6, justifying the absolute constant (even m=2 would suffice). Partition non-chain d's:

- d=2 if dividing n: m=n/2, bound ≤6 sqrt(2/n).

- 3≤d≤√n: m≥√n, bound≤(6 n^−1/4)^{d−1}. Sum over all integers d≥3 is ≤(6 n^−1/4)^2/(1−6 n^−1/4)=O(n^−1/2) for sufficiently large n. Bounding by all integers removes divisor-count concerns.

- d>√n, m≥144: bound≤(1/2)^{d−1}, sum over all d>√n exponentially small.

- d>√n, 3≤m<144: from second term of (7), β_m/β_n≤144! (2d+1) 4^−d, since central binomial coefficient is largest among 2d+1 coefficients summing to 4^d. Sum over all d>√n is exponentially small, uniform over this finite m range. No dependence on I.

Thus (8) is O(n^−1/2) uniformly. Enlarge C for finitely many smaller n, proving (1). Nothing about the optimum asymptotic rate is required by the source; our rate is sufficient and explicit order. For prime n the sole correction d=n gives much smaller O(1/n) by (5), but no separate statement count.

## 6. Verification scope

Check source literal quantifiers and Möbius sign term, all d divisors including m=1, exact rather than subset descents; coarse P[d] is lex chain blow-up rather than refinement forcing only boundary pair; internal arbitrary pattern handled by predetermined copy-to-position assignment; transfer volume and conditional fiber dimensions, convex sum map dilation d^{dm}; non-chain β_m≥m−1 via removing direction turn in *induced* poset; independent pair interleaving bound for small fixed m; Stirling coefficient and divisor split. The proof is fully analytic/combinatorial with no finite computational evidence used as substitute. The source’s own exact formula, prior special cases and Stanley's classical transfer theorem explicitly credited. No external acceptance or priority claim until independent audit. 
