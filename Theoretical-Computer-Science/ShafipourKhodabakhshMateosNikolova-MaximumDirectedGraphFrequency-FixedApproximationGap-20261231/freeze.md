# A fixed approximation gap for maximum directed graph frequency

This is a companion to the exact strong NP-completeness theorem for the maximum directed graph frequency of Shafipour–Khodabakhsh–Mateos–Nikolova (arXiv:1804.03000v2, equations (2),(6), journal IEEE TSP 67(4),946–960 (2019), Conclusions). The source expressly asks about approximability after the exact complexity question and gives a 1/2 approximation in Proposition 3. The companion proves hardness of a fixed approximation factor, hence rules out even a PTAS unless P=NP. It does not determine the optimal constant approximation factor.

## 1. Statement and gap-SAT input

For a directed graph with nonnegative rational adjacency weights A, define D_A(x)=Σ_(i,j) A_ij[x_i−x_j]_+² and f(A)=max_{||x||₂=1} D_A(x). There is a polynomial reduction from perfect-completeness gap 3SAT to graphs satisfying the promise

    YES: f(A)=1002;
    NO:  f(A)<1002−10^(−9).

Thus no polynomial-time algorithm can always return a feasible value at least (1−1/(2×10⁹×1002)) f(A), unless P=NP. In particular there is no PTAS. All adjacency weights are nonnegative rationals bounded by an absolute constant; their encodings have polynomial bit length. The antisymmetric part consists of vertex-disjoint unit oriented triangles. The graphs need not be complete and no bounded unweighted degree is asserted.

We use Håstad's classical perfect-completeness gap theorem, "Some optimal inapproximability results," JACM 48(4),798–859 (2001), DOI10.1145/502090.502098, Theorem 6.5, actual journal p834, https://www.cs.umd.edu/~gasarch/BLOGPAPERS/max3satl.pdf . Taking its epsilon=1/16 shows that it is NP-hard to distinguish satisfiable 3-CNF formulas with exactly three literals per clause from formulas in which every assignment violates at least 1/16 of the clauses. No bounded-occurrence promise is needed. The reduction below uses occurrence replication and dense normalized consistency penalties to maintain a constant weighted matrix norm.

## 2. Homogeneous Boolean system with constant operator norm

Let the input have r≥1 clauses. Put M=5r. Introduce one independent slot for each of the three literal occurrences of each clause and two extra Boolean slack slots per clause. All slots have disjoint identities, even if the same variable occurs many times. Introduce two triples of real coordinates per slot i∈[M]: a Boolean triple z_i and an anchor triple a_i. Let u contain all these 6M coordinates. On any triple b=(b_1,b_2,b_3) define

    S(b)=b_1+b_2+b_3,
    ℓ(b)=b_1−b_3,
    R(b)=b_1−S(b)/3.

The three ray set from the main theorem is

    C = {s(1,−1,0), s(0,1,−1), s(−1,0,1): s≥0}.

The following nonnegative quadratic form is u^T Q u.

1. For all slots, add (3a_i3−S(a_i))² and (ℓ(z_i)−ℓ(a_i))².
2. Add global anchor synchronization (1/M) Σ_(i<j)(ℓ(a_i)−ℓ(a_j))².
3. For each original variable with occurrence set G of size d≥1, add (1/d) Σ_(i<j in G) (3R(z_i)−3R(z_j))². The slack slots do not participate in this consistency term.
4. In each clause with literal slots i_1,i_2,i_3 and its slack slots s_1,s_2, set V_i=R(z_i) for a positive occurrence and V_i=ℓ(a_i)−R(z_i) for a negative occurrence. Add the square of three times the linear row

    L_clause = V_i1+V_i2+V_i3 − ℓ(a_i1) − R(z_s1)−R(z_s2).

Every row is a linear form with rational nonnegative squared coefficient weight. Hence Q is symmetric positive semidefinite. The number of terms is O(M²). Coefficients of the multiplied rows 3R, 3L_clause and all other rows are integral; denominators in the weights are just 1/M or 1/d. All entries of Q have polynomial bit length, and Q annihilates the all-ones vector (each row is a sum of differences or centered coordinate combinations).

Crucially, the maximum absolute row sum of Q is at most 200, independent of the formula size and occurrences. For a term w b b^T, its contribution to the absolute sum of row j is bounded by w |b_j| ||b||₁. For each coordinate the first anchor constraint contributes at most 2×4=8, the local ℓ equality at most 1×4=4, and the normalized anchor synchronization at most ((M−1)/M)×4≤4. The clause row 3L_clause involves five centered-coordinate forms of ℓ₁ norm 4 and at most four anchor forms of norm 6 (some terms cancel when the first literal is negative). Thus its norm is ≤44, and any coordinate coefficient has magnitude ≤3, since the first anchor coefficient either cancels or has magnitude 3. Each coordinate participates in at most one clause row, so this contributes at most 132. Finally each consistency row has norm 8, coefficient magnitude ≤2, and a coordinate belongs to at most d−1 such rows, with weight 1/d. This contributes at most 16. The sum 164 is below 200. In particular ||Q||op≤200 and Q_jj+Σ_(k≠j)|Q_jk|≤200.

Completeness: If the formula is satisfiable, take every anchor a_i=(1,−1,0) and each literal-occurrence Boolean slot equal to (1,−1,0) for a true underlying variable or (0,1,−1) for a false one. All these triples lie in C and have ℓ=1. Then R(z_i) is the underlying truth value 0 or 1, and V_i is the literal truth value. Each clause has one, two or three true literals; choose its two slack bits summing to that count minus one. Represent slack bits by the same two rays. Every quadratic term vanishes, giving a nonzero u with all blocks in C and Q u=0. Homogeneous rescaling is allowed.

## 3. Realizing a uniformly bounded penalty as directed variation

Simply using a symmetric complete graph baseline of magnitude proportional to the number of coordinates would lose a constant-factor approximation gap. Instead double each of the 6M coordinates j into a pair of graph vertices j+ and j− (12M total). For any x on graph vertices define orthogonal change of coordinates

    u_j=(x_j+−x_j−)/sqrt(2),
    v_j=(x_j++x_j−)/sqrt(2).

Thus x_j+=(v_j+u_j)/sqrt(2) and x_j−=(v_j−u_j)/sqrt(2), with ||x||²=||u||²+||v||².

Set K=1000, d_j=Σ_(k≠j)|Q_jk|. Construct a symmetric weighted graph by replacing each following unordered edge by two opposite directed arcs of equal weight (omit zero-weight edges).

- For j<k with Q_jk>0 insert the two edges (j+,k+) and (j−,k−), each weight Q_jk.
- For j<k with Q_jk<0 insert the two crossed edges (j+,k−) and (j−,k+), each weight −Q_jk.
- Insert internal edge (j+,j−) of weight (K−Q_jj−d_j)/2, strictly positive because Q_jj+d_j≤200.

For the first or crossed edge pair the contribution to the objective equals

    |Q_jk| [(v_j−v_k)²+(u_j−sign(Q_jk)u_k)²].

The internal edge contributes (K−Q_jj−d_j)u_j². Hence the whole symmetric contribution is exactly

    K||u||²−u^T Q u + v^T L_abs v,

where L_abs is the ordinary Laplacian on coordinate labels j with weights |Q_jk|. Its quadratic form satisfies v^T L_abs v≤2Σ_j d_j v_j²≤400||v||² by (a−b)²≤2a²+2b². All graph edges have nonnegative weights bounded by 500 (Q_jj≥0), before the unit-arc additions below. This realization has an absolute, size-independent baseline K, a penalty on the antisymmetric subspace, and a uniform spectral loss on its symmetric complement.

For every triple (anchor or Boolean) insert its clockwise unit directed triangle among the + graph vertices, and its reversed (counterclockwise) unit triangle among the − graph vertices. If an arc already exists, just add one to its weight. The extra triangle contributions are H(x^+_block)+H(−x^-_block) where H is the directed-triangle objective. The main theorem's elementary inequality H(b)≤2||b||², with equality iff b∈C, gives

    D_A(x) ≤ K||u||²−u^T Q u+400||v||²+2||x||²
           ≤ (K+2)||x||².

Moreover at v=0 the triangle contributions are H(u_block)/2+H(u_block)/2=H(u_block), by positive homogeneity and the reversal. The nonzero vector from completeness, with v=0, normalized, attains K+2 exactly. The construction uses polynomially many rational weights of polynomial encoding length and bounded magnitude ≤501. The asymmetric differences are only the disjoint + and − directed triangles.

## 4. Quantitative soundness

Assume a unit vector x has deficit δ=(K+2)−D_A(x)≤10^(−9). The exact decomposition yields

    δ = [K||v||²−v^T L_abs v] + u^T Q u
        + Σ_blocks[(2||x^+||²−H(x^+))+(2||x^-||²−H(−x^-))].

Every term is nonnegative, the bracket at least 600||v||². Thus ||v||≤sqrt(δ/600), u^T Q u≤δ, and the sum of the plus-block triangle deficits is ≤δ.

The local quantitative result of the main theorem (proved there by a one-edge projection or the two-positive-edge case) is dist(b,C)²≤2(2||b||²−H(b)). Choose y' by projecting every x^+ block onto C and put y=sqrt(2)y'. Then all y-blocks lie in C and

    ||y−u|| ≤ sqrt(2)||y'−x^+||+||v||
             ≤ 2sqrt(δ)+sqrt(δ/600) ≤ 3sqrt(δ).

Since ||u||=sqrt(1−||v||²) and δ≤10^(−9), this gives ||y||≥1−4sqrt(δ). By Q positive semidefinite, its square root operator and ||Q||op≤200,

    sqrt(y^T Q y) ≤ sqrt(u^T Q u)+sqrt(200)||y−u||
                 ≤ (1+3sqrt(200))sqrt(δ) ≤ 50sqrt(δ).

Write E=y^T Q y. Then E≤2500δ≤2.5×10^(−6). We now perform an explicit rounding showing a Boolean assignment violating fewer than r/16 clauses. All subsequent coordinates refer to y.

Let α_i=ℓ(a_i), β_i=ℓ(z_i), t=(Σ_i α_i)/M. The synchronized pair sum is exactly Σ_i (α_i−t)². The local ℓ term bounds Σ_i (β_i−α_i)². Both sums ≤E, so

    Σ_i(α_i−t)²≤E,     Σ_i(β_i−t)²≤4E.

For a triple in C with amplitude s≥0, ||b||²=2s² and |ℓ(b)| equals s or 2s, hence ||b||²≤2ℓ(b)². Consequently

    ||y||² ≤ 2Σ_i(α_i²+β_i²)
            ≤ 2(Mt²+E+2Mt²+8E) = 6Mt²+18E.

Together with ||y||≥1−4sqrt(δ), E≤2500δ and δ≤10^(−9), this implies Mt²≥1/10. Also t must be positive: on an anchor triple with negative α_i, the third ray has α_i=−2s and a_i3=s. Since S(a_i)=0, the anchor penalty gives Σ_(α_i<0) α_i²≤(4/9)E. If t≤0, Cauchy–Schwarz on the negative coordinates gives Mt²≤Σ_(α_i<0) α_i²≤(4/9)E, impossible. Thus t>0 and 1/t²≤10M.

For each Boolean slot define b_i=1 when its triple lies on the nonzero first ray and b_i=0 otherwise (choose zero for a zero triple). Let r_i=R(z_i)=z_i1 since all triple sums vanish. Then |r_i−b_i t|≤|β_i−t|. Indeed on first ray r_i=β_i=s, on second r_i=0, and on third r_i=−s, β_i=−2s, so s≤|β_i−t|. At the origin this inequality is immediate. Therefore

    Σ_i (r_i−b_i t)²≤4E.

For each original variable occurrence set G, use bars for averages across G. Its normalized consistency sum equals 9 Σ_(i∈G)(r_i−r̄_G)². Over all variable sets, those variances sum to ≤E/9. Mean-removal is an orthogonal projection (hence a contraction), so

    Σ_G Σ_(i∈G) t²(b_i−b̄_G)²
      ≤ 2Σ_i(r_i−b_i t)²+2Σ_G Σ_(i∈G)(r_i−r̄_G)²
      ≤ 9E.

Choose the majority bit for each original variable, with arbitrary tie resolution. If a group has d slots and fraction p of ones, the number of changed bits is d min(p,1−p)≤2dp(1−p). The total number of changed occurrence bits is at most 18E/t². Variables not occurring can be assigned arbitrarily. No slack bits need be changed.

To bound clauses violated before the majority correction, for clause c define the integer

    k_c = Σ_(three literals in c) truth under its occurrence bit
          −1−b_s1−b_s2.

The real clause row L_c differs from t k_c only by the five deviations r_i−t b_i (each with a plus or minus sign), the deviations α_i−t for negative literals, and the deviation α_i1−t of the target anchor. Thus t k_c is the sum of L_c and at most nine signed deviations. Cauchy–Schwarz bounds its square by ten times the sum of their squares. Across all clauses the squared L_c sum is ≤E/9; the five-slot deviations sum ≤4E (each slot occurs in one clause); the anchor deviations sum ≤2E (at most twice each, once as negative literal and once as clause target). Therefore

    Σ_c t² k_c² ≤ 10(E/9+4E+2E) ≤ 70E.

If a clause has all literals false under the occurrence bits, then k_c≤−1, so the number of violated clauses is at most 70E/t². Changing an occurrence bit affects only its own clause, and the majority correction changes at most 18E/t² such bits. The assignment to original variables therefore violates at most

    88E/t² ≤ 880 M E = 4400 r E
                       ≤ 4400 r×2.5×10^(−6)=0.011 r < r/16

clauses. This contradicts a NO gap-3SAT instance. Compact attainment of f(A) proves the strict NO bound. No numerical experiment is used in this proof.

## 5. Consequences

The optimum is exactly 1002 in YES instances and less than 1002−10^(−9) in NO instances. A polynomial maximization approximation with feasible value at least (1−1/(2×10⁹×1002)) times optimum would separate the two cases by threshold 1002−(10^(−9))/2. Equality at that threshold is harmless because every NO output is strictly below the lower NO cutoff. A PTAS would, at this fixed error tolerance, give a polynomial algorithm, contradicting Håstad's NP-hard promise problem unless P=NP.

This result uses arbitrary nonnegative rational weights of uniformly bounded magnitude (not necessarily integral or complete, and not bounded unweighted degree). The exact strong NP-completeness result in the main manuscript covers the sharper positive-integer complete-graph restriction. Here the doubled-coordinate sign realization eliminates the large baseline of the first reduction, while normalized consistency penalties dispense with bounded occurrence and expander constructions. The source's 1/2 algorithm and its open optimal-constant question are not changed except for this fixed inapproximability upper threshold on feasible approximation guarantees. The PCP gap theorem is classical and directly credited. We claim no hardness at any specific stronger approximation factor, nor APX-completeness under a specialized optimization complexity reduction. No external outreach or upload.
