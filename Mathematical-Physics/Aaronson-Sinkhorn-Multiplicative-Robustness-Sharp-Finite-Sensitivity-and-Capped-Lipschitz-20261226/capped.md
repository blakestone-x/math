# Capped Schrödinger theory: global additive Lipschitz robustness, optimal continuity exponent

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256 `7da12487e1b6f424f1e25cbe02fd04a8a74749d9f3f22685c93fc9d260e53b65`. Compare the source exact KL(P||C) with KL(P||K) using fixed-marginal gauge equivalence. Prior combined review linked above.


Internally audited companion to [internal audit reference] exact SHA929ce50db2a7e9e55c24b55f1daf2e976af9aced10aa305532b6a64a647c93b7. Direct source Malavolta, Nieuwboer, Ramachandran and Walter, *Robustness of Hidden-Variable Theories and Matrix Scaling*, arXiv2609.14519v1, https://arxiv.org/pdf/2609.14519, §§1.3 and 4. Capped Schrödinger theory and additive robustness already established in their Theorem1.4 and Theorem4.5, printed p16: ||PCST−PCST'||max≤(1/2)||PCST−PCST'||1≤5Nδ^(1/8), for input max norm perturbation δ. Their exact Lemma4.3 directed acyclic feasible-rounding graph is credited, as is feasibility Lemma4.1/theorems in §4 (we use source existing nonempty capped feasible polytope). We prove a materially stronger **global Lipschitz bound in δ**, with polynomial dimension coefficient and optimal continuity exponent 1, for exactly their capped joint law. This does not claim invention of capped theory or first robustness proof, nor change original false additive robustness of uncapped ST. General transport stability mechanisms and convex flow literature credited in parent. Independent exact priority and math audits pending.

## 1. General capped entropy theorem

Let K,K'∈[0,1]^{m×n}, not necessarily same support; r,c and r',c' probability row/column marginals. Fix scalar a>0 (source a=2). Define caps
 C_ij=a K_ij√(r_i c_j),   C'_ij=a K'_ij√(r'_i c'_j).
Assume each corresponding transportation polytope with 0≤P≤C, prescribed row/column sums, is nonempty. Let P be its unique minimizer of entropy ∑P log(P/K) (K=0 forces P=0), Q analog for K',C',r',c'. Strict convexity and compactness give uniqueness/existence. Let
  Δ=||r−r'||_1+||c−c'||_1,
  B(m,n)=min(m,n) for m≠n and m−1 for m=n,
  A_ij=a|K_ij−K'_ij|+(1+a/2)(|r_i−r'_i|+|c_j−c'_j|),
  A=∑A_ij.
Then
 ||P−Q||_1 ≤ B(m,n) Δ+2 min(m,n) A,                    (1)
 ||P−Q||_max ≤ Δ/2+A.                                  (2)
In fact for arbitrary a, coefficient 1+a/2 in A valid as proved below; for a=2 gives exactly 2 for both terms. No lower bound on positive entries or positive marginals, no shared support, no regularity of optimal scaling factors needed. The zero-marginal and zero-kernel cases explicit. This proves original source capped theory at a vastly stronger continuity exponent; also applies general finite kernels whenever capped feasible.

## 2. Charge definition and blocked-edge bound

Set H=P−Q, and orient each nonzero row-column edge row→column if H>0, column→row if H<0, with flow |H|. Call an edge cheap if |H_ij|≤A_ij. We show every directed cycle has a cheap edge.

If K_ij=0 or K'_ij=0, corresponding plan entry zero, other ≤ its cap≤a times its positive kernel (since probability marginals ≤1). Thus |H|≤a|K−K'| (indices omitted hereafter), cheap.

Along oriented cycle, we would simultaneously move P and Q toward each other at a small common step: decrease larger coordinate and increase smaller. A coordinate can obstruct this because the smaller coordinate is at its own cap. Suppose P>Q and Q=C'=aK'√(r'c') (reverse symmetric). If r'=0 or c'=0, Q=0 and P≤r or c respectively, so P−Q≤|r−r'| or |c−c'|. Otherwise Q≤r' and Q≤c' by its own margins. Thus
 aK'√c'≤√r',    aK'√r'≤√c'.
Using P≤aK√(rc),
 P−Q≤a|K−K'| + aK'(√(rc)−√(r'c')).
Let x=(√r−√r')_+, y=(√c−√c')_+. The product difference ≤√c' x+√r' y+xy (true even if one coordinate decreases by replacing by coordinatewise maximum). Multiplying by aK' and using the two inequalities above, first term ≤√r' x≤|r−r'|, second ≤|c−c'|. Cross term aK'xy≤a√(|r−r'||c−c'|)≤(a/2)(|r−r'|+|c−c'|), since K'≤1 and (√u−√v)²≤|u−v|. Therefore P−Q≤A_ij. All cap-blocked difference edges cheap. Lower bound 0 cannot obstruct decreasing larger coordinate; it is strictly positive.

## 3. Unblocked cycles force cheap edge by entropy optimality

Suppose a directed simple cycle contains no cheap edge. Then no entry has zero kernel and no smaller coordinate at its own cap, by §2. Let σ_e=sgn(P_e−Q_e) on cycle, zero elsewhere. Row and column sums of σ vanish. For every sufficiently small h>0, P−hσ and Q+hσ are feasible for their OWN constraints: decreasing larger remains nonnegative, increasing smaller is below own cap, row/column sums unchanged. First show all entries on this cycle are positive in both plans. If one plan has a zero there, direction moving toward other strictly increases that zero entry (other is positive), giving objective change negative of order h|log h|. Any decreasing coordinate in that plan is positive by direction, so derivative finite; any other increased zero coordinates further help. All kernel entries on cycle positive and finite, so no competing +h|log h| term. Thus sufficiently small step strictly decreases its objective, contradiction. Hence cycle entries all strictly positive.

Differentiate separately at h=0+ in directions −σ for P and +σ for Q. Minimality and zero total σ give
 ∑_cycle σ log(P/K)≤0,   ∑_cycle σ log(Q/K')≥0.
Subtract to obtain
 ∑_cycle |log(P/Q)| ≤ ∑_cycle σ log(K/K').
Left summands all strictly positive (H≠0). Therefore at least one edge satisfies |log(P/Q)|≤σ log(K/K'), with right positive. If P>Q there, K>K' and Q/P≥K'/K. Because P≤aK√(rc)≤aK, we get
 P−Q ≤ P(1−K'/K)≤a(K−K').
If Q>P, reverse roles symmetrically. In either case edge cheap, contradiction. This establishes every directed cycle has a cheap edge. No need for finite global Lagrange multipliers, strict support matching, differentiability at zero, or full interior feasibility.

## 4. Remove charged cycles, then path bounds

Iteratively choose any directed simple cycle of positive remaining flow, subtract the least edge flow on it, and delete all zero edges. At least one edge is removed each step, so finitely many cycles extracted until residual graph acyclic. Every extracted cycle contains a cheap edge defined via ORIGINAL H; still true for every subgraph. Charge its extracted weight once to one such edge. Total extracted cycle weights ≤∑_{cheap e}|H_e|≤A, since total extracted flow through each edge never exceeds its original flow. Each simple bipartite cycle length≤2min(m,n), so total L1 mass removed ≤2min(m,n) A, and max-entry mass removed ≤A (sum cycle weights bounds any edge). Each cycle has zero divergence and zero signed original-edge sum (alternating signs). Thus residual acyclic flow still has divergence (r−r',−(c−c')) and signed sum zero, because P,Q each total1.

Use exact parent acyclic path bound: decompose residual into weighted simple paths from positive divergence nodes to negative, total weights Δ/2. Rectangular maximum length≤2min(m,n). Square m=n=N: even path length≤2N−2; odd paths starting on the two sides have equal total weights, since residual signed sum zero. If Hamiltonian directed path length2N−1 exists, every topological ordering is forced by its vertex order, so any opposite-start odd path length≤2N−3. Otherwise all odd path lengths≤2N−3. Paired average ≤2N−2. Hence residual L1≤BΔ, residual max≤Δ/2. Add removed cycle masses (all signs stay same, no cancellation) to conclude (1),(2). Trivial empty residual/1×1 cases consistent.

## 5. Source capped hidden-variable theory: exact global Lipschitz

As in Malavolta et al, input density matrices ρ,ρ', unitaries U,U' dimension N, K=|U|, K'=|U'| entrywise, row marginals q=diag(UρU†), column marginals p=diagρ, similarly primed. Source a=2, capacities C=2|U|√(q_j p_i); the source exact objective is DKL(P||C), with C=2|U|√(qp). The optimizer equals the optimizer for DKL(P||K), K=|U|: on each fixed-marginal polytope, the difference in the variable part is the constant ΣP log(C/K)=log 2 + ½Σ q log q + ½Σ p log p (omit zero rows/columns and zero support; reference mass terms, if included, are also fixed). More generally C=aK√(rc) gives log a in place of log 2. Thus using K in the proof is valid, not a redefinition of CST. Entries K,K'≤1 and feasibility established in source. Let δ=max{||ρ−ρ'||_max,||U−U'||_max}, norms entrywise. Then
 Δ≤2||ρ−ρ'||_trace+2||U−U'||_op ≤2(N^(3/2)+N)δ,
since measurement contracts trace norm, telescoping unitary conjugations bounds trace distance, ||ρ−ρ'||_trace≤√N||ρ−ρ'||_F≤N^(3/2)δ, ||U−U'||_op≤||U−U'||_F≤Nδ. Also ||K−K'||_1≤N²δ, so
 A≤2N²δ+2NΔ.
With square B=N−1, (1),(2) yield
 ||PCST(ρ,U)−PCST(ρ',U')||_1
 ≤ 4N³δ+(4N²+N−1)Δ
 ≤ 24 N^(7/2)δ,
 ||PCST(ρ,U)−PCST(ρ',U')||_max
 ≤ 2N²δ+(2N+1/2)Δ
 ≤ 12 N^(5/2)δ.                                      (3)
Here last crude simplifications use Δ≤4N^(3/2)δ and N≥1. One may take minimum with source's existing 10N δ^(1/8) L1 estimate, and trivial probability bounds L1≤2/max≤1. Equation (3) proves global Lipschitz continuity for exactly the capped theory including perturbations changing unitary zero pattern, unlike the uncapped multiplicative result. No need to bound from below any nonzero unitary entry, margin, or capacity. Dimension exponents not asserted optimal. Continuity exponent 1 IS optimal universally because U=I forces PCST=diag(p), and varying positive diagonal density matrices by δ moves output at least δ in max norm even for fixed N≥2; no bound O(δ^α), α>1, can hold in a nonconstant law.

This result reinforces source's positive capped conclusion but does not alter its prior exact negative uncapped theorem. No extrapolation to transition matrices S divided by small/zero p, nor to quantum coherence effects or physical hidden variables. Source prior Theorem4.5 already proves robustness; novelty here, if priority clear, is full Lipschitz vs δ^(1/8) with simple direct cycle argument. The multiplicative error third question of original Aaronson is separate parent theorem but same paper program, no duplicate headline count.

## 6. Why the square-root cap does not degrade exponent

A direct entrywise bound on cap variation has apparent square-root sensitivity near vanishing marginal, and an entropy objective's log coefficients can diverge at a vanishing reference entry. The decisive structural observations are: a cap can obstruct the two-plan cycle exchange only when the smaller plan saturates it, which makes that cap at most each of its own marginals; this absorbs the square-root singularity in its actual flow difference. A log kernel perturbation along a feasible cycle forces at least one favorable edge whose relative flow change is smaller than its relative kernel change; the cap absorbs its magnitude. The rest is path/cycle combinatorics. These mechanisms certify (3) uniformly even at degeneracies.

No external publication, first-priority statement, accepted erratum or Lean claim; awaiting independent review. 
