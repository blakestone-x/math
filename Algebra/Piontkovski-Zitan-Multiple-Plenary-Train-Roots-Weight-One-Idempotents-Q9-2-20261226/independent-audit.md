# Independent cold mathematical audit: Piontkovski–Zitan Q9.2

2026-12-26. Exact reviewed the archived exact review source 10705 bytes, SHA256 86869cf5259c6527617aace00b05ce693a91fae13a53e9971f96d7a68eb64999 (independently recomputed).

Verdict: mathematical PASS; source Q9.2 exact, Q9.3 not solved in principal-rank meaning. No priority or external-review claim.

1. Primary source arXiv:2612.40168v1, https://arxiv.org/pdf/2612.40168, printed §9 p.24 Question 9.2 explicitly asks for description of weight-one idempotents as polynomial-map zeros on constant base-1 locus for multiple root. Source introduction pp.1–2 defines unqualified rank as principal polynomial degree and separately defines monic common recurrence C_A for plenary sequence. Thus manuscript's source scope precise. Its exact root-independent criterion uses two map coordinates (P(x), x-c(x)); P alone gives idempotence of the projection, not necessarily argument. Both are K-polynomials built from finite plenary sequence operations, so source's zero-locus requirement is met. Source Example7.6 caveat honored.

2. CRT π modulo (T−1)^m and Q gives q killed by (E−1)^m and r killed by Q. On sequences E=I+Δ, Newton binomial expansion valid for each integer k≥0. A vector-valued polynomial over characteristic zero is constant iff higher difference coefficients vanish. Weight of q stays 1 by π(1)=1; r has weight zero. Shift of s by squaring exact even without associativity, since each s_{k+1}=s_k². Therefore Z invariant and c fixed along square.

3. Independent primary extraction: extend to algebraic closure, represent nonzero root λ sequences as λ^k times vector polynomial; zero root has finite support. Multiplication pointwise sends two nonzero roots to base λμ and finite support if at least one zero root, so no hidden unit root contribution. On Z, compare unit primary component of c+r_{k+1}=c²+2cr_k+r_k² using CRT after adding product annihilators. Left contributes c; cross term no root1, square contributes exactly ordered resonant polynomial. Thus whole sum Σ_{λμ=1} f_λ(k)f_μ(k)=c−c² constant; at k=0 gives P. No associativity used except ordinary scalar-bilinear multiplication; correctly uses commutativity for 2cr term.

4. Ground-field descent: Q(E) scalar sequence space V finite dimension deg Q by monic forward recurrence, including Q having zero constant term. Product map V⊗V intertwines shift E with B⊗B, whose characteristic polynomial D annihilates each product by Cayley–Hamilton. Hence CRT σ extracts the root1 component of r² over K without choosing roots; ordered pairs and nilpotent components handled, map polynomial in finitely many plutary iterates and kerω-valued. Q=1 case trivial.

5. On Z and P=0, c²=c. Conversely idempotent gives constant sequence and therefore c=x,r=0,P=0. Both equality of image and zeros and retraction follow. Nonresonant existence iff Z nonempty exact. This is substantive projected relation despite elementary direct identity x²−x=0.

6. Degree bound: source C_A(1)=0 cancels affine constant e in Σ C_j Φ^j, the polynomial composition recurrence implies linear span of first b iterates. Degree ≤2^{b−1} because deg Φ≤2 and identity degree 1; zero-coordinate space conventional harmless. Witness Φ coordinates a1,a1²,...,a_{n−1}²; iteration formula correct and Φ^{n}=Φ^{n−1}. Distinct degrees among first n ensure no lower recurrence and minimal polynomial T^{n−1}(T−1). Source Proposition3.5(i) lcm(T−1,pΦ) confirms C_A exact. n=1 map identity and C_A=T−1. This is only bound in plenary recurrence degree, not source question's principal rank. Manuscript explicitly correct on this distinction.

No mathematical blocker. Minor typo in this receipt 'plutary' would merely mean plenary; manuscript is unaffected. No external writes.
