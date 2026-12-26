# Exact normal-p-subgroup factorization of separating and zero-separating degrees

Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## Abstract

Let G be a finite group over an algebraically closed field k of positive characteristic p, and N any normal p-subgroup, not necessarily a Sylow subgroup or split kernel. Then the universal separating degree and the universal zero-separating degree factor exactly:
  beta_sep(G)=|N| beta_sep(G/N),
  sigma(G)=|N| sigma(G/N).
The standard multiplicative quotient inequalities provide upper bounds. The matching lower bounds come from an equivariant regular-tensor embedding of any quotient representation into a G-module: on that embedded subspace, every invariant restricts to an |N|th power, because all nonfixed monomial orbits under N have size divisible by p and vanish on the diagonal. This reduces both exact degree invariants to the p-core-free quotient without any splitting assumption. It also gives infinitely many modular witnesses attaining the sharp relative separating gap from the companion theorem. A further application of the same minimal-obstruction structural argument and the existing Elmer–Kohls p-nilpotent estimate yields the sharp universal zero-separating gap sigma(G)<=|G|/2 outside the maximal class. No general formula for algebra generating degree is asserted.

## 1. Prior source and precise statement

Kohls–Kraft, Degree bounds for separating invariants, arXiv:1001.5216, Math. Res. Lett. 17 (2010), 1171–1182, Theorem 2, gives
  beta_sep(G) <= beta_sep(N) beta_sep(G/N)
for all normal N, and beta_sep(N)<=|N| for finite N in arbitrary characteristic.
Elmer–Kohls, Zero-separating invariants for finite groups, arXiv:1308.0991, J. Algebra (2014), Proposition 3.8, gives
  sigma(G) <= sigma(N) sigma(G/N).
In their Proposition 2.5 and proof of Theorem 4.1, they use monomial orbit sums on a p-group regular representation and evaluation on a fixed vector. Theorem 4.1 proves sigma(P×A)=|P|exp(A) when P is a p-group and A a nonmodular abelian group. Theorem 4.3 proves sigma(G)=|G| for a normal Sylow p with cyclic quotient. These are prior; neither the regular monomial count nor the multiplicative upper bounds are claimed new. Here the new scope is arbitrary normal p-subgroup, arbitrary quotient, both degree numbers, nonsplit groups included.

Theorem 1. Let k be algebraically closed of characteristic p>0, G finite, N normal in G a p-group of order Q. Then
  beta_sep(G)=Q beta_sep(G/N),       sigma(G)=Q sigma(G/N).
For N=1 this says identity; for G=N both reduce to the established p-group values. 

## 2. A Frobenius restriction mechanism

Let L=G/N, and W any finite-dimensional kL-module. Inflate W to G. Form V=kG tensor_k W, where kG is the left regular representation, with diagonal G-action
  h(e_g tensor w)= e_{hg} tensor (hN)w.
Define
  i:W→V, i(w)=(sum_{g∈G} e_g) tensor w.
This is injective linear (the all-ones regular vector is nonzero even if p divides |G|; its coefficients in independent basis are all 1), and G-equivariant with the inflated action. Thus two points i(v),i(w) are in the same G-orbit exactly when v,w are in the same L-orbit. It is immaterial whether the extension splits. On V, the subgroup N acts only by free left multiplication on the G coordinate index because N acts trivially on W.

Choose any basis w_1,...,w_d of W, coordinate functions x_j. Let X_{g,j} denote coordinate functions on V corresponding to e_g⊗w_j. Then N acts on the polynomial ring by permuting the X_{g,j}, freely on the indices g in each fixed j. Restriction along i satisfies X_{g,j}(i(w))=x_j(w) for all g,j.

**Restriction lemma.** i^*(k[V]^N)=k[W]^Q, the subring of Q-th powers in k[W]. Moreover,
  i^*(k[V]^G) ⊆ (k[W]^L)^Q.
For any homogeneous f∈k[V]^G of degree e, either its restriction is zero or Q divides e and i^* f=h^Q for a homogeneous L-invariant h of degree e/Q.

Proof. Since N permutes the monomial basis of k[V], an N-invariant polynomial is a linear combination of sums over distinct monomials in N-orbits; this follows simply from coefficient uniqueness and does not use averaging. Within each monomial orbit, all monomials have the same restriction to i(W), because N fixes i(W) pointwise. The size of a nontrivial monomial orbit is a positive power of p larger than one, so that orbit sum restricts to zero. A monomial fixed by N has exponents constant on every N-orbit of the index set G×{j}. Each such index orbit has exactly Q members, because the regular left N-action on G is free. Its restriction is therefore the monomial product_j x_j^{Q a_j} for nonnegative integers a_j. Consequently i^*(k[V]^N)⊆k[x_1^Q,...,x_d^Q]=k[W]^Q; the equality of these subrings uses algebraic closedness (or perfection) for Qth roots of coefficients. Conversely for any monomial product_j x_j^{a_j}, select one left N-orbit O in G and take the N-fixed monomial product_{g∈O, j} X_{g,j}^{a_j}. Its restriction is the desired Qth power. With arbitrary coefficients this proves equality for N-invariants.

If f is G-invariant then i^* f is L-invariant, by equivariance and surjectivity G→L. Write i^* f=h^Q for h∈k[W]. Since Frobenius power Q is injective on the integral domain polynomial ring, L-invariance of h^Q implies L-invariance of h. Homogeneity follows by unique homogeneous decomposition and degree multiplication under Frobenius, whenever restriction nonzero. If a positive homogeneous degree e is not divisible by Q then the restriction must vanish, because all surviving monomial degrees are multiples of Q. This proves the lemma. We do not assert equality for the G-invariant restriction image; only inclusion is needed.

## 3. Exact degree lower bounds

For any finite group over k the universal separating degree is a finite integer <=group order. The supremum over modules is therefore attained (a nonempty subset of finitely many integers). Choose a quotient module W and distinct L-orbits of v,w requiring separating degree b=beta_sep(L). More explicitly choose W with beta_sep(L,W)=b, and choose v,w in distinct L-orbits whose values agree for every homogeneous L-invariant of degree <b; their existence follows from failure of degree b−1 to be separating. Finite group orbits really are separated by some full invariant (use orbit polynomial coefficients and a generic linear form separating the finite union of orbits). For b=1, degree zero polynomials are constant, so the same argument holds, including if L is trivial (take one-dimensional trivial W with two distinct points).

For any homogeneous G-invariant f of degree e<Qb, if restriction zero then f(i(v))=f(i(w)); if nonzero, restriction lemma gives i^* f=h^Q with h L-invariant homogeneous of degree e/Q<b, so again values agree. Inhomogeneous invariants of degree less than Qb are sums of homogeneous invariant components, hence also agree. The points i(v),i(w) have distinct G-orbits by equivariance and injectivity. Thus beta_sep(G,V)>=Qb and beta_sep(G)>=Q beta_sep(L). For upper bound apply Kohls–Kraft relative quotient inequality and beta_sep(N)<=|N|=Q. Equality follows.

Likewise sigma(L) is the maximum of pointwise minimum positive homogeneous invariant degrees distinguishing nonzero vector from zero, since values are positive integers <=|L|. Choose W and nonzero v with d_L(v)=s=sigma(L). The same restriction lemma shows all positive homogeneous G-invariants of degree e<Qs vanish at i(v): if the restriction is nonzero it is h^Q with positive degree e/Q<s, so h(v)=0. The vector i(v) is nonzero, and can eventually be distinguished from zero by an orbit norm of a linear functional nonzero on its finite orbit. Thus sigma(G)>=Q sigma(L). Upper bound by Elmer–Kohls relative quotient inequality, with sigma(N)<=|N|=Q. Equality completes Theorem 1.

## 4. Consequences

(a) Let O_p(G) denote largest normal p-subgroup. Then
  beta_sep(G)/|G| = beta_sep(G/O_p(G))/|G/O_p(G)|,
  sigma(G)/|G| = sigma(G/O_p(G))/|G/O_p(G)|.
Thus every quotient by a normal p-subgroup reduces the exact normalized invariants without loss. In particular exact values can be studied on groups without normal p-subgroup; adjoining such a kernel, even nonsplit, preserves normalized values. This also shows the exact ratio beta_sep(G)/sigma(G) unaffected by normal p-extensions. No comparable claim for invariant generating rings.

(b) For a normal Sylow p-subgroup P, beta_sep(G)=|P| beta_sep(G/P) and sigma(G)=|P| sigma(G/P) with a nonmodular quotient. For example for any p-group P and any abelian p'-group A, sigma(P×A)=|P|exp(A) recovers prior Elmer–Kohls Theorem 4.1; the same equality holds for all extensions with normal Sylow P and abelian p'-quotient A, including nontrivial semidirect actions; Schur–Zassenhaus ensures that these extensions split. beta_sep(P×A)=|P| beta_sep(A) with no assumption on A, including if p divides |A|. If G=P⋊A, same formula; the method also covers nonsplit extensions of p-groups by p-divisible quotient groups.

(c) Modular sharp examples for companion sharp universal separating Noether gap. In characteristic two, G=C_{2^a}×S_3, a>=0, has beta_sep(G)=2^a·4=(2/3)|G| via Kohls–Kraft Theorem C(a), beta_sep(S_3)=4. In any odd characteristic p, G=C_{p^a}×(C_2×C_2), a>=1, is genuinely modular and beta_sep(G)=p^a·3=(3/4)|G|. Here beta_sep(C_2×C_2)=3 from the standard nonmodular 3/4 bound plus direct three-sign-character witness (all degree-two invariants squares, xyz separates appropriate sign triples). These examples demonstrate sharpness even within modular groups, not just over all groups fixed characteristic. The normal p-factor identity produces many further families by nontrivial actions and nonsplit extensions.

## 5. Sharp universal zero-separating gap

Corollary. If G does not have a normal Sylow p-subgroup with cyclic quotient, then
  sigma(G) <= |G|/2.
The factor 1/2 is sharp in every positive characteristic, even in modular groups and infinitely many orders.

Proof. The structural reduction from the separate Kohls–Kraft Question 1 proof applies without assuming any invariant-degree maximality: choose a subquotient S of minimal order lying outside the good class (normal Sylow p and cyclic quotient). All proper subgroups and proper quotients of S are therefore good. Repeating the group-theoretic argument:

- If p∤|S|, S is noncyclic. In nonmodular characteristic the known Cziszter–Domokos theorem, quoted as Proposition 1.2 in Elmer–Kohls, gives sigma(S)<=|S|/l<=|S|/2, where l is its smallest prime divisor.
- Otherwise S has nonnormal Sylow p and O_p(S)=1, because any nontrivial normal p-subgroup would yield a proper good quotient with normal Sylow p lifting to one in S.
- If p=2, Baer–Suzuki gives two involutions generating a non-2-group, hence a dihedral subgroup D_{2q} for some odd prime q. It has normal q-complement and nonnormal Sylow 2; Elmer–Kohls Theorem1.3(c)/Theorem4.7 gives sigma(D_{2q})<=q. Propagate by their subgroup inequality to S.
- If p odd, either S odd order (Feit–Thompson solvable) or has cyclic Sylow2 (because proper p'-subgroup good), so Burnside normal 2-complement plus Feit–Thompson again gives solvability. Its minimal normal elementary abelian subgroup must be C_q with q≠p (p-core-free, and proper good nonmodular subgroup). Its product with Sylow p is normal (quotient good); if proper, characteristic Sylow p of that product would be normal in S. Hence S=C_q⋊P. Faithfulness of action by O_p(S)=1 embeds P in cyclic Aut(C_q); if |P|>p, the subgroup formed by C_q and its order-p subgroup has nonnormal Sylow p, contradiction to minimality. Thus S=C_q⋊C_p with q>p. This is p-nilpotent with nonnormal Sylow p, and the same Elmer–Kohls theorem gives sigma(S)<=|S|/p<=|S|/2.

Use Elmer–Kohls Proposition3.9 subgroup inequality and Proposition3.8 quotient inequality, together with sigma(H)<=|H|, to propagate from S to G exactly as for separating degree. This proves the bound using established strict estimates on the obstruction classes (none of those individual sigma bounds is new).

Sharpness: characteristic two sigma(S_3)=3 by Elmer–Kohls Example4.10, ratio1/2. Odd characteristic sigma(C_2×C_2)=exp(C_2×C_2)=2 by the prior nonmodular abelian formula they cite. The normal p-factor identity then gives sharp modular families C_{2^a}×S_3 and C_{p^a}×(C_2×C_2), respectively, with the latter a>=1. We do not claim a classification of all groups attaining ratio1/2. In characteristic p not dividing |G| and no modular examples allowed, the older sharper smallest-prime nonmodular factor remains prior.

## 6. Scope, references, and priority

Algebraically closed k matches both sources; lower proof works algebraically over perfect infinite fields with appropriate orbit-separation convention, but no finite-ground-field claim is made. The exact quotient lower bound crucially uses N a p-group acting freely on the regular index set; it need not hold for normal p-prime subgroups. No finite group theorem about beta (generator degrees) is inferred.

Conventional prior search on 26 December 2026 terms "separating Noether number" "normal p-subgroup" quotient exact; "beta_sep" "p-core" invariants quotient exact; "sigma(G)" "sigma(G/P)" normal Elmer Kohls equality; "zero-separating" "normal p-subgroup" sigma quotient multiplication; "separating invariants" "normal p-group" lower bound degree quotient. Results included original paper Theorem4.1 and 4.3, remark3.14 monotone quotient, and group-relative bounds; no corresponding arbitrary-normal-p lower factor or global sigma gap proof found. The source regular-monomial mechanism is explicitly credited. Exact internal source ID searches already returned zero prior to companion work. Specialist archive completeness unavailable/unauthorized; no settled novelty or first-priority claim. No external publication, peer-review, author contact, or repository edits.

- M. Kohls and H. Kraft, Degree bounds for separating invariants, Math. Res. Lett. 17 (2010) 1171–1182, DOI10.4310/MRL.2010.v17.n6.a15, arXiv:1001.5216, Theorem2.
- J. Elmer and M. Kohls, Zero-separating invariants for finite groups, J. Algebra 411 (2014), 92–113, DOI10.1016/j.jalgebra.2014.03.044, arXiv:1308.0991, Propositions2.5,3.8,3.9,3.12, Theorems4.1,4.3,4.7, Example4.10.
- K. Cziszter and M. Domokos, On the generalized Davenport constant and the Noether number, Cent. Eur. J. Math. 11(9) (2013), 1605–1615 (as credited by Elmer–Kohls Proposition1.2).
- Companion candidates "Kohls–Kraft Question1: maximal separating Noether number for every finite group" (group structural reduction), "The sharp separating Noether gap for all finite groups in positive characteristic" (beta gap). The proofs reviewed herein do not rely on new assumptions from those manuscripts; Section5 reconstructs the necessary minimal obstruction argument.

