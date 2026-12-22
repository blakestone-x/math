# All remaining exceptional Lie simple groups: finite stabilizer selector

**Theorem (independently internally audited).** Every finite simple group of exceptional Lie type admits an automorphism-invariant two-winner stabilizer selector with opposite element-order support. Suzuki and small Ree were already proved in [Suzuki and small Ree](../finite-group-families-4424/Suzuki-small-Ree.md); this note covers G2(q≥3), F4(q), E6(q), twisted ^2E6(q), E7(q), E8(q), ^3D4(q), ^2F4(q=2^{2m+1}≥8), and the simple Tits group ^2F4(2)'. Via [chief-factor closure](../finite-group-families-4424/selector-chief-factor-closure.md), every finite group with any such composition factor has a finite graph of that clique-complex fundamental group and ordinary DP-color function not eventually quasipolynomial.

## 1. Toral selector lemma

Let L be the simple central quotient of the finite fixed-point group of a connected simple simply connected algebraic group G, of characteristic p and Weyl group W. Suppose r,s are distinct odd prime divisors of |L|, not p, not dividing |W| or the center order, and:
(i) there is no element of order rs;
(ii) the Sylow r-subgroup is cyclic; the Sylow s-subgroup is abelian with elementary rank at most two.
Then allow precisely identity and elements of order r or s. A pure allowed subgroup is contained in the unique conjugacy class of maximal elementary subgroup of its abelian Sylow subgroup, denoted R of size r or S of size s^b (1≤b≤2).

For a toral subgroup A, conjugation N_G(A)/C_G(A) has order dividing |W|: take a maximal torus T containing A. If g normalizes A then T and gTg^-1 are maximal tori of the connected identity component of C_G(A), as both are connected tori centralizing A. Conjugate gTg^-1 back to T by h in that component. Then hg normalizes T and acts on A exactly as g. The action image is thus a quotient of the subgroup of W preserving A. Restricting to finite fixed points preserves divisibility. The central quotient causes no difficulty: since r,s are coprime to the central kernel, a toral elementary subgroup in L has a unique r- or s-primary lift inside its full preimage (abelian preimage inside the lifted abelian Sylow times central kernel); conjugators preserve it, and the induced action image again has order dividing |W|. Thus if the other prime divides the finite normalizer, it divides the centralizer; an element of that other prime order commuting with a nonidentity element of A then has product of order rs, impossible. This works for every nontrivial pure allowed subgroup, all of which are toral by the Sylow source below.

A mixed allowed subgroup U has order rs^a, a=1 or2, since each of its Sylow subgroups is elementary. If its Sylow r normalizer count n_r=1, contradiction with forbidden other normalizer prime. Otherwise n_r=s or s² and r divides s−1 or s+1, thus r<s (both odd). Then n_s divides r, is 1 mod s, and therefore is 1, again impossible. The only largest pure types R and S are unique conjugacy types. Assign per-element weights |S|−1 on order r and |R|−1 on order s; both scores tie at (r−1)(s^b−1), all others strictly below. The opposite fixed fractions occur on any nonidentity class intersecting R or S respectively. All data invariant under Aut(L).

## 2. Ordinary exceptional families, exact primitive pairs

Choose primitive primes for q^e−1, q^d−1 with these exponents (order multiplicities of the cyclotomic polynomials in the simply connected finite group order also given):
G2: (3,6), multiplicities (1,1), W primes 2,3; q≥3.
F4: (8,12), (1,1), W primes 2,3.
E6: (9,12), (1,1), W primes 2,3,5.
^2E6: (18,12), (1,1), W primes 2,3,5.
E7: (14,18), (1,1), W primes 2,3,5,7.
E8: (20,30), (1,1), W primes 2,3,5,7.
^3D4: (12,3), (1,2), W primes 2,3.
Zsigmondy applies to every exponent here (all >2, sole exceptional 2^6−1 excluded by G2 q≥3). A primitive prime for exponent e is 1 mod e. In the listed cases such primes exceed every Weyl prime (for exponent 3 the smallest odd possibility is 7), and central quotients have center order dividing 3 or 2, or trivial. The primes are distinct because their multiplicative orders of q modulo the respective primes are distinct.

Nonadjacency is exactly Vasil'ev–Vdovin, Proposition 2.5, cases 1–7, https://arxiv.org/pdf/math/0506294 p.10: our pairs satisfy respectively the conditions larger exponent 6, 12, 12 with smaller 9, 18, 18 with smaller 14, 30, and 12. This includes ^3D4(2), using the proposition itself rather than their Table 9 (which lists one maximal coclique, not all).

For Sylow structure use Enguehard–Michel https://arxiv.org/pdf/1602.01424 Proposition 2.12/2.19 and Theorem 3.2 with its proof at pp.10–12. In ordinary q-integral groups, Sylow Φ_e-torus has order Φ_e(q)^a, where a is the multiplicity in the finite group order. No other factor contributes to the selected prime: a cyclotomic factor Φ_f(q) divisible by r must have f=e r^j (their Lemma 4.2), but r>W primes, and all exponents f in the order factors have only Weyl-prime divisors. The Φ_e-torus therefore contains the full Sylow r, and similarly s. For explicit rank: on the character lattice of that torus the finite-order operator wφ has characteristic polynomial Φ_e(X)^a. Its order divides e (it is semisimple of finite order in characteristic zero with primitive e eigenvalues), so its reduction modulo r is semisimple as r∤e. Since e|r−1, Φ_e splits with distinct roots over F_r. The nullity of q wφ−I modulo r is exactly a. The rational point group's character group is the cokernel of this integral operator, hence its r-primary group has elementary rank a. This gives cyclic rank one, and the rank-two secondary case in ^3D4.

For independently checking multiplicities, the signed factors q^d±1 in the orders (omitting characteristic power and central divisor) have degree lists:
G2: 2,6 (minus);
F4: 2,6,8,12 (minus);
E6: 2,5,6,8,9,12 (minus);
^2E6: 2,6,8,12 minus; 5,9 plus;
E7: 2,6,8,10,12,14,18 minus;
E8: 2,8,12,14,18,20,24,30 minus;
^3D4: (q^8+q^4+1)(q^6−1)(q²−1); first polynomial is Φ3 Φ6 Φ12. These are standard finite reductive order formulas (Enguehard–Michel Proposition 2.12, generalized degrees, and their explicit ^3D4 expansion p.11). Thus §1 proves the listed families.

## 3. Large Ree ^2F4

Write Q=2^{2m+1}≥8 and h=2^{m+1}=sqrt(2Q). Set u±=Q²+Q+1±(Q+1)h. Both odd and >1: Q−h≥4 so u−=(Q+1)(Q−h)+1≥37. Product Q⁴−Q²+1, which is 1 mod 3 since Q≡±1 mod3. Their gcd is 1: common odd prime would divide 2(Q+1)h and thus Q+1, but u±≡1 there. Choose r|u−, s|u+. They are >3. Vasil'ev–Vdovin Lemma 1.5(3), factors m5,m6 and Proposition 2.6(3) imply nonadjacency. The two factors are φ'24 and φ''24 in the square-root field-parameter convention of Frank Himstedt, https://arxiv.org/pdf/0910.1991 §3 p.5, which explicitly identifies their Sylow prime subgroups as cyclic for every prime >3. Weyl F4 primes only 2,3. Both pure prime cyclic subgroups are toral (any semisimple element lies in a maximal torus of the algebraic group). Center trivial, so §1 applies with both elementary ranks 1.

## 4. Tits group

Use the ATLAS order 2^11·3^3·5²·13 and centralizer of each order-13 class of size 13 (ATLAS ordinary character table, p.108 of https://gaetan.chenevier.perso.math.cnrs.fr/ALG1/ATLAS.pdf ; see also https://brauer.maths.qmul.ac.uk/Atlas/v3/group/TF42/). Thus no element of order 65. Forbid all orders other than identity, powers of 5 and powers of 13. A mixed subgroup has n_13 dividing 25, 1 mod13, necessarily 1. But N(C13)/C(C13) embeds in Aut(C13) order12; centralizer has order13. Hence no factor5 and no mixed subgroup. The maximal pure types are full Sylow 5 and Sylow13, unique by Sylow conjugacy; per-element weights 12 and 24 tie them. Opposite order support automatic. No information about exponent or conjugacy classes of order 5 needed.

All selectors are intrinsic. The only external input is established finite group theory, not a published DP-color claim. Novel contribution is the transfer via the earlier DP stabilizer-selector/chief-factor proof. Independent cold audit passed (including exact primitive multiplicities, toral normalizer, large Ree and Tits).

**Corrected primary source cross-check:** Vasil'ev–Vdovin https://arxiv.org/pdf/0905.1164, Table 4 p.29 includes every chosen pair in a coclique, including ^3D4(2) using r12 and option r3, ^2F4(8) using s5,s6, and Tits using {3,5,13}. For E6(q>2) choose option {r4,r12} with mandatory r9; for ^2E6(q>2) choose {r4,r12} with mandatory r18. E7 and E8 both have the selected exponents mandatory. This is the corrected 2009 source (its Prop.2.7 supersedes 2005 Prop.2.5); cite Table 4 as definitive. In §2 the phrase "orders modulo q" should be read as orders of q modulo the respective prime (as clarified immediately afterward).
