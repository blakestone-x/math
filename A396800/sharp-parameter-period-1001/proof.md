# Exact uniform parameter periods for the Hanna family

Define F_d=x Exp(F_d^{circ d}) for every integer d>=1 in the integral Hurwitz ring, and set F_0=x Exp(x). Put a_d(n)=[e_n]F_d, e_n=x^n/n!. A positive integer P is a **uniform parameter period modulo M** if a_(d+P)(n)=a_d(n) modulo M for every d>=1 and n>=0.

## Theorem
For every M>=1 the least uniform parameter period is
 U(M) = M * product_{p|M, p>=5} p / c(M),
where c(M)=2 when v_2(M)=1, and c(M)=1 otherwise.
Equivalently,
 U(2)=1, U(2^r)=2^r (r>=2), U(3^r)=3^r,
 U(p^r)=p^(r+1) for every prime p>=5.
Every uniform period is a multiple of U(M). The same periods hold with d=0 included. This does NOT assert that two individual parameters produce the same series only when their difference is divisible by U(M).

This is a parameter-period theorem extending the family results in the preceding packets, not another named OEIS conjecture closure. Credit [Su’s Section 8 small-modulus results](https://doi.org/10.5281/zenodo.23564835) as in the [all-modulus packet](../all-modulus-periodicity-1000/proof.md). The lower-bound input is the previously proved [sharp all-depth gcd theorem (batch 998)](../../notes/Fathom-proof-batch-2026-12-11-998utc.md), stated explicitly in Section 4 below.

## 1. Integral composition facts
All operations are integral Bell-polynomial operations, reduced only afterward. For normalized f=xH, H(0)=1, composition stays in this class:
 (xH) composed with (xJ) = x J H(xJ).
If g=x+p^r h, r>=1, integral Taylor/Bell congruence gives
 g^{circ p}=x modulo p^(r+1).
Indeed during the p iterations every evaluation h(x+p^r v) is h(x) modulo p^r, so each step adds p^r h(x) modulo p^(r+1); p additions vanish. This argument involves no divided coefficient or nonunit cancellation.

In characteristic p the completed Hurwitz algebra is S[x]/(x^p), where S is generated (and completed) by e_(p^j), j>=1. This follows directly from Lucas' rule. Every augmentation element has p-th power zero, so H^p=1. The integral identity gamma_(p^j)(xH)=H^(p^j)e_(p^j) shows that substitution by f fixes S. Its linear coefficient A in the x-basis satisfies A^p=1. Thus f^{circ p} has linear coefficient one. The operator T_(f^p)-I raises positive x-degree and vanishes on S; its p-th power is zero. Consequently f^{circ p^2}=x modulo p. Lifting gives
 f^{circ p^(r+1)}=x modulo p^r.                         (1)
For p=2, already f^{circ2}=x modulo2, since f=xA in S[x]/x^2. Hence the sharper bound is
 f^{circ 2^r}=x modulo2^r.                             (2)

## 2. The exceptional ternary stabilizer
Let K_r consist of normalized integral g such that the ordinary square g(x)^2=x^2 modulo3^r. It is closed under composition.
Modulo3, f^{circ3}=x+x^2B over S, so f^{circ3} belongs to K_1. If g belongs to K_r, its reduction has form x+x^2B: write g=xA+x^2B and use A^2=1, A(0)=1, to deduce A=1 because A+1 is a unit. Therefore U=T_g-I satisfies U^2=0 modulo3 on the entire Hurwitz algebra.
Write U(x^2)=3^r V. Then
 (T_g^3-I)(x^2)=3^(r+1)V+3^(r+1)UV+3^r U^2V
is divisible by3^(r+1). Inductively,
 g=f^{circ3^r} belongs to K_r.                        (3)
Also (1) gives g-x divisible by3^(r-1) when r>=2.

Let u=f^{circ d}=xJ, including d=0. Put delta=g-x and delta(u)=xW; here W has constant coefficient zero, by normalized composition. Substituting u into (3) gives
 (u+delta(u))^2-u^2=x^2 W(2J+W)=0 modulo3^r.
The factor 2J+W is a unit, so x^2W=x delta(u)=0. No cancellation of x is used.
For r>=2, delta(u) is divisible by3^(r-1); thus gamma_k(delta(u))=0 modulo3^r for k>=2. For r=1, gamma_k(delta(u))=e_k W^k: W^3=0, while x e_2=3e_3=0. Hence in both cases
 x Exp(delta(u))=x modulo3^r.
Using Exp(u+delta(u))=Exp(u)Exp(delta(u)) yields
 x Exp(f^{circ(d+3^r)})=x Exp(f^{circ d}) modulo3^r.    (4)
Thus the fixed-point operators for parameters d and d+3^r are identical, including d=0.

## 3. Upper parameter periods
On normalized series f=xH with H(0)=1, the weighted operator f -> x Exp(f^{circ d}) increases the order of a difference by at least one: composition and Exp preserve congruences in the degree filtration, and multiplication by x then raises degree. Thus it has at most one fixed point in this class over each coefficient ring; the reduction of the integral F_d is one. At d=0 the fixed point is x Exp(x). Equations (1), (2), and (4) make these weighted operators identical at the claimed parameter shifts. In particular, the ternary argument does not assert equality of the unweighted operators or cancel x.
The remaining special case is modulo2: for every normalized u=xJ, augmentation nilpotence and gamma_k(x(J-1))=(J-1)^k e_k give
 x Exp(u)=x Exp(x) modulo2,
since (J-1)^2=0 and x^2=0. Therefore every F_d is the same modulo2, and the uniform parameter period is1.
This proves all the listed upper periods, with d=0 included.

## 4. Sharpness from the all-depth gcd theorem
The earlier exact result, for every t>=1, is
 G(t)=gcd_{n>=1}(a_t(n)-n)=
  2t/R(t) if t is odd, and t/R(t) if t is even,
where R(t)=product_{p|t,p>=5}p.
Equivalently v_2G(t)=max(1,v_2t), v_3G(t)=v_3t, and
v_pG(t)=max(0,v_pt-1) for p>=5.
This result was proved for all coefficients and all depths, not inferred from a finite prefix. Low-coefficient witnesses include a_t(3)-3=6t, a_t(5)-5=10t(66t^2-9t+5), and the degree-five a_t(7)-7 polynomial; for p>=5 the all-depth witness is at N=p(p-1)+3, supported by the finite-Bell/Newton-basis proof in batch997.

Suppose P is any uniform period modulo p^r, initially assuming only d>=1. Let U be the upper period established above. Then
 F_P = F_(P+U) = F_U = F_0 modulo p^r.
The first and last equalities use the proved upper period (which includes d=0); the middle equality uses P at positive d=U. Since [e_n]F_0=n, p^r divides G(P).
For p>=5 this forces p^(r+1)|P; for p=3 it forces3^r|P; for p=2,r>=2 it forces2^r|P. Modulo2 there is no restriction and P=1 works. These match the upper bounds. CRT proves the formula for arbitrary M. QED.

## Relation to the preceding theorem
Together with all-modulus eventual index periodicity, this makes the infinite (d,n) coefficient array a finite modular table: the d-period above is sharp; the preceding index period/preperiod bounds are merely explicit upper bounds and are not claimed sharp.
