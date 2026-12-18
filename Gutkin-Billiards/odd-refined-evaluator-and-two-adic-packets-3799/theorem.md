# Refined odd Gutkin lead congruences and effective irreducibility

For odd \(n=2m-1\ge5\), write \(A=m-1\) and \(Q\) for the primitive reduced polynomial of the [odd evaluator 3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md). Let \(F\) be any nonconstant primitive rational factor of \(Q\) with leading coefficient \(L>0\). Then \(d=\deg F\) is even and
\[
m^dF(A/m)=L^n .
\]
As in 3626, in a proper factorization the two (possibly grouped) leads satisfy \(1<L\le M,\ LM=m-1,\ \gcd(L,M)=1\), and \(L^{n-1}\equiv 1\bmod M\), symmetrically for \(M\).

## Higher congruences

At each odd \(p\mid m\), put \(e=v_p(m)\). Let \(\epsilon,\eta\in\{0,1\}\) indicate whether \(F\) carries respectively the initial \(+1\) and initial \(-1\) packet in [odd-prime half-successor packets](../odd-half-successor-newton-packets-3795/theorem.md); omit the first at \(p=3\). Then
\[
\boxed{ L^{n-1}\equiv1+2m\eta\pmod{p^{e+1}}. }
\]
Indeed, by the packet theorem, other packet multiplicities at each reduction are multiples of \(p\) (later widths \((p-1)p^{i-1}\) for \(i\ge2\)); those first packets leave offsets \(-3\epsilon\) and \(-\eta\). Thus over \(\mathbb F_p\),
\[
 \bar F(X)=\frac{\bar L\,G(X)^p}{(X-1)^{3\epsilon}(X+1)^\eta}
\]
for a monic \(G\). For instance one can first check over the residue splitting field, then note that the unique monic \(p\)-th root of the numerator lies in \(\mathbb F_p[X]\). As \(p\ge3\), the penultimate-to-leading ratio \(b\) of \(F\) therefore satisfies \(b\equiv3\epsilon-\eta\pmod p\), by expansion at infinity; also \(d\equiv-3\epsilon-\eta\pmod p\). The evaluator, divided by unit \(L\), reduces to \(L^{n-1}\equiv (m-1)^d + mb(m-1)^{d-1}\equiv1-m(d+b)\bmod p^{e+1}\), since \(d\) is even and \(2e\ge e+1\). This proves the congruence. In any proper factorization exactly one grouped factor contains the initial \(-1\) packet. Thus for an odd \(p\mid m\) exactly one grouped lead has \(v_p(L^{n-1}-1)=e\); all others have valuation at least \(e+1\).

If \(a=v_2(m)\ge1\), then
\[
 \boxed{L^{n-1}\equiv1\pmod{2^{a+1}},\qquad L\equiv\pm1\pmod{2^a}.}
\]
Indeed the [exact 2-adic packet theorem](two-adic-packets.md) implies every residue multiplicity of \(F\) divisible by 4, hence its reduction in \(\mathbb F_2[X]\) is a fourth power. In particular \(b\) is even and \(d\) is even. The same evaluator expansion modulo \(2^{a+1}\) gives 1, since \(2^{2a}\) is a multiple of \(2^{a+1}\). Now \(n-1=2(m-1)\) with \(m-1\) odd, so \(v_2(L^2-1)\ge a+1\). Of \(L-1,L+1\), one has valuation one, hence the other at least \(a\), proving the last conclusion (for \(a=1\) it is immediate as \(L\) is odd).

## Effective moving-prime consequence: all low-order cofactors

Let \(m=cp^a\), \(c\ge2\), \(p\) odd, \(a\ge1\), with \(\gcd(2(c-1),p-1)\in\{2,4,6\}\) and \(p^a>c^2-c+1\). Then \(Q\) is irreducible, with no additional parity or exponent restriction.

Indeed, reproduce the order test from [3791](../odd-moving-prime-orders-3791/theorem.md): for \(q=p^a\) the order \(r\) of the smaller lead \(L\) divides \(\gcd(2(c-1),p-1)\) and \(q\mid\Phi_r(L)\). Orders 1 or 2 require \(L\ge q-1>\sqrt{cq-1}\). For \(r\in\{3,4,6\}\), write \(\Phi_r(L)=L^2+bL+1\) where \(b=1,0,-1\). Then \(u=\Phi_r(L)/q\) satisfies \(1\le u\le c\) and \(L\mid c-u\). Indeed \(\Phi_r(L)\le m+L<m+q\); the divisibility follows from \(u(m-1)=cL(L+b)+c-u\). If \(u<c\) then \(L\le c-1\) and \(q\le c^2-c+1\); hence \(u=c\). The only remaining shape is \(r=3\), \(m=L^2+L+1\), \(M=L+1\) (other signs violate either distinct coprime leads or the smaller-lead choice). Here \(p\ge7\), and \(\operatorname{ord}_p(M)=6\) because \(LM\equiv-1\pmod p\). Both \(\Phi_3(L)\) and \(\Phi_6(M)\) equal \(m\). At \(p\), the other cyclotomic factors of \(L^3-1\) and \(M^6-1\) are units. Therefore \(v_p(L^3-1)=v_p(M^6-1)=e\), and as \(3,6\mid n-1\) by the original evaluator and \(p\nmid n-1\), both \(v_p(L^{n-1}-1)\) and \(v_p(M^{n-1}-1)\) equal \(e\). This contradicts the refined congruence, as one factor lacks the unique initial \(-1\) packet. This supersedes the auxiliary exponent-one and degree-band restrictions for this particular cyclotomic equality case. The local degree-band argument remains valid independently.

## Effective large 2-part family

Let \(m=D c\), \(D=2^a\), \(a\ge2\), \(c\) odd. Then \(Q\) is irreducible if \(c<4D-3\), except possibly \(c=2D-1\) or \(2D+1\). In particular \(c<2D-1\) has no exceptions. At the two possible exceptions necessary tests for reducibility are
\[
 \operatorname{ord}_{c}2\mid 2(m-1),\qquad 3^{2(m-1)}\equiv1\pmod{D\pm1}
\]
where \(D-1\) applies at \(c=2D-1\) and \(D+1\) at \(c=2D+1\); the order of 2 modulo \(c\) is exactly \(a+1\) or \(2(a+1)\), respectively.

For the proof, positive complementary leads have opposite signs modulo \(D\) and exceed 1. After swapping write \(L=Dk+1\), \(M=Dj-1\) with positive \(k,j\). Then \(c=Dkj+j-k\) and \(k,j\) have opposite parity. If both at least 2, monotonicity gives \(c\ge6D-1\). If one equals 1 and the other is even at least 4, then \(c\ge4D-3\). Thus only \((k,j)=(2,1),(1,2)\) remain and yield the listed \(c\)'s, with smaller lead \(D-1\) or \(D+1\). Twice that lead is \(c-1\) or \(c+1\), so its lead congruence mod \(c\) forces \(2^{2(m-1)}\equiv1\pmod c\). For \(c=2^{a+1}-1\), the least exponent is \(a+1\) by size; for \(c=2^{a+1}+1\), half the claimed order gives \(-1\), and smaller possible proper divisors of \(2(a+1)\) are at most \(a+1\), which cannot give 1. The larger lead reduces to \(3\) or \(-3\) modulo the smaller, giving the other test by the complementary modulus clause of 3626. No assertion that the remaining cases factor.

The large-2-part derivation adapts the leading coefficient size argument of the **even-index** [3764](https://github.com/blakestone-x/math/blob/aa32071d72cf7cd407d66034498c7d76c7c894b9/Gutkin-Billiards/even-small-order-and-dominant-two-power-3764/theorem.md), but the exceptional order check is weaker because the odd evaluator here only gives the modulus displayed above. Historical context: [BFLT 1999](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf), Conjecture 3, Theorem 4, Proposition 2. Targeted Dec 18 source check did not identify these scoped refined congruences; no priority claim. Independently cold audited, including the local multiplicity offsets, exact lead valuations, and complementary congruence claims. This does not settle unrestricted irreducibility.
