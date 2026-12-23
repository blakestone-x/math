# Independent check of the undirected diameter-two construction

**Verdict.** I found no fatal gap in `proof.md` (SHA-256 `e602af9a77149ecf9491f4c65729905ea91b6fd13def2565711bbbb4828ebbe5`). Its argument proves the stated liminf bound for exact degree, through both parities. I checked the mathematics and the named sources. This is an informal audit. It does not establish priority, optimality, or the correctness of any separate formalization.

The hash refers to the review draft. The release explicitly selects the closed intervals already given in the draft and updates the review status.

## Seed and sources

I enumerated unordered pairs of distinct indices. For each entry a I used the set {a, −a} mod n, so self-inverse entries contribute just once. The 130 test gives 145 sums. The only missing residue is 0. The 16 doubles are 12, 26, 44, 46, 48, 52, 54, 62, 68, 76, 78, 82, 84, 86, 104, 118. The remaining 113 nonzero residues occur once. The 97 test gives 112 sums with 80 singles, 16 doubles and only 0 missing.

* [Lewis, arXiv:1506.02844v1](https://arxiv.org/pdf/1506.02844#page=14), Table 5, gives precisely the eight listed generators at degree 17. The table footnote adds 65. Page 15 credits the searches to Erskine and Lewis and reports tentative support for the general asymptotic conjecture. The abstract and conclusion distinguish this from the bounds proved for restricted constructions. The draft's distinction is accurate.
* [Jia and Shen, §4.2](https://arxiv.org/abs/2612.35261), pp. 7–10, does give the delayed prime coordinates, consecutive repeated positions, and linear carry order used here, and credits Davis with OpenAI Codex. The draft independently justifies the changes to their special labels, ordinary slopes, digit boxes, and error analysis.
* [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892) uses signed sums on distinct indices including for zero, then shared digits for discarded fibers and parity padding. Its exact finite criterion would **not** apply directly to the ten representatives. The draft obtains approximate covers first, which addresses that distinction. Its explicit progression argument works on its own.
* [Solved Conjectures #797](https://github.com/vincentkoc/solved-conjectures/pull/797) concerns ordinary bases. The map a ↦ 9a+65 mod 130 sends the full signed support here to the eighteen labels in its matching. It provides the comparison claimed. The final repairs in the draft need not preserve the support.

## Checks on the rows and inverse symmetry

Take s ≥ 1 fixed. The inductive node translation preserves all old divisibilities and adds a node whose differences divide both entries. For the main case s = 9 there are 19 positions. The consecutive zeros for i = 1,…,9 are at 2i−1 and 2i, so the ordinary contribution to a collision vanishes at primes 2i and 2i+1. The last of these is at most 19. All coefficients are fixed before X grows. The prime number theorem gives more than (D−1) times the number of subintervals in the indicated subdivision eventually. Each r_k is even and smaller than twice every p_j, so the only CRT requirement involving the composite horizontal modulus holds.

The explicit closed integer intervals in the draft have cardinalities r_j−2m+1−e_ij and differences bounded by r_j−2m. They are eventually nonempty and shorter than r_j, giving horizontal injectivity by successive reduction. The digit involution sends H to −ε_i−H and sends the vertical expression to −b_ij y_j−(b_ij e_ij+ε_i)/2, as required. For precision, **use the explicit intervals** throughout. The bare length r_j−2m+O(1) alone does not imply the exact bound on differences as written. The explicit choice already in the proof resolves this minor issue.

The good ordered B differences have size M times ∏_j(1−2/p_j). The horizontal difference recovers the next exponent difference modulo r_j after subtraction of known lower positions. The corresponding prime coordinate then divides by a nonzero field element and determines the two digits. All boxes have size asymptotic to √M, since R²/M = ∏_j(1−1/p_j) and D is fixed.

In an ordinary collision at position j, δ divides b_kj and is eventually coprime to p_(j+). Hence δ divides ℓ. With A the largest absolute node, |ℓ| ≤ 4A, so the error in the displayed formula for u has magnitude at most 4A(√X+1) < 2m eventually. The coefficient of r_j is an integer and must vanish, giving |u| < 2m. Then |u+v| < r_j forces b = 0 and hence ℓ = u = v = 0. This applies also at j = D with successor 1.

In a mixed collision the horizontal congruence gives carries with |h_j| ≤ 2 since |u_j| ≤ r_j−1 and |v_j| ≤ r_j−2m. The two clean primes determine u_(2i) = u_(2i+1) = 0. Since 2m > 2, |v_(2i)+h_(2i)| < r_(2i), so h_(2i+1) = 0. Run from 2i+1 through D, then 1 through 2i. At every step with u_j = h_j = 0, one obtains v_j = h_(j+1) = 0 and then u_(j+) = 0 by the next prime. At D the horizontal carry is discarded and the incoming carry at 1 is independently zero. This also works for i = 9, whose run starts at D. Negating an ordinary set only translates it, and negating the whole output preserves size. This handles each choice of signs.

The extensions modulo 130M and nq² only use the bijection from the kernel parameter z to nz in the latter extension and its analogue in the former. No coprimality with 130 or n is needed. The 65 fiber negates by y ↦ −1−y and the 0 fiber by y ↦ −y. The signs give 2 special fibers, 14 ordinary fibers in opposite pairs, and two single ordinary fibers. Each of 129 noncentral rows misses o(M) elements, and the central row uses B−B. Summing a fixed number of errors leaves o(M).

## Exact degree and quantifiers

Deleting up to two fixed points of negation loses at most 2d targets. Allowing no pair twice loses at most d+1 more (zero and the doubles). Hence K ≤ initial holes + 3d + 1 = o(d²). Fix this finite example, including its L, before increasing q.

The coefficient formulas give u+v = LA and iu+jv = L²B. If U,V are the floors after division by q, the amount removed modulo q² is Lq(U+V), restored by C(g_i−g_j). All coefficients are integral, and gcd(L,q)=1. In fact −1 ≤ U+V ≤ L−1 since 0 ≤ LA < Lq. Thus |C| ≤ L², and one can take the explicit interval [−L²,q−1+L²] everywhere. Translating or reflecting each interval preserves surjectivity. Reducing a lifted main step modulo n rules out fixed points of negation.

With r = ⌈√K⌉ > 0, each 0 ≤ z < q² has z = qrj + ℓ in the required ranges. There are at most K⌈q/r⌉ + qr ≤ 2rq + K entries before adding negatives. The common translation and its opposite have at most twice this many forbidden values in a group of order nq², enough room eventually. Removing duplicates cannot harm coverage. When K = 0 omit these lists and put r = 0.

An explicit even-set size bound is (d+4r)q + 2dL² + 2K. For each sufficiently large requested degree D', take the largest q ≡ 1 mod L for which this bound is at most D'−1. Then q = D'/(d+4r)+O(1) for the fixed example. Both initial orders are even because M is even. The group of order N = nq² therefore has one nonzero involution, still unused. Add it exactly for odd D', then pad by unused opposite pairs. Eventually D' < N−1, so there are enough pairs and diameter one is impossible. Every two-sum remains available. The conclusion holds for all sufficiently large D', with threshold depending on the example. Taking the liminf first yields n/(d+4r)² for each example. Only then let d tend to infinity. As r/d → 0 and n/d² → 130/324, the asserted 65/162 follows, exceeding 3/8 by 17/648.

As supplementary checks, I exhaustively tested the mixed sums for the one-ordinary-index analogue with primes (5,7,11), m = 1 and both ε values, and the dilation and repair with base orders 10 and 12 at q = 11,17,29. All these small tests passed.
