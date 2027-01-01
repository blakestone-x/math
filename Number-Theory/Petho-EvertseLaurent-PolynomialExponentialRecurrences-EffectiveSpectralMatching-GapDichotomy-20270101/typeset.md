# Effective gaps and exact spectral matching of the common values of polynomial-exponential recurrences

**Status.** Conditional on the announced effective Subspace Theorem of Alpöge and an anonymous collaborator (December 7, 2026). The ordinary ineffective Subspace Theorem is not sufficient for the effective assertions. We use the precise hypothesis and constants transcribed in Goel, *Effective Growth, Pisot d-th Root, and Sparse Hadamard Quotient Theorems for Linear Recurrence Sequences*, Hexagon 2612.01119v1, Theorem 2.2 and Appendix A [G]. The proof below is independent of the claimed conclusions of that paper, except for the announced theorem statement itself. Its one-index effective growth and vanishing arguments are close antecedents and are explicitly credited. The advance here concerns effective near-collision and exact residual gap-scale precision, and the complete degenerate spectral matching consequences for two independent indices. Goel's December 2026 effective Vojta-based multivariate ratio theorem and nondegenerate two-index cutoff [V] are direct prior; no first effective bound for minimal vanishing sums is claimed. The historical qualitative termwise matching and the possible nonlinear families are due to Laurent and Schlickewei–Schmidt, as detailed below. In particular, no general finite-union-of-lines claim is made for non-simple recurrences.

## Abstract

Let two nondegenerate polynomial-exponential recurrences over a number field have archimedean spectral radii greater than one. Assuming the announced effective Subspace Theorem, every sufficiently large common-value pair is forced into a computable logarithmic strip about a positive rational relation between the indices. Moreover, within this strip, equality holds if and only if **every individual spectral contribution cancels against a unique contribution from the other sequence**. Such pairing requires their entire spectra to agree after raising to the same prescribed positive powers, modulo roots of unity. In the absence of a complete pairing, all common values and all repeated-value pairs can be enumerated by finite search. We also prove a stronger gap obstruction using only the dominant spectra: for every fixed ε>0, sufficiently large pairs whose dominant spectra are not completely matched satisfy |u_n−v_m|>max(|u_n|,|v_m|)^(1−ε). Unlike the earlier one-real-root versus two-complex-root theorem of Pethő (for effective gaps), this covers arbitrary numbers of dominant roots, arbitrary polynomial coefficients, and no rationality hypothesis on the logarithmic radii. On the exceptional strip the exact gap is determined, up to effective subexponential factors, by the largest spectral modulus whose paired contribution fails to cancel. This explains both effective finite-intersection theorems and genuinely nonlinear infinite resonances in non-simple sequences.

## 1. Definitions and results

Let K be an explicitly given number field embedded in C, and let

    U(n)=Σ_{i=1}^r P_i(n) α_i^n,
    V(m)=Σ_{j=1}^s Q_j(m) β_j^m,                  (1)

where all P_i,Q_j are nonzero polynomials in K[X], all α_i,β_j are nonzero elements of K, and each family is internally nondegenerate: α_i/α_{i'} and β_j/β_{j'} are never roots of unity for distinct indices in the same family. Repeated characteristic roots are allowed; their contributions are already combined into the polynomial coefficients of (1). Put R=max_i|α_i|, S=max_j|β_j| and assume R,S>1. The chosen complex embedding is used for ordinary absolute values; the theorem applies in particular to integer recurrences. Let I and J be the maximizing sets, and U_dom,V_dom the corresponding sums. Set N=max(n,m,2), M=max(|U(n)|,|V(m)|).

Write x≈_μ y if x/y is a root of unity in K. A **positive spectral slope** is a pair of coprime positive integers (a,b) such that for at least one i∈I,j∈J,

    α_i^b≈_μ β_j^a.                              (2)

There is at most one slope: taking absolute values in (2) gives b log R=a log S. The existence and exact integers a,b are effectively decidable. If a slope exists, match i,j (not restricted to dominant indices) when (2) holds for those two roots. Internal nondegeneracy makes this a partial bijection. A matching is complete on the dominant spectra if every i∈I and j∈J is paired. A matching is complete on the full spectra if every root of both families is paired. A pair of matched terms cancels at (n,m) when

    P_i(n) α_i^n = Q_j(m) β_j^m.                 (3)

All effective constants below may depend on the two input sequences, K, the chosen embedding and, when involved, ε. They are computable; we do not claim feasible running time.

**Theorem 1 (effective near-collision rigidity).** For every rational ε∈(0,1) there are effective C,N_0 such that if N≥N_0 and

    |U(n)−V(m)| ≤ M^(1−ε),                      (4)

then a positive spectral slope (a,b) exists, the dominant matching is complete, all dominant matched terms satisfy (3), and

    |a n−b m| ≤ C log(N+1).                    (5)

Consequently if the dominant matching is not complete (including the case of no slope), then |U(n)−V(m)|>M^(1−ε) for all N≥N_0. In particular this applies whenever the numbers of dominant roots differ, or the radii are multiplicatively independent, or no dominant cross pair is multiplicatively dependent modulo torsion.

If all dominant terms cancel, the residual gap is exponentially smaller than M, uniformly for sufficiently large n,m with comparable indices. More precisely, for some effective ε_*>0 and N_*, all such pairs obey (4) with ε=ε_*; if the two sums have no subdominants, the gap is exactly zero.

**Theorem 2 (exact large-pair intersection test).** There are effective C,N_1 such that every pair (n,m) with N≥N_1 and U(n)=V(m) has a positive slope, obeys (5), the full matching is complete, and every matched pair satisfies (3). Conversely, if the full matching is complete and every paired term satisfies (3), then U(n)=V(m) for all n,m, without any size restriction. Thus the exact set of common-value pairs is described by a computable finite exceptional table plus the strip (5) with the explicitly known finite list of equalities (3). If the full matching is not complete, the table is the entire intersection and is computably enumerable by a finite bounded search.

This is not a claim that the residual simultaneous exponential-polynomial equations in (3) always admit a decidability algorithm for arbitrary polynomial coefficients, nor that their solution sets always consist of finitely many arithmetic progressions. Both distinctions are important.

**Theorem 3 (all gap scales on logarithmic resonance strips).** Suppose (a,b) is a positive slope, and fix any effective C>0. Consider all pairs in (5). Put t=floor(n/b), r_0=n−bt∈{0,...,b−1}, k_0=m−at. For each root α_i use base γ_i=α_i^b; for each β_j use base γ'_j=β_j^a. Group these bases modulo roots of unity, and choose a representative γ_G in each group. Then there exist uniquely defined coefficient functions A_G(n,m) such that

    U(n)−V(m)=Σ_G A_G(n,m) γ_G^t,                (6)

given explicitly in Section 5. A group contains at most one term of each sign. Its coefficient vanishes if and only if its paired terms cancel, or, in the singleton case, its polynomial coefficient vanishes. For all sufficiently large strip pairs, if any A_G is nonzero then the gap is nonzero and, writing L=max{|γ_G| : A_G(n,m)≠0}, for every fixed rational δ>0,

    L^t exp(−δN) < |U(n)−V(m)| < L^t exp(δN)    (7)

with a uniform effective threshold. If every A_G vanishes, the gap is zero. In particular all possible leading exponential scales on a given strip come from a known finite list, with exact pointwise tests deciding which scale applies. No positivity of L−1 is assumed.

## 2. Effective height input and arithmetic preliminaries

We give the actual input to make the dependence on the new theorem transparent. For a place v, use the absolute value normalized as follows: at archimedean places it is the ordinary real or complex absolute value with weight e_v=1 or 2; at a finite place corresponding to a prime ideal p it is (Np)^{−ord_p}, with e_v=1. Then the weighted product formula holds. Write D=[K:Q]. For x=(x_i)≠0, let ||x||_v=max_i|x_i|_v and h(x)=D^{−1}Σ_v e_v log||x||_v. For a scalar c write h(c)=h(1,c). Let T be a finite set of finite places and S_T the union of T and all archimedean places. Let O_T be the corresponding ring of S_T-integers, O_T^× its unit group, and D_T=1+log|disc K|+Σ_{v∈T}log Np_v.

The announced effective Subspace Theorem (as transcribed in [G, Theorem 2.2]) takes r≥2 variables, R_0 linear forms L_i with coefficients in K, an integer t_0≥0, and a choice of r independent forms at each place of S_T. For H(L)=max_i h(1,L_i), put

    Λ(x)=∏_{v∈S_T} ∏_{i in the frame at v}
           (|L_i(x)|_v / ||x||_v)^{e_v}.

There is a specified computable constant C_ST(r,R_0,D,t_0) such that

    Λ(x) ≤ exp(−(r+1/(t_0+1))D h(x)),
    h(x)> C_ST(r,R_0,D,t_0)(D_T+H(L))

imply a nonzero relation y·x=0 with

    h(y) ≤ B_ST(r,H(L))=4^r(r+1)^2(1+H(L)).   (8)

For this proof only the uniformity of the relation-height bound in t_0, and computability of the first threshold, are needed. In particular we do not need to read a rate in t_0 from the printed formula. This is precisely the input used in [G], whose Appendix A reproduces the released Lean statement. We use no announced proof as though independently established.

Choose T once and for all containing all finite nonunit places of the roots and all finite poles of polynomial coefficients. Then every root is an O_T-unit and every polynomial evaluation at an integer is in O_T. For computable constants H_0,H_1,

    h(P_i(n)), h(Q_j(m)) ≤ H_0+H_1 log(N+1).    (9)

This follows by standard polynomial evaluation height bounds, e.g. a polynomial of degree d with affine coefficient height A has value height ≤A+log(d+1)+d log(N+1). We can effectively exclude every nonnegative zero of any fixed nonzero P_i,Q_j by a Cauchy root bound.

When y is a nonzero relation of projective height at most B, normalize one nonzero coordinate to 1, then multiply all coordinates by a common rational positive integer to obtain an integral vector with affine height at most ((q−1)D+1)B, where q is its length. Indeed the normalized tuple has affine height exactly h(y). The product of the norms of the denominator ideals of its remaining coordinates clears all denominators; the logarithm of this integer is ≤(q−1)D B. This also preserves nonvanishing coordinates. Thus the relation coefficients add only a fixed computable amount to the height bounds in (9) and introduce no new finite exceptional places.

For units η,η' in the fixed group O_T^× we need a computable linear lower bound on their ratio heights. By the S-unit theorem, O_T^×/μ(K) is a free abelian group of finite rank, and its weighted logarithmic embedding is a full-rank lattice in the real hyperplane of total sum zero. Its generators can be computed by number-field class group and unit algorithms; equivalently, one can compute multiplicative relation lattices. The logarithmic vector of a unit has \(\ell\)¹ norm 2D h(unit). Thus on any fixed finite-dimensional real coordinate span of independent lattice directions, h is a norm equivalent to the maximum coordinate absolute value. Lower bounds are effective: one may approximate a nonzero minor of the logarithmic embedding with certified rational bounds, and bound the inverse of that minor. In particular:

* For a fixed nontorsion ratio α/α', h((α/α')^n)=n h(α/α').
* For fixed independent roots α,β modulo torsion, h(α^n/β^m)≥c max(n,m), for effective c>0.
* If α,β are nontorsion and dependent modulo torsion, their lattice vectors are signed integer multiples of a common primitive vector. Writing α≈_μ γ^a and β≈_μ γ^b for a generator γ of the common primitive direction in O_T^×, with possibly signed a,b, gives h(α^n/β^m)=|an−bm|h(γ). The same formula with a common positive integer factor holds after reducing a,b to a coprime pair. In the dominant setting R,S>1, a,b have the same sign; orient γ to make both positive.

All these facts hold exactly for torsion classes; no argument about linear independence of arbitrary real logarithms is being smuggled in. In particular (2) is decidable using the integer coordinate vectors, and its uniqueness follows by comparing moduli. If ĝ and ĝ' are distinct modulo torsion, their powers satisfy h((ĝ/ĝ')^t)=t h(ĝ/ĝ') with a positive computable coefficient.

## 3. Two quantitative cancellation lemmas

These lemmas are the reusable mechanism. They allow the coefficients to vary arbitrarily within a height bound; the second index and the particular polynomial shape are not used.

### Lemma 3.1 (a zero forces a close unit pair)

For a fixed K,T and q≥2 there is an effective constant A_q≥1 with the following property. If η_1,...,η_q∈O_T^×, c_1,...,c_q∈O_T\{0}, h(c_i)≤H, and

    Σ_i c_i η_i=0,                             (10)

then some two distinct term indices satisfy

    h(η_i/η_j) ≤ A_q(1+H).                      (11)

The statement allows the unit values themselves to coincide.

**Proof.** Induct on q; take all previous constants nondecreasing. For q=2, the ratio is −c_2/c_1, so the height is ≤2H. Suppose q≥3 and all pair heights exceed A_q(1+H), where we will choose A_q using only the smaller-rank constants. Divide (10) by the unit η_q and set

    x_i=c_i η_i/η_q (i<q),    x∈O_T^{q−1}.

Use the q forms consisting of the q−1 coordinate forms and their sum. Each has affine coefficient height zero. At v∈S_T omit a coordinate of largest magnitude among the q−1 coordinates and include the sum instead. These q−1 forms are independent (their determinant is ±1). Because the sum is −c_q, the local product is the product of all q term magnitudes, with denominator ||x||_v^q; the η_i/η_q factors occur only for i<q. Multiplying over S_T cancels each unit factor by the product formula. For a nonzero c with h(c)≤H one has

    ∏_{v∈S_T}|c|_v^{e_v} ≤ exp(D H).

Outside S_T every coordinate of x has magnitude ≤1, so ∏_{v∈S_T}||x||_v^{e_v}≥exp(D h(x)). Consequently

    Λ(x) ≤ exp(D(qH−q h(x))).                 (12)

Also h(x)≥h(x_1/x_2)≥h(η_1/η_2)−2H, which is greater than A_q(1+H)−2H. Choose A_q large enough that this exceeds 2qH and C_ST(q−1,q,D,1)D_T. Then (12) satisfies the announced inequality for rank q−1 and t_0=1. It gives a nonzero relation on the first q−1 coordinates, with projective height ≤4^{q−1}q². Clearing it as in Section 2, the new coefficients, restricted to the nonzero support, have height ≤H+C_q with C_q a fixed computable constant. Its support has size at least two because each x_i≠0, and at most q−1. Multiplying back by η_q, the inductive result gives a pair with height ≤max_{j<q} A_j(1+H+C_q). Enlarge A_q so that this is ≤A_q(1+H). Contradiction. \(\square\)

Importantly, we apply the induction to the actual **nonzero coefficient values**, not to a polynomial having potentially large roots.

### Lemma 3.2 (small sum forces a close unit pair)

Fix K,T,q, real constants B>0, δ>0 and a chosen archimedean place w. Consider tuples at parameter N≥2 with η_i∈O_T^×, c_i∈O_T\{0}, heights h(c_i)≤H_N, h(η_i)≤BN, where H_N≤B log(N+1)+B. Put Z=max_i|c_iη_i|_w. There exist effective A,N_0, depending only on these constants and the specified field data, such that

    |Σ_i c_iη_i|_w ≤ Z exp(−δN),  N≥N_0        (13)

implies a pair of distinct indices i,j with h(η_i/η_j)≤A log(N+1). For q=1 the inequality (13) never holds. For all 2≤q≤Q with fixed Q the constants may be chosen simultaneously by taking maxima. 

**Proof.** Suppose q≥2 and all pair heights exceed A log(N+1). Let x=(c_iη_i)∈O_T^q. Take the q coordinate forms and their sum, each of coefficient height zero. At w replace one largest coordinate by the sum, keeping all other coordinate forms; at other places keep the coordinate forms. Thus

    Λ(x)= (|Σ_i x_i|_w / ||x||_w)^{e_w}
          ∏_{v∈S_T} ∏_i (|x_i|_v/||x||_v)^{e_v}
       ≤ exp(−e_w δN+DqH_N−Dq h(x)).          (14)

Here the unit products are 1 and outside S_T every coordinate is integral. We have h(x)≤Σ_i h(x_i)≤q(BN+H_N)≤B' N for an explicit B', and h(x)≥h(η_1/η_2)−2H_N. Choose t_0 so that D B'/(t_0+1)<δ/2 and then N_0 so that DqH_N<δN/2 for all N≥N_0 (with strict inequalities if necessary). Thus (14) satisfies the first announced hypothesis. By taking A sufficiently large, the pair lower bound also gives h(x)>C_ST(q,q+1,D,t_0)D_T. We obtain a relation on x with projective height ≤4^q(q+1)^2, whose nonzero support has at least two terms. Normalize and clear its coefficients as above; each new nonzero coefficient has height ≤H_N+C'_q. Lemma 3.1 applied to this relation gives a pair whose unit ratio has height at most A_j(1+H_N+C'_q), j≤q. Increase A once to dominate this by A log(N+1). Contradiction. The zero-sum case could also use Lemma 3.1 directly. \(\square\)

Every selection of frames made in these proofs satisfies the actual theorem's independence requirement. In particular no variable linear form with the growing polynomial coefficients is introduced. Computable cutoffs only require passing explicit inequalities of the form cN>A+B log(N+1); their eventual validity and a sufficient threshold follow directly from elementary calculus (or [G, Lemma 2.3(4)]).

## 4. Growth, index comparability, and the resonance strip

Fix any η>0. Apply Lemma 3.2 to U(n), with N=max(n,2) and the units α_i^n. Their pair ratio heights are n times fixed positive heights, so none of the close pairs is possible beyond a computable threshold. If there is just one term, the result is immediate without the lemma. Each coefficient, when nonzero, has ordinary absolute value between exp(−D h(P_i(n))/e_w) and exp(D h(P_i(n))/e_w) by the scalar height bound. Thus the maximum term is between R^n exp(−O(log(n+2))) and R^n exp(O(log(n+2))). We conclude, for every η>0, effectively for sufficiently large n,

    R^n exp(−η n) < |U(n)| < R^n exp(η n),      (15)

and similarly for V with radius S. This is the effective one-index growth already present in stronger guise in [G, Theorem 1.1]; this derivation is included for the specific weaker form needed here and does not claim novelty on growth. The same proof applies to the dominant sums alone. The remainder after removing the dominant terms is exponentially smaller than the full leading scale, with a computable rate, since the finitely many lower moduli are strictly smaller.

Choose η small compared with log R,log S. If one index is bounded while the other tends to infinity, (15) and direct evaluation on the bounded index show (4) fails beyond an effective threshold. More uniformly there is a computable c>0 such that any sufficiently large pair satisfying (4) has

    min(n,m)≥c N,  log M≥c N,
    min(|U(n)|,|V(m)|)≥M/2.                    (16)

For the last inequality, use M−min(|U|,|V|)≤|U−V|≤M^{1−ε}, and choose M so that M^{−ε}≤1/2. First ensure M≥exp(c_1N) using whichever sequence is at index N in (15). The elementary upper estimates |U(n)|≤exp(C(n+1)), |V(m)|≤exp(C(m+1)) then imply each index is at least cN for a smaller effective c. This proof covers all possible finite initial irregularities.

Let D_dom=U_dom(n)−V_dom(m). By the strict modulus gaps and (15)–(16), there is an effective g>0 with

    |D_dom| ≤ M exp(−g N)                      (17)

for all sufficiently large pairs satisfying (4). Indeed (4) contributes M exp(−εcN); each nonempty subdominant remainder is at most R^n exp(−g_U n) or S^m exp(−g_V m), and (15) makes it exponentially smaller than the corresponding actual value. Choose g smaller than all relevant positive rates to absorb the finite sums. If either remainder is empty it can be ignored.

The dominating individual-term maximum Z_dom is at least M/(2(r+s)) for sufficiently large pairs: each full sequence differs from its dominant sum by o(M), and a sum of at most r+s terms is bounded by (r+s) times their maximum. The coefficient heights are O(log(N+1)); all η_i=α_i^n or β_j^m have heights O(N); and the signs of terms of V are included in their coefficients. After decreasing g, (17) meets (13). There are at least two total dominant terms, since each group is nonempty. Lemma 3.2 therefore finds a close pair with unit ratio height O(log N). Such a pair cannot be two U roots or two V roots, since internal nondegeneracy and (16) give linear height lower bounds.

For a cross pair α_i^n,β_j^m, independence modulo torsion likewise gives a linear lower bound. Thus this pair is dependent modulo torsion. Since both absolute roots are >1, the dependency direction has positive exponents. It determines the unique slope (2), and the ratio height is a fixed positive constant times |a n−b m| as in Section 2. Hence (5) with a computable C. This already proves effective separation when no positive dominant slope exists. The following grouping argument proves much more, even when some but not all roots match.

## 5. Spectral grouping on the strip

Fix a slope (a,b), C>0, and a pair satisfying (5). Let t=floor(n/b), r_0=n−bt, k_0=m−at. Then 0≤r_0<b and

    b k_0 = (bm−an)+a r_0,

so |k_0|≤C' log(N+1) with computable C'. Also n=bt+O(1), m=at+O(log N), so t≥c'N for all sufficiently large pairs in the strip. In particular both indices tend to infinity uniformly along it.

Group the bases α_i^b,β_j^a by equality modulo μ(K). For each group choose one root-power representative γ_G. The corresponding coefficient in (6) is explicitly

    A_G(n,m) =
       Σ_{i∈G} P_i(n) α_i^{r_0}(α_i^b/γ_G)^t
       − Σ_{j∈G} Q_j(m) β_j^{k_0}(β_j^a/γ_G)^t.     (18)

Every power of a ratio shown in (18) is torsion and hence an O_T-unit of height zero. The two sums have at most one term each: equality of distinct α_i^b modulo torsion would imply α_i/α_{i'} is torsion, which is excluded, and likewise for β. Since k_0=O(log N), each A_G belongs to O_T and has height ≤B'' log(N+1)+B''. This bound is uniform including negative k_0, as the root is a unit.

If two groups are distinct, h(γ_G^t/γ_{G'}^t)=t h(γ_G/γ_{G'})≥c''N for an effective positive c''. If some coefficients in (18) vanish, delete them before applying a lemma. There are at most r+s remaining terms; their number is bounded independently of n,m, their nonzero coefficient heights obey the uniform bound just obtained, and their unit heights are O(N).

Now suppose at least one coefficient is nonzero. For at least two remaining terms, Lemma 3.1 shows they cannot sum to zero for all sufficiently large N: any zero would give a close pair contradicting the linear separation. If only one is nonzero, the sum is obviously nonzero. Lemma 3.2 further shows, uniformly for any δ>0, that the absolute sum exceeds its largest term times exp(−δN/2) beyond an effective threshold. Since |A_G| and its reciprocal, when nonzero, are bounded by exp(O(log N)), the largest term lies between L^t exp(−O(log N)) and L^t exp(O(log N)), where L is the largest modulus of a nonzero group. The triangle inequality gives the corresponding upper bound with a further constant factor r+s. Absorb these polynomial factors into exp(δN/2) (or use δ/3 for strict inequalities). This proves (7), and hence Theorem 3. If every coefficient vanishes, (6) is literally zero. The proof applies equally to only the dominant-root groups or to any fixed subset.

Return to (4). Section 4 places the pair in the strip with the unique positive dominant slope. All dominant group bases have the same modulus R^b=S^a; none of them shares a class with a subdominant root (the latter has strictly smaller powered modulus). Apply the preceding argument to just the dominant groups. If any dominant A_G is nonzero, their difference is larger than (R^b)^t exp(−δN) for every fixed δ>0, effectively eventually. But M≤(R^b)^t exp(O(log N)) by the upper bound on original terms and n=bt+O(1), m=at+O(log N). Taking δ smaller than g in (17) contradicts (17). Thus all dominant A_G vanish. Beyond the fixed polynomial-root cutoffs there can be no singleton group with zero coefficient. Every dominant group is consequently paired, with (3) holding by (18). This proves Theorem 1. Its converse bound on the remainder follows immediately from (15), comparability (16) (or direct assumed comparability), and the positive modulus gaps. If there are no subdominants, their difference is exactly zero.

For exact equality, use (4) at ε=1/2, which is automatically satisfied and therefore gives an effective strip. Apply the all-root version of the grouping argument, now using Lemma 3.1. Every group coefficient must vanish. No singleton group can vanish after excluding fixed polynomial roots, so the whole matching must be complete and every equation (3) must hold. Conversely these equalities sum to the original equality. All thresholds used are effective finite functions of the input: one first computes the slope (or its absence), then takes the finitely many explicit height/comparability and logarithm-versus-linear bounds in the proof. This yields the finite table in Theorem 2. If no slope or no complete matching exists, enumerate the square 0≤n,m<N_1 by exact field arithmetic and retain the equal-value pairs; no other pairs exist. This completes the proof.

## 6. Consequences and sharp scope

### 6.1. Pethő's common-values setting with no fixed multiplicity or dominant-root count

Pethő [P, Introduction and abstract] studies U with one simple real dominant root α and V with two simple conjugate complex dominant roots β,β̄, and assumes non-torsion ratios and a rational relation between the logarithms of their moduli. His effective lower bound is stronger in its precise error rate in that setting than the every-fixed-ε statement here. Theorem 1 extends the **effective power-scale separation** to any unequal counts of dominant roots, whether or not the logarithms are rationally related and whether or not the roots have multiplicities. More generally it handles equal counts but incomplete cross-power pairing. In the original one-versus-two situation, complete matching is impossible by cardinality alone. We do not claim to strengthen Pethő's explicit exp(−O(log²n)) relative loss in his smaller domain.

For integer recurrences with R,S>1, M eventually grows exponentially in N whenever N is the larger index. The effective gap bound implies in particular that all common values can be computed by finite search when the dominant match fails; finitely many near collisions at any fixed relative power scale can likewise be computed (if the threshold function is compared in a decidable exact form, e.g. rational ε and absolute integer values). If the dominant match is complete but the full match is not, exact intersections remain finite and effectively computable by Theorem 2, even though an exponential gap at the original largest scale can fail.

Example: U(n)=2^n+3^n, V(m)=3^m+5^m. Dominant radii 3 and 5 are multiplicatively independent, so the effective gap theorem applies. Another case U(n)=4^n+2^n, V(m)=2^m+3^m? Here V's dominant 3 prevents the slope as well. A more revealing example is U(n)=4^n+3^n, V(m)=2^m+1. Here (a,b)=(2,1), the dominant terms pair and cancel at m=2n, while the lower terms cannot pair. Along that line the gap is exactly 3^n−1, on the lower spectral scale in (7). The complete intersection is finite and computable, not governed by an erroneous lower bound at scale 4^n. All examples have nondegenerate root spectra.

### 6.2. Self intersections and exact finite multiplicity exceptions

Take V=U, with identical inputs and indices independent. The positive dominant slope is (1,1) since R=S>1. Its matching necessarily pairs every root with itself and no other root. Theorem 2 says for all sufficiently large repeated-value pairs U(n)=U(m),

    P_i(n)α_i^n=P_i(m)α_i^m  for every i.       (19)

Choose a dominant i with |α_i|>1. The absolute sequence |P_i(n)α_i^n| is strictly increasing for all sufficiently large n. To see this effectively, use the asymptotic ratio P_i(n+1)/P_i(n)→1, with an explicit polynomial bound from the coefficients; choose it larger in modulus than 1/|α_i|, and exclude roots. Thus (19) implies n=m. By the effective comparability argument in Section 4, when one index is smaller than the monotonicity threshold, both are bounded by an effective threshold in any repeated-value pair. Hence every nondegenerate polynomial-exponential recurrence of archimedean spectral radius >1 is eventually injective, with an effective cutoff and a finite exact table of all collisions between different indices. No restriction to at most three co-dominant roots is needed.

Laurent and Schlickewei–Schmidt already obtained eventual injectivity and quantitative bounds on the number of finite exceptions in classical settings. The contribution here is a computable index cutoff at arbitrary multiplicity and arbitrary co-dominant count, conditional on the announced theorem.

### 6.3. Why the remaining matching equations cannot be replaced by lines

Let U(n)=n2^n and V(m)=2^m. Both are nondegenerate, with repeated characteristic root in U, and both have unique dominant radius 2. For n>0, equality means n=2^{m−n}; thus all positive solutions are

    (n,m)=(2^k,2^k+k), k=0,1,2,...

and there is no solution n=0. They lie in the logarithmic strip, have the required exact spectral cancellation, and do not lie on a finite union of affine lattice lines. More strongly, the graph is not a finite union of semilinear sets in N²: any infinite linear component must include a nonzero period vector (p,q), and along its repetitions the difference m−n would be either constant (if p=q) or linear while n grows linearly; neither can satisfy n=2^{m−n} indefinitely. This explicitly explains why one must not apply an effective simple-exponential Laurent theorem to arbitrary polynomial coefficients. A root bound for a coefficient polynomial whose own height is O(log N) is exponential in that height and cannot be used to force a formal polynomial identity. Our proof bypasses this obstruction by retaining the actual pointwise coefficient equalities.

In the simple case the coefficients P_i,Q_j are constants; each equality (3) is an effectively solvable multiplicative equation in the exponents using the lattice of the finitely generated group (enlarge T for the constants). Torsion congruences can be checked on finitely many residue classes. Hence the residual set can be described effectively by lattice cosets, intersected with nonnegative n,m. But effective Laurent/S-unit arguments already provide this conclusion for simple exponential equations under the announced theorem. It is not a new simple-case decision claim.

### 6.4. Root-of-unity normalization and degenerate inputs

The use of positive spectral powers modulo μ(K) is essential: two real negative roots can have different signs and still share a powered spectral class, while their term equalities may only hold on certain congruence classes of indices. The exact formula (18) retains those torsion factors. In particular our pairing criterion is necessary but not sufficient for infinitely many common values. The residual exact equations cannot be dropped. We work with internally nondegenerate inputs; a general recurrence decomposes into finitely many such subsequences after taking a common root-of-unity period, plus possible initial zero-root effects. Provided each retained infinite subsequence to which this theorem is applied has spectral radius >1, the same finite-stage algorithm applies pairwise. Polynomial-only or bounded subsequences are outside the stated theorem. They are not silently included by that decomposition.

## 7. Source distinction and scope

[P] Attila Pethő, *Common values of a class of linear recurrences*, Indagationes Mathematicae, 2022, DOI:10.1016/j.indag.2022.07.002. Direct source: https://www.sciencedirect.com/science/article/pii/S0019357722000532 . The abstract states the effective lower gap for one simple real dominant root versus a simple complex-conjugate pair, under non-torsion conditions and rational log-radius ratio. Its introduction attributes the ineffective general relationship between infinite common values and algebraic linkage to Evertse and Laurent, and describes the limited earlier effective cases. We credit the historical qualitative rigidity and the sharper effective bound in Pethő's setting.

[G] Dave Goel, *Effective Growth, Pisot d-th Root, and Sparse Hadamard Quotient Theorems for Linear Recurrence Sequences*, Hexagon 2612.01119v1, December 2026, https://hexagonmath.org/pdf/2612.01119v1 . Actual Theorem 2.2 and Appendix A provide the effective statement used here; Lemma 2.5 provides the one-index algebraic descent antecedent and Theorem 1.1 the stronger one-index growth theorem. The proof above extends the actual-value, fixed-place-set descent to arbitrary separate indices and coefficient profiles, then uses the lattice strip and spectral grouping. It does not claim the one-index vanishing or growth theorem as new. The released statement is by Alpöge and an anonymous collaborator; the cited preprint expressly says the proof of that input was not public at its December release. Our theorem must therefore remain conditional on that input.

[L] Dave Goel, *Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension*, Hexagon 2612.00955v1, https://hexagonmath.org/pdf/2612.00955v1 , Theorems 3.1 (effective S-unit theorem), 3.2 (effective lower bound for sums of S-units with a coefficient-height parameter), and 3.4 (effective Laurent theorem for exponential equations). The first two are direct antecedents to the cancellation mechanism in Section 3. Our elementary descent makes explicit the linear close-pair height bound and the uniformity needed when coefficient heights grow logarithmically with the independent indices; the main new conclusion is the spectral strip and cancellation classification in Sections 4–5, not the general S-unit method. The third theorem already provides the effective lattice-coset mechanism for constant-coefficient multivariate exponential equations, which is distinct from the varying polynomial coefficient case treated here. No first effective simple-case result is claimed.

[La] Michel Laurent, *Équations exponentielles polynômes et suites récurrentes linéaires*, Astérisque 147–148 (1987), 121–139, actual Theorem 3 printed pp.126–127 and Lemmas 1–2, https://www.numdam.org/item/AST_1987__147-148__121_0.pdf . Theorem 3 states the same qualitative full matching and termwise equalities outside a finite exception set, and explicitly mentions the nonlinear case n·2^n=2^m. It also credits Mignotte's effective result with a unique dominant root in each sequence. We claim neither the first termwise classification nor the first nonlinear example. Our Theorem 2 is a conditional effectivization in the arbitrary co-dominant case, and Theorems 1 and 3 are effective near-collision and gap-scale refinements. Laurent, *Équations exponentielles-polynômes et suites récurrentes linéaires, II*, J. Number Theory 31 (1989), 24–53, DOI:10.1016/0022-314X(89)90050-4, supplies the broader qualitative logarithmic-neighborhood decomposition.

[SS] H. P. Schlickewei and W. M. Schmidt, *The intersection of recurrence sequences*, Acta Arithmetica 72 (1995), 1–44, DOI:10.4064/aa-72-1-1-44, official digitized manuscript https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7211.pdf . Their relation and eventual termwise matching are (1.15) and (1.20), and Theorems 1–2 give quantitative bounds on numbers of exceptional solutions. Theorems 3–4 treat nonexceptional affine and exceptional exponential families, respectively, with effectively determined families and cardinality bounds on finite exceptions; the finite exceptional indices themselves need not be computably bounded there. Corollary 1 treats the self-multiplicity setting. Our contribution is computable index cutoffs and quantitative two-index gap estimates, not the already known qualitative/count classification or decidability of whether the intersection is infinite. See also their earlier *Linear equations in members of recurrence sequences*, Ann. Scuola Norm. Sup. Pisa 20 (1993), 219–246, Proposition 2 and §§8–9, https://www.numdam.org/article/ASNSP_1993_4_20_2_219_0.pdf .

[V] Dave Goel, *The Skolem Problem Is Decidable in Every Finitely Generated Commutative Ring*, Hexagon 2612.01979v2, December 2026, https://hexagonmath.org/pdf/2612.01979v2 . Theorem 6.3 (printed pp.20–21) already establishes effective logarithmic bounds for all within-block character ratios and projective term heights in a minimal vanishing multivariate polynomial-exponential sum. Theorem 3(c) (printed pp.6–7; proof pp.29 onward) gives the corrected two-sided non-torsion effective index cutoff for scalar sums with no proper vanishing subsum, and refutes the unrestricted one-sided assertion. It uses the reported effective truncated Vojta inequality. These are direct prior for the zero-relation and nondegenerate-index components of our argument. We instead derive estimates from the announced effective Subspace Theorem and use a small-but-nonzero sum estimate for the quantitative gap and the complete grouped cancellation conclusion even for degenerate equalities. Goel's vector orbit intersection theorem in §8 uses all Jordan-coordinate constraints and is a different problem from equality of scalar projections; nonlinear scalar matching families are classical. The distinct new claims of this manuscript are the effective near-collision criterion requiring complete dominant matching and exact spectral gap scales on the resonance strip, together with the explicit degenerate pointwise-matching application (not a first effective logarithmic ratio theorem).

Independent cold mathematical review of the conditional proof and direct current/raw WRS/AIRR and broad own-repository screening, with [V] now credited, found no exact match to the effective arbitrary-co-dominant near-collision and gap-scale result in the stated scope. Classical qualitative and count theorems and the new announced foundational input are explicitly credited above.

Supplementary exact rational-arithmetic diagnostic checks the strip grouping formula with signed roots and negative offsets, exact nonlinear examples, cancellation down to a lower spectral scale, and the need for finite exceptions. The standalone Diagnostic.js and Diagnostic-output.json record 5,477 passing checks. This is a reproducible algebraic check of selected identities, not numerical evidence for the infinite theorem or the announced foundational result.
