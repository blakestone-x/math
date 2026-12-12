# A uniform root-field and valuation classification for 50 of the 54 unit multiplier/block classes at 3

Use the normalized aligned odd block transfer \(f_{a,i,q}(z)=D_i(z)/3^{3q-1}\) of [batch 769](three-all-aligned-second-digit-769.md), \(q\ge3\), \(3\nmid a\), \(0\le i<a\). For one block, write \(f=f_{a,i,q}\) and let \(t\in\{1,2\}\) be the residue of its linear digit \(c_1\bmod3\). The zero at \(z=0\) is exact because the signed alternating sum at both odd block lengths is 1. The coefficient formulas of 769 reduce to \(c_1\equiv a(2+i(i+1))-a^2(2i+1)/2+a^3\bmod3\). In particular its unit property follows by checking the six pairs \(a\bmod3,i\bmod3\); the first digit is \(f(z)=tz-z^4\bmod3\). Thus the disk has exactly four roots counted with multiplicity by Weierstrass preparation, a simple zero at 0 and a cluster of three at \(z\equiv t\bmod3\). Here and below a residue of a point in the closed disk over \(\mathbb C_3\) denotes its residue in the algebraic closure of \(\mathbb F_3\).

Let \(F=f(t)\bmod9\), \(J=f'(t)\bmod9\) and compute both with the polynomial in 769. The following holds at every depth \(q\ge3\), without a finite extrapolation.

* **Cubic case \(F\ne0\).** The three additional roots are simple, each has \(v_3(z-t)=1/3\), and their translated monic cubic factor over \(\mathbb Z_3\) is Eisenstein. In particular none is in \(\mathbb Q_3\). For base-field \(z\equiv t\bmod3\), the exact normalized valuation is 1.
* **Quadratic case \(F=0,\ J\ne0\).** There is exactly one simple base-field root \(\rho\) in \(t+3\mathbb Z_3\). The other two are simple, each has \(v_3(z-t)=1/2\), and each generates \(\mathbb Q_3(\sqrt{3d/t})\) for \(d\in\{1,2\}\) the residue \(f'(t)/3\bmod3\). For all base-field \(z\equiv t\bmod3\) one has \(v_3(f(z))=1+v_3(z-\rho)\).
* **Deferred case \(F=J=0\).** The four classes \((a,i)\equiv(2,0),(2,1),(7,7),(7,8)\bmod9\) require higher digits. There is nevertheless a sharper dichotomy: if \(v_3(f(t))=2\) then the other three roots all have \(v_3(z-t)=2/3\), come from an irreducible cubic, and \(v_3(f(z))=2\) on the entire base-field cluster disk; otherwise all three roots satisfy \(v_3(z-t)\ge1\), and translating/rescaling to \(g(w)=f(t+3w)/27\) gives an integral restricted series with cubic reduction in \(\mathbb F_3[w]\). The latter assertion alone does not classify the higher-digit cases. For \(a=2\), its only actual indices 0 and 1 are covered by the [all-depth theorem](three-multiplier-two-all-depth-767.md) and reflection.

In every case \(v_3(f(z))=v_3(z)\) on \(z\equiv0\bmod3\), and \(v_3(f(z))=0\) on the third base-field residue class. Multiply the valuation scale back by adding \(3q-1\). When \(3\mid a\), the previously known [divisible-multiplier digit](https://github.com/blakestone-x/math/blob/f87f72e5dd9df22239ef51b5bcd694c477a797f2/Franel-prime-power-rows/odd-exponent-transfer/prime-divisible-multiplier-digit.md) independently gives the everywhere-exact valuation \(3q+v_3(a)-1+v_3(z)\) and exactly one closed-disk root.

## Proof

At \(z=t+h\) the Taylor series has coefficients \(b_j\in\mathbb Z_3\) with \(3\mid b_0,b_1,b_2\) and \(b_3\equiv-t\bmod3\), because the first digit in \(h\) is \(-t h^3-h^4\). Its lower Newton polygon, restricted to positive root valuations, controls the cluster. If \(v_3(b_0)=1\), the segment from \((0,1)\) to \((3,0)\) has the intermediate coefficients strictly above its line. Therefore each cluster root has valuation \(1/3\). Removing the exact simple root at zero from the monic Weierstrass polynomial leaves a monic cubic whose coefficients are symmetric functions of the cluster and whose constant valuation is 1; after translating by \(t\) its nonleading coefficients are divisible by 3. Eisenstein proves irreducibility. Over a characteristic-zero field an irreducible cubic is separable, proving simplicity. For a base-field \(h\in3\mathbb Z_3\), the constant term of \(f(t+h)\) is uniquely minimal.

If \(v_3(b_0)\ge2\), \(v_3(b_1)=1\), write \(f(t+3w)/9\). It is integral restricted, and its reduction is \(b_0/9+d w\) with nonzero slope \(d\), giving a unique simple root by Hensel. The quotient by that root has unit values on \(\mathbb Z_3\), either by Weierstrass or by taking the difference of the power series at two inputs and observing that the linear coefficient is the sole unit. This proves the base valuation. In the quadratic extension with \(\pi^2=3d/t\), the rescaling \(f(t+\pi w)/\pi^3\) reduces to \(t(w-w^3)\). Its two roots with nonzero residues lift simply, both have exact valuation \(1/2\) about \(t\), and thus lie outside \(\mathbb Q_3\) and generate this extension. For \(d/t\bmod3=1\) this is \(\mathbb Q_3(\sqrt3)\); for the other unit class it is \(\mathbb Q_3(\sqrt{-3})\), by Hensel on the square of a unit.

If \(v_3(b_0)=2\) and \(b_1\) is divisible by 9, the polygon segment now goes from \((0,2)\) to \((3,0)\): \((1,v_3(b_1))\) and \((2,v_3(b_2))\) are strictly above. Each root has valuation \(2/3\); hence its degree is divisible by 3, and the cluster cubic is irreducible and simple. The valuation on the base disk again follows by the uniquely minimal constant. Otherwise \(b_0\) is divisible by 27, and \(b_1,b_2\) by 9,3 respectively. At any \(0<v_3(h)<1\) the term \(b_3h^3\) has uniquely least valuation. Thus all three cluster roots have \(v_3(h)\ge1\), and the displayed rescaling is integral. The proof for the zero disk divides by the exact zero at \(0\) and uses the unit linear coefficient, and the third disk is nonzero modulo 3.

## Residue census

In this table the entries list \(i\bmod9\); omitted entries in the second and third columns are the cubic cases.

| \(a\bmod9\) | Quadratic | Deferred | Quadratic field |
|---|---|---|---|
| 1 | 0,2,3,6,7 | none | \(\mathbb Q_3(\sqrt{-3})\) |
| 2 | none | 0,1 | none |
| 4 | 5,7 | none | \(\mathbb Q_3(\sqrt3)\) |
| 5 | 1,3 | none | \(\mathbb Q_3(\sqrt3)\) |
| 7 | none | 7,8 | none |
| 8 | 1,2,5,6,8 | none | \(\mathbb Q_3(\sqrt{-3})\) |

There are 36 cubic, 14 quadratic, and 4 deferred pairs. The [checker](verify-three-aligned-root-field-772.js) rebuilds the 54-entry modular classification and independently computes raw signed-log Taylor coefficients for literal blocks at four depths and up to multiplier 17, enough to hit all residue pairs.


The [recorded output](verify-three-aligned-root-field-772.out) gives the independent replay count and residue census.
