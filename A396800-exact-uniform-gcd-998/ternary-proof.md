# The exceptional prime three, and the exact uniform gcd

For the family F_d=x Exp(F_d^{circ d}), put

    G(d)=gcd_{n>=1}(a_d(n)-n),   d>=1.

Then the exact remaining local valuation is

    v_3(G(d))=v_3(d).

Together with the dyadic theorem and the p>=5 theorem, this gives

    G(d)=2^max(1,v2(d)) * 3^v3(d)
         * product_(p|d, p>=5) p^max(0,vp(d)-1).

Equivalently, let R(d) be the product of distinct prime divisors of d
that are at least5 (empty product1). Then

    G(d)=2d/R(d) if d is odd;  G(d)=d/R(d) if d is even.

The infinite gcd is well-defined and positive: a_d(3)-3=6d is nonzero.
This is a sharp family theorem, not a new closure count for already
settled small-modulus OEIS conjectures.

## 1. A ternary stabilizer filtration
The class of integral series xH with H(0)=1 is closed under composition:
(xH) composed with (xK)=x K(x) H(xK(x)), and the final factor is an
integral unit-constant EGF by the integer Bell formulas. Thus all iterates
below remain x-multiples with integral quotients, not merely rational ones.
Let g=xH be an integral EGF with H(0)=1. Write g in K_r if

    g(x)^2=x^2 modulo3^r,

where these squares are ordinary products, NOT composition. Substitution
by any integral zero-constant EGF preserves coefficient congruences.
Consequently the K_r are closed under composition: if g,h belong to K_r,
then (g composed with h)^2=g^2(h)=h^2=x^2 modulo3^r.

We prove g in K_r implies g^{circ3} in K_(r+1). Over F3 write
R=S[x]/x^3 as in the companion proof. Substitution by every xH with unit
constant H fixes S: H^3=1 modulo3, and for every j>=1 the integral scalar
identity gamma_(3^j)(xH)=H^(3^j)e_(3^j)=e_(3^j) fixes each generator.
Continuity then fixes its closed generated subalgebra. Write g=xA+x^2B, A,B in S, A(0)=1.
If g is in K_1, then x^2A^2=x^2. The free S-module decomposition forces
A^2=1. Since A+1 has unit constant2, it is invertible, so A=1.
Thus modulo3 substitution by g is

    P0+xP1+x^2P2 -> P0+xP1+x^2(P2+B P1),

and the operator U=T_g-I satisfies U^2=0 modulo3 on the ENTIRE ring.

Now work integrally. If g is in K_r, then U(x^2)=3^r V for an integral
EGF V. Since U is integer-linear and preserves coefficient integrality,

    (T_g^3-I)(x^2)=3U(x^2)+3U^2(x^2)+U^3(x^2)
                 =3^(r+1)V+3^(r+1)U(V)+3^r U^2(V).

The last summand is divisible by3^(r+1), because U^2=0 modulo3. This
proves the filtration step without division or a nonintegral Taylor series.

## 2. The base iterate and weighted exponential
For any integral f=xH with H(0)=1, mod3 write f=xA+x^2B over S.
Substitution fixes S and A^3=1. Hence f^{circ3}=x+x^2C for some C in S;
its ordinary square is x^2. Therefore f^{circ3} belongs to K_1.
The preceding filtration implies

    f^{circ3^r} belongs to K_r, for every r>=1.       (A)

If 3^r divides d, let g=f^{circ d}. Closure under composition shows
g belongs to K_r. Also the universal composition-order lemma from the
companion proof gives

    g=x modulo3^(r-1),                             (B)

where r=1 is vacuous.

Write g=x(1+h), with integral h of constant0. Then

    g^2-x^2=x(g-x)(2+h).

The last factor is a unit in the Hurwitz ring modulo3^r. Thus (A) gives
x(g-x)=0 modulo3^r.

For r>=2, set delta=g-x. By (B), delta=3^(r-1)V with integral V. For
k>=2, gamma_k(delta)=3^(k(r-1))gamma_k(V) is divisible by3^r. Consequently

    Exp(g)=Exp(x)(1+delta) modulo3^r,
    x Exp(g)=x Exp(x) modulo3^r.                   (C)

For r=1, delta=x^2 C modulo3. The identity

    gamma_k(x^2)=((2k)!/k!) e_(2k)

vanishes modulo3 for every k>=2: the integer product (k+1)...(2k)
contains a multiple of3. Thus Exp(delta)=1+delta modulo3 and the same
conclusion(C) holds. Again all gamma operations are integral before
reduction; the factorial expression is an integer, not modular division.

Apply(C) with f=F_d and 3^r|d. Its defining equation yields
F_d=x Exp(x) modulo3^r, so a_d(n)=n modulo3^r at EVERY index.

## 3. Exact sharpness and the gcd
The universal coefficient identity already constructively certified is

    a_d(5)-5=10d(66d^2-9d+5).

The parenthesized factor is2 modulo3, for every d. Thus this witness
has valuation exactly v3(d), completing the local theorem (also when
3 does not divide d).

For completeness, gcd(a_d(3)-3,a_d(5)-5)=2d: after factoring2d, the
remaining factors are3 and5(66d^2-9d+5), the latter1 modulo3. Therefore
G(d) divides2d and has no additional prime divisors. Combining the exact
2-adic and p>=5 valuations gives the displayed closed formula for G(d).

## Attribution and scope
The prime3 residue statement at depth1 is prior work: Lien-Hung Su,
Congruence Structures and Diagonal Inversion in Formal Generating
Functions, DOI10.5281/zenodo.23564835, Theorem8.2/Corollary8.3 (2026-10-23).
The present argument extends it to every ternary depth and gives the exact
uniform gcd when combined with the companion theorems. Source-specific
prior work and the bounded nature of the literature audit are recorded in
proof.md. No claim that Su's depth1 result or adjacent named conjectures
were first solved here. Classical proof, not Lean; no external submission.

Independent Bell recurrences check d=9 through index700 modulo9 and d=27
through index500 modulo27. These are recorded only as corroboration, not
as proof of the all-depth filtration. The exact universal index5 polynomial
is also verified by the constructive symbolic dyadic packet.

## Companion sources and exact replays

The [dyadic proof and symbolic coefficients through index 7](../A396800-uniform-dyadic-depth-996/proof.md) give the universal \(a_d(5)\) witness, and the [odd-prime lifting proof](../A396800-uniform-odd-prime-depth-997/proof.md) gives the order lemma used in (B). Run python3 gcd-check.py to reproduce gcd-replay.txt using the integral Bell recurrence in bell.py. Compile ternary.cpp with C++17 and run the executable with arguments 9 700 and 27 500, respectively, to reproduce ternary-replay.txt. These finite checks corroborate the all-index proof rather than replace it.
