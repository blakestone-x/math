# Exact splitting of the multiplier-two Franel transfer at depths 1–12

Let \(P=3^q,U=P/3\), let \(R=2^{2(P-U)}\), and let
\[
 H_q(z)=\sum_{k=0}^{P-1}(-1)^k\exp(z\log((-1)^k\binom{2P-1}{k})),
 \quad D_q(z)= H_q(z)-R^zH_{q-1}(z),\quad f_q=D_q/3^{3q-1}.
\]
The signed binomial units are principal (Lucas). At positive odd integer \(z\) the literal full-row discrepancy is \(2D_q(z)\) by symmetry, so this factor does not affect the three-adic valuation. \(D_q(1)=0\) follows from \(H_q(1)=2^{2P-2}\), the exact half of the ordinary binomial row sum; \(D_q(0)=0\) follows by alternating signs. For \(q\ge2\), the [previously proved](arbitrary-block-prime-three-digit.md) integral restricted-series first digit for the multiplier-two, block-zero transfer is \(f_q(z)=z-z^4\bmod 3\); for \(q=1\) it is \(z-z^2\bmod3\). Thus Weierstrass preparation counts a total of four roots over the closed unit disk in \(\mathbb C_3\) for \(q\ge2\), or two at depth one.

**New exact finite-depth theorem.** For every \(4\le q\le12\), all four roots are simple and in \(\mathbb Z_3\): the exact 0, the exact 1, and roots in the residue classes 4 and 7 modulo 9. At depths 2 and 3 the two extra roots are conjugate and generate \(\mathbb Q_3(\sqrt{-3})\). At depth one the only roots in the closed disk are 0 and 1, both simple. No claim of all-depth stability is made here.

Write \(a_1,a_2,a_3\) for the first three Taylor coefficients of \(f_q(1+h)\). The exact modular certificate below gives \(a_1\equiv9\bmod27,\ a_2\equiv0\bmod9,\ a_3\equiv-1\bmod3\) on \(4\le q\le12\). Thus \(f_q(1+3t)/27\bmod3=t-t^3\). All three residues there are simple, so integral restricted-series Hensel lifting proves the claimed splitting and the residue classes of the lifted roots. For these depths the exact valuation everywhere on \(\mathbb Z_3\) is \(3q-1+v_3(z)+v_3(z-1)+v_3(z-\alpha_4)+v_3(z-\alpha_7)\), where the subscripts specify residues modulo 9. Indeed the quotient by the four roots is a unit with unit values on the closed disk.

At depth two, \(a_1\equiv6\bmod9,\ a_2\equiv0\bmod3,\ a_3\equiv-1\bmod3\). In the field with \(\pi^2=6\), the translated series \(f_q(1+\pi y)/\pi^3\) reduces to \(y-y^3\bmod\pi\). Its two nonzero roots lift, giving \(v_3(z-1)=1/2\) and the exact quadratic field \(\mathbb Q_3(\sqrt6)=\mathbb Q_3(\sqrt{-3})\), since \(-2\) is a square in \(\mathbb Q_3\).

At depth three, \(a_1\equiv162\bmod243,\ a_2\equiv9\bmod27,\ a_3\equiv-1\bmod3\). Therefore \(g(t)=f_3(1+9t)/729\) is integral restricted and reduces to \(-t(t+1)^2\bmod3\). At \(t=-1\) (equivalently \(z=-8\)), the independent translated jet in the same certificate gives \(g(-1)\equiv27\bmod81,\ g'(-1)\equiv0\bmod81\) and quadratic Taylor coefficient \(1\bmod3\). Put \(\lambda=3\sqrt{-3}\), with \(\lambda^2=-27\). Then \(g(-1+\lambda y)/\lambda^2\bmod\sqrt{-3}=y^2-1\). The two simple lifted roots have \(v_3(t+1)=3/2\), so they are not in the base field and generate exactly the indicated extension; they have \(v_3(z-1)=2\).

## Exact computation

For each row, update \(C_k=(-1)^k\binom{2P-1}{k}\) by the ratio \(1-2P/k\), and update \(L_k\) by its principal logarithm. The coefficient of degree \(j\) at \(z=z_0\) in the child is the sum of \((-1)^k C_k^{z_0}L_k^j/j!\). For the parent replace \(C_k\) by \(RC_k\) and \(L_k\) by \(L_k+\log R\); subtraction gives the certificate. The logarithm expands \(\log(1+y)\) and discards terms whose \(jv_3(y)-v_3(j)\) reaches the working precision. The extra digits permit exact division by the 3-power part of the denominators. Every term past the cutoff has valuation at least the precision by the bound \(j-\lfloor\log_3j\rfloor\). The independent row symmetry, first digit and Hensel arguments are analytic; only the finitely checked Taylor digits depend on this computation.

For depth two the exact valuation on the base field \(\mathbb Z_3\) is \(5+v_3(z)+v_3(z-1)+2\min(v_3(z-1),1/2)\). For depth three it is \(8+v_3(z)+v_3(z-1)+2\min(v_3(z+8),7/2)\), since \(\lambda\) places the two extra roots exactly \(7/2\) above the center \(-8\) in the original variable. The half-integer valuations cannot equal those of differences between base-field elements; hence the ultrametric minimum has no equality ambiguity. At depth one the normalized factor \(z(1-z)\) has exactly the two simple exact zeros, giving \(2+v_3(z)+v_3(z-1)\).

Run the [signed-product checker](verify-three-multiplier-two-752.js) and the [independent literal-binomial checker](verify-three-multiplier-two-literal-752.js) with Node. The latter uses the odd atanh expansion for the principal logarithm. The [recorded output](verify-three-multiplier-two-752.out) includes full jets at depths 1–12, the independent overlap through depth 8, and both shifted calculations at depth three.
