# Sign imbalance at height three: exact coincidence transfer and a complexity obstruction to Soukup's Conjecture 5.2

Blake Stone — January 1, 2027

## Abstract

We give an exact two-domino-tableau construction that converts the difference of two linear-extension counts, for posets differing only in the attachment of one leaf, into the signed imbalance of a single connected height-three poset. Consequently the recently announced coincidence theorem of Bergamo implies that deciding sign balance is C_=P-complete under deterministic many-one reductions, even on such height-three posets with exactly two domino tableaux. Strict positivity of the signed imbalance, relative to a supplied natural labelling, is PP-complete in the same class. In particular, if the ordinary nonnegative sign-imbalance function belonged to #P, the polynomial hierarchy would collapse to its second level. This gives a conditional resolution of Soukup's Conjecture 5.2 under the standard noncollapse hypothesis. The key gadget is a diamond, with its two opposite-parity pairings. The earlier height-two hardness of computing sign imbalance, and the height-two coincidence theorem used as input, are expressly credited. No unconditional separation of counting classes is claimed.

## 1. Statements and exact antecedents

For a finite poset P on n vertices with a specified bijection of its ground set to {1,...,n}, write

    s(P)= Σ_{π∈LE(P)} sgn(π),       si(P)=|s(P)|,

where each linear extension is represented by the permutation of the assigned labels in extension order. The absolute value si(P) is independent of the chosen labelling; s(P) depends on the labelling, and changing all labels by a permutation changes s(P) by that permutation's sign. A natural labelling is one respecting the partial order.

Soukup, *Complexity of sign imbalance, parity of linear extensions, and height 2 posets*, [arXiv:2311.02203v1](https://arxiv.org/pdf/2311.02203), §5.3, Conjecture 5.2, explicitly conjectures that the nonnegative function Sign Imbalance is not in #P. Soukup's §5.3 already notes that expressing it by an absolute difference of #P counts does not show membership in #P. His Theorem 1.1 credits Stachowiak's older #P-hardness and his Lemma 3.3 identifies non-sign-balanced height-two posets by their unique domino tableaux. The zero test on height-two posets is polynomial-time by that lemma and Theorem 1.2 at k=1. Our height-three construction is in contrast to that height-two zero test; we do not claim the older evaluation hardness as new.

The new input on linear-extension coincidences is William Bergamo, *Comparing linear extension counts at height two*, December 15, 2026, [actual PDF](https://www.alphaxiv.org/abs/2612.linear-extension-counts-height-two.pdf), DOI 10.83249/52jf-qy22, Theorem 1 on p.1. The paper explicitly has the following promised input shape: a connected height-two poset Q and two distinct maximal elements p_0,p_1, and Q_j obtained by adding one new element below p_j, incomparable to all other elements of Q. Its actual theorem states that testing e(Q_1)=e(Q_0) is C_=P-complete and testing e(Q_1)>e(Q_0) is PP-complete under deterministic polynomial-time many-one reductions. The proof in §6, p.6, gives e(Q_1)−e(Q_0)=λg(x) for a strictly positive real λ depending on the instance, where g is the original GapP function. No algorithm to evaluate λ is needed. Bergamo expressly describes the draft as not peer reviewed and provides its formal and computational verification scope in §7; we use the stated result as a black-box preprint theorem, not a claim of independently validating its formalization. The elementary transfer below is unconditional, and the complexity hardness corollaries depend only on that theorem. The related Chan–Pak coincidence problem and Igor Pak's December 31, 2026 manuscript [P26] are credited.

We use C_=P={L : for some g∈GapP, x∈L iff g(x)=0} and PP via the strict positivity condition g(x)>0. The complement class of C_=P is written coC_=P. The use of equality/strict-comparison hardness, rather than mere Turing hardness of evaluating e(P), is essential here.

**Theorem 1 (exact combinatorial identity).** For every finite poset Q and distinct maximal elements p_0,p_1 of Q, let Q_j add a new minimal leaf below p_j only. There is an explicit connected poset R=R(Q;p_0,p_1) of height exactly three, with 2|Q|+4 elements and a polynomial-time computable natural labelling such that

    s(R)=e(Q_1)−e(Q_0),     si(R)=|e(Q_1)−e(Q_0)|.        (1)

Moreover R has exactly two domino tableaux, and the contracted posets are respectively Q_1 and Q_0 with a new unique bottom element. The construction and identity require no complexity or transcendence assumption.

**Theorem 2 (using Bergamo's announced theorem).** Under the stated leaf-coincidence and comparison theorem [B26]:
* Sign Balance, the decision problem si(P)=0, is C_=P-complete under deterministic polynomial-time many-one reductions, even for connected height-three posets having exactly two domino tableaux.
* Its complement si(P)>0 is coC_=P-complete on the same promise.
* Strict positivity s(P)>0 for a naturally labelled poset is PP-complete on the same promise.
* If the ordinary absolute Sign Imbalance function si belongs to #P, then C_=P=coNP and PH=Σ_2^P=Π_2^P. Thus under the usual assumption that the polynomial hierarchy does not collapse to level two, Soukup's Conjecture 5.2 holds (even for the above height-three instances).

The first three claims are ordinary completeness results relative to the cited exact many-one reduction, not new claims about equality at height two. The last conclusion is conditional, as no unconditional #P separation is asserted.

## 2. Domino cancellation, including the sign

We recall the classical domino cancellation [R92,St97,S23] in the even-size form used here. For a linear extension of an even-sized poset, group consecutive elements into pairs at positions (1,2),(3,4),... . If the first pair of incomparable elements occurs, swap its two entries. Because they are adjacent and incomparable, this produces a valid linear extension of opposite parity. The selected first incomparable pair remains the same, so this is an involution. All such extensions cancel in the signed sum.

The survivors pair comparable elements in every consecutive pair. A comparable consecutive pair must be a cover, since any strict intermediate element would need a position strictly between them. Thus each survivor yields a perfect matching of cover pairs, oriented from lesser to greater. A domino tableau is such a matching for which some linear extension has those consecutive pairs; equivalently the relation on its contracted pairs, generated by all comparisons between elements of different pairs, has no directed cycle. In one direction an extension ordering the pairs gives an acyclic quotient. Conversely a linear extension of an acyclic quotient orders the pairs so that concatenating their internal lower-then-upper orders gives a linear extension of the original poset. This establishes a bijection between extensions adapted to a given valid tableau and linear extensions of its quotient poset.

All extensions adapted to a fixed tableau have the same parity. Indeed any ordering of the two-element blocks differs from any other by a permutation of blocks, and interchanging two length-two blocks makes four singleton transpositions, hence preserves parity. The internal order in each comparable pair is fixed. Denote this common sign relative to the supplied labelling by ε(M). For the even-size case, the classical formula is therefore

    s(P)= Σ_{M domino tableau} ε(M) e(P/M).             (2)

This is Soukup [S23, Lemma 3.1] with a specified label sign and no absolute value until the end. All steps are included to avoid confusing signed and absolute imbalance. Multiple domino tableaux may have opposite signs, and this is exactly the mechanism we need.

## 3. The forced doubled core and the diamond

Start with any Q as in Theorem 1. For each x∈Q introduce two distinct vertices x^- and x^+. On these 2|Q| vertices impose the strict relations

    x^- < x^+                     for every x,
    x^- < y^+                     whenever x is covered by y in Q.   (3)

There are no other relations among core vertices except those implied by transitivity. In fact the latter adds none in (3), since every such edge goes from a lower to an upper core vertex. This is the doubled core of Soukup's Lemma 3.3 with the good relation set consisting of the diagonal and the covers of Q. We use exactly this classical construction, then add a new four-vertex gadget.

Introduce new vertices a,b,c,d with diamond relations

    a<b<d,       a<c<d,       b and c incomparable.     (4)

Add

    a < x^+ for every core x,
    b < p_0^+,
    c < p_1^+.                                         (5)

Take transitive closure of (3)–(5). No relation from a core vertex to a diamond vertex, and no relation from a diamond vertex to a core lower vertex, results from this closure: all paths leaving the diamond for the core end at an upper core vertex, which has no outgoing edge. All paths from core lower vertices end at upper core vertices. Thus core lowers remain incomparable with all diamond vertices and with one another, and are comparable only to core uppers. The only possible non-cover diamond comparison inside the diamond is a<d. Relations a<p_j^+ can be transitive consequences of the respective b or c edges, but this is immaterial for the order on R.

The result is a finite poset, since the displayed graph is acyclic. Every chain has at most three elements: its only possible length-three chains begin at a, then b or c, then either d or an indicated core upper vertex. The chain a<b<d realizes length three. The cover graph is connected. Each core lower has its own edge to the corresponding upper, every core upper is comparable to a, and the diamond is connected; replacing comparability edges by their cover chains preserves connectedness. The relations are computable in polynomial time from an order matrix of Q, or directly from its cover diagram. We have not used height two of Q; the doubled core is height two even when Q has greater height.

### 3.1. Every domino tableau matches the core internally

Consider any matching into comparable pairs of all vertices of R, in particular any domino tableau. Each of the |Q| core lower vertices can only be matched to some core upper vertex. Since there are exactly |Q| upper core vertices, all must be consumed by these pairings, leaving no matching edge between a diamond vertex and the core. Thus the core matching gives a bijection x↦y of Q with x≤y in Q, by (3).

Such a bijection must be the identity: following any cycle x_1↦x_2↦...↦x_k↦x_1 gives a cyclic chain of weak inequalities. Antisymmetry forces every element of that cycle equal, so all cycles are fixed points. Hence the only possible core matching is

    M_core = { {x^-,x^+} : x∈Q }.                      (6)

Conversely this matching is valid in the doubled core and its quotient is Q, because the inherited comparisons are exactly the covers supplied in (3) and their closure.

In the diamond, b and c are incomparable. The pairing {a,d},{b,c} is therefore impossible (and a,d would not be a cover in any case). The only two possible complete pairings are

    M_+ = M_core ∪ { {a,b},{c,d} },
    M_- = M_core ∪ { {a,c},{b,d} }.                    (7)

No other matching of comparable elements exists, so to prove that these are exactly the two domino tableaux it remains only to verify their quotients are acyclic.

### 3.2. Both quotient posets and their counts

For M_+ denote the first diamond pair {a,b} by D and the second pair {c,d} by L; the core pairs are named x for x∈Q. The diamond relations give D<L. The relations a<x^+ give D<x for every x in Q. The edge b<p_0^+ is redundant in the quotient because D<p_0 already holds. The remaining edge c<p_1^+ gives L<p_1. There are no other independent comparisons from L to core vertices, and no comparisons from core vertices back to D or L. The core comparisons are the original Q order. Since p_1 is maximal, the new L is incomparable with all other core vertices, just as in the definition of Q_1. Any comparison generated by transitive closure originates from the listed ones; the fact that p_1 is maximal prevents new successors of L beyond p_1. Thus R/M_+ is precisely the ordinal sum of the singleton D followed by Q_1. In particular it is acyclic and

    e(R/M_+)=e(Q_1).                                   (8)

For M_- use D={a,c}, L={b,d}. Now the edge c<p_1^+ is redundant via D<p_1, and b<p_0^+ places L below p_0 only. The quotient is correspondingly the ordinal sum of D followed by Q_0, with

    e(R/M_-)=e(Q_0).                                   (9)

These quotient descriptions prove the validity of both tableaux. They also identify the crucial feature: a in the first pair makes that pair a global minimum, regardless of which middle vertex was paired with it. Exactly one of the leaf-attachment comparisons then survives as a nonredundant constraint of the other pair. Every linear extension of the corresponding Q_j gives a valid sequence of contracted blocks after the unique bottom D; no multiplicity from interleaving D remains.

### 3.3. A natural labelling with equal and opposite signs

Label the diamond in order a=1, b=2, c=3, d=4. Choose any linear extension x_1,...,x_t of Q, computably by repeatedly removing a minimal element. Assign subsequent labels to the core in the order

    x_1^-, x_1^+, x_2^-, x_2^+, ... , x_t^-, x_t^+.

This is a natural labelling of R: all core comparisons in (3) go forwards in the chosen sequence, all edges (5) go from one of the first four labels to a later label, and (4) is respected. In particular the ordering a,b,c,d followed by the listed core pairs is one linear extension adapted to M_+, and has permutation sign +1. The analogous ordering a,c,b,d followed by the identical core pairs is adapted to M_-, and differs by one adjacent swap of b and c, so has sign −1. These two sequences respect every relation (3)–(5); the diamond's full order comes before the core, which is allowed. As explained in §2, ordering the length-two blocks differently does not change the sign. Consequently ε(M_+)=+1 and ε(M_−)=−1.

Finally apply the exact classical cancellation (2) and (8)–(9):

    s(R)= (+1)e(Q_1) + (−1)e(Q_0).

Taking absolute values gives the second part of (1). This proves Theorem 1 with an explicit natural labelling, a connected height-three poset, and exactly two domino tableaux. QED.

## 4. Complexity implications

For any naturally labelled poset P, the number of even linear extensions and the number of odd linear extensions are each #P functions: guess a canonical binary encoding of a permutation, reject malformed or inadmissible permutations, and compute permutation parity in polynomial time. Their difference s(P) is therefore GapP. Consequently s(P)=0 (equivalently si(P)=0) is in C_=P and s(P)>0 is in PP. These upper bounds hold without a promise on height or number of tableaux; they also hold when restricted to the promised class.

For hardness, use precisely the leaf-position equality/strict-comparison instance (Q,p_0,p_1) of Bergamo's Theorem 1. It has connected height-two Q, two distinct maximal elements, and the two posets Q_j differ only by the placement of one leaf below p_j. Applying Theorem 1 gives a single R of height three with

    e(Q_1)=e(Q_0) ⇔ si(R)=0,
    e(Q_1)>e(Q_0) ⇔ s(R)>0

for the natural labelling supplied by the reduction. The construction is deterministic and polynomial-size, and outputs exactly the promised two-tableau shape. Thus the cited many-one completeness results transfer directly. A deterministic many-one reduction preserving zero automatically also preserves its complement as a decision language. This proves the first three claims of Theorem 2.

The important point is that the output is one poset R, not a difference of two oracle evaluations. The absolute imbalance eliminates the labelling issue in the equality claim, while the explicit natural labelling preserves the direction of comparison.

### 4.1. A conditional non-#P conclusion

Suppose, contrary to the complexity prediction of Soukup's Conjecture 5.2, that si(P) has an ordinary #P interpretation even on the constructed height-three instances (or on all posets). Its zero set on those instances is then in coNP: its complement is witnessed by an accepting computation of the putative #P machine. Since the construction always outputs a promised instance, this suffices even for an interpretation whose guaranteed correctness is only on the specified class. The above C_=P-hardness of the zero set implies

    C_=P ⊆ coNP.                                      (10)

Conversely every coNP language is a zero set of a #P function counting witnesses for its complement, so coNP⊆C_=P. Therefore C_=P=coNP.

For completeness this equality forces a second-level collapse of PH, not just an informal unlikely inclusion. Suppose L∈P^#P, witnessed by a deterministic polynomial-time machine that can query an ordinary #P oracle (or finitely many such fixed functions). On any input, nondeterministically guess the binary answers to all queries on a purported accepting computation. There are polynomially many queries, of polynomial length, and each answer has polynomial bit length because a #P machine has polynomially bounded nondeterminism. Simulate the deterministic machine using these answers, accepting the guessed transcript only if it follows the machine and terminates with acceptance. For each queried string y and guessed integer z, check the exact equality f(y)=z. This is a C_=P predicate: the nonnegative binary integer z, of polynomial bit length, is itself a #P function of its encoding (guess sufficiently many random bits and accept exactly the integers below z), so f(y)−z is GapP. By (10) equality is in coNP.

The complete verification of the polynomial list of equalities is a polynomial-time computation with an NP oracle (the complements of the equalities); alternatively their conjunction is in coNP. Together with the outer polynomial-size existential guess this proves L∈NP^NP=Σ_2^P. The same argument applies to the complement of L, since P^#P is closed under complement. Therefore

    P^#P ⊆ Σ_2^P ∩ Π_2^P.

Toda's theorem places PH inside P^#P. Since Σ_2^P and Π_2^P themselves are levels of PH, the displayed inclusion forces Σ_2^P=Π_2^P and PH=Σ_2^P. This is the asserted collapse.

Under the ordinary hypothesis PH≠Σ_2^P, the absolute sign imbalance cannot be a #P function. This is a conditional resolution of the conjecture, using the stated recent coincidence theorem and the standard noncollapse assumption. It does not purport to prove unconditionally that two standard complexity classes differ. Nor does it assert that absolute imbalance is always GapP: the signed imbalance is visibly GapP, but taking absolute values is not a general unconditional GapP closure theorem.

## 5. Scope and verification

The four new diamond vertices are the only non-core gadget. The construction works for arbitrary finite Q with the specified maximal attachment targets, but for the completeness consequence we use exactly the bounded-height-two input supplied by [B26]. Its theorem was checked at the actual source, not inferred from an abstract claim about unrestricted equality. The unique-matching core is directly credited to Stachowiak/Soukup. The exact doubling-plus-diamond transfer, the height-three zero and sign complexity, and the complexity consequence for Soukup's ordinary absolute imbalance are the new conclusions.

We do not claim first #P-hardness of sign imbalance evaluation, nor first complexity result for linear-extension coincidence. We make no bounded-degree claim for the output R: the apex-like element a is comparable to every core upper element. The result does not establish or disprove Ruskey's Hamiltonian-path conjecture, or Chan–Pak's separate height-two value-set almost-completeness conjecture. The present proof avoids reliance on a probabilistic reduction, on approximate counts, or on the magnitude of Bergamo's positive scaling factor.

## Exact finite diagnostics

The standalone Node.js file `SoukupSignImbalanceDiamondDiagnostic.js` independently computes the signed extension sum of R by a subset dynamic program, using the incremental inversion parity as each next label is appended. It enumerates all distinct naturally labelled partial orders generated by forward comparisons on sets of size two through five, and all pairs of distinct maximal elements (in increasing label order), and compares the signed sum to the direct difference of the two extended poset counts. It also independently counts complete pairings by cover edges, verifying exactly two. The replay reports `PASS signed domino leaf transfers: 786; zero: 223; positive: 371; negative: 192`. All values in this finite range are exact safe integers. This is a finite verification fixture; the complete identity is proved combinatorially above.

## References

[S23] David Soukup, *Complexity of sign imbalance, parity of linear extensions, and height 2 posets*, arXiv:2311.02203v1, https://arxiv.org/pdf/2311.02203 . Actual §5.3 p.8 Conj.5.2 on nonmembership of Sign Imbalance in #P; Lemma 3.1 p.4 domino tableau cancellation and Lemma 3.3 pp.5–6 doubled-core construction attributed in part to Stachowiak, and Theorem 1.2 p.2 for the height-two sign-balance zero test.

[St97] Grzegorz Stachowiak, *Finding parity difference by involutions*, Discrete Mathematics 163 (1997), 139–151. Prior #P-hardness of imbalance evaluation and doubled-core antecedent.

[R92] Frank Ruskey, *Generating linear extensions of posets by transpositions*, J. Combin. Theory Ser. B 54 (1992), 77–101. Prior parity involution.

[B26] William Bergamo, *Comparing linear extension counts at height two*, December 15, 2026, DOI 10.83249/52jf-qy22, [actual PDF](https://www.alphaxiv.org/abs/2612.linear-extension-counts-height-two.pdf), [landing page](https://www.alphaxiv.org/abs/2612.linear-extension-counts-height-two). Exact Theorem 1 p.1 and proof p.6 explicitly concern a connected height-two core, distinct maximal targets, and the two posets differing only in the placement of a single minimal leaf; deterministic many-one C_=P/PP completeness and sign-preserving positive factor. The article reports that it is a research draft not peer reviewed, with Lean proof and check scope in §7. It is the explicit recent black-box complexity input used here.

[P26] Igor Pak, *Linear extension numbers of posets of height two*, December 31, 2026, [actual Hexagon preprint 2612.13580v1](https://hexagonmath.org/pdf/2612.13580v1), Thm.1.1 and Lemma 2.2. Recent related work using Bergamo's construction for many distinct linear-extension values and differences; the present transfer uses Bergamo's exact signed gap rather than merely count magnitudes.

[CP24] Swee Hong Chan and Igor Pak, *Computational complexity of counting coincidences*, arXiv:2308.10214, cited by Bergamo as the prior coincidence conjecture. Not claimed solved anew here.

[FFK94] Stephen A. Fenner, Lance J. Fortnow and Stuart A. Kurtz, *Gap-definable counting classes*, J. Comput. System Sci. 48 (1994), 116–148. GapP and its zero/sign decision classes.

[T91] Seinosuke Toda, *PP is as hard as the polynomial-time hierarchy*, SIAM J. Comput. 20 (1991), 865–877. Classical inclusion PH⊆P^#P used in the conditional complexity consequence.

Broad own-repository searches for Bergamo/sign imbalance, Soukup sign balance, domino tableaux and C_=P sign imbalance found no matching theorem; direct current source searches found Soukup's explicit conjecture and the distinct recent Bergamo and Pak results. Independent full mathematical reconstruction passed. Current, historical, broad own-repository and refreshed raw priority checks found no matching height-three sign-balance complexity transfer beyond the directly credited antecedents; the Bergamo theorem remains the explicitly stated recent preprint input.
