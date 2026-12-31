# Sharp leading asymptotic lettericity of a uniform random graph

Sean Mandrick and Vincent Vatter, "Bounds on the Lettericity of Graphs," Electronic Journal of Combinatorics 31(4) (2024), #P4.53, DOI10.37236/12411, arXiv:2305.02920, explicitly ask how many letters can be saved in a random graph (printed p2). Their Proposition 1 identifies the relevant repeated-letter pattern; Propositions 4 and 5 and Theorem 6 give an upper bound of approximately 2 log₂ n+2 log₂log₂ n on the savings of almost all graphs. Their worst-case construction saves approximately (1/2)log₂n letters. Vatter's 2025 Permutation Patterns conference slides explicitly retain this interval as the typical-lettericity question. We close the leading asymptotic for the uniform random graph. The worst-case extremal lettericity question of Petkovšek remains separate and is not resolved here.

Primary actual published PDF: https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i4p53/pdf . Author 2025 talk: https://vincevatter.com/talks/2025-pp-lettericity/ .

## 1. Theorem

Let G_n∼G(n,1/2) and let ℓ(G) denote lettericity, namely the smallest alphabet size of a decoder-lettering of G in the sense below. Write S_n=n−ℓ(G_n), L=log₂n. With probability tending to one,

    floor(2L−2log₂L−10) ≤ S_n < ceil(2L+log₂L+5).

Moreover,

    E S_n = 2log₂ n + O(log₂log₂ n),
    S_n/log₂ n → 2 in probability.

In particular ℓ(G_n)=n−(2+o(1))log₂ n both in probability and in expectation, in the sense of the savings n−ℓ. The coefficient 2 is sharp. The lower bound uses only nested repeated-letter patterns and is the principal new result. The upper bound is a slightly refined first moment using the source's structural reduction and counting argument; we explicitly credit those antecedents. We do not determine the finer second-order term or the extremal deterministic bound.

## 2. Nested witnesses and edge constraints

For a finite alphabet Σ and decoder D⊆Σ×Σ, a word w of length n represents the graph on its n positions by putting an edge between i<j precisely when (w_i,w_j)∈D. Thus two vertices bearing the same letter need not be twins in the graph: other positions may intervene between them. This is the exact source definition.

Fix a positive integer k with 2k≤n, and choose an ordered tuple of distinct vertices arranged as k ordered pairs (a_i,b_i), 1≤i≤k. Consider the nested word

    1 2 ... k  k ... 2 1,

representing vertices in the order a_1,a_2,...,a_k,b_k,...,b_2,b_1. Call this tuple successful if its induced subgraph is representable by that word. For each i<j, the four possible edges between outer pair i and inner pair j have exactly two equality constraints:

    edge(a_i,a_j)=edge(a_i,b_j),
    edge(b_i,a_j)=edge(b_i,b_j).

Indeed a_i precedes both a_j,b_j, so the first two edges use decoder entry (i,j); both a_j,b_j precede b_i, so the latter two use (j,i). Conversely these equalities determine a consistent choice of both decoder entries. The within-pair edge a_i b_i determines the entry (i,i), without restriction. Constraints from distinct unordered pairs of letters use disjoint edge bits, and within a fixed pair of letters the two equality constraints also use disjoint bits. Hence the success probability of a fixed tuple is

    p_k=(1/2)^(2 binom(k,2))=2^(-k(k−1)).

If a tuple is successful, insert every graph vertex outside the tuple into the central gap between the a's and b's, using a distinct fresh letter for each such vertex; choose any order of these singletons. For each old repeated letter i and new singleton letter j, the edge from a_i to the singleton and the edge from the singleton to b_i are encoded by distinct ordered decoder entries (i,j) and (j,i); no constraint arises. Edges among singletons each use an entry not specified elsewhere, so they can be encoded independently. The graph then uses exactly n−k available letters, and S_n≥k. This is the nested special case of Mandrick–Vatter Proposition 1; we use their construction directly.

## 3. Second moment with arbitrary overlaps

Let T be the set of all (n)_(2k)=n(n−1)...(n−2k+1) ordered tuples, using the order (a_1,b_1,...,a_k,b_k) as a convention for indexing T. Let Z count the successful tuples. Then E Z=|T| p_k>0. We bound its normalized second moment by classifying any two tuples t,t' according to their common vertex set W, s=|W|.

Let E_t,E_t' be their success events. These depend only on edges inside the respective tuple vertex sets. Condition on all graph edge bits with both endpoints in W; call this vector U. Outside these shared edge bits the two sets of used edge variables are disjoint and independent, even if they share one endpoint. Thus the events are conditionally independent given U.

Inside a fixed tuple's constraints, each equality uses two edge bits and no edge bit belongs to more than one equality. Let r_t(W) be the number of its equality constraints for which both participating edge bits are in U. The other constraints have either one bit in U or neither, and given U each holds with probability 1/2 independently of the other constraints (the still-random bits are disjoint). Let I_t(U) be the indicator that all its r_t(W) fully shared constraints hold. Consequently the conditional success probability is exactly

    Pr(E_t | U)=p_k 2^(r_t(W)) I_t(U)
               ≤ p_k 2^(r_t(W)).

There is no assumption here that the two tuples use the same pairing or order on W. Taking expectation after conditional independence gives

    Pr(E_t∩E_t') ≤ p_k 2^(r_t(W)) E Pr(E_t'|U)
               = p_k² 2^(r_t(W)).

We now bound r_t(W) for every W. Let c be the number of t-pairs with both vertices in W, and h the number with exactly one vertex there; then 2c+h=s. An equality of the nested type compares the two edges from one outer-pair endpoint to both inner-pair endpoints. In order to be completely supported on W it requires both endpoints of the inner pair and the specified outer endpoint in W. For two completely included pairs there are both equalities, giving at most 2 binom(c,2)=c(c−1). Between a complete pair and a partially included pair, there is at most one such equality (only if the partial pair is outer); giving at most ch. Two partial pairs cannot yield any equality fully supported on W. Hence

    r_t(W) ≤ c(c−1)+ch = c(s−c−1) ≤ s²/4,

where the last inequality follows from c(s−c)≤s²/4, including c=0. Thus the success-event joint ratio is always bounded by 2^(s²/4). This elementary conditional analysis is the key new overlap estimate.

Choose t,t' independently uniformly from T. By symmetry, conditional on the first tuple, the probability of s≥1 common vertices is bounded by choosing s of the 2k positions of t' required to be occupied by vertices of t, and then allowing any ordered selection of those s vertices. The denominator for the selected positions is (n)_s. Specifically

    Pr(|W|=s) ≤ Pr(|W|≥s)
              ≤ binom(2k,s) (2k)_s/(n)_s
              ≤ binom(2k,s) (2k/(n−2k))^s

for n>2k. This is an upper bound even if additional overlaps occur. At zero overlap the two events are independent. Therefore

    Var(Z)/(E Z)²
      = (E Z²)/(E Z)²−1
      ≤ Σ_(s=1)^(2k) binom(2k,s)
                      (2k/(n−2k))^s 2^(s²/4).                  (1)

The same bound would follow using a rank comparison of pairs of equality constraints, but the conditioning argument avoids any need to classify alternating cycles or compatible pair matchings.

## 4. The logarithmic window lower bound

Set k=floor(2L−2log₂L−10). For sufficiently large n this is positive, k∼2L, and n>2k. Split (1) into 1≤s<k and k≤s≤2k.

For the first range, use binom(2k,s)≤(2k)^s and s²/4≤sk/4 to bound each summand by

    [4k² 2^(k/4)/(n−2k)]^s.

Its base is O(L² / sqrt(n)) because k≤2L. Hence the first-range sum is O(L² / sqrt(n)) as well, by the geometric series bound once the base is less than 1/2.

For the second range, binom(2k,s)≤2^(2k)≤4^s because s≥k, and s²/4≤sk/2 since s≤2k. Now each summand is at most

    [8k 2^(k/2)/(n−2k)]^s.

By the definition of k,

    2^(k/2)≤ n/(32 L).

Since k/L→2 and n/(n−2k)→1, the base has limsup≤1/2. For sufficiently large n it is at most 3/4, so the second-range sum is O((3/4)^k). Thus

    Var(Z)/(E Z)² = O(L² / sqrt(n)+(3/4)^k) = o(1).

By Chebyshev's inequality Pr(Z=0)≤Var(Z)/(E Z)². Therefore with probability 1−O(L²/sqrt(n)+(3/4)^k) a nested witness exists, and by Section 2 S_n≥k. The failure estimate is also o(1/L), which will give a lower bound for the expectation with at most a vanishing loss from k. No restriction on edges outside a witness is used.

## 5. Upper bound and expectation

Mandrick–Vatter Proposition 4 proves that with probability at least 1−n(n−1)(n−2)(3/4)^(n−3), no lettering of G_n has a letter appearing three or more times. Proposition 5 proves that with probability at least 1−n(n−1)(n−2)(n−3)(3/4)^(n−4), no two repeated letters are separated (appear in order a a b b). These are the explicit union bounds in the source, not just qualitative high-probability assertions. Briefly, for any ordered triple of positions a a a, any other vertex with edge bits 010 or 101 to them cannot be represented anywhere as its decoder-required bits change at most once. This forbids one quarter of all patterns independently across exterior vertices, and a union bound over ordered triples gives the first bound. For an ordered pair of separated repeated letters, a vertex differing on both pairs cannot be placed inside both disjoint pair intervals. This again forbids one quarter of exterior patterns and gives the ordered quadruple union bound.

Let B be the union of these two bad structural events; the above gives Pr(B)≤O(n^4(3/4)^(n−4)). On B^c all letters in any lettering have multiplicity at most two, and intervals between duplicate occurrences are pairwise overlapping (neither precedes the other disjointly). Since all positions are distinct, the latest first occurrence is before the earliest second occurrence. Thus the subword of the k duplicate letters has form 1 2 ... k π(1) π(2) ... π(k) for some permutation π, after naming the letters in first-occurrence order. If a lettering saves ≥k letters, it has at least k duplicate pairs, and restricting to any k of those pairs yields a witness of this form.

For a fixed tuple and permutation, the source derives the success probability 2^(-k(k−1)) for this broad pattern: nested pairs have two independent binary equalities as in Section 2, while crossing pairs have three edge bits forced to agree (also probability 1/4), and distinct unordered letter pairs use disjoint edge variables. Union bound over at most n^(2k) k! tuple-permutation choices gives, exactly as in their Theorem 6,

    Pr(S_n≥k) ≤ Pr(B) + n^(2k) k! 2^(-k(k−1))
              ≤ Pr(B) + [n² k 2^(-k+1)]^k.                    (2)

For k'=ceil(2L+log₂L+5), we have n²2^(-k'+1)≤1/(16 L) and k'/L→2. Hence the base in (2) has limsup≤1/8, and for sufficiently large n is at most 1/4. Therefore

    Pr(S_n≥k') ≤ O(n^4(3/4)^(n−4)) + (1/4)^k'
               = o(1/n).

This is a slightly tightened explicit logarithmic upper window from the source's existing first moment. Combining Sections 4 and 5 proves the asserted high-probability bracket.

Since 0≤S_n≤n always, (2) gives

    E S_n ≤ k' + n Pr(S_n≥k') = k'+o(1).

Section 4 gives E S_n≥k Pr(S_n≥k)≥k−o(1), since k=O(L) and its failure probability is o(1/L). Thus the expectation lies in the same logarithmic window up to bounded constants, establishing E S_n=2L+O(log₂L). The convergence in probability of S_n/L to 2 follows immediately as well. In particular this proof does not incorrectly multiply an uncontrolled qualitative high-probability exceptional event by n.

## 6. Scope and references

The source's nested and crossed witness construction, absence of triple-letter and separated-pair patterns, and first moment upper estimate are credited throughout. The new contribution is the arbitrary-overlap conditional second moment yielding the matching sharp leading lower bound on random savings and thereby resolving the source's leading typical-value question. The refined upper side is only its existing counting argument with a slightly adjusted logarithmic choice. We do not claim the exact second-order coefficient, a concentration window of constant width, the fixed-density p≠1/2 extension, or an improvement of the worst-case extremal construction.

Primary priority scope: actual published EJC p2 question, Props1,4,5, Theorem6, and Vatter's 2025 talk (same bracket) checked directly. Recent ninety-day and historical exact targeted queries for lettericity of random graphs, expected lettericity, random savings and second moment located the source and author presentations, but no exact matching asymptotic result. Recent arXiv2609.28023 and 2610.06482 solve the distinct computational complexity of deciding lettericity, not this random-graph question. Own exact arXiv2305.02920 and title search zero. Raw WRS14,045/AIRR5,021 searched source ID, DOI, lettericity and Mandrick, zero. Independent priority and mathematical cold audit requested. No outreach or upload.
