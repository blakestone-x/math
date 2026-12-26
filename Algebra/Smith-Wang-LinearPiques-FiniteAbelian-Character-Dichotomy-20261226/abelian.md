# Smith–Wang: complete finite abelian classification of when ordinary permutation characters determine permutational similarity

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [geometry-audit.md](geometry-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 3bce393df2a2a90f5a0ed3bdb598693a63a8b56b76ae9a0454855d7fc3bce2d1. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Status: candidate theorem, requires independent mathematical and priority reviews. This subsumes the preceding cyclic and elementary-abelian character/similarity theorems (but not the cyclic companion's actual isomorphism-invariant classification). Same research program, no separate count for subcases.

## Source

Jonathan D. H. Smith and Stefanie G. Wang, *Isomorphism Invariants for Linear Quasigroups*, arXiv:1910.09751v1, published DOI 10.1007/s40863-019-00130-x, final author-hosted version https://jdhsmith.math.iastate.edu/math/IILQ.pdf. The source investigates ordinary permutation characters of the two-generator free-group representations afforded by Z-linear piques and when equivalence of ordinary representations is realized by a permutation of the carrier. Published Theorem 3.11 concerns a cyclic subclass. The theorem here completely determines the finite abelian carriers on which that implication universally holds. It does not determine every pair's similarity for the excluded carriers, nor solve the broad tractable actual isomorphism-invariant question over all rings.

## Exact theorem

Let A be any finite abelian group, written additively. For any group G and action rho:G -> Aut(A), denote by chi_rho(g)=|{a in A:rho(g)a=a}| its ordinary permutation-character value.

The following are equivalent:

(1) For every group G and every pair rho,sigma:G -> Aut(A) with chi_rho=chi_sigma, there exists a pointed bijection f:A -> A intertwining rho and sigma, that is f(0)=0 and f(rho(g)a)=sigma(g)f(a) for all g,a.

(2) The same statement for G the free group on two generators.

(3) A is cyclic or A is isomorphic to C2 × C2 × C_m for some odd positive integer m. Equivalently, every odd-primary component is cyclic and the 2-primary component is cyclic or C2 × C2.

In every excluded case, explicit two-generator automorphism actions below have equal ordinary characters for every group element but different simultaneous fixed-set cardinalities. Hence no intertwining bijection exists, even if unpointed.

## Positive cases and primary factorization

(1) implies (2) immediately. Each p-primary component A_p of A is characteristic; any automorphism decomposes as its restrictions, and no factor of one prime mixes with another. Thus chi_rho(g)=product_p chi_{rho_p}(g). Each factor is a positive power p^i with i possibly zero, since the fixed set is a subgroup. Unique factorization of the positive integer character value therefore recovers every local character uniquely. If each p-primary carrier has property (1), matching the actions by pointed equivariant permutations on all factors and taking their direct product gives property (1) for A.

For a cyclic group C_n every automorphism is multiplication by a unit u modulo n. Its fixed count is gcd(n,u−1). For each divisor d of n, the kernel K_d of the induced action on C_d is exactly {g:d divides chi_rho(g)}. Hence when the two ordinary characters agree, each K_d agrees. The set E_d of elements of exact additive order d has cardinality phi(d); for any element of E_d its stabilizer is K_d (if x corresponds to (n/d) times a unit modulo d, fixing it is equivalent to u≡1 modulo d). The orbits in E_d are therefore copies of G/K_d, and their number is phi(d)/[G:K_d]. Match these orbit copies for the two actions separately for each d, mapping representatives and transporting equivariantly. The resulting bijection fixes zero and preserves additive order. This proves property (1) for every cyclic group, including the trivial group.

For C2 × C2, all automorphisms faithfully permute its three nonzero elements, giving GL(2,2)=S3. Equal character values determine equal action kernels K, since character value four occurs exactly at identity. The quotient H=G/K embeds in S3 through either action. If |H|=1 or 2, the embeddings are conjugate (for order2 the nonidentity element maps to a transposition). If |H|=3, both images are the unique subgroup A3 and its two automorphisms are induced by S3 conjugations. If |H|=6, both images are all of S3 and the induced automorphism of S3 is inner: it permutes its three transpositions, conjugation realizes all permutations of those transpositions, and they generate S3. These are all possible cardinalities by Lagrange's theorem. Thus the nonzero actions are intertwined by a single permutation, extended to fix zero. The argument uses the precise small target group to infer conjugacy, not a false general principle concerning equal kernels. This proves (3) implies (1) by the primary decomposition.

## General duality and reduction for negative cases

For any finite abelian group B, its dual B^*=Hom(B,Q/Z) has the same cardinality and is isomorphic to B by the finite abelian structure theorem. For an action rho on B define its contragredient on B^* by (rho^*(g)u)(x)=u(rho(g)^{-1}x). This is a group action, not an antihomomorphism, because the inverses reverse composition and the character pullback reverses it again.

A character u is fixed by rho^*(g) precisely when it vanishes on image(rho(g)^{-1}−I); this image equals image(rho(g)−I), since rho(g) commutes with rho(g)−I and image is invariant under rho(g). Thus its fixed subgroup is the dual of B/image(rho(g)−I). By finiteness, the size of this quotient equals the size of kernel(rho(g)−I). Hence the natural and contragredient actions have identical ordinary permutation characters for every g. Classical finite duality is the mechanism, not claimed new here. On each cyclic decomposition identify the dual with B via the standard perfect pairing of generators of respective orders.

If actions rho and rho^* on one direct summand B differ in simultaneous fixed count, their padded actions on B⊕D, acting identically on D, still do so (both counts multiplied by |D|). Their ordinary characters continue equal for each group element. Thus it suffices to exhibit a bad direct summand in every excluded finite abelian group.

### Noncyclic odd-primary component or non-elementary noncyclic 2-primary

Take B=C_{p^a}⊕C_{p^b}, a>=b>=1. Define
T(x,y)=(x+p^{a−b} y,y),
D_2(x,y)=(x,−y).
The scalar p^{a−b} makes the first map well-defined modulo p^a on the second coordinate modulo p^b. It is invertible with inverse sign of the shear reversed. D_2 is invertible, including when it happens to be identity.

Under the pairing (u,v)·(x,y)=ux/p^a+vy/p^b mod 1, compute
T^*(u,v)=(u,v−u mod p^b), D_2^*=D_2.
Indeed the pairing with T^{-1}(x,y) is ux/p^a+(v−u)y/p^b. Natural simultaneous T,D_2 fixed points satisfy y=0 (multiplication by p^{a−b} injects C_{p^b} into C_{p^a}); x arbitrary, giving p^a. The dual simultaneous fixed points satisfy u≡0 mod p^b and 2v=0. Their number is p^{a−b} gcd(2,p^b). For p odd this is p^{a−b}<p^a; for p=2 and b>=2 this is 2^{a−b+1}<2^a. Thus every noncyclic odd-primary group, and every 2-primary group containing two cyclic direct factors of exponent at least 4, fails.

The remaining non-elementary noncyclic 2-primary cases contain B=C_{2^a}⊕C2 with a>=2 (indeed if there are not two factors with exponent>=4, there is exactly one such factor and at least one factor of order2). Use T above and instead D_1(x,y)=(−x,y), with D_1^*=D_1. Natural common fixed points have y=0 and 2x=0, giving exactly two. Dual common fixed points have u≡0 mod 2 and 2u=0; both solutions of 2u=0 in C_{2^a}, namely 0 and 2^{a−1}, are even since a>=2. The second coordinate v is arbitrary, so there are four. Again they differ. This covers ALL non-elementary noncyclic 2-primary carriers.

### Elementary 2-primary rank at least three

The remaining excluded 2-primary cases have rank r>=3 and exponent2. Take B=F2^3 with
T=[[1,1,0],[0,1,0],[0,0,1]], D=diag(1, [[0,1],[1,1]]).
The two-dimensional block minus the identity is invertible. D and D^{-T} therefore have fixed set span(e1); T fixes e1 while T^{-T} moves e1 to e1+e2. Natural common fixed count is two, dual count one. Pad by identity on any remaining direct factor. (For completeness, the odd p rank2 elementary construction is already included in the previous D_2 case with a=b=1.)

Every excluded carrier now contains a direct summand contradicting property (2). The two generators of the free group act by the designated T,D and their contragredients. Equality of every word's character is ensured by the general duality argument; their differing simultaneous fixed counts prevent an intertwiner. This proves (2) implies (3) and finishes the theorem. ∎

## Exact translation to source and boundary

For each pair of invertible coefficient automorphisms T,D on A form the actual Z-linear pique (linear quasigroup with distinguished idempotent zero) with x circ y=T(x)+D(y). Left and right multiplication at zero give exactly the coefficients; swapping the ordered generator convention or taking inverses gives the same simultaneous equivariance obstruction. Replacing the coefficients by their duals transported to A similarly gives a genuine linear pique. Consequently the theorem classifies precisely the finite abelian additive carriers on which all equal-character linear piques are permutationally similar in the source sense. The equivalence sought is not necessarily additive. The theorem does not imply actual quasigroup/pique isomorphism or solve general isomorphism algorithms. It strengthens the source's cyclic-family theorem and shows the exact additional finite abelian family, including all odd cyclic factors times C2².

## Priority and classical ingredients

Current primary source confirmed arXiv1910.09751 title and abstract. Published version Theorem3.11's cyclic scope is addressed by the earlier cyclic companion; arXiv v1's historical order16 assertion is distinct and absent in final. Classical natural/dual action pairs are known, including explicit older exposition (Equatorial Mathematics, March 2009, natural and contragredient action); finite abelian character duality is standard (e.g. MIT 18.785 lecture18, Proposition18.33, https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf). Webster's *Small linearly equivalent G-sets and a construction of Beaulieu*, arXiv:math/0610205, classifies existence for an acting group G over fields, not the present fixed automorphism carrier A and all possible acting groups. No claim to novelty of classical duality or inequivalent natural/dual actions. This precise all-finite-abelian carrier classification, including mixed exponents and elementary exceptions, was not found in conventional searches of source/subject. Exact live public repository source ID 1910.09751 returned zero matches immediately before freeze. Generic Left to Solve PR #58692/#58705, review #182354, is not this explicit character-to-similarity classification, and its source-fit/tractability caveats remain. Full specialty priority gate not verified (direct aiXiv access returned 403 earlier, no alternate route). No first-priority claim or accepted source resolution.

