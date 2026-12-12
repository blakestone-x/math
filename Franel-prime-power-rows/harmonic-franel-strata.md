# Short-row harmonic and anchor tests for the first nonzero Franel defect

Fix a prime \(p\ge7\), \(1\le a<p\), and an even Teichmüller class \(e\bmod p-1\), with exponent coordinate \(r=e+(p-1)t\in\mathbb Z_p\). Use
\[
 L_q(r)=\frac{1-a p^q r}{p^q}F_{a p^q-1}(r),\qquad
 A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{p^{3q}} \quad(q\ge1)
\]
on the ordinary analytic branch. Set \(R=\mathbb Z_p\langle r\rangle\), and write \(v_G(G)\) for the minimum valuation among the coefficients of \(G\in R\), with \(v_G(0)=+\infty\). Let \(W_j=\psi_e((-1)^j\binom{a-1}j;r)\), \(S_a=\sum_j W_j\), and \(M_a=\sum_j(j-(a-1)/2)^2W_j\). The bar denotes coefficientwise reduction. As usual, \(\psi_e(b;r)=\omega(b)^e\exp_p(r\log_p\langle b\rangle)\). We distinguish the harmonic scalar \(\eta=\eta_p^*=2L_p(3,\omega^{-2})\), the desingularized shape \(V=V_{p,a,e}\), and the explicit short-anchor expression \({\cal V}\) satisfying \(V\equiv{\cal V}\bmod p^3\):
\[
 a^3{\cal V}
 =\frac r2(3-ar)M_a+
   \left(\frac r8(1-a^2)(1-ar)+c_2a^2(1-3ar/2)\right)S_a,\qquad
 c_2=-r(r-1)(r+1)/12. \tag{1}
\]
The [normalized limit](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) is \(A_q\to a^4\eta V\), with congruence modulo \(p^h\) for \(q\ge2h\), and (1) is the [short-anchor theorem](https://github.com/blakestone-x/math/blob/18a79645222f2e0ae6de2b51bb6c9e2e9bf3ba3a/Franel-prime-power-rows/ordinary-wolstenholme-roots.md). In particular vanishing of \(\eta\) is not ruled out here.

## 1. Finite tests for first nonzero defect

For every \(h\ge1\), one **row of length \(p\)** computes \(\eta\bmod p^h\): let \(H_j(p)=\sum_{k=1}^{p-1}k^{-j}\) and \(B_j\) be the ordinary Bernoulli numbers, with \(B_1=-1/2\). Then
\[
             \eta\equiv \sum_{j=0}^{h+1}
             (-1)^j(j+1) B_j p^{j-1} H_{j+2}(p)\pmod{p^h}. \tag{2}
\]
This is [the explicit formula reproduced by Knospe and Washington for the \(p\)-adic \(L\)-series](https://link.springer.com/article/10.1007/s12188-021-00244-0), with \(F=p,s=3,\chi=\omega^{-2}\). The Teichmüller twist cancels so the summand is \(k^{-2}\); \(2L_p(3,\omega^{-2})=\eta\) by the [signed harmonic identification](https://github.com/blakestone-x/math/blob/feb5608b3129623c476e3d008062830c0355c02b/Franel-prime-power-rows/wolstenholme-defect.md). By von Staudt–Clausen the term of index \(j\) has order at least \(j-2\) for \(j\ge2\), so truncation at \(h+1\) is valid. For implementation use \(H_j(p)\bmod p^{h+1}\); the only potential division by \(p\) after accounting for \(p^{j-1}\) is \(j=0\), where \(H_2(p)\in p\mathbb Z_p\). Thus a nonzero residue in (2) determines the exact \(s=v_p(\eta)<h\); a zero residue proves only \(s\ge h\). The work at fixed \(h\) is a bounded collection of inverse-power sums over \(1,\ldots,p-1\), not a row of length \(p^h\).

For the anchor part, if \(b=v_G({\cal V})\le2\), then \(b=v_G(V)\) and \(\overline{V/p^b}=\overline{{\cal V}/p^b}\), because \(V\equiv{\cal V}\bmod p^3\). The value of \(b\) through 2 is determined by **seven short-anchor values** \({\cal V}(0),\ldots,{\cal V}(6)\bmod p^3\). Indeed each \(W_j\) is polynomial in \(r\) of degree at most two modulo \(p^3\) by the principal exponential; (1) has degree at most six and these nodes are distinct modulo \(p\). If both \(s\) and \(b\le2\) are detected, then
\[
 v_G(A_q)=s+b,\qquad
 \overline{A_q/p^{s+b}}=a^4\overline{\eta/p^s}\,\overline{{\cal V}/p^b}
 \quad (q\ge2(s+b+1)). \tag{3}
\]
This is coefficientwise: use the normalized-limit theorem with \(h=s+b+1\). The right side is a nonzero polynomial. Each simple residue of it therefore determines a unique same-disc zero for all these \(q\), and determines the limiting zero of the desingularized \(V/p^b\). If the computed anchor vanishes through \(p^3\), this test gives \(b\ge3\), not a nonvanishing assertion. Likewise a zero result from (2) does not settle whether \(\eta=0\).

For \(a=p-1\), the Bernoulli status of the shape through order one is particularly explicit:
* \(b=0\) at \(e=0\) and \(e=p-3\): the reductions are \(c_2(1+3r/2)\) and \(r(r+3)/2\), respectively.
* For even \(2\le e\le p-5\), \(V\) is divisible by \(p\). With \(m=e+2\) and \(\lambda=-(e-1)B_e/e\bmod p\), the [neighboring-Bernoulli theorem](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md) gives
\[
 \overline{V/p}
 =-\frac{B_m}{2m}r(r+3)(2-(e+1)r)
   +\frac{\lambda}{12}r^2(r^2-1)(1+3r/2). \tag{4}
\]
The degree-five coefficient in the second term is \(\lambda/8\); the first term has nonzero cubic coefficient whenever \(B_m\not\equiv0\). Hence \(b=1\) if and only if at least one of \(B_e,B_{e+2}\) is a unit. If both vanish modulo \(p\), the seven-point anchor test determines whether \(b=2\) and what its residual polynomial is.

### Two adjacent-irregular examples (not a search claim)

At \((p,e)=(491,336),(587,90)\) with \(a=p-1\), both neighboring Bernoulli residues vanish. Exact evaluation/interpolation of (1) gives these coefficient vectors of \(\overline{V/p^2}\), in ascending degree:
\[
\begin{array}{r|r|l|r}
 p&e&\text{coefficients}&\eta\bmod p\\\hline
491&336&(0,39,489,114,370,149,314)&22\\
587&90&(0,311,510,492,417,536,568)&144
\end{array}
\]
In each row the only \(\mathbb F_p\) zero is the simple zero 0, verified by direct finite evaluation. Thus the first nonzero shape digit is **exactly** \(b=2\), not an inference from two vanishing digits. For these examples (3) is valid even at every \(q\ge1\): at \(q\ge2\) use the third-digit congruence in the neighboring-Bernoulli theorem, and at \(q=1\) use [the bottom correction theorem](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md), since \(2\le e\le p-7\). The fixed zero at 0 is exact for the actual increment, so in both examples
\[
                            v_p(L_q(r)-L_{q-1}(r))=3q+2+v_p(r)
                       \qquad(q\ge1,\ r\in\mathbb Z_p). \tag{5}
\]

There is also an actual-row statement in both examples. The short Taylor residues \((S_a'(0)/p^2,S_a''(0)/(2p^2))\bmod p\) are \((172,57)\) and \((476,435)\), respectively. Since \(S_a(0)=0\) exactly and higher Taylor terms vanish modulo \(p^3\), cubic transfer gives \(L_q/p^2\bmod p=(1+r)r(\ell+\mu r)\) with these coefficients \(\ell,\mu\). Thus the actual ordinary branches have exactly three simple zeros, in \(0,-1,z\) with \(z=376,482\) respectively, including at level zero and the limit. The first is exactly 0. For a positive exponent in the branch the individual ordinary Franel valuation is \(q+2\) plus the three distances to those zeros, \(q\ge1\). Both nonzero roots move at exact order \(3q+3\) for every \(q\ge0\), also as distances to their limiting roots; in the order of the discs \((-1,z)\), first digits are \((30,406)\) and \((462,146)\), respectively. Indeed at either nonzero residue the increment has order \(3(q+1)+2\) by (5), and dividing by \(p^2\), then by the simple-root derivative with a minus sign, gives order \(3q+3\) and the displayed digits. Higher steps have larger order, so the first difference also gives the limiting digit. These two examples classify neither all adjacent irregular pairs nor all primes where the harmonic scalar has deeper valuation.

## 2. The entire trivial even class \(e=0\)

There is a unique simple actual row root \(\rho_q\equiv1/a\bmod p\) for all \(q\ge0\), since \(\overline L_q=a(1-ar)\), its derivative is \(-a^2\), and \(\rho_0=1/a\). Let \(\rho_\infty\) be its simple limit. At \(a=1\) the row root is exactly 1 by the signed binomial identity.

If \(2\le a\le p-2\) and \(\eta\ne0\) has order \(s\), the exact eventual order and first digit of both \(\rho_{q+1}-\rho_q\) and \(\rho_\infty-\rho_q\) are
\[
                    3q+3+s,\qquad \overline{\eta/p^s}\,\frac{a^2-1}{24a}.
                    \tag{6}
\]
The bound \(q+1\ge2(s+1)\) suffices. If \(a=p-1\), the exact eventual order and digit are instead
\[
                    3q+4+s,\qquad \frac{\overline{\eta/p^s}}6 ,
                    \tag{7}
\]
with \(q+1\ge2(s+2)\) sufficient. If \(\eta=0\), the normalized-limit theorem still gives all actual displacements the lower bound \(3q+3+\lfloor(q+1)/2\rfloor\), without identifying a first digit.

For (6), use \(\overline{S_a}=a\), \(\overline{M_a}=a(a^2-1)/12\), and (1) at \(r_0=1/a\) to get
\[
                               a^4 \overline V(r_0)=a(a^2-1)/24.
\]
The root remains \(r_0\bmod p^3\) by cubic transfer. At \(a=p-1\), \(\overline{M_a}=0\), and the weighted first correction calculation of (4) with \(e=0,m=2\) still applies to \(M_a\):
\[
                                  M_a(r)/p\equiv(2-r)/12\pmod p. \tag{8}
\]
For clarity, it does not assert the corresponding formula for \(S_a/p\), which is not integral in the trivial class. To prove (8), put \(n=j+1\), \(x_j=n-p/2\), \(Q_n=(n^{p-1}-1)/p\) and \(H_n=\sum_{i\le n}1/i\). Modulo \(p^2\), \(W_j=1-p r(Q_n+H_n-1)\), from the product \(b_n=n\prod_{i=2}^n(1-p/i)\). The finite sums are \(\sum n^2\equiv p B_2\), \(\sum n^2Q_n\equiv-B_2/2\) by Faulhaber and Kummer, \(\sum n^2(H_n-1)\equiv B_2\) by the [anchor calculation](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md), and \(\sum n\equiv0\bmod p\). Combining gives (8). At \(r_0=1/(p-1)\), \(M_a(r_0)/p\equiv1/4\), \(S_a(r_0)\equiv-1\), \(c_2(r_0)/p\equiv1/6\), and
\[
 a^4 V(r_0)\equiv M_a(r_0)-(a^3/2)c_2(r_0)S_a(r_0)
                       \equiv p/6 \pmod{p^2}.
\]
This proves (7) from normalized convergence at precision \(s+2\). For both (6) and (7), use the derivative \(-a^2\) of the actual ordinary row branch and negate after the simple-root displacement; higher displacements have strictly greater order. If \(\eta=0\) the same argument with a lower bound follows directly from \(A_{q+1}\equiv0\bmod p^{\lfloor(q+1)/2\rfloor}\).

### Accelerated ranges and the named primes

For \(s=0\), both (6) and (7) hold already for every \(q\ge0\) by the first digit and the all-level second digit, respectively. For \(s=1\), (6) holds for \(q\ge0\) by the all-level second digit, and (7) holds for \(q\ge1\) by the higher third digit. In fact (7) also holds at \(q=0\) for \(p\ge11\): evaluate the first-row correction of [review 99](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) at \(a=p-1,e=0,r=r_0\equiv-1\bmod p\). Its omitted quadratic \(P_2(X)\) is identically zero at \(r=-1\), since \(g_{-1}(y)=0\) on principal arguments (and hence all omitted kernel terms and the constant \(c_2\) vanish). The weighted quartic sum is \(\sum_{i=0}^{p-2}P_4(i)=-P_4(-1)\) modulo \(p\), since its degree is at most four and the weights all reduce to 1. At \(a=r=-1\) its displayed formula has \(c_2=0\) and \(C_a(0)=C_a(-1)=0\), so \(P_4(-1)=0\). Thus \(A_1(r_0)\equiv a^4\eta{\cal V}(r_0)\bmod p^3\), as needed. At the two named primes, the \(a=p-1,e=0\) ordinary row root consequently moves at exact order \(3q+5\) for every \(q\ge0\), with digit \(13520/6\bmod16843\) or \(500305/6\bmod2124679\), respectively. This is a different ordinary branch from the named \(e=2,p-5,p-3\) results.

If \(s=2,\ p\ge11\), (6) already holds for \(q\ge1\) by the higher third digit, and (7) for \(q\ge2\) by the [fourth-digit theorem](https://github.com/blakestone-x/math/blob/26c96d1d581fb0d375a19e9a7ee8675577ac752c/Franel-prime-power-rows/fourth-franel-drift.md), since at fine level \(q+1\ge3\) it requires no anchor cancellation. These are conditional statements at exact harmonic order 2, not a claim that any further such prime exists.

### Separate increment shape at \(a=p-1,e=0\)

The shape \(V\bmod p=c_2(1+3r/2)\) has four distinct simple residues for every \(p\ge7\). Its four roots modulo \(p^2\) are
\[
                0,\qquad 1+(4/5)p,\qquad -1-3p,\qquad
                   -2/3+(28/15)p . \tag{9}
\]
Indeed \(V(0)=0\) exactly; insert (8) and \(S_a\equiv-1\bmod p\) into (1) at \(z=1,-1,-2/3\). The residues of \(V(z)/p\) are \(1/3,1/4,7/81\), respectively, and the derivatives of \(c_2(1+3r/2)\) there are \(-5/12,1/12,-5/108\); one Hensel digit gives (9). This is unconditional for the shape, and does not assign roots to a zero limit if \(\eta=0\). If \(\eta\) has finite order \(s\), these are also the first two digits of the actual normalized increment roots for \(q\ge2(s+2)\), by coefficientwise convergence. The ordinary row in this class still has just the one root described by (6)–(7).

## 3. Finite diagnostic for deeper \(e=p-3\) actual branches

This paragraph concerns \(p\ge11,\ a=p-1,\ e=p-3\), including possible primes with deeper harmonic cancellation. It describes a finite test, not a classification of its possible outputs. In this family \(V\bmod p=r(r+3)/2\). At a prime where \(B_{p-3}\equiv0\bmod p\), the short Bernoulli formula gives \(S_a\in p^2R\). If \(\eta\in p^2\), the bottom second-digit transfer gives \(L_q\equiv L_0\bmod p^5\) for every \(q\ge1\); at order five **the bottom correction can matter**. In all cases \(L_q\equiv L_1\bmod p^6\) for \(q\ge1\) by cubic transfer. Compute \(L_1\bmod p^6\) from the short row by
\[
 L_1\equiv(1-ar)S_a+p^3 a^4\left[\eta{\cal V}+
                       p^2\sum_j\overline W_j(\eta_4 P_4(j)+P_2(j))\right]
                    \pmod{p^6},
\]
using the explicit quartic and three-packet quadratic of [review 99](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md), the short harmonic test (2) and \(\eta_4=H_4(p)/p\bmod p\). At this precision \(L_1\) is polynomial of degree at most six: \(S_a\bmod p^6\) has degree at most five, and the normalized bottom defect modulo \(p^3\) has degree at most six by the principal exponential truncation (compute \(F_{ap-1}\bmod p^7\), then divide by \(p\)). Thus seven exponent values suffice if using scalar interpolation instead of the polynomial expressions.

If this finds \(d=v_G(L_1)\le5\) and a simple root \(z\) of \(P=\overline{L_1/p^d}\), then \(L_q/p^d\bmod p=P\) for all \(q\ge1\), so there is exactly one simple ordinary row root \(\rho_q\) in that disc at every level, with valuation \(q+d+v_p(r-\rho_q)\) on the disc. If \(\eta\) has finite order \(s\) and \(z\ne0,-3\bmod p\), then the exact eventual displacement order is \(3q+3-d+s\) and digit \(-\overline{\eta/p^s}\,z(z+3)/(2P'(z))\), for \(q+1\ge2(s+1)\). This follows from the same normalized limit and simple-root divided difference. The test makes no conclusion on a zero reduction modulo \(p^6\) or on repeated residual roots. It requires no \(p^2\)-length row even for large \(p\).

Run `python3 -B verify_harmonic_franel_strata.py` for short harmonic truncations, adjacent-irregular anchors, simple-shape and ordinary-row residues, and finite bottom diagnostics. All large-prime counts above refer to specified examples, not a search or a completeness statement.
