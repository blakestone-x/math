# The sharp upper envelope of the four-mark generator mean

December 19, 2026 UTC. Independently cold-audited. Write \(c=12/\pi^2\), \(C_0\) and \(L(g)\) as in the [all-degree second-order expansion](../arithmetic-second-order-generator-mean-3871/theorem.md). Put \(F(g)=L(g)-c\log g\). Then
\[
 \limsup_{b\to\infty}(\mathbb E G_b-c\log b)
   =C_0+\frac43F(1)+\frac23F(2),
\]
attained by \(b=2p\) for odd primes \(p\to\infty\). Along odd degrees the limsup instead is \(C_0+2F(1)\), attained by primes. The upper envelope thus comes from even degrees of a specific form, not prime degrees or the least-common-multiple family giving the sharp lower envelope.

## A quadrature bound at every residue order

For an integer mesh size \(m\ge1\) let
\[
 \Delta_m=\sum_{v:\,v_1v_2>0}
 \left(\frac1m\sum_{h\in\mathbb Z}\Phi_v(h/m)-w(v)\right),
\]
over primitive unoriented directions. In the coordinates \(v=(A,B)\), \(A\ge B\), \(D=A+B\), the two branches of \(\Phi_+\) in [3870](../prime-degree-generator-mean-constant-3870/theorem.md) are convex on \([0,B]\) and \([B,D]\). Their breakpoints are integers, so all mesh cells are contained in a convex segment. The trapezoid error on a cell \([a,b]\) is the integral of \((x-a)(b-x)\Phi''(x)/2\); for step \(1/m\) this kernel is at most \(1/(8m^2)\). Summing each piece's derivative variation bounds the error by \(1/(8m^2 A^2B^2)\) per direction: the sum of the two derivative increments is
\[
 \frac1{A^2B^2}-\frac1{2D^2}\left(\frac1{A^2}+\frac1{B^2}\right)
 \le \frac1{A^2B^2}.
\]
Now the primitive ordered positive coordinates give \(\sum 1/(A^2B^2)=\zeta(2)^2/\zeta(4)=5/2\) by splitting out the gcd, or equivalently the factor two for \(A>B\) and one for \(A=B=1\). Thus \(0\le\Delta_m\le 5/(16m^2)\). Refining the mesh by an integer factor also decreases the trapezoid estimate, because finer chords lie below the coarser chord on each convex piece. In particular every summand of \(\Delta_1-\Delta_3\) is nonnegative.

The same-sign part of the totative quadrature is
\[
 L^+(g)=\frac{g}{\varphi(g)}
       \sum_{d\mid g}\frac{\mu(d)}d\,\Delta_{g/d},
 \qquad
 |L^+(g)|\le\frac5{16}\frac{\sigma(\operatorname{rad}g)}{g\varphi(g)} .
\]
This is Möbius inclusion-exclusion with mesh \(d/g\); the continuous terms cancel because \(\sum_{d\mid g}\mu(d)/d=\varphi(g)/g\). The opposite-sign part is zero for \(g>1\) by 3871. At \(g=1\) it is \(-3/2\): the \(A=B=1\) term gives \(-1/2\), and the reflected directions give
\[
 -\sum_{\substack{A>B\ge1\\(A,B)=1}}\frac1{A^2B}=-1.
\]
For this last identity, the unrestricted sum is \(\zeta(3)\): compute \(\sum_{m,n\ge1}1/(mn(m+n))\) by grouping at fixed \(m+n\), or by integrating \(\log^2(1-t)/t\) on \([0,1]\). The substitution \(s=1-t\) and the geometric series give the integral as \(2\zeta(3)\). Dividing the unrestricted sum by its gcd factor \(\zeta(3)\) proves the primitive identity.

## Which order maximizes the correction

The factor \(\sigma(\operatorname{rad}g)/(g\varphi(g))\) for \(\ell^a\parallel g\) is \((\ell+1)/[\ell^{2a-1}(\ell-1)]\). For \(g\ge2\) its product is at most \(3/2\), and for composite \(g\) it is at most \(1\) (attained at \(g=6\)); check the factors \(3/2\) for 2, \(2/3\) for 3, at most \(3/10\) for larger primes and the extra \(\ell^{-2}\) at each added exponent. Consequently for \(g\ge2\) and every prime \(\ell\),
\[
 F(g\ell)-F(g)
 \le \frac{15}{32}+\frac5{16}-c\log2
 =\frac{25}{32}-c\log2<0.
\]
For primes \(\ell\ge5\), \(F(\ell)\le -c\log5+3/32<-3/2\le F(1)\). For 2, the formula \(L^+(2)=2\Delta_2-\Delta_1\) and \(L(1)=\Delta_1-3/2\) give \(F(2)-F(1)\ge7/8-c\log2>0\). The displayed simple numerical inequalities follow for example from \(3.14<\pi<22/7\), \(2/3<\log2<7/10\), and \(\log5>3/2\).

The marginal order 3 needs the strict finite check. The exact partial sum of \(\Delta_1-\Delta_3\) over \(A\le12\) exceeds \(111/1000\); each term compares two rational trapezoid sums and no logarithm remains. See the checker below. Because higher terms are nonnegative, using \(c\log3>2667/2000\) gives
\[
 F(3)-F(1)
 =\tfrac32-c\log3-\tfrac32(\Delta_1-\Delta_3)<0 .
\]
The log bound follows from \(\pi<22/7\), \(\log3>549/500\), with the latter following from its positive atanh series. Therefore the unique maximizer on odd orders is 1, and the unique maximizer on even orders is 2. Moreover both maxima have a uniform positive gap from the remaining orders of that parity: the three prime comparisons are strict and the multiplication bound gives a fixed decrease at every further factor.

## Applying the order law

By 3871 the mean residual equals \(C_0+2\mathbb E_{W_b}F(g)+o(1)\). If \(b\) is even, the exact \(W_b\) mass on even \(g\) is \(1/3\) independently of the exponent of 2, while for odd \(b\) it is zero. The two parity maxima give the upper bound and the separate odd-degree bound. If \(b=2p\) for large odd primes, the odd part of \(g\) equals \(p\) with probability \(1/(p+1)\); since \(F(g)=O(1+\log g)\), its contribution tends to zero. The rest attains the stated mixture. The analogous argument for \(b=p\) attains the odd bound.

One can also characterize asymptotic maximizers. For a sequence of degrees to attain the global upper limit it must eventually be even (the odd envelope is strictly lower). It must have \(v_2(b)=1\) eventually: a larger exponent gives a fixed mass \(1/6\) to \(v_2(g)\ge2\), producing the fixed parity-maximizer loss. With \(v_2(b)=1\) write \(g=2^Jg_{\rm odd}\). Attainment then holds exactly if \(\mathbb E_{W_b}\log g_{\rm odd}\to0\). Indeed the loss from the parity maximum is strictly positive off \(g_{\rm odd}=1\); there it is \(c\log g_{\rm odd}+O(1)\) with a uniform bounded term, so vanishing expected loss is equivalent to vanishing log mean (first use the uniform positive gap to control the probability off 1). By the prime-power formula in 3871 this is equivalent to \(\sum_{\ell\mid b,\ \ell>2}\log\ell/\ell\to0\). No numerical value for \(C_0\) or either envelope constant is claimed.

**Reproduction.** Run `node check-upper-envelope.cjs`: exact rational comparison of the two trapezoid sums on all 46 primitive normalized directions \(1\le B\le A\le12\), using a finite atanh sum and the rational upper bound on \(\pi\) to certify the strict order-3 comparison. This is the only finite numerical inequality specific to the application; the proof uses convexity and product arithmetic for all remaining orders. No external peer review is claimed.
