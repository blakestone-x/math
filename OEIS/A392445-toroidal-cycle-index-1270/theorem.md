# Toroidal factorizations: the gcd/product conjecture and a grouped formula

## Status, model, and attribution

The primary OEIS entry [A392445](https://oeis.org/A392445) defines factorizations into a prescribed number of slots, summed over rectangular shapes. Its linked author note, Marko Riedel, [Counting toroidal factorizations](https://combinatorialsums.risc.jku.at/papers/toroidal.pdf), January 2026, labels the dependence of the translation cycle index on the product and gcd of the side lengths a conjecture (page 2, 'Invariance of the cycle index, a conjecture'). His [homepage](https://combinatorialsums.risc.jku.at/) still lists this statement under conjectures. The canonical entry was checked via its indexed OEIS text; direct page opening was unavailable. The author-hosted PDF was read directly. The sequence itself does not label every formula below as conjectural.

The proof is an application of classical finite-abelian-group theory and regular actions, not a new classification theorem. For prior background, Patrick Brosnan's [Orders of Elements in Finite Abelian Groups](https://math.umd.edu/~pbrosnan/Teach/403-11-1/AbelianOrder.pdf), November 11, 2011, proves that the counts of elements of each order determine a finite abelian group, and gives the torsion-count product of gcds. Ben Lynn's [finite abelian group notes](https://crypto.stanford.edu/pbc/notes/group/fgabelian.html) describe the standard invariant-factor and prime-primary decompositions. We give the needed argument explicitly and derive the shape-grouped factorization formula. Targeted searches for A392445 and the toroidal conjecture found no prior resolution; this is not an exhaustive priority search. Default-branch repository search returned no A392445 match.

Only translations of the grid are used. Reflections, interchange of axes, and general torus homeomorphisms are not added to the acting group. Factors are integers at least two. Different ordered rectangular shapes are counted separately in the OEIS row sum, even when their translation actions are isomorphic.

## 1. Exact rectangular classification

For positive q,r, let G(q,r)=Z/qZ x Z/rZ act on its qr slots by translations. Its ordinary cycle index is

    Z_qr=(1/(qr)) sum_{g in G(q,r)} prod_{s>=1} a_s^(c_s(g)),

where c_s(g) is the number of length-s cycles in the slot permutation induced by g. Put N=qr, g=gcd(q,r), and L=lcm(q,r)=N/g.

**Theorem 1.** For two rectangular grids, their ordinary translation cycle indices agree if and only if

    qr=q'r' and gcd(q,r)=gcd(q',r').

In particular the conjecture in Riedel's note is true.

**Proof by explicit conjugacy.** For each prime p, put alpha=v_p(q), beta=v_p(r). The Chinese remainder maps identify the translation group with the product, over p, of C_(p^alpha) x C_(p^beta). Interchange these two coordinates whenever alpha>beta. Applying the inverse Chinese remainder maps gives a group isomorphism

    C_q x C_r -> C_g x C_L.

This is an explicit construction: reduce both coordinates modulo their prime-power factors, reorder the two p-primary coordinates into increasing exponent order independently for every p, then reconstruct one coordinate modulo g and one modulo L by CRT. Zero exponents mean trivial coordinates. A group isomorphism f also identifies the slot sets and satisfies f(x+t)=f(x)+f(t), so it conjugates their regular translation permutation actions. The cycle indices therefore agree for fixed N,g.

Conversely, a translation by an element of order s has all cycles of length s, hence contributes a_s^(N/s). The weighted degree of the cycle index is N, and its largest occurring variable index is the group exponent L: every order divides L, and the element (1,1) has order L. Equality of the polynomials therefore recovers N and L, and hence g=N/L. This proves necessity, including side length one and the one-slot grid. No comparison of factorization data at finitely many n is used. QED.

Notice that the conjugating slot bijection need not preserve rectangular adjacency or Euclidean geometry. Such preservation is neither required nor asserted in the translation-only model.

## 2. Explicit cycle coefficients and arbitrary dimensions

For a positive side vector n=(n_1,...,n_d), put N=prod n_i and L=lcm(n_i). Let e_n(s) be the number of translation elements of exact order s. Then

    b_n(t)=prod_i gcd(t,n_i),
    e_n(s)=sum_{t|s} mu(s/t) b_n(t),
    Z_n=(1/N) sum_{s|L} e_n(s) a_s^(N/s).                    (1)

Here mu is the number-theoretic Moebius function. Indeed, the number of solutions to t x=0 in C_(n_i) is gcd(t,n_i); multiplication over coordinates counts elements whose orders divide t. Divisor inversion gives the second formula, and the regular-action cycle description gives the third. These formulas are integral and require no floating-point roots.

**Theorem 2 (classification/recovery).** Two side vectors, possibly of different dimensions, have the same ordinary translation cycle index if and only if for every prime p the multisets of their positive exponents v_p(n_i) agree. Trivial side factors may be inserted or removed freely.

**Proof.** Agreement of these prime-primary exponent multisets gives an explicit isomorphism by CRT and reordering p-primary coordinates, hence agreement of the regular cycle indices. Conversely the polynomial determines N and every e_n(s). Therefore it determines b_n(p^r)=sum_{s|p^r}e_n(s). Write

    B_p(r)=log_p b_n(p^r)=sum_i min(r,v_p(n_i)).

Then B_p(r)-B_p(r-1) is the number of exponents at least r; successive differences recover the multiplicity of every positive exponent. This reconstructs the prime-primary multisets. This is the standard order-spectrum classification specialized to these regular actions, with a recovery procedure, not a new general finite-group theorem. QED.

Product and total gcd are insufficient in dimension three. For example the grids (2,2,8) and (2,4,4) both have product 32 and gcd 2, but the first translation group has an element of order 8 and the second does not. Their cycle indices differ. Thus the two-dimensional gcd/product criterion is not asserted unchanged for higher-dimensional tori.

## 3. Strong ordered factorizations and a single order-sum

Let F_k^+(n) count ordered k-tuples of integers at least two with product n. Define W_0(n)=1 if n=1 and 0 otherwise, and for k>=1 define

    W_k(n)=prod_{p^a || n} binomial(a+k-1,k-1).

Stars and bars distributes each prime exponent among k slots, so W_k counts positive-integer factors where ones are allowed. Inclusion-exclusion over slots equal to one gives

    F_k^+(n)=sum_{j=0}^k (-1)^(k-j) binomial(k,j) W_j(n).     (2)

For k>=1, this includes F_k^+(1)=0. No term with a negative binomial lower index is used.

Let G_(q,r)(n) be the number of translation orbits of assignments of integers >=2 to the q by r slots with product n. With N=qr and L=lcm(q,r),

    G_(q,r)(n)=(1/N) sum_{s|L, s|v_p(n) for every p|n}
                    e_(q,r)(s) F_(N/s)^+(n^(1/s)).           (3)

For n=1 every positive-length strong factorization count vanishes. For n>1 the perfect-power test is exactly divisibility of all positive prime exponents. To prove (3), a translation of order s has N/s cycles, each of length s. A fixed assignment is constant on each cycle; its product is the s-th power of the product of N/s factors. Thus its fixed assignments are counted by the indicated F^+ term, or zero if n is not a perfect s-th power. Average over group elements (Burnside's lemma). This is equivalent to the primary note's ungrouped double-divisor expression, but groups translations directly by exact order.

For the canonical representative (g,N/g), write E_(N,g)(s)=sum_{t|s}mu(s/t)gcd(t,g)gcd(t,N/g). Formula (3) therefore depends only on N,g, as also follows from Theorem 1.

## 4. Grouping the OEIS row over shapes

Write T(n,N) for A392445's row entry, which sums G_(q,N/q)(n) over all positive divisors q of N. Let omega(u) be the number of distinct prime divisors, including omega(1)=0. Then

    T(n,N)=sum_{g^2|N} 2^omega(N/g^2) G_(g,N/g)(n).           (4)

Together with (2)-(3), this gives the explicit grouped formula

    T(n,N)=(1/N) sum_{g^2|N} 2^omega(N/g^2)
                 sum_{s|N/g, s|v_p(n) for every p|n}
                      E_(N,g)(s) F_(N/s)^+(n^(1/s)).         (5)

**Proof of the multiplicity.** The shapes with gcd(q,N/q)=g can be written q=g a, N/q=g b, where ab=N/g^2 and gcd(a,b)=1. Each complete prime-power factor of N/g^2 must go to exactly one of a,b. There are precisely 2^omega(N/g^2) such ordered choices. This counts all shapes, including transposed ones, with exactly their OEIS multiplicity; it does not quotient across different shapes. QED.

In particular if N is squarefree, (4) reduces to T(n,N)=2^omega(N)G_(1,N)(n)=tau(N)G_(1,N)(n), the squarefree observation in the primary note. More generally, the number of distinct translation cycle-index types among the rectangular shapes with N slots is exactly

    #{g:g^2|N}=prod_{p^a||N}(floor(a/2)+1).

Every such g is realized by (g,N/g), and necessity in Theorem 1 distinguishes different g.

## Scope and verification

The core closure is the precise gcd/product cycle-index conjecture in the linked note. The higher-dimensional classification is a transparent application of classical order-spectrum theory, with explicit recovery, and the grouped OEIS row formula preserves the original shape multiplicities. There is no assertion that a fixed finite list of factorization values determines the cycle index, and no change to the equivalence relation defining the sequence.

The accompanying checker compares literal translation permutations, order-spectrum formulas, p-primary signatures, and literal factorization orbit representatives. Finite tests support the implementation; the all-size conclusions follow from the proofs above.
