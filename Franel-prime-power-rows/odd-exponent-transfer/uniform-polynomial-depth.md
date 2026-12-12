# An explicit uniform depth for the complete rational Franel root test

Let \(p\) be odd prime, \(2\le a<p\), \(q\ge1\) an integer and \(0\le e<p-1\) the branch of the [full-row transfer](all-full-row-prime-isolation-775.md). At **every** depth
\[
                       q\ge 2a^2+4
\]
its rational zeros in \(\mathbb Z_p\) are exactly the following:
* \(0\) when \(e\) is odd, or when \(e\) is even and \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e=0\) **as a cyclotomic integer**. For even \(e\) this cannot happen when \(a\) is odd.
* \(1\) precisely when \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\) for every \(0\le i<a\).

Here \(\omega\) is Teichmüller lift, and negative powers of these nonzero residues are interpreted in the multiplicative group. The tests themselves are [798](general-eventual-rational-798.md) and [805](uniform-integer-depth-two-805.md). The new content is a single explicit polynomial depth bound uniform in the multiplier and prime, not just a termination criterion for each given profile. No assertion about irrational \(p\)-adic zeros, optimal depth, or literature priority is made.

## Algebraic separation of the two rates

By [805](uniform-integer-depth-two-805.md), a positive integer zero \(m\ge2\) at depth at least two requires odd \(a=2b+1\) and signed local parity. By [807](odd-signs-parity.md), if the prime admits a competing sign profile it determines the last adjacent equal pair, at index \(1\le j\le b\). If there is none, no candidate exists. Put \(g=(a,j)\), \(n=a/g\), \(u=j/g\), so \(n\ge3\) is odd and \(1\le u<n/2\). Set
\[
 R=\frac{n}{2u^{u/n}(n-u)^{(n-u)/n}},\qquad
 G=\cos(\pi/(2m)),\quad t=(n-2u)/n,\quad \lambda=m\log(R/G).
\]
The [tilted entropy theorem](tilted-entropy-ceiling.md) gives \(G<R\) strictly and \(mt<\pi/2\) at an actual zero. In particular \(m<\pi n/2\), since \(n-2u\ge1\). Writing \(U=p^{q-1}\), the upper part of the [two-sided resonance estimate](resonance-third-depth.md) is
\[
               \lambda aU<\log 5000+\tfrac12\log(aU/m). \tag{1}
\]

Put \(A=n^n,\ B=u^u(n-u)^{n-u}\), and \(H=2^{n+1}n^n\); then \((2R)^n=A/B\). With \(\zeta=\exp(2\pi i/(4m))\), the element \(c=2G=\zeta+\zeta^{-1}\) belongs to the maximal real subfield \(K\) of the \(4m\)-th cyclotomic field, with \(d=[K:\mathbb Q]=\varphi(4m)/2\le m\). The degree formula follows directly since \(K=\mathbb Q(c)\) is real, \(\zeta\) is not real and satisfies \(X^2-cX+1=0\), and at most \(2m\) of the \(4m\) residues are coprime to \(4m\). Every conjugate of \(c\) has absolute value at most 2.

The algebraic integer \(\eta=A-Bc^n\) is strictly between 0 and \(A\) at the given real embedding by \(0<G<R\). Thus its field norm is a **nonzero integer**. Every other conjugate has modulus at most \(A+2^nB<H\) since \(B\le A\). Consequently \(\eta\ge H^{-(d-1)}\), also valid at \(d=1\). Using \(-\log(1-z)\ge z\) for \(0<z<1\),
\[
 n\log(R/G)=-\log(1-\eta/A)\ \ge\eta/A>H^{-d}.
\]
Since \(a\ge n,\ m\ge2,\ d\le m\), this gives \(a\lambda>H^{-m}\).

We claim \(H^m<p^{2n^2}\). For odd \(n\ge15\), \(p\ge n+2\ge17\) and \(2<p^{1/4}\), so \(H<p^{\,n+(n+1)/4}\). Using \(\pi<22/7\), \(m<11n/7\), and
\[
 (11n/7)(n+(n+1)/4)\le 2n^2 \quad (n\ge11)
\]
gives the claim. For odd \(3\le n\le13\) check the six integer inequalities \(H^{\lceil11n/7\rceil-1}<(n+2)^{2n^2}\), as in the accompanying exact script. Hence
\[
                            a\lambda>p^{-2n^2}.                 \tag{2}
\]

In fact the upper depth threshold is \(2n^2+4\) for **this** competing index, which can be smaller than \(2a^2+4\). At \(q_0=2n^2+4\), (2) forces \(\lambda aU>p^3\), whereas (1) gives \(\lambda aU<9+(q_0/2)\log p=9+(n^2+2)\log p\), because \(a/m<p\) and \(\log5000<9\) (e.g. \(e>8/3\)). But \(\log p<p/2\) for \(p\ge5\), \(n<p\), and \(9+(p^2+2)p/2<p^3\) for \(p\ge5\). At each subsequent depth the lower bound \(p^{q-1-2n^2}\) multiplies by \(p\), while the upper bound \(9+(q/2)\log p\) gains only \(\tfrac12\log p\); as \(p^3(p-1)>\tfrac12\log p\), the strict contradiction persists. This disposes of all positive integer zeros \(m\ge2\) for our uniform range. Negative integers are ruled out by [783](three-integer-roots-783.md).

## Nonintegral rationals, including multipliers larger than the finite cutoff

For even \(e\), [801](bertrand-franel-801.md) covers every \(a,p,q\); for \(a\le4{,}205{,}000\) [802](odd-prime-windows-802.md) covers all \(e,p,q\). Thus suppose \(a>4{,}205{,}000\) and \(e\) odd, and write \(P=p^q,\ W=aP,\ w_i=\binom{a-1}{i}^e\bmod p,\ C_e=\sum_i w_i\). The prime-isolation alternatives in 802 (which do not require a bound on \(a\)) are:

* Odd \(a=2b+1\): a prime in \((W/2,(b+1)P)\) isolates a central odd-length alternating fragment with coefficient \(\pm w_b\ne0\).
* \(a=2b,\ b\) even: a prime in \((bP,(b+1)P)\) isolates two central fragments with total \(2w_b\ne0\).
* \(a=2b,\ b\) odd, \(b\ge3\): primes in \(((a-1)P,W)\) and \(((b-1/2)P,bP)\) yield \(C_e-2\) and \(C_e\), respectively; at least one is nonzero since \(p\) is odd.

In each listed window 802 verifies that an interior prime \(\ell\) is absent from the parent and normalizer, \(\ell\nmid p-1\), and \(\ell^2>W-1\). A nonzero coefficient on the valuation-one support excludes every noninteger rational by the [Kummer isolation theorem](all-full-row-prime-isolation-775.md). This is not applying a prime-density asymptotic with an ineffective constant.

Indeed, each left endpoint \(x\ge(a-1)P/2\ge P\), and the relative interval width is at least \(1/a\). At our depths \(x\ge89693\) and \(\log x\ge q\log p>a^{1/3}\), since \(p>4{,}205{,}000,\ q\ge2a^2+4\). [Dusart, Prop. 5.4](https://doi.org/10.1007/s11139-016-9839-4) supplies a prime in \((x,x(1+1/\log^3 x)]\); its upper bound is **strictly below** the open window's end. This supplies both windows whenever both are needed. More generally this denominator argument alone works at any depth with \(p^q\ge89693,\ q\log p>a^{1/3}\) and \(a>4{,}205{,}000\). Together with the integer argument and the cited exact tests at 0 and 1, this proves the theorem.

[Six finite integer comparisons](verify-uniform-polynomial-depth.cjs) / [recorded output](uniform-polynomial-depth.out). All unbounded estimates above are analytic.

## Explicit width version, including depth two at sufficiently large primes

There is also a direct bound with no prime in its right-hand side. For every \(a\ge2,\ p>a,\ q\ge2\), the same complete rational classification holds whenever
\[
                    U=p^{q-1}\ge U_0=(a+2)^{2a^2+3}.
\]
In particular at depth two one may take \(p\ge(a+2)^{2a^2+3}\). This is not a proposed practical or sharp prime bound.

For odd \(a\) in the only possible higher-integral branch, the height comparison actually proves \(H^m<(n+2)^{2n^2}\): for \(n\ge15\) replace \(p\) in that comparison by \(n+2\ge17\), with no primality required, and the six finite checks already use \(n+2\). Consequently \(a\lambda>1/T\), \(T=(a+2)^{2a^2}\). At \(U_0\), \(U_0/T=(a+2)^3>9+(a^2+2)\log(a+2)>9+\tfrac12\log(aU_0/m)\). The first strict inequality follows from \(\log(a+2)<(a+2)/2\) and \(a+2\ge5\). For larger real \(U\), \(U/T-\tfrac12\log(aU/m)\) is increasing because \(U>T/2\). This contradicts (1) throughout the claimed width range. The even-multiplier and unsigned branches are excluded by 805 without this height comparison. The noninteger argument above works for \(a>4{,}205{,}000\) because \(\log P>\log U\ge(2a^2+3)\log(a+2)>a^{1/3}\) and \(P>89693\); 802 covers smaller \(a\). The exact zero and one tests are unchanged.
