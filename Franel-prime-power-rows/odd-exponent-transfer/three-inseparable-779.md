# Four probes resolve the first inseparable p=3 Franel branch

Use the normalization and symbols of [batch 774](three-deferred-rule-774.md), for the four deferred aligned width classes \((a,i)\equiv(2,0),(2,1),(7,7),(7,8)\bmod9\) at every \(q\ge3\). Assume the first transition gives \(f(t+3w)/27=g(w)\) with \(\bar g(w)=A-tw^3\), i.e. the branch \(B=0\). Let \(u\in\{0,1,2\}\) satisfy \(u=A/t\pmod3\), and \(z_0=t+3u\). Define
\[
 C=f(z_0)/81\bmod9,\qquad
 D=(f(z_0+9)-f(z_0))/243\bmod3.
\]
Thus \(C,D\), and the preceding branch \(A,B\) in 774, use only the four evaluations \(f(t),f(t+3),f(z_0),f(z_0+9)\bmod729\).

- If \(3\nmid C\), the three cluster roots form an irreducible cubic over \(\mathbb Q_3\), each at \(v_3(z-z_0)=4/3\). For all base-field points \(z\equiv z_0\bmod9\), \(v_3(f(z))=4\).
- If \(3\mid C\) and \(D\ne0\), there is exactly one simple base-field root \(\rho\equiv z_0\bmod9\) with \((\rho-z_0)/9\equiv-(C/3)/D\bmod3\). The other two roots are simple and have \(v_3(z-z_0)=3/2\), and each generates \(\mathbb Q_3(\sqrt{3D/t})\). On the base-field disk \(z\equiv z_0\bmod9\), \(v_3(f(z))=3+v_3(z-\rho)\).
- If \(C=3\) or \(6\) and \(D=0\), the three cluster roots again form an irreducible cubic, now at \(v_3(z-z_0)=5/3\). For all base-field points \(z\equiv z_0\bmod9\), \(v_3(f(z))=5\).
- If \(C=D=0\), all three cluster roots are in \(v_3(z-z_0)\ge2\), and \(J(x)=f(z_0+9x)/729\) is an integral restricted series. Its reduction is a genuine cubic with leading term \(-tx^3\), and is uniquely recovered from its three values at \(0,1,2\) modulo 3 and the fixed leading coefficient. A further inseparable reduction is not ruled out.

For base-field \(z\equiv t\bmod3\) but \(z\not\equiv z_0\bmod9\), the valuation of \(f(z)\) is exactly 3 in all four cases.

## Proof

Write \(h(v)=g(u+v)=\sum_{j\ge0}h_jv^j\). Since \(\bar h(v)=-tv^3\), \(h_0,h_1,h_2\) are divisible by 3, \(h_3\equiv-t\bmod3\), and all later coefficients are integral. The probes are \(C=h_0/3\bmod9\) and \(D=h_1/3\bmod3\), because \((h(3)-h(0))/9=h_1/3+h_2+3h_3+\cdots\). In particular all indicated divisions are exact.

If \(v_3(h_0)=k\in\{1,2\}\), the Newton polygon segment from \((0,k)\) to \((3,0)\) lies strictly below the intervening coefficients provided \(v_3(h_1)\ge2\) for \(k=2\); for \(k=1\) no stronger bound is needed. Each root then has \(v_3(v)=k/3\). The cluster cubic supplied by Weierstrass preparation cannot have a linear factor over \(\mathbb Q_3\), whose nonzero elements have integer valuations; it is irreducible and hence simple in characteristic zero. Scaling back \(z=z_0+3v\) gives the two asserted distances, and on \(v\in3\mathbb Z_3\) uniquely minimal valuation comes from \(h_0\).

If \(v_3(h_0)\ge2\) and \(h_1/3\equiv D\ne0\), the reduction of \(h(3x)/9\) is \(C/3+Dx\). Hensel gives its unique simple base root in \(v\in3\mathbb Z_3\), and the unit-slope reduction gives the exact valuation there after division by its linear factor. In the ramified quadratic field with \(\pi^2=3D/t\), the reduction of \(h(\pi y)/\pi^3\) is \(t(y-y^3)\). Its two nonzero simple roots give the conjugate quadratic pair and the stated exact distance. These roots, with nonintegral valuations over the base field, generate the quadratic extension. If \(C=D=0\), then \(h_0\) is divisible by 27, \(h_1\) by 9, \(h_2\) by 3. The cubic term is uniquely minimal for \(0<v_3(v)<1\). Thus all three roots satisfy \(v_3(v)\ge1\), and substitution gives the asserted reduction of \(J=h(3x)/27\). Degree bounds are justified by the degree-three reduction of \(h\), or equivalently the preceding Weierstrass count in 774.

## Exact finite replay

A direct principal-product computation at \(q=3,4,5\), \(a\le70\), for every \(i\) in the four classes found 38 inseparable reductions: 28 of the first irreducible cubic type, 4 of the second irreducible cubic type, 4 quadratic, and 2 deeper. The two deeper entries are multiplier 2 at depth 3, already settled in [batch 752](three-multiplier-two-splitting-752.md). This finite scope does not imply that deeper cases are exhausted at other multipliers and depths. For example:

| \(q,a,i\) | evaluations modulo 729 | \(C,D\) | Outcome |
|---|---|---|---|
| \(3,29,0\) | \(459,270,648,162\) | \(8,1\) | Cubic at \(4/3\) |
| \(3,56,0\) | \(189,486,486,486\) | \(6,0\) | Cubic at \(5/3\) |
| \(4,61,8\) | \(459,0,0,486\) | \(0,2\) | Quadratic \(\mathbb Q_3(\sqrt3)\) |
| \(5,61,25\) | \(594,378,243,0\) | \(3,2\) | Quadratic \(\mathbb Q_3(\sqrt3)\) |
| \(3,2,0\) | \(0,54,0,0\) | \(0,0\) | Deeper (previously known) |


Run [the product scan](verify-three-inseparable-779.js) and [its replay](verify-three-inseparable-779.out); an [independent exact-binomial replay](verify-three-inseparable-independent-779.js) recomputes the five witness rows without the principal-product recurrence.
