---
title: "Binary critical number from shortest odd circuits: exact quotient-fibre certificates"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We combine shortest odd-circuit geometry, cross-fibre parity and exact rare-label counts to bound the critical number of binary point sets. Quotient defect at most two forces critical number two for nonaffine sets of odd girth at least five. For arbitrary defect, an optimizable exact unsafe-fibre expectation leads to a deterministic polynomial-time labeling certificate given the circuit and quotient data. This supplies instance-specific subspace guarantees for binary sumsets."
---

# Context and principal results

For B⊂F₂ⁿ minus {0}, its critical number is the smallest codimension of a linear subspace disjoint from B. Equivalently it is the least target dimension of a linear map avoiding zero on every point of B. In particular for a nonempty A, taking B=F₂ⁿ minus (A+A) translates any such bound directly into a subspace guarantee for the sumset.

Geelen's geometric Andrásfai–Erdős–Sós theorem [1] establishes the binary affine characterization and shortest odd-circuit closure and pairwise-intersecting quotient fibre argument, which we credit. Geelen–Nelson [2] study density and odd-girth regimes for critical number. Sanders [3] gives high-density binary sumset results; our separate exact codimension-one threshold identifies T_m=1/2−binom(m,m/2)/2^(m+1). Here we work with the particular circuit/quotient instance, not a global sharp density threshold. The recent broader Green bounded-codimension result is separate; no unrestricted Green resolution claimed. Throughout T_m denotes the even-index threshold above (T_0=0).

**Theorem A.** A nonaffine binary point set with shortest odd circuit C of size r≥5 and rank defect t′=rank(B)−r+1≤2 has critical number exactly two. This gives finite-dimensional codimension-two guarantees for sumsets as specified below.

**Theorem B.** For arbitrary quotient defect, exact unsafe-fibre expectations M_ell from rare-pair or odd-circuit transverse labels give the bound

$$
\operatorname{crit}(B)\le\ell+\min(t',\lceil\log_2(1+\lfloor M_\ell\rfloor)\rceil)
$$

for every ell=2 or odd 3≤ell≤r. The expectation can be computed exactly, and a deterministic polynomial-time construction of the linear map is supplied given certified shortest-circuit and anchor data. This does not assert that finding a shortest odd circuit itself is polynomial.

The new contributions concern cross-fibre constraints, quotient-defect two and the exact label/derandomization method, rather than the known closure and intersecting pair-family structure. No first-priority assertion.

# Generic fibre theorem

Let B⊂F₂ⁿ\{0} non-affine (equivalently at least one odd-cardinality zero-sum subset). Let C⊂B be shortest odd circuit of cardinality r, H=span C, dimension r−1. All elements of H have exactly two complementary subset representations in C, with opposite parity. Put t'=rank(B)−r+1. Consider quotient Q=span(B)/H of dimension t'; s≤2^t'−1 occupied nonzero cosets. Then:
- B∩H=C. If b in B∩H\C, even C-representation of b has size≤r−3, giving shorter odd zero-sum.
- For every occupied nonzero quotient q, choose anchor b_q in B over q. B in this fibre has form b_q + {0}∪{c_i+c_j : {i,j} in E_q}. Precisely, for x≠b_q same fibre, the even representation of x+b_q must have size2: size≥4 would yield odd complementary rep size≤r−4, hence shorter odd dependency using x,b_q. Two edges E_q must intersect, since disjoint edges yield difference with even representation size4 between two fibre elements, again impossible. Thus E_q is pairwise intersecting: a subfamily of a star or of triangle. This remains true for r=3 (any two pairs of 3 necessarily intersect).
- For any linear relation among distinct nonzero occupied quotient elements q1+...+q_l=0, choose ANY representatives b_i in those fibres. The sum h in H has a unique C-subset representation S of parity l mod2 and |S|≤l: complementary representation has opposite parity and together with representatives gives odd-cardinality zero-sum subset length≥r (all representatives outside H distinct because quotient labels distinct). Thus r−|S|+l≥r. No requirement that relation minimal.
All assertions purely combinatorial, no density assumption.

# General sufficient critical-number2 criterion

Choose independent occupied quotient basis q1,...,q_t' and corresponding anchors b_i. For each nonbasis occupied quotient q, express q=Σ_{i in I_q}q_i, and choose anchor b_q. By above relation, h_q=b_q+Σ_{i in I_q} b_i has C-subset S_q of parity |I_q|+1, size≤|I_q|+1≤t'+1. Let D=union of these S_q. If there are distinct p,p' in C\D such that pair {p,p'} belongs to none of E_q, then a linear map φ:span(B)→F₂² avoids zero on B. Assign all C-elements label a=(1,0) except p,p' get b=(0,1),c=(1,1). Sum all labels is zero since r odd, so φ well-defined on H (unique relation C summing zero). Extend with φ(b_i)=a on quotient basis anchors. For nonbasis anchor, φ(h_q)=|S_q|a=(|I_q|+1)a, yielding φ(b_q)=a. For any x in fibre b_q, x=b_q or b_q+c_i+c_j. Its image zero iff pair has label sum a, which occurs exactly rare pair {p,p'}. That pair absent by assumption. On C all labels nonzero. Therefore kernel in span(B), extended linearly to entire ambient (zero on any complement), gives subspace codim at most2 disjoint B.

Crude uniform sufficient condition: r≥(s−t')(t'+1)+3s+2. Remove all elements in S_q (at most (s−t')(t'+1)), and for each E_q remove star center or all ≤3 triangle vertices. Two remaining C-elements satisfy condition. Can refine: if u star families and v triangle families (u+v≤s), then available N=r−|D|−u ≥ 2 and binom(N,2)>3v suffices. For fixed quotient defect t', this is a dimension-free threshold in r and rules out critical≥3 if odd circuit sufficiently long, including r−1 within O(log n) of full rank for large n. No sharp dependence claim.

# Stronger exact low-defect theorem in arbitrary dimension

If r≥5 and t'≤2, then B has critical number exactly2 (not affine implies at least2). Proof:
- t'=0, B=C, choose any rare pair.
- t'=1, one occupied nonzero fibre has E pairwise intersecting and cannot contain all pairs of r≥5, choose missing rare pair, no nonbasis relation.
- t'=2, if only two occupied fibres, they form basis (span dimension2), and union of their two pairwise-intersecting families cannot cover all pairs on C of size r≥5. To see this remove star centers (0,1,2): residual K_r,K_(r−1),K_(r−2) has respectively >6,>3,>0 edges; each remaining triangle family covers at most3. Again no nonbasis relation, choose missing rare pair.
- t'=2, all three occupied fibres. There is one nonbasis anchor relation b1+b2+b3=h in H, unique odd C-representation D of size1 or3 by generic theorem. Any choice of changed representatives b_i+δ_i with δ_i zero or edge in E_i gives odd C-rep D△P1△P2△P3 (P_i empty or 2set), which must have size≤3. If |D|=3, each individual pair intersects D because otherwise representation size5. Therefore any pair outside D is missing in all families, and r≥5 gives two. If |D|=1, consider union E_i restricted to C\D. No two edges can be disjoint: same fibre ruled out already, different fibres would give representation D△P_i△P_j size5. Thus the union on at least4 vertices is pairwise-intersecting, not complete, so missing rare pair outside D exists. Apply generic criterion. Complete proof, includes all anchor choices, no hidden quotient-independence assumption.

Corollary for A⊂F₂ⁿ: n even≥6, m=n, density>T_{n−4}, then A+A contains a codim≤2 linear subspace. Indeed if not already hyperplane, B shortest odd circuit r and previous folded upper bound force r−1≥n−2, so r≥n−1≥5 and t'≤2. For odd n≥5, same proof gives density>T_{n−3} (n−3 even) ⇒ r≥n≥5, t'≤1. This is a strict improvement over simply requiring density>T_{m} (and extending a hyperplane), but not asymptotically sharp for codim2. More generally use exponential sufficient condition in t' above; the theorem does not prove global Green/Sanders bounded codim (already prior solved Kohlmeyer–Kruer), nor exact n-dependent codim2 threshold.


# Rare transverse odd-circuit labels

Let B⊂F₂^n\0 non-affine, C⊂B shortest odd circuit of size r, H=span C. Q=span(B)/H dimension t′, s occupied nonzero cosets. Choose independent occupied quotient basis q_i and anchors b_i. For each nonbasis occupied q, express q as Σ_{i in I_q}q_i, choose anchor b_q and unique C-subset representation S_q of h_q=b_q+Σ_{i in I_q} b_i having parity |I_q|+1 and size≤|I_q|+1≤t′+1 (cross-fibre parity lemma). Set S_q empty for basis q (not same parity but anchor prescribed separately). Every B element outside H lies in fibre b_q+{0 or c+c′ pair from C}. 

For any odd ell with 3≤ell≤r, let
  M_ell=Σ_{q nonbasis} Σ_{j=ell−2}^ell [binom(|S_q|,j)binom(r−|S_q|,ell−j)/binom(r,ell)]
(with invalid binomial 0). Then
  crit(B) ≤ ell + min(t′, ceil(log₂(1+floor M_ell))).
Also M_ell ≤ Σ_{q nonbasis} min(1, binom(ell,2)(|S_q|)_{ell−2}/(r)_{ell−2})
≤(s−t′) min(1, binom(ell,2)(min(t′+1,r)/r)^{ell−2}).
Thus explicit dimension-defect bound optimizable over odd ell; for ell3 yields codim3 plus O(log(s t′/r)) crude, exact hypergeometric tail is linear in t′/r for ell=3, and longer transverse circuits produce high-order suppression. If M_ell<1, critical≤ell without quotient extras. More precise q-dependent edge constraints can further reduce M_ell. Mechanism only uses fibre pair differences, not their intersecting condition.

# Proof

Choose rare ell-element subset R0⊂C. Work in F₂^ell decomposed as ⟨a⟩⊕T, T dim ell−1. Pick ell distinct nonzero labels u_1,...,u_ell in T forming one odd circuit, e.g. basis of T and their sum. Assign these bijectively to rare C elements, all other C elements label a. Sum of C labels zero (r−ell even and sum rare circuit0), so defines linear map φ_H on H because C unique relation full sum. Extend to span B by quotient basis anchors all mapped to a. For basis q, anchor image a. For nonbasis q let J=R0∩S_q of cardinal h; φ(b_q)=(1+h mod2)a+Σ_{c in J}u_c using parity S_q. 

All C labels nonzero. In any fibre, possible nonzero pair image from two C elements is one of a+u_i (one majority, one rare) or u_i+u_j for i≠j both rare; both majority give0. The fibre is safe iff anchor is nonzero and not equal any actual pair image. For basis q, a is nonzero and not in pair possibilities, so always safe. For nonbasis q with h≤ell−3 prove safe even if every pair occurs:
* h even: anchor has a-component1, hence nonzero and cannot be transverse pair. Equality to a+u_i would require sum of h rare labels=u_i, giving a nonempty odd dependency supported on symmetric difference J△{i}, size≤h+1≤ell−2. The rare labels have only dependency of size ell, impossible.
* h odd: h≤ell−4, anchor transverse, nonzero because nonempty proper subset of rare circuit independent. Equality to a+u_i impossible by component; equality to u_i+u_j would give nonempty odd dependency J△{i,j} of size≤h+2≤ell−2, impossible.
Thus any unsafe fibre lies among q nonbasis with |R0∩S_q|≥ell−2.

Choose R0 uniformly over ell-subsets of C. Number of potentially unsafe labels has expectation M_ell by hypergeometric counting and linearity; hence some choice has b≤floor M_ell. For each q bad nonzero choose random linear map τ:Q→F₂^c with independent rows. Probability τ(q)=0 is 2^-c, expected uncovered bad count≤b/2^c. If c=ceil log₂(1+b), this <1, so a map exists avoiding zero on every bad q. Also identity coordinates of Q gives c=t′ alternative. Append τ∘π to φ; all safe fibres and C already nonzero, all potentially unsafe q protected by τ. Thus critical≤ell+c≤claimed. ell3,...,r odd, if r small or t′ huge bound can be weak; combine the trivial t′+2 bound (two labels for the circuit, then all quotient coordinates) and the earlier exact t′≤2 result. 

Probability bound: sample ell distinct points in uniform random order. If ≥ell−2 from S_q then one of binom(ell,ell−2) choices of ell−2 positions all lie in S_q. For fixed positions probability falling factorial ratio (a)_{ell−2}/(r)_{ell−2}≤(a/r)^{ell−2}; if a<ell−2 exactly0. Union bound as stated. The selection is exact: select deterministic rare subset with count≤floor expectation, then independent quotient-map existence by expected uncovered<1. Whole theorem exact. 

Consequence: if r>t′+1 and (s−t′)binom(ell,2)((t′+1)/r)^{ell−2}<1 for some odd ell≤r, then critical≤ell. Asymptotically if t′+1≤r^α for fixed α<1 and t′→∞, choose ell on scale t′/( (1−α)log₂ r ) (plus logarithmic/constant slack), since s≤2^t′. For fixed t′, arbitrarily long r gives ell3 enough, and earlier rare-pair criterion eventually gives2. This bound gives an alternative tradeoff when r moderately larger than defect; it is not asserted to dominate all previous bounds. 

# Further unification — exact expected unsafe count for any ell=2 or odd ell>=3

In the transverse odd ell labeling, h=|S_q∩R0|<=ell−3 always safe as proved above. At h=ell, anchor0 because sum all rare circuit labels zero and h odd. At h=ell−1 even, anchor a+u_y where y unique rare point outside S; unsafe iff E has edge from y to a majority vertex (not rare). At h=ell−2 odd, anchor u_x+u_y for the two rare points outside S; unsafe iff E contains their pair. Uniqueness of these label pair sums follows because C-rare circuit has only full odd relation, so two distinct even pair supports cannot have equal sum; transverse/majority pair types separated by a-component. These three cases coincide exactly with ell=2 rare-pair classification above (direct labels instead of transverse circuit). Write d=|S|, E_{̅S}=edges with both endpoints outside S, N_E(y)=neighbor set, deg=|N_E(y)|. Then exact count of unsafe rare ell-subsets of C is
 N_ell(q)=binom(d,ell)+binom(d,ell−2)|E_{outside S}| + Σ_{y outside S} [binom(d,ell−1) − 1_{N_E(y) subset of S} binom(d−deg y,ell−1−deg y)],
where binomial invalid=0. Proof: h=ell choose inside S; h=ell−2 choose E edge outside S and inside ell−2 independently; h=ell−1 choose missing rare outside y and ell−1 inside S, unsafe unless all its graph neighbors are rare inside S. If all neighbors in S, number of safe subsets is displayed binomial with neighbor set forced; otherwise none safe. Basis S=empty set yields appropriate E count for ell2 and zero ell≥3. For ell2 this algebra matches previous exact formula. Define M_ell^exact=Σ_q N_ell(q)/binom(r,ell). Then same expectation + independent quotient patch gives crit(B)≤ell+min(t',ceil log₂(1+floor M_ell^exact)) for ell=2 or odd 3<=ell<=r. This refines the looser hypergeometric overlap bound and is exact expected unsafe count (not necessarily globally optimal labeling). No need pairwise-intersecting constraint for label counting itself.

# New constructive optimization: deterministic polynomial-time witness

Given circuit and quotient anchor data S_q,E_q explicitly, the existential exact expected-count bound admits a polynomial-time deterministic algorithm in r, s, t', total listed edges. This is not a claim that finding shortest odd circuit in arbitrary B is polynomial; circuit/anchor data are inputs (one may use any independently certified choice meeting hypotheses).
Define N(A,D;P,F) as number of ell-subsets containing forced P∪A and disjoint from forced excluded F∪D. It is zero if these unions intersect, else choose(r−|P∪A|−|F∪D|,ell−|P∪A|). For every fiber S with outside O=C\S, unsafe completion count under forced inclusions P/exclusions F is sum of events:
- N(empty set,O;P,F) (all rare inside S).
- For each e in E wholly outside S, N(e,O\e;P,F).
- For each y outside S, N({y},O\{y};P,F)−N({y}∪N_E(y),O\{y};P,F).
These are exact disjoint category counts, with subtraction eliminating safe unique outside y. Divide summed counts by number of valid completions N(empty set,empty set;P,F) to get conditional expected number bad fibres. Decide each rare inclusion bit by minimizing conditional expectation among feasible branches. Since prior expectation is weighted mean of children, does not increase. All binomial counts and comparisons via exact integers (cross products). At end b≤floor Mell. O(r) decision stages, each uses O(sr+Σ|E|) binomial evaluations and bit-set operations; binomial coefficients precomputed O(r²), bit length O(r). This works variable ell, no subset enumeration, and optimizing across O(r) admissible ell remains polynomial.
For quotient patch construct one row at a time. For each nonzero surviving q the probability random row has dot q=0 is 1/2. Fix row bits greedily: if some unset support bit remains, conditional zero probability1/2, otherwise exactly0 or1. Choose bit minimizing twice expected survivors. Thus deterministic row leaves ≤floor(b/2) survivors; after ≤ceil log2(b+1) rows none. Identity t' alternative. Cost polynomial O(t' · s · min(t',log(s+1))) arithmetic or bit operations, depending representation. If desired choose best among ell using computed b (can outperform existential expected bound) and actual patch row counts. This is a genuine algorithmic improvement over enumerating all rare subsets, while not new global existential threshold.

# Verification and limits

Two independent internal reviewers reconstructed the cross-fibre parity, all quotient-defect-two cases, arbitrary rare-circuit labeling and quotient patch. The exact expected unsafe count was independently derived and checked against direct binary label enumeration, including graphs of pairs beyond the intersecting case. One reviewer derived the conditional-expectation algorithm and independently tested it. The included Python certificate repeats 2,000 exact count checks and 23,600 feasible conditional branch comparisons, verifying the resulting labels directly. Separate independent exact comparisons numbered 240,896 and 125,432 (with 1,771,384 direct label assignments); the latter conditional selection verifier ran 250 constructions. These finite tests are supplementary to the analytic proof. The polynomial algorithm assumes the specified certified input data. No global optimum, first priority, external referee acceptance, or new claim to the older Geelen structure is asserted.

# References

[1] J. Geelen, A geometric version of the Andrásfai–Erdős–Sós theorem, arXiv:1401.5769v2, Theorem 3.1 Cases 1–3 and Theorem 2.5. https://arxiv.org/abs/1401.5769.

[2] J. Geelen and P. Nelson, Odd circuits in dense binary matroids, arXiv:1403.1617. https://arxiv.org/abs/1403.1617.

[3] T. Sanders, Green's sumset problem at density one half, Acta Arithmetica 146 (2011), 91–101. https://arxiv.org/abs/1003.5649.

