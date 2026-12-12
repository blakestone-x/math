# A critical-value test for moving double residues of ordinary Franel increments

Fix a prime \(p\ge11\), \(1\le a<p\), and an even exponent class \(e\bmod p-1\). Let \(F_n(r)\) be the ordinary Franel sum on its analytic exponent branch, using \(b\mapsto\omega(b)^e\langle b\rangle^r\) at each binomial entry. Put
\[
 L_q(r)=(1-ap^q r)F_{ap^q-1}(r)/p^q,\qquad
 A_q(r)=(L_q(r)-L_{q-1}(r))/p^{3q}\quad(q\ge1).
\]
Thus \(q=1\) is the increment from row level 0 to level 1. The roots under discussion are those of an increment, not those of an individual row \(L_q\). We use the [fixed-root and leading-multiplicity theorem](https://github.com/blakestone-x/math/blob/cd1d52e4a6bc433de2b7863640de6f24151c9221/Franel-prime-power-rows/franel-fixed-root-splitting.md) as background; the result here deals with a double residue without an assumed exact zero.

Write \(R=\mathbb Z_p\langle r\rangle\). Let \(S,K\) be the short-anchor weight sum and centered balance, precisely \(W_j=\omega(\binom{a-1}{j})^e\langle\binom{a-1}{j}\rangle^r\), \(S=\sum W_j\), and \(K=\sum [(j-(a-1)/2)^2-(a^2-1)/24]W_j\). With \(x=ar,u=a^2\),
\[
 a^4\mathcal V=x\left[\frac{3-x}{2}K+
        \frac{(x-1)(6x^2+2x-u-3)}{48}S\right],\qquad
 V\equiv\mathcal V\pmod{p^3}. \tag{1}
\]
As in the [normalized limit](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md), \(A_q\equiv a^4\eta V\pmod{p^h}\) for \(q\ge2h\), where \(\eta=\lim_i H_2(p^i)/p^i\) and \(H_b(N)=\sum_{1\le k<N,p\nmid k} k^{-b}\). We also use the [sharper transfers](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md): \(A_q\equiv a^4\eta\mathcal V\pmod{p^2}\) for every \(q\ge1\), and modulo \(p^3\) for \(q\ge2\). Congruences of series in this note are coefficientwise.

## 1. Exact analytic normal form and stability

**Local theorem.** Let \(f\in R\) and suppose a residue \(r_*\bmod p\) has multiplicity exactly two in \(\bar f\). There is precisely one critical point \(c\in r_*+p\mathbb Z_p\). Let \(D_f=f''(c)/2\in\mathbb Z_p^\times\) and
\[
                    m_f=-f(c)/D_f .
\]
There is a bijective isometry \(z:r_*+p\mathbb Z_p\to p\mathbb Z_p\) with \(z(c)=0\) such that \(f(r)=D_f(z(r)^2-m_f)\). Hence:

* If \(m_f=0\), the disc has exactly one root, of multiplicity two at \(c\).
* If \(m_f\ne0\), the disc has exactly two roots, both simple, if and only if \(v_p(m_f)\) is even and at least two and the unit \(m_f/p^{v_p(m_f)}\) is a square modulo \(p\). Otherwise it has no root.

In the two-root case their separation has order \(v_p(m_f)/2\), and the valuation of \(f\) is the sum of the distances in valuation to the two roots. In the no-root case the valuation at \(r\) is \(\min(2v_p(r-c),v_p(m_f))\).

**Proof.** The reduction of \(f'\) has a simple zero in the disc, so Hensel gives the unique critical point. Taylor expansion within \(R\) gives \(f(c+y)=f(c)+D_f y^2(1+yT(y))\), with \(T\) restricted integral. At \(y=pt\) take the principal square root \(E(t)=(1+ptT(pt))^{1/2}\in1+p\mathbb Z_p\langle t\rangle\); the binomial coefficients \(\binom{1/2}{k}\) are \(p\)-integral. Then \(z(c+pt)=ptE(t)\). The rescaled map has the form \(t\mapsto t+pQ(t)\) with \(Q\) restricted integral, so it preserves distances and is onto by the contraction \(t\mapsto b-pQ(t)\) for any target \(b\). Its derivative is a unit. This proves the root and multiplicity statements by the square criterion in \(\mathbb Z_p\), and the valuations by factoring or by comparing the unequal valuations or unequal leading units in the nonsquare case.

**Stability.** If \(f,g\) agree modulo \(p^h\), \(h\ge1\), and have the same double residue, then \(c_f\equiv c_g\) and \(m_f\equiv m_g\bmod p^h\). Indeed the divided difference of \(f'\) in the disc is a unit and \(f'(c_g)\equiv0\bmod p^h\); evaluating the series and derivatives proves the second assertion. More precisely if \(f-g=p^h E\), their critical values differ by \(p^h E(r_*)\bmod p^{h+1}\), since the displacement from \(c_g\) contributes at order \(2h\) to \(g\), and \(E\) is constant modulo \(p\) on the disc.

Thus if \(s=v_p(\eta)<\infty\), \(V\in p^dR\) and \(\mathcal F_\infty=V/p^d\) has a double residue there, the normalized \(\mathcal F_q=A_q/(a^4\eta p^d)\) agrees with \(\mathcal F_\infty\) modulo \(p^h\) once \(q\ge2(s+d+h)\). If \(m_{\mathcal F_\infty}\ne0\) has order \(m\), the same root count holds for every \(q\ge2(s+d+m+1)\), with the same separation order if there are two roots. When the limiting invariant is exactly zero this argument does not predict the finite-level counts. No harmonic nonvanishing theorem is assumed.

## 2. The first decisive precision and its bottom shift

Assume \(\eta\) is a unit and \(\bar S\ne0\). Put \(f_q=A_q/(a^4\eta)\), and take any integral lift \(r_*\) of a nonzero double residue of \(\overline{\mathcal V}\), not assumed to be an exact fixed root. Such residues can be determined without expanding the full branch: write \(\tau=\bar K/\bar S\). In the coordinate \(x=ar\) the nonzero roots arise from \(P(X)=6X^3-4X^2-(u+5+24\tau)X+u+3+72\tau\); a nonzero \(x_*\) is exactly double if and only if
\[
 u=-6x_*^3+29x_*^2-12x_*-6,\qquad
 \tau=(18x_*^2-8x_*-u-5)/24,\qquad x_*\ne2/9\pmod p . \tag{2}
\]
These are \(P=P'=0\) by elimination and \(P''\ne0\). The local normal form itself does not require \(\bar S\ne0\); it is used for the displayed parametrization.

If \(\mathcal V(r_*)\not\equiv0\bmod p^2\), then every \(f_q\) has order exactly one on the entire disc: it has that value modulo \(p^2\) by the uniform transfer and the vanishing derivative residue. This is a level-independent obstruction, independent of the lift. Otherwise define
\[
 C=\mathcal V(r_*)/p^2\bmod p,\quad
 B=\mathcal V'(r_*)/p\bmod p,\quad D=\mathcal V''(r_*)/2\bmod p\ne0 .
\]
The [bottom correction](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) provides just one extra scalar here:
\[
 \epsilon_1=\bar\eta^{-1}\sum_{j=0}^{a-1}\bar W_j\,[\eta_4P_4(j)+P_2(j)]_{r=r_*},\quad
 \eta_4=H_4(p)/p\bmod p,\qquad \epsilon_q=0\ (q\ge2),
\]
where \(P_4\) is the explicit retained/endpoint quartic and \(P_2\) the three-packet quadratic in that correction theorem. The correction acts on the constant term only after substitution \(r=r_*+pz\), so
\[
 \overline{f_q(r_*+pz)/p^2}=D z^2+B z+C+\epsilon_q,\qquad
             \Delta_q=B^2-4D(C+\epsilon_q) \pmod p. \tag{3}
\]
Changing the lift merely translates \(z\), so does not change the obstruction, the discriminant or the root-count test. If \(\Delta_q\ne0\), it is **necessary and sufficient** at this precision: a square gives two full analytic simple roots and a nonsquare gives none. This follows by Hensel on the reduced quadratic and the lack of any other residue zeros. Equivalently \(m_{f_q}/p^2\equiv\Delta_q/(4D^2)\bmod p\), since \(c_q\equiv r_*-pB/(2D)\bmod p^2\). If \(\Delta_q=0\), (3) alone does not decide lifting; use the exact invariant of Section 1 or further precision. In particular a coincident root of the **reduced** quadratic is not evidence of a double root over \(\mathbb Z_p\).

### A symbolic all-level nonlift family

Suppose a nonzero double leading residue is \(x_*=3\) in (2). This is exactly \(a^2\equiv57,\ \tau=19/6\pmod p\), since \(P''(3)=100\) is nonzero for \(p\ge11\). In this disc use the natural lift \(r_*=3/a\). The entire balance term in (1) disappears, leaving
\[
                   \mathcal V(3/a)=\frac{S(3/a)(57-a^2)}{8a^4}.
\]
The nonzero integer \(57-a^2\) has absolute value less than \(p^2\) since \(a<p\) and \(p\ge11\). Thus its valuation is exactly one, independently of the second digits of the anchor. This proves **no lift at any level** under the unit-harmonic hypotheses, with exact order one on the disc. For instance \((p,a,e)=(29,12,8)\) gives \(\bar S=23,\bar K=10,\bar\eta=18\), \(r_*\equiv22\), and \(A_q(r_*)\equiv26p\bmod p^2\) at every \(q\ge1\).

The same obstruction applies in any divided stratum when \(d=0\) or 1, \(S,K\in p^dR\), \(S(3/a)/p^d\) is a unit, and \(3/a\) is a repeated leading residue of \(V/p^d\). The anchor equality is still precise modulo \(p^2\) after division by \(p^d\), and shows order one there. Thus it excludes lifts for \(q\ge2(s+d+2)\) when \(s<\infty\). For an alternating odd anchor with \(a\ge7\), \(d=1\), and a harmonic unit, the [all-level alternating congruence](https://github.com/blakestone-x/math/blob/ba7a03e23a59c90ed98d5042f877d25f5c341aef/Franel-prime-power-rows/alternating-franel-anchors.md) already gives this exclusion for every \(q\ge1\).

## 3. Two opposite bottom-versus-higher outcomes

The following are ordinary branches with the displayed even classes \(e\bmod p-1\). Each anchor has \(\bar S\ne0\); the nonzero double residues satisfy (2), with integer \(r_*\) as listed. The two quadratics at the first decisive precision are independently reconstructed from the three-packet bottom scalar, and checked against literal corrected ordinary rows at \(q=1,2\).
\[
\begin{array}{r|r|r|r|r|r|r|r|r|r|r|r}
 p&a&e&r_*&\bar\eta&\bar S&\bar K&B&D&C&\epsilon_1&(\Delta_1,\Delta_{q\ge2})\\\hline
101&11&68&24&17&36&37&23&20&21&14&(52,61)\\
103&13&14&86&101&16&89&29&27&62&102&(21,16)
\end{array}
\]
At \(p=101\), \(52\) is a square and \(61\) is a nonsquare. The bottom increment has two distinct simple roots in the double disc, with \(z=(r-r_*)/p\equiv34,81\), whereas every higher increment has **no** root in that disc. At \(p=103\) the bottom discriminant \(21\) is a nonsquare and the higher discriminant \(16\) is a square. Therefore only the higher increments have the two distinct simple roots in the disc, with \(z\equiv28,93\) for every \(q\ge2\). The congruences specify their first lifted digits, not their full \(p\)-adic values. Thus the bottom step can both create and remove an apparent lift relative to the higher steps.

For small deterministic reproduction of the bottom scalar, the normalized packet residues \(P_2(0),P_2(1),P_2(2)\), scalar \(\eta_4\), and the weighted sums \(\sum\bar W_jP_4(j),\sum\bar W_jP_2(j)\) are respectively \((78,62,53),42,(82,26)\) at 101 and \((80,25,77),23,(70,40)\) at 103. The direct bottom row gives \(A_1(r_*)\equiv44p^2\) and \(48p^2\bmod p^3\), respectively. For comparison the previously published \((p,a,e)=(149,11,12)\) double disc \(r_*\equiv79\) never reaches the quadratic test: \(\mathcal V(-1/66)\equiv54p\bmod p^2\), giving exact order one in every increment there.

Run `python3 -B verify_franel_moving_double_residues.py` for modular anchor derivatives, the independent packet reconstruction, direct bottom and higher row witnesses, the two discriminant directions, and the order-one exclusions. These are named applications of the proof, not a prime search or a claim about zeros of the actual rows.
