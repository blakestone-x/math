# Uniform O(1/q) subgroup permutability for odd projective linear simple groups

**Research manuscript, independently internally audited.** A rank-one family of Aivazidis's asymptotic subgroup-permutability conjecture, not a proof of the conjecture for all classical or alternating groups.

## Scope and prior art

Let q=p^f tend to infinity through odd prime powers, and let G=PSL₂(F_q). Choose H,K independently uniformly from the set L(G) of actual subgroups, not conjugacy classes. Set sd(G)=P(HK=KH), equivalently P(HK is a subgroup).

**Theorem.** There is an absolute constant C such that sd(PSL₂(F_q))≤C/q for every odd prime power q.

Stefanos Aivazidis, *On the subgroup permutability degree of the simple Suzuki groups*, arXiv:1306.4026 (2013), §7 Conjecture 7.1 asks that sd(G) vanish as |G| grows through finite simple classical or alternating groups. The same author's *The subgroup permutability degree of projective special linear groups over fields of even characteristic*, J. Group Theory 16 (2013), 383–396, already establishes the even-characteristic PSL₂ limit; his Suzuki result is also prior. The present theorem establishes the odd-characteristic rank-one limit uniformly in both characteristic and extension degree; combined with the even result, all of the PSL₂ family is covered. It does not solve the remaining classical or alternating families.

F. Saeedi and M. Farrokhi D. G.'s exact factorization counts (*Factorization numbers of some finite groups*, Glasgow Math. J. 54 (2012), 345–354), and F. Saeedi and M. Farrokhi D. G., *Subgroup permutability degree of PSL(2,p^n)*, Glasgow Math. J. 55 (2013), 581–590, DOI 10.1017/S0017089512000766 (2013), are important direct prior. The latter primary abstract promises exact computation, not an asymptotic statement; the full article was not accessible in this search, so priority cannot be claimed. S. K. Muhie, D. E. Otera and F. G. Russo, *Factorization number and subgroup commutativity degree via spectral invariants*, arXiv:2304.08170 (2023), Proposition 2.7 and Remarks 3.2–3.3, summarize exact factorization counts and algorithms; full text checked, no asymptotic assertion found. None of the conventional search results establishes the uniform odd-q upper bound directly. This is a negative search observation, not a priority certificate. The proof below does not rely on the exact factorization formulas (some source transcriptions state inconsistent subgroup-classification conditions); it uses the following primary classification and elementary counting.

## 1. Subgroups and uniform counting

Use X. Faber, *Finite p-irregular subgroups of PGL₂(k)*, arXiv:1112.1999v4, Theorem D and proof, DOI 10.1007/s44007-023-00051-4 (2023). For any odd prime power Q=p^h:

- Every subgroup of PGL₂(F_Q) is either trivial, cyclic or dihedral of order prime to p, exceptional A₄/S₄/A₅, p-semi-elementary, or a conjugate of PSL₂(F_{p^j}) or PGL₂(F_{p^j}), j|h. Overlap between types is harmless.
- The exceptional groups and each standard subfield type have at most one PGL₂(F_Q)-conjugacy class per type; a class has size at most |PGL₂(F_Q)|/|H|. Klein fours may be treated separately (at most two classes).
- Every p-semi-elementary subgroup is contained in a rational point stabilizer: its nontrivial normal elementary abelian p-group fixes a unique point, rational since any nonidentity p-element has its unique eigenline rational. Its normalizer preserves that point. The stabilizer consists of affine maps z↦az+b.
- Every prime-to-p cyclic subgroup of order≥2 lies in the normalizer of a torus, since the two eigenlines of a nonidentity element are distinct and their unordered pair is Frobenius-stable. A dihedral group with nontrivial rotation subgroup preserves the same pair (including a Klein four: take any cyclic subgroup of order 2). The number of such rational unordered pairs is O(Q²): either choose two of Q+1 rational points or a quadratic-conjugate pair among Q²+1 quadratic points. The normalizer acts on the pair by an interchange or fixes both, and is dihedral of order 2(Q±1) in PGL₂; this follows from diagonal transformations in the split case and multiplication in the quadratic extension modulo scalars in the nonsplit case. Intersecting with PSL₂ only reduces subgroup counts.

For a dihedral group of order 2m, the cyclic subgroup of rotations has one subgroup for each divisor d|m, and any subgroup not in the rotations is determined by that rotation intersection and one reflection coset, at most m/d choices. Thus the subgroup count is at most (m+1)τ(m). Here τ is the divisor function, so uniformly in integers m=O(Q), this is Q^{1+o(1)} as Q→∞. Consequently all subgroups accommodated by these torus normalizers together number at most Q^{3+o(1)}.

Write A(p,h)=p^{floor(h²/4)}. For each dimension r the Gaussian binomial [h choose r]_p is bounded above by C₀ p^{r(h−r)}, with absolute C₀=∏_{i≥1}(1−2^{-i})^{-1}<∞, by its product formula. Summing over r gives at most C₀(h+1) A(p,h) additive subspaces of F_Q. In an affine stabilizer B=U⋊T, U=(F_Q,+), T≤F_Q* cyclic, any subgroup J has intersection U₀≤U and image C_d≤T. For fixed U₀,C_d, the subgroup is generated by U₀ and a lift of a generator of C_d; there are at most Q lifts, or one possibility for d=1. Thus
|L(B)|≤ C₀(h+1) A(p,h) Q τ(Q−1).
Multiplying by Q+1 point stabilizers bounds all p-semi-elementary subgroups by Q^{2+o(1)} A(p,h).

Exceptional types contribute O(Q³), and all subfield groups contribute O(h Q³) by the conjugacy-class bound. In particular, for any ε>0 there is an absolute C_ε, uniform for p,h, such that
  |L(PGL₂(F_Q))| ≤ C_ε [Q^{3+ε}+ Q^{2+ε}A(p,h)].       (1)
The same applies to PSL₂. Uniformity uses h≤log₂ Q, the elementary τ(m)=O_ε(m^ε), and bounded constants for finitely small Q.

## 2. Lower bounds in odd characteristic

Put S=|L(G)|. We need both
  S≥c q³, and S≥(q+1) A(p,f),                           (2)
for an absolute c>0 (all q≥5).

For the first, choose an even-order cyclic torus in PSL₂ of size t=(q−e)/2, with e=1 for q≡1 mod4 and e=−1 otherwise. Its order-two element i is an involution and its centralizer in G is the torus normalizer of order 2t=q−e. For completeness, the lift of an involution has two distinct geometric eigenlines; any projective map commuting with it must preserve their unordered pair, and conversely all such maps commute since i=i^{-1}. In PGL₂ the pair stabilizer has twice (q−e) elements; its determinant-square subgroup has half that size since both split and nonsplit tori contain nonsquare-determinant elements (split diagonal representatives; in the nonsplit case determinant is the surjective field norm from F_{q²}*). The PSL₂ normalizer is dihedral: in the nonsplit case the interchange is Frobenius composed with multiplication, whose projective square is scalar, and it inverts the torus; in the split case use antidiagonal representatives. Thus the conjugacy orbit of i contains |G|/(q−e)≥c₁q² involutions. Each of these involutions commutes with the t distinct reflections of its dihedral centralizer, all different from itself, giving ≥c₂q³ ordered pairs of distinct commuting involutions. Each such pair generates a unique Klein four having exactly six ordered pairs of distinct nonidentity elements. This yields the first bound.

For the second, there are q+1 unipotent Sylow p-subgroups, the additive groups of the point stabilizers, with pairwise trivial intersection. When f≥2, choose their dimension r=floor(f/2) additive subspaces, all nontrivial and distinct across point stabilizers. The product formula gives [f choose r]_p≥p^{r(f−r)}=A(p,f). When f=1, the q+1 Sylow p-subgroups themselves give the result since A(p,1)=1. This proves (2).

Useful shorthand:
  S²≥c' max(q^6, q^{2}p^{2floor(f²/4)})
     ≥c' max(q^6, q^{2+f/2−1/(2f)}).                    (3)
The floor costs at most 1/4 in f²/4.

## 3. Proper subgroup products

If HK is a proper subgroup, the classification in §1 places it either inside a point stabilizer, inside a torus normalizer, inside one exceptional group, or in a subfield group of parameter Q=p^h with h a proper divisor of f. We bound the probability by the union bound over these containers. The PGL₂(F_q) conjugating action preserves PSL₂ (normal of index 2) and hence preserves all counts.

**Point stabilizers.** Let B be the stabilizer of a rational projective point in G and S_B=|L(B)|. G acts transitively on the q+1 points; their stabilizers all have equal subgroup count. Every nontrivial subgroup lies in at most two stabilizers, since a nonidentity projective linear map fixes at most two points. Counting incidences gives
(q+1)(S_B−1)≤2(S−1).
Therefore the total probability that both H,K lie in the same point stabilizer is at most
 (q+1)(S_B/S)² ≤ (q+1)(2/(q+1)+1/S)² = O(1/q).       (4)

**Torus normalizers and exceptional groups.** By §1 there are O(q²) rational torus-normalizer containers, each with at most q^{1+o(1)} subgroups even in PGL₂. They contribute O(q^{4+o(1)}/S²)=o(1/q). There are O(q³) exceptional groups of bounded order, contributing O(q³/S²)=O(q^{-3}).

**Subfield groups.** For each proper divisor h|f put Q=p^h≤sqrt(q). Each of the two types PSL₂(F_Q),PGL₂(F_Q) has at most O(q³/Q³) conjugates by §1 (the bound is valid even for Q=3). Their total union-bound contribution for this h is, by (1),
 O_ε(q³ [Q^{3+2ε}+Q^{1+2ε} p^{2floor(h²/4)}]/S²).   (5)
The first term is O_ε(q^{-3/2+ε}), directly from S²≥c'q^6. For the second term let t=h/f≤1/2. Ignoring ε, the q-exponent in the numerator is ≤3+t+(f/2)t² ≤ 3.5+f/8, whereas the denominator exponent is at least max(6,2+f/2−1/(2f)). If f≤7 their difference (denominator minus numerator) is ≥6−3.5−7/8=13/8. If f≥8 their difference is ≥3f/8−1.5−1/(2f)≥23/16. Thus the second term is O_ε(q^{-23/16+ε}). Fix e.g. ε=1/20. There are at most f≤log₂q divisors, so the sum of (5) is o(1/q). Together with (4), proper subgroup products occur with probability O(1/q).

## 4. Products equal to G

If HK=G then |H||K|≥|G|=q(q²−1)/2; at least one of H,K has order≥sqrt(|G|)≥q^{3/2}/2 (q≥3). Let N_large be the number of such subgroups. The probability of an exact product G is at most 2N_large/S.

Use §1 again. For q sufficiently large, cyclic, dihedral, exceptional, and elementary abelian p-subgroups are too small. The group G itself contributes one. For a proper subfield group of parameter Q, order≤Q³, so Q≥2^{-1/3}sqrt(q) is necessary. Any proper divisor h of f other than f/2 is at most f/3. Hence for all sufficiently large q the only possible parameter is Q=sqrt(q), and the conjugacy-class bound gives O(q^{3/2}) such groups in total.

Consider an affine subgroup J≤B, with U₀=J∩U, and projection C_d≤T. Then |J|=|U₀|d, |U₀|≤q, so d≥sqrt(q)/2. Choose a generator a of this multiplier subgroup. The field generated by a over F_p has order p^m with m|f, and d divides p^m−1. For sufficiently large q, m<f/2 implies p^m≤q^{1/3}<sqrt(q)/2, impossible. Thus m=f or m=f/2. Conjugation on translations by any lift of a is multiplication by a; U₀ is an F_p-linear space stable under this map and therefore a vector subspace over F_{p^m}. U₀ is nonzero, since d≤q−1. When m=f, U₀=U. When m=f/2, the only possible proper nonzero U₀ has size sqrt(q); then d≤sqrt(q)−1 and |J|<q, impossible. Consequently U₀=U in every large affine subgroup. Such J is exactly the inverse image of C_d in B; at most τ(q−1) choices per stabilizer, resulting in O(q^{1+o(1)}) subgroups.

This proves N_large=O(q^{3/2}+q^{1+o(1)})=O(q^{3/2}). By (2), the exact-product probability is O(q^{-3/2}), smaller than (4).

Finally HK=KH iff HK is a subgroup: if HK=KH, this product is closed under multiplication and inverses; if it is a subgroup, (HK)^{-1}=HK=KH. Every such event has now been covered, and the full probability is O(1/q). The finitely many small q cases can be included by increasing the absolute constant. ∎

## Limits and reuse

The estimate does not assert that 1/q is the optimal scale for each field sequence; actual rates can depend on f and divisor structure. The proof handles p fixed and f tending to infinity, f fixed and p tending to infinity, and joint arbitrary growth, without assuming that almost every subgroup is a p-group. The structural mechanism is a pair-container cover with the same-container Borel incidence bounded by the small number of projective fixed points, and explicit suppression of subfield and large-factor contributions. It might suggest broader rank-one analyses, but higher-rank groups require different subgroup-count control. No full finite-simple-group conjecture is claimed.

Primary links:
- Aivazidis conjecture: https://arxiv.org/pdf/1306.4026
- Faber classification: https://arxiv.org/pdf/1112.1999v4
- Saeedi–Farrokhi exact computations: https://doi.org/10.1017/S0017089512000766
- Muhie–Otera–Russo exact/spectral formulas: https://arxiv.org/pdf/2304.08170
