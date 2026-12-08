# Exact roots of the odd-prime Franel tower defect

This note resolves the coincident residue \(r=-1=2/3\pmod5\) in the **corrected signed tower defect**, using the [cubic transfer](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) and its [leading digit](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md). In particular it is not a second proof of the already settled odd-prime valuation of the *individual* Franel sum on \(p^q-1\). A second theorem addresses the possible repeated exact root \(r=0\) of the actual shifted Franel exponent branch in a quadratic-character cancellation.

## 1. The full valuation law for a single-digit tower, including five

Let \(p\ge5\) be prime. For \(N=p^j\) put \(u_{N,k}=(-1)^k\binom{N-1}k\) for \(0\le k<N\). These rational integers lie in \(1+p\mathbb Z_p\), since the binomial entries are \((-1)^k\bmod p\). Write
\[
 D_N(r)=\frac{1-rN}{N}\sum_{k=0}^{N-1}u_{N,k}^{\,r},
 \qquad
 E_{p,q}(r)=\frac{D_{p^q}(r)-D_{p^{q-1}}(r)}{p^{3q}}\quad(q\ge1),
 \qquad
 \eta_p=\frac1p\sum_{i=1}^{p-1}i^{-2}\bmod p .
\]
Here the unit powers are \(\exp_p(r\log_p u_{N,k})\). This gives a single analytic function on \(r\in\mathbb Z_p\); unlike a general Teichmüller branch, no exponent class is needed. For nonnegative even integers \(r\) the sum underlying \(D_N\) is the ordinary power sum \(F_{N-1}(r)\).

**Theorem.** For all \(p\ge5\) and \(q\ge1\), the restricted integral series \(E_{p,q}\) has exact, simple zeros at \(-1,0,1\). In fact \(E_{p,q}'(c)\) is transcendental over \(\mathbb Q\) for every even integer \(c\) and also for \(c=\pm1\).

If \(p\ge7\) and \(\eta_p\ne0\), there is exactly one additional zero \(\rho_{p,q}\in 2/3+p\mathbb Z_p\), distinct from the three fixed zeros and simple. If \(p=5,q\ge2\), there is likewise exactly one additional simple zero, now \(\rho_{5,q}\in -1+5\mathbb Z_5\) but **not** equal to \(-1\). In both cases, for every \(r\in\mathbb Z_p\),
\[
 v_p\!\left(D_{p^q}(r)-D_{p^{q-1}}(r)\right)
 =3q+v_p(r)+v_p(r-1)+v_p(r+1)+v_p(r-\rho_{p,q}). \tag{1}
\]
At \(p=5,q=1\) the three fixed zeros are the only ones and the same formula holds without the final distance. At a zero the valuation is interpreted as \(+\infty\). If \(\eta_p=0\), the simplicity of the fixed zeros still holds, but this note does not classify the other zeros.

### The fixed zeros

For any odd \(N\), the elementary signed reciprocal identity, including a tail, is
\[
 \sum_{k=j}^{N-1}\frac{(-1)^k}{\binom{N-1}k}
 =\frac{N}{N+1}\left(1+\frac{(-1)^j}{\binom Nj}\right)
 \qquad(0\le j<N). \tag{2}
\]
Indeed, insert the beta integral \(1/\binom{N-1}k=N\int_0^1x^k(1-x)^{N-1-k}\,dx\). The sum of the resulting integrands is
\((-x)^j(1-x)^{N-j}-(-x)^N\) by the finite geometric identity, because \((1-x)-(-x)=1\). Integrate the two terms. This is a familiar beta-integral approach to reciprocal binomial sums (see [Sury et al.](https://www.isibang.ac.in/~sury/altsum.pdf)); only the displayed identity is needed here.

Equation (2) at \(j=0\) gives \(D_N(-1)=2\). Also \(D_N(0)=1\) and \(D_N(1)=0\): for \(N>1\) use the alternating binomial theorem at 1, and for \(N=1\) use \(D_1(r)=1-r\). Thus all three values are independent of the level.

### Simplicity, including the colliding 5-adic residue

We use [Mahler's \(p\)-adic Hermite–Lindemann theorem](https://carmamaths.org/resources/mahler/docs/014.pdf): the exponential of a nonzero algebraic number in its \(p\)-adic convergence disc \(|z|_p<p^{-1/(p-1)}\) is transcendental. Consequently, if \(R\in(1+p\mathbb Z_p)\cap\mathbb Q\) and \(R\ne1\), then \(\log_p R\) is transcendental: it is nonzero, lies in \(p\mathbb Z_p\), and exponentiates to \(R\). This uses only the one-variable theorem, not any \(p\)-adic algebraic-independence conjecture.

Set \(N=p^q,M=N/p\), and let \(c\in\mathbb Z\). Differentiation gives
\[
 D_N'(c)=-\sum_k u_{N,k}^c+\frac{1-cN}{N}\sum_k u_{N,k}^c\log_p u_{N,k}.
\]
Subtract the corresponding formula at \(M\) and clear denominators of all rational coefficients of logarithms by a positive integer \(H\). Then
\[
 H(D_N'(c)-D_M'(c))=C+\log_p R_c
\]
with \(C\in\mathbb Q\) and \(R_c\in(1+p\mathbb Z_p)\cap\mathbb Q\). Here \(R_c\) is a finite product of integer powers of the signed entries in the two rows. It suffices to show \(R_c\ne1\).

Let \(n=N-1\). By Bertrand's postulate choose a prime \(\ell\) with \(n/2<\ell<n\). Then \(\ell>M\), so the smaller row contributes no \(\ell\)-valuation to \(R_c\). For the larger row \(v_\ell\binom nk\) is 1 on
\[
 L=N-\ell\le k\le U=\ell-1
\]
and zero elsewhere. This follows directly from the factorials, since \(n<2\ell\) and \(\ell^2>n\). Thus
\[
 v_\ell(R_c)=H(1-cN)N^{-1}\sum_{k=L}^{U}u_{N,k}^{\,c}. \tag{3}
\]
The prefactor is nonzero. For even \(c\) every summand is a positive rational. For \(c=1\), Pascal telescoping gives the sum \(2(-1)^U\binom{n-1}U\), because the two end terms are \((-1)^U\binom{n-1}U\) and \((-1)^{L-1}\binom{n-1}{L-1}\); their magnitudes are equal and signs opposite. For \(c=-1\), subtract the tails in (2) at \(j=L\) and \(j=U+1=\ell=N-L\). This gives
\(2N(-1)^L/((N+1)\binom NL)\ne0\).
So (3) is nonzero in all the stated cases. Mahler's theorem proves the transcendence assertion, and in particular proves that the three fixed roots are simple, without assuming \(\eta_p\ne0\). This argument rules out an exact double root at \(-1\) even when the reduction has one.

### Factoring and Hensel lifting

The companion cubic transfer gives \(E_{p,q}\in\mathbb Z_p\langle r\rangle\). Its coefficientwise leading-digit formula, specialized to \(a=1\) and with the exponent coordinate denoted by \(r\), gives
\[
 \overline E_{p,q}(r)
 =-\eta_p\,r(r-1)(r+1)(2-3r)/24+
 \begin{cases}r^5-r & (p,q)=(5,1),\\[1mm]0&\text{otherwise.}\end{cases} \tag{4}
\]
This is a polynomial identity over \(\mathbb F_p\), not merely an identity of values on \(\mathbb F_p\). The exceptional polynomial in (4) is essential.

If a restricted integral series vanishes at \(b\in\mathbb Z_p\), it can be divided by \(r-b\) in the same ring: apply \(r^n-b^n=(r-b)\sum_{i=0}^{n-1}r^{n-1-i}b^i\) term by term, noting that the coefficients tend to zero. Thus write \(E_{p,q}=r(r-1)(r+1)Q_{p,q}\). Cancel this polynomial in the integral domain \(\mathbb F_p[r]\) in (4). At \(p\ge7,\eta_p\ne0\) the quotient reduction is nonconstant linear with root \(2/3\), not congruent to \(-1,0,1\). It lifts to exactly one root; any other would have to reduce to the same simple residue, contrary to Hensel uniqueness. Dividing by the lifted linear factor leaves a restricted series whose reduction is a nonzero constant. This is a unit everywhere on \(\mathbb Z_p\), proving (1).

At five, the inverse squares of \(1,2,3,4\) modulo \(25\) are \(1,19,14,11\), so \(\eta_5=4\). For \(q\ge2\) the quotient reduces to \(3(r+1)\), hence has a unique simple root in \(-1+5\mathbb Z_5\). Since \(E_{5,q}'(-1)\ne0\), \(Q_{5,q}(-1)\ne0\): this new root is distinct from \(-1\). At \(q=1\) the extra \(r^5-r\) in (4) changes the quotient reduction to \(r^2+3r+4\), with nonsquare discriminant \(3\pmod5\). Hence the quotient is a unit at every 5-adic integer, giving the formula with three distances.

**Finite residue data, not an all-level assertion.** At \(p=5\) and \(2\le q\le7\), the accompanying exact checker gives \(E_{5,q}'(-1)\equiv15\bmod25\). Indeed \(E_{5,q}(-1)=0\), so evaluating \(E_{5,q}(24)/25\) gives the derivative modulo \(25\) by Taylor expansion. Thus \(Q_{5,q}(-1)\equiv20\bmod25\) and \(Q_{5,q}'(-1)\equiv3\bmod5\), yielding \(\rho_{5,q}\equiv9\bmod25\) and \(v_5(\rho_{5,q}+1)=1\) at those six levels. The transcendence argument proves distinctness at every level without asserting that the separation is always exactly one.

## 2. A simple exact root in irregular quadratic-character classes

Let \(p\equiv1\pmod4\) be prime, \(1\le a<p\), \(4\mid a\), and let \(e=(p-1)/2\). Suppose the short row has zero character sum
\[
 \sum_{j=0}^{a-1}\chi\!\left(\binom{a-1}{j}\right)=0,
\]
where \(\chi\) is the Legendre symbol. In the \(e\)-branch, use the exponent coordinate \(r=e+(p-1)t\) in the [cancelling-class construction](https://github.com/blakestone-x/math/blob/5ffdd2d4e7f28c256bb4df56d755ed526ac75ab1/Franel-prime-power-rows/cancelling-classes.md). For every \(q\ge1\), the exact zero at \(r=0\) of \(L_q(r)=(1-ar p^q)F_{ap^q-1}(r)/p^q\) is **simple**, with transcendental derivative. This does not require \(B_e\ne0\), and applies even when an irregular reduction is multiple at the corresponding residue. Also \((L_q-L_{q-1})'(0)\) is transcendental for every \(q\ge1\).

To prove this, put \(N=ap^q\), \(u_k=(-1)^k\binom{N-1}{k}\), and use the analytic power
\(\chi(u_k)\exp_p(r\log_p(u_k^{p-1})/(p-1))\), which agrees with \(u_k^r\) at nonnegative integer exponents in the branch. Here \(e\) is even, so those integer exponents are even and the signed and ordinary sums agree. Lucas' theorem and \(\chi(-1)=1\) show that the sum at \(r=0\) is \(p^q\sum_j\chi(\binom{a-1}j)=0\). The derivative of \(L_q\) there is therefore
\[
   \frac{1}{p^q(p-1)}\sum_{k=0}^{N-1}\chi(u_k)\log_p(u_k^{p-1}).
\]
Each logarithm is of a rational principal unit. For a prime \(N/2<\ell<N\) given by Bertrand, only the same middle interval \(N-\ell\le k\le\ell-1\) contributes to the \(\ell\)-valuation of the product after clearing rational denominators. Since \(4\mid N\), \(\ell-N/2\) is odd. Reflection pairs the two halves of the interval, with equal characters because \(\chi(-1)=1\). Each half has an odd number of signs \(\pm1\), so the contribution is nonzero. Moreover \(\ell>N/p\), so the lower row contributes none: this proves the same nonvanishing for the logarithm product of the derivative difference. Mahler now gives both transcendence claims.

In particular \(s_q=v_p(L_q'(0))\) is finite. Since the other Taylor coefficients are integral by the analytic tower, for every positive exponent in this branch with \(v_p(r)>s_q\) the exact unnormalized valuation is
\[
 v_p(F_{ap^q-1}(r))=q+s_q+v_p(r).
\]
Indeed the higher terms have valuation at least \(2v_p(r)\), strictly higher than the linear term, and \(1-ar p^q\) is a unit. The cubic tower also makes \(s_q\) stable at every subsequent level as soon as \(s_q<3(q+1)\): the coefficient of \(r\) changes by zero modulo \(p^{3(q+1)}\), and subsequent congruences only improve. No numerical bound on \(s_q\) in arbitrary irregular classes and no classification of their other roots is asserted.

## Checks and scope

Run `python3 -B verify_defect_roots.py`. The checker uses exact rational signed reciprocals and bounded literal signed-row evaluation (\(N\le78{,}125\)). It checks the reductions including the coefficientwise exception at \(p=5,q=1\), the six finite separation residues above, and the quadratic-character middle sums in a bounded collection of cancelling rows. The infinite statements follow from the proofs and the cited tower theorem, not from a search. No Lean verification, historical priority, or external review is claimed.
