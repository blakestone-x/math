# The ordinary Franel defect at its row center, with a Wieferich family

Fix \(p\ge7,\ 1\le a<p\), and an even exponent branch \(r=e+(p-1)t\). Use
\[
 L_q(r)=\frac{1-ap^q r}{p^q}F_{ap^q-1}(r),\qquad
 A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{p^{3q}},
\]
where \(F_n(r)=\sum_k\binom nk^r\) at nonnegative integer exponents of the branch and is Teichmüller-interpolated elsewhere. The **row center** is \(r_0=1/a\), the zero of \(1-ar\) in the anchor correction. A zero of the normalized increment \(A_q\) is a different object from a zero of the actual ordinary branch \(L_q\).

Write \(S_a(r)=\sum_{j=0}^{a-1}W_j(r)\), \(M_a(r)=\sum_j(j-(a-1)/2)^2 W_j(r)\), with \(W_j=\psi_e((-1)^j\binom{a-1}j;r)\) and \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\). Work in \(R=\mathbb Z_p\langle r\rangle\), with bars denoting coefficientwise reduction. Let \(\eta=2L_p(3,\omega^{-2})=\lim_j H_2(p^j)/p^j\). The [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) gives \(A_q\to a^4\eta V\) with agreement modulo \(p^h\) at \(q\ge2h\). The [short-anchor theorem](https://github.com/blakestone-x/math/blob/18a79645222f2e0ae6de2b51bb6c9e2e9bf3ba3a/Franel-prime-power-rows/ordinary-wolstenholme-roots.md) gives \(V\equiv{\cal V}\bmod p^3\), where
\[
 a^3{\cal V}=\frac r2(3-ar)M_a+
     \left[\frac r8(1-a^2)(1-ar)+c_2 a^2(1-3ar/2)\right]S_a,\qquad
 c_2=-r(r-1)(r+1)/12 .
\]
The results about this shape and its multiplicities are independent of any global harmonic nonvanishing hypothesis.

## 1. Exact center factorization and all leading multiplicities at a balanced center

Use \(x=ar,\ u=a^2\), and define the analytic balance \(K_a(r)=M_a(r)-(u-1)S_a(r)/24\). In particular the residues \(\bar S=\overline{S_a}\), \(\bar M=\overline{M_a}\), \(\bar K=\overline{K_a}\) are constants, because the principal powers all reduce to 1. The exact anchor identity is
\[
 a^4{\cal V}
 =x\left[\frac{3-x}{2}K_a(r)
         +\frac{S_a(r)}{48}(x-1)(6x^2+2x-u-3)\right]. \tag{1}
\]
Indeed the part multiplying \(S_a\) before substituting \(K_a\) is \(x(3x^3-2x^2-3x+3-u)/24\), which gives (1) by expanding. In particular
\[
 a^4{\cal V}(r_0)=K_a(r_0),\quad
 a^4{\cal V}'(r_0)=K_a'(r_0)+\frac a2K_a(r_0)
                              +\frac{a(5-u)}{48}S_a(r_0). \tag{2}
\]
The derivative of every Teichmüller-interpolated anchor weight belongs to \(pR\). This identifies the first derivative at the center directly from the same two anchor moments.

It follows that \(\overline V\) vanishes **at** \(r_0\) precisely when \(\bar K=0\), while \(\overline V\) vanishes **identically** precisely when \(\bar S=\bar M=0\). For the latter, the quartic coefficient forces \(\bar S=0\) and then the quadratic forces \(\bar M=0\). If \(\bar S=0,\bar M\ne0\), the only leading roots are \(x=0,3\), both simple, and the row center \(x=1\) is not a root.

When \(\bar K=0,\bar S\ne0\), the entire leading shape is, up to its unit scalar,
\[
                            x(x-1)(6x^2+2x-u-3). \tag{3}
\]
Thus the row center is simple unless \(u\equiv5\bmod p\), when it is exactly double; there is no higher-order center overlap because at \(p=7\), 5 is a nonsquare. More generally, **within this balanced-center situation** the only repeated leading residues are:
* \(x=0\) if \(u=-3\);
* \(x=1\) if \(u=5\);
* \(x=-1/6\) if \(u=-19/6\) (double root of the quadratic).

These cases are disjoint (the apparent coincidence of the last two at \(p=7\) has no square anchor). Otherwise all linear roots of (3) over \(\mathbb F_p\) are simple; the extra two exist precisely when \(6u+19\) is a nonzero square. This is only a classification of **residues**: repeated residues need not split into actual \(\mathbb Z_p\)-roots.

Also, under \(\bar S\ne0\) the center \(x=1\) and the moment center \(x=3\) vanish simultaneously if and only if \(\bar K=0,\ u=57\bmod p\) (at \(x=3\) the \(M_a\) contribution vanishes and the residual \(S_a\) factor is \((57-u)/8\)). Then the leading residues \(0,1,3,-10/3\) are all simple: possible coincidences would force \(p=2,3,5,13,19\), and at \(p=13\) the required \(u=57\equiv5\) is nonsquare, while at \(p=19\) it is zero, impossible for a unit anchor.

### Short-anchor tests in the center disc

If \(\bar K=0,\bar S\ne0,\ u\ne5\bmod p\), the simple root \(\zeta\) of the shape in that disc has first displacement
\[
             \frac{\zeta-r_0}{p}
        \equiv -\frac{K_a(r_0)/p}{a(5-u)\bar S/48}\pmod p .
\]
This uses \(V\equiv{\cal V}\bmod p^3\) and (2). In the double-center case \(u=5\bmod p\), if \(v_p(K_a(r_0))=1\) there is **no shape zero** in \(r_0+p\mathbb Z_p\) and every shape value there has order 1: the derivative vanishes modulo \(p\), so the value is constant modulo \(p^2\) on that disc. If instead \(K_a(r_0)\in p^2\mathbb Z_p\), the one-disc function \(a^4 V(r_0+p z)/p^2\) is integral and has reduction
\[
 \frac{K_a(r_0)}{p^2}+
 \left(\frac{K_a'(r_0)}p+\frac{a(5-u)}{48p}S_a(r_0)\right)z
             +\frac{7u\bar S}{24}z^2\pmod p . \tag{4}
\]
The quadratic coefficient comes from \(x=1+a p z\) in the double leading factor (3), and is nonzero. Thus a nonsquare discriminant in (4) proves exact order 2 throughout the disc, and a nonzero square gives two simple roots; a zero discriminant is a new unresolved-disc test, not a conclusion about splitting. Formula (4) needs only the short anchor through \(p^3\). For actual \(A_q\) and finite \(s=v_p(\eta)\), the normalized-limit theorem transfers the simple tests at precision \(p^h\) after harmonic normalization once \(q\ge2(s+h)\). At a harmonic unit the earlier [higher-step third digit and all-level second digit](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md) give the same tests sooner: the order-one exclusion at every \(q\ge1\) and the quadratic test at \(q\ge2\) (use the [separate bottom correction](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) for a third digit at \(q=1,p\ge11\)).

When \(\bar S\ne0\), the **actual \(L_q\) row root** in this disc is always simple, irrespective of multiplicities or missing roots of the defect, since \(\overline{L_q}=\bar S(1-ar)\) and its derivative is \(-a\bar S\). Let \(\rho_q\) be that root and let \(\rho_0=r_0\). Cubic transfer gives \(\rho_q\equiv r_0\bmod p^3\). If \(m=v_p(K_a(r_0))\le2\), then \(v_p(V(\rho_q))=m\), as (2) gives its center value and \(V\equiv{\cal V}\bmod p^3\). If \(\eta\) has finite order \(s\), the actual row-root step has exact eventual order \(3q+3+s+m\) and first digit
\[
         \frac{\overline{\eta/p^s}\ \overline{K_a(r_0)/p^m}}{a\bar S}
              \pmod p,\qquad q+1\ge2(s+m+1). \tag{5}
\]
Indeed \((L_{q+1})(\rho_q)=p^{3(q+1)} A_{q+1}(\rho_q)\), then negate and divide by the derivative \(-a\bar S\); larger-order later steps give the same result relative to the limit. This includes the harmonic-unit accelerated ranges through \(m=1\) for all \(q\ge0\), and \(m=2\) for \(q\ge1\), from the stated shifted digit congruences. The leading \(m=0\) case is the [uncentered defect test](https://github.com/blakestone-x/math/blob/b6cf04602a406ef1ff89a2b38d182970f4f98f05/Franel-prime-power-rows/harmonic-franel-strata.md). No finite upper order is inferred when \(\eta=0\) or \(m\ge3\).

## 2. A refinement for simultaneous short-anchor collapse

Suppose \(S_a,M_a\in p^k R\) for \(k=0,1,2\) and put \(S_k=\overline{S_a/p^k}\), \(M_k=\overline{M_a/p^k}\), viewed as polynomials in \(x=ar\). Both have degree at most \(k\), because each weight is polynomial of degree at most \(k\) modulo \(p^{k+1}\) by its principal exponential. Using the prebalanced form of (1),
\[
 a^4\overline{V/p^k}
  =\frac{x(3-x)}{2}M_k
    +\frac{x(3x^3-2x^2-3x+3-u)}{24}S_k . \tag{6}
\]
For \(k=0,1\) the degree of the second term, if nonzero, is at least four, while the first has degree at most three. Thus the displayed leading digit collapses if and only if \(S_k=M_k=0\). For \(k=2\), again this is the only option when \(S_k=0\); otherwise a cancellation requires \(S_k=\sigma\) a nonzero constant, since higher degree gives at least five. For such a constant, the quartic coefficient can be absorbed by \(M_k\) exactly when the displayed cubic is divisible by \(x-3\), i.e. \(u=57\). In that case
\[
 3x^3-2x^2-3x+3-u=(x-3)(3x^2+7x+18),\qquad
 M_k=\sigma(3x^2+7x+18)/12
\]
is the necessary and sufficient exceptional moment relation for cancellation. Thus up through the third digit, simultaneous anchor cancellation is not an unstructured test; there is one explicitly specified nontrivial relation. This is a criterion, not a claim that a short anchor realizes the exceptional third-digit relation.

## 3. The three-entry ordinary anchor and a Wieferich law

Take \(a=3\), \(e=2\). More generally this is exactly the same analytic branch for any even \(e\) satisfying \(2^e\equiv4\bmod p\): the signed Lucas anchors on every macroblock have residues \(1,-2,1\), and these have identical Teichmüller weights in the stated classes. Conversely \(\bar K=0\) for this anchor if and only if \(2^e\equiv4\), since for a general even \(e\), \(\bar M=2\) and \(\bar S=2+2^e\). At \(e=2\) we have \(\bar S=6\), and
\[
          a^4\overline V=\frac14 x(x-1)(3x^2+x-6),\qquad x=3r. \tag{7}
\]
The quadratic discriminant is \(73\). If \(\eta\) is a unit, at every \(q\ge1\) the increment \(A_q\) has the simple zero 0 and one simple zero in \(r\equiv1/3\bmod p\), and for \(p\ne73\) it has two further simple zeros exactly when \(73\) is a quadratic residue modulo \(p\). This follows from (7) plus the unit harmonic factor; the quadratic has no overlap with either of the first two residues. At \(p=73\) the double residue \(r=-1/18\bmod73\) contains **no actual increment root**: exact short-anchor arithmetic gives \({\cal V}(-1/18)\equiv57\cdot73\bmod73^2\), and \(\eta\equiv11\bmod73\), so \(A_q(-1/18)/73\equiv52\bmod73\) for every \(q\ge1\) by the all-level second digit. The derivative vanishes modulo 73 in that residue, so every value there has exact normalized order 1. Thus at a harmonic-unit prime the increment valuation is the sum of distances to its listed simple roots plus an extra 1 exactly in the double \(p=73\) disc; add \(3q\) for \(L_q-L_{q-1}\). If \(\eta\) merely has finite order \(s\), the simple-residue claims for \(p\ne73\) hold for \(A_q/p^s\) once \(q\ge2(s+1)\), with the additional offset \(s\) in the unnormalized increment valuation. No uniform classification of primes with \(\eta=0\) is used.

For the actual ordinary row center \(r_0=1/3\), use \(W_0=W_2=1\) and \(\omega(2)^2\langle2\rangle^{1/3}=4\langle2\rangle^{-5/3}\). Then
\[
          a^4{\cal V}(1/3)=\frac43\big(1-\langle2\rangle^{-5/3}\big). \tag{8}
\]
The exponent \(-5/3\) is a unit for \(p\ge7\). Therefore the exact order of (8) is the base-2 Fermat-quotient order
\[
                w=v_p(2^{p-1}-1)\ge1,
\]
by the logarithm and exponential isometries on principal units. If \(Q=(2^{p-1}-1)/p^w\bmod p\), the normalized leading digit of (8) is \(-20Q/9\bmod p\), since \(\log_p\langle2\rangle=\log_p(2^{p-1})/(p-1)\). The row derivative is \(-18\bmod p\). Consequently for \(w\le2\) and finite \(s=v_p(\eta)\), the exact eventual order and digit of both the row-root next displacement and limiting displacement are
\[
             3q+3+s+w,\qquad -10\,\overline{\eta/p^s}\,Q/81\bmod p,\qquad
             q+1\ge2(s+w+1). \tag{9}
\]
When \(s=0,w=1\) it holds from \(q=0\) by the all-level second digit. When \(s=0,w=2\) it holds from \(q\ge1\) by the higher third digit. The restriction \(w\le2\) is important: (8) is exact for the anchor but the comparison \(V\equiv{\cal V}\bmod p^3\) does not give higher orders of the shape at the center.

For the two [classical named base-2 Wieferich primes](https://doi.org/10.1090/S0025-5718-97-00791-6), the exact data are
\[
\begin{array}{r|r|r|r|r|r}
 p&\eta\bmod p&Q=(2^{p-1}-1)/p^2\bmod p&A_1(1/3)\bmod p^3
     &\text{bottom displacement digit}&\text{higher displacement digit}\\\hline
1093&868&487&298662250&864&1019\\
3511&380&51&30719185532&2089&3199
\end{array}
\]
Both Fermat orders are exactly two, by modular exponentiation, both harmonic digits are units, and the bottom row values are exact modular evaluations on length \(3p\) (the coarser corrected value is zero at \(1/3\)). The bottom values are \(250p^2\) and \(2492p^2\) respectively, giving the displayed digits after division by 18. Thus in both named examples the next-step and limiting displacement orders are \(3q+5\) for **every** \(q\ge0\), but the bottom and higher digits are distinct. No claim of completeness about Wieferich primes is made.

## 4. A genuinely double center: \((p,a,e)=(19,10,2)\)

The short residues are \((\bar S,\bar M)=(18,3)\), so \(K=0\bmod19\) and \(a^2=5\bmod19\). The normalized shape has a double center \(r=2\bmod19\), with the two other simple residues \(r=0,10\). Yet \({\cal V}(1/10)\equiv17\cdot19\bmod19^2\) and \(\eta\equiv10\bmod19\); hence by the all-level second digit every \(A_q\) has exact order 1 on the double center disc, **with no zero there**. The other two simple residues lift, the first exactly 0. Thus the increment valuation is the sum of those two root distances plus \({\bf 1}_{r\equiv2\bmod19}\), and add \(3q\) for the unnormalized increment. Meanwhile the actual ordinary row root in that center disc is simple, and its next-step and limiting displacement have exact order \(3q+4\) at every \(q\ge0\), with first digit 12 by (5) and its all-level second-digit acceleration. This example is an application of the structural criterion, not a classification of primes with double centers.

Run `python3 -B verify_franel_center_wieferich.py` for bounded short-anchor factorizations and derivative checks, the two double-residue exclusions, literal bottom and harmonic certificates at both Wieferich primes, and direct ordinary root lifts at tractable levels. The proofs distinguish actual ordinary row roots, normalized defect roots, and roots of the desingularized shape \(V\).
