# Fixed-root splitting and the eleven-entry ordinary Franel anchor

Use the [alternating-anchor theorem](https://github.com/blakestone-x/math/blob/ba7a03e23a59c90ed98d5042f877d25f5c341aef/Franel-prime-power-rows/alternating-franel-anchors.md) for a prime \(p>a\ge7\), odd anchor \(a\), and an even branch \(e\). Set \(C_j=\binom{a-1}j\). The branch is alternating when \(C_j^{e-1}=(-1)^j\bmod p\) for all \(j\). On this branch the ordinary row and increment are
\[
 L_q(r)=(1-ap^q r)F_{ap^q-1}(r)/p^q,\qquad
 A_q(r)=(L_q(r)-L_{q-1}(r))/p^{3q}\quad(q\ge1).
\]
Here \(F\) is the ordinary analytic exponent branch with entry \(b\mapsto\omega(b)^e\langle b\rangle^r\). Write \(R=\mathbb Z_p\langle r\rangle\), \(x=ar\), and \(u=a^2\). Use \(\eta=\lim_i H_2(p^i)/p^i\) and suppose \(s=v_p(\eta)<\infty\). An **admissible increment** in this note means any \(q\ge1\) if \(s=0\), or \(q\ge2(s+2)\) otherwise.

Let \(c_j=(-1)^j C_j,\ d_j=((j-(a-1)/2)^2-(a^2-1)/24)c_j\), and \(\ell_j=\log_p\langle C_j\rangle/p\). Define \(G_i=\sum c_j\ell_j^i,\ T_i=\sum d_j\ell_j^i\) for \(i=1,2\), and \(g=\bar G_1,t=\bar T_1\). As in the alternating-anchor theorem,
\[
 \overline{A_q/p^{s+1}}=\overline{\eta/p^s}\,x(r-1)B(x),\qquad
 B(x)=\frac{3-x}{2}t+\frac{g}{48}(x-1)(6x^2+2x-u-3) . \tag{1}
\]
This is a coefficientwise identity valid on the stated admissible range. The exact zeros \(A_q(0)=A_q(1)=0\) follow from the level-independent value \(L_q(0)=S(0)\) and the exact ordinary zero \(L_q(1)=0\) for every \(q\ge0\). These are zeros of the **increments**; for the actual rows only \(r=1\) is asserted to be a common zero here.

## 1. A fixed double residue always genuinely splits

**Theorem.** In an admissible increment, suppose the right side of (1) has multiplicity exactly two at the residue of \(r_*=0\) or \(1\). Then that disc contains exactly two distinct simple zeros of the actual increment \(A_q\), one equal to \(r_*\). This includes cases in which the first calculated displacement digit of the extra root is zero.

Indeed let \(F=A_q/p^{s+1}\in R\). Since \(F(r_*)=0\), we may factor \(F=(r-r_*)J\) in \(R\) (subtract the value term by term and use restricted convergence). Reduction and cancellation in \(\mathbb F_p[r]\) show that \(\bar J\) has a simple zero at the residue of \(r_*\). Hensel therefore gives a **unique** simple zero \(\zeta\) of \(J\) in that disc. It remains to rule out \(\zeta=r_*\): here we use the independent [ordinary rational-zero theorem](https://github.com/blakestone-x/math/blob/6395f2f59d13addf660a88373dd903cc419384ef/Franel-prime-power-rows/ordinary-rational-exponents.md), which proves by the primitive-prime and \(p\)-adic logarithm argument that every rational zero of \(L_q-L_{q-1}\) is simple for \(q\ge1\). Thus \(F'(r_*)=J(r_*)\ne0\). The factorization now gives exactly the two distinct simple roots. Rational-zero simplicity is a separate theorem, not a consequence of the multiplicity of the reduction.

The same factorization gives a precision rule: if two functions in \(R\) vanish at \(r_*\) and agree coefficientwise modulo \(p^h\), their divided functions by \(r-r_*\) agree modulo \(p^h\), and their original difference gains an additional \(p\) on the disc \(r_*+p\mathbb Z_p\). This also yields the following rigorous test for a **fixed triple residue**. At \(r_*=0,1\) with triple multiplicity in (1), \(J\) has a double residue; let \(j_0=J(r_*), j_1=J'(r_*), j_2=[y^2]J(r_*+y)\). Both \(j_0,j_1\in p\mathbb Z_p\), and \(j_2\) is a unit.
- If \(v_p(j_0)=1\), then \(J\) is of exact order one throughout that disc, and there is no extra root.
- If \(j_0\in p^2\mathbb Z_p\), the divided local function \(J(r_*+pz)/p^2\) reduces to \(j_0/p^2+(j_1/p)z+j_2z^2\). A nonsquare discriminant excludes extra roots and a nonzero square gives exactly two extra simple roots. Neither extra root can equal \(r_*\) by the independent rational simplicity theorem. A zero discriminant alone does not decide splitting. The three coefficients in this test refer to the actual \(J\); no unproved third digit of \(F\) is assumed. At a harmonic unit the first test is decidable using the short-anchor derivative modulo \(p^2\) of \(a^4\eta\mathcal V/p\), from the all-level third-digit transfer for \(A_q\).

## 2. Complete leading triple criteria; fourth order is impossible

If \(g=0,t\ne0\) the leading polynomial is a unit times \(x(r-1)(3-x)\), with three distinct simple roots since \(a\ge7\) and \(p>a\). If both vanish, (1) gives no leading nonzero digit. Assume from now on \(g\ne0\) and put \(\tau=t/g\). The cubic \(48B/g\) is
\[
                 P(x)=6x^3-4x^2-(u+5+24\tau)x+u+3+72\tau.\tag{2}
\]
All equations in this section are modulo \(p\). At \(x=0\) and \(x=a\), multiplicities in (1) are one plus their multiplicities in \(P\); elsewhere they are exactly the multiplicities in \(P\).

* A triple residue at \(r=0\) occurs exactly when \(a^2=-6,\ \tau=1/24\). This is \(P(0)=P'(0)=0\); \(P''(0)=-8\ne0\).
* A triple residue at \(r=1\) requires exactly \(3a^3-14a^2+6a+3=0\) and \(\tau=(17a^2-8a-5)/24\). These eliminate \(\tau\) from \(P(a)=P'(a)=0\). A fourth-order residue there would also require \(a=2/9\) from \(P''(a)=0\), hence \(p\mid893=19\cdot47\) by substitution. At \(p=47\) this forces the excluded even anchor \(a=42\); at \(p=19\) it forces \(a=15\), which is ineligible since \(3(15-3)=36\) is square and this prime is \(3\bmod4\) (apply the alternating square-class criterion). Thus the triple test cannot hide a fourth order.
* At a nonfixed residue a triple occurs exactly at \(x=2/9\) when \(u=-1774/243\) and \(\tau=343/5832\), provided \(x\notin\{0,a\}\). This is coefficient comparison with \(6(x-2/9)^3\).

Hence **no first divided defect of an alternating branch with \((g,t)\ne(0,0)\) has a residue of multiplicity four or more**. This classifies triple multiplicities of a finite residue polynomial, not whether triples split over \(\mathbb Z_p\).

An additional consequence is a closed test giving **five actual simple defect zeros**. Both fixed residues collide with the cubic exactly when \(\tau=-(a^2+3)/72\) and \(4a^2-3a-3=0\). The third root of the cubic is then \(2/3-a\), distinct from 0 and \(a\). In fact a collision at 0 would require \(a=2/3\) and \(p=29\), forcing the even anchor 20; a collision at \(a\) would require \(a=1/3\) and \(p\mid32\). Thus both fixed residues are precisely double; each genuinely splits by Section 1, and the other residue is simple. This is a sufficient exact test, not a claim that a branch realizes its hypotheses.

## 3. A second divided actual-row stratum when the first slope vanishes

Still take an alternating anchor, and suppose \(g=0\). Put \(b=1/a-1\), \(\alpha=G_1/p\bmod p\), and \(\beta=G_2/2\bmod p\). The actual rows satisfy, at **every** \(q\ge0\),
\[
 L_q\in p^2R,\qquad
 \overline{L_q/p^2}=(1-ar)(r-1)[\alpha+\beta(r-1)].\tag{3}
\]
Indeed the zeroth and first digits of the anchor vanish and its second digit is the Taylor expansion of the principal exponentials. Every alternating increment lies in \(pR\) already by the alternating theorem (without requiring \(\eta\ne0\)); the level changes \(p^{3q}A_q\) are thus in \(p^4R\), giving the same second digit for the actual rows. Formula (3) gives all simple-residue actual roots and no classification from a multiple or identically zero residual. In particular, if \(\beta\ne0\) and \(1-\alpha/\beta\) is distinct from the two fixed residues \(1\) and \(1/a\), the actual row has exactly three simple roots. Here \(1/a\) is only fixed as a residue class, not asserted to be an exact positive-level root.

If \(\sigma=b(\alpha+\beta b)\ne0\), then the actual row-center root \(\rho_q\) is simple, with \(\rho_0=1/a\), \(\rho_q\equiv1/a\pmod{p^2}\), and derivative of \(L_q/p^2\) equal to \(-a\sigma\bmod p\) in the center disc. If also \(t\ne0\) and \(\eta\) is a unit, **all** next steps and the limiting displacements have exact valuation \(3q+2\) and digit \(\bar\eta\,bt/(a\sigma)\) for \(q\ge0\). More generally when \(s<\infty\) the same law has order \(3q+2+s\) and digit with \(\overline{\eta/p^s}\) once \(q+1\ge2(s+2)\). To see this, \(a^4\overline{V/p}(1/a)=bt\), and \(L_{q+1}(\rho_q)/p^2=p^{3q+1}A_{q+1}(\rho_q)\); (1) and the simple derivative give the stated displacement. The increasing orders give the same limiting digit. This second-stratum law is conditional on its displayed units and does not assert the existence of a named branch with \(g=0\).

## 4. Prime anchor eleven and exact applications

For any even \(n=a-1\ge6\), the first moments admit a shorter factorial-log representation. Write \(\lambda_k=\log_p\langle k\rangle/p\) for \(1\le k\le n\) (these are logs of \(k\), not logs of \(C_k\)). Then
\[
\begin{split}
 G_1 &=2\sum_{k=1}^n(-1)^{k-1}\binom{n-1}{k-1}\lambda_k,\\
 T_1 &=2\sum_{k=1}^n(-1)^{k-1}
 \left[\frac{n(5n-2)}{24}\binom{n-1}{k-1}
        -n(n-1)\binom{n-3}{k-2}\right]\lambda_k .
\end{split}\tag{4}
\]
Use \(\log\langle\binom nj\rangle=\log\langle n!\rangle-\log\langle j!\rangle-\log\langle(n-j)!\rangle\), symmetry, and the zero total coefficient sums. Interchange the factorial sums. In the weighted case expand the moment weight as \(j(j-1)-(n-1)j+n(5n-2)/24\), and sum each of the three terms via the alternating binomial tail formula. Pascal subtraction gives the bracket in (4). Binomials outside their natural range are zero.

At \(a=11\), the distinct nontrivial anchor entries are \(10,45,120,210,252\). Alternation holds exactly when the 2-primary components of 2 and 7 are \(-1\) and those of 3 and 5 are 1. Indeed if \(X,Y,Z,W\) are the respective components of 2, 3, 5, 7, the conditions are \(XZ=-1, Y^2 Z=1, X^3YZ=-1, XYZW=1, X^2Y^2W=-1\). The first and third give \(Y=X^{-2}\); the second gives \(Z=X^4\), hence \(X^5=-1\). An odd power is invertible on the 2-primary subgroup, so \(X=-1,Y=Z=1,W=-1\); the converse is immediate. For \(p\equiv3\pmod4\) these conditions say \(p\equiv11,179,491,611,659,779\bmod840\) with \(p>11\). This is just quadratic reciprocity: \(p\equiv11\bmod24\), \(p\equiv1,4\bmod5\), \(p\equiv1,2,4\bmod7\). From (4), at arbitrary eligible primes,
\[
 g=-824\bar\lambda_2-144\bar\lambda_3+250\bar\lambda_5+168\bar\lambda_7,\qquad
 t=1340\bar\lambda_2+1800\bar\lambda_3-1300\bar\lambda_5-420\bar\lambda_7 .
\]
For \((p,e)=(179,90),(491,246)\), the exact triples \((\bar\eta,g,t)\) are respectively \((12,1,33),(22,288,13)\). The bracket cubic has no residue roots in the first case and just one simple root \(x=192\) in the second; it does not vanish at either fixed residue in either case. Thus at every increment level there are respectively two or three simple defect zeros, but always exactly two actual row roots. The next and limiting actual row-center displacements have order \(3q+3\) for all \(q\ge0\), with digits 36 and 249 respectively, by the alternating-anchor drift formula.

**A nonalternating eleven-entry double residue with no lift.** At \((p,a,e)=(149,11,12)\), the ordinary anchor is balanced: \(\bar S=90,\bar K=0\), and \(\bar\eta=91\). Its leading normalized defect, from the short-anchor identity, is a unit times \(x(x-1)(6x^2+2x-u-3)\). The quadratic discriminant parameter is \(6u+19=745=5p\), so it has a double residue at \(r_*=-1/(6a)\equiv79\bmod p\), distinct from the two simple ones. Exact short-anchor arithmetic gives \(\mathcal V(r_*)\equiv54p\bmod p^2\); the all-level second-digit transfer gives \(A_q(r_*)\equiv32p\bmod p^2\) at every \(q\ge1\). The derivative is zero modulo \(p\) throughout that disc, so all values there have order exactly one and there is **no actual defect root** in the double residue. The other two roots are simple. For the distinct actual row, the center anchor has \(K(1/11)\equiv121p\bmod p^2\), unit row derivative \(-11\bar S\), and the all-level second digit therefore gives actual center-root displacement order \(3q+4\), digit 79 for every \(q\ge0\) (both next-step and limiting). These results use no assertion about a prime range or other exponent classes.

Run `python3 -B verify_franel_fixed_root_splitting.py` for the symbolic congruence patterns in the residue multiplicity classification, the factorial-log identities, and exact named row, harmonic, and double-disc diagnostics. The infinite fixed-root splitting implication uses the independently proved rational simplicity theorem in addition to these finite checks.
