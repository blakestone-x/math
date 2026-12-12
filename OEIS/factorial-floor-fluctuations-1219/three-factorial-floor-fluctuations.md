# Three factorial floor sums have a common zero-dimensional fluctuation law

Consider Seiichi Manyama’s [A356015](https://oeis.org/A356015), [A355987](https://oeis.org/A355987) and [A356011](https://oeis.org/A356011), denoted by \(A,B,D\), respectively. Divide each by \(n!\), writing \(\alpha_n,\beta_n,\delta_n\). Their defining sums over \(1\le k\le n\) have respective summands
\[
 \frac1{k\lfloor n/k\rfloor!},\qquad
 \frac1{\lfloor n/k\rfloor!},\qquad
 \frac1{k!\lfloor n/k\rfloor}.
\]
The leading limits below **are not claimed as new OEIS solves**. Kotěšovec recorded the constants; the [A356015 proof](https://github.com/lefttosolve2/open-math-agents/blob/5449c87490ae52160cf3100984aa601c1021c192/proofs/oeis-a356015.lean) and [A355987 proof](https://github.com/lefttosolve2/open-math-agents/blob/5449c87490ae52160cf3100984aa601c1021c192/proofs/oeis-a355987.lean) are already public, even though the first two official OEIS files retain conjecture labels. The former proof gives the explicit series C; the latter uses the factorial-mean limit and its evaluation. The result here concerns the errors, their sharp extrema, and their joint distribution.

Write \(r_q(n)=n\bmod q\in\{0,\ldots,q-1\}\), \(w_q=(q-1)/q!\) for \(q\ge2\), and set
\[
 C=\sum_{q\ge1}\frac{\log(1+1/q)}{q!}=0.95488757363\ldots,
 \qquad K=\sum_{q\ge1}\frac1{q(q+1)!}=0.59962032299\ldots .
\]
Define
\[
 F(n)=\frac{1-e}2+\sum_{q\ge2} w_qr_q(n),\quad
 G(n)=\sum_{q\ge2}\frac{w_q}{q}r_q(n),\quad
 J(n)=\sum_{q\ge2}\frac{r_q(n)}{(q-1)!}.
\]

**Theorem.** For positive \(n\),
\[
 n(\alpha_n-C)=F(n)+O(n^{-1}),\qquad
 \beta_n-nK=G(n)\ \text{exactly},\qquad
 n(n\delta_n-e)=J(n)+O(n^{-1}).
\]
The vector of three left sides has a limiting distribution in natural density (weak convergence of the empirical measures for \(1\le n\le N\)). It is the image of uniformly distributed compatible residues under \((F,G,J)\). The joint support is compact, has Hausdorff dimension zero, and is centrally symmetric about \((0,K/2,e/2)\). Each marginal is a singular continuous probability measure, not a discrete distribution. In fact the middle coordinate alone uniquely determines every compatible residue: the map from the profinite integers to the support of the limiting A355987 error is a homeomorphism. The other two limiting coordinates are consequently continuous deterministic functions of the middle one. Each of the three coordinates is strictly ordered by the first differing residue inside any one class modulo four. Its respective sharp lower/upper limits are
\[
 \left[-\frac{e-1}2,\frac{e-1}2\right],\qquad [0,K],\qquad [0,e].
\]
These are **extrema**, not descriptions of filled-in intervals. Along \(n=t!\) all three approach their lower endpoints simultaneously, and along \(n=t!-1\) they approach the upper endpoints. For any two coordinates with residue weights \(u_i,v_j\) above, the limiting covariance is the explicit absolutely convergent series
\[
  \frac{1}{12}\sum_{i,j\ge2}u_iv_j\big(\gcd(i,j)^2-1\big).
\]

## Residue expansions

Set \(b_1=1,\ b_q=-w_q\) for \(q\ge2\), so that \(\sum_{i=1}^q b_i=1/q!\) and \(\sum_{i\ge1}b_i=0\). Grouping and reversing finite divisor sums gives
\[
  \alpha_n=\sum_{q\ge1}b_q H_{\lfloor n/q\rfloor},
  \qquad \beta_n=\sum_{q\ge1}b_q\lfloor n/q\rfloor ,
\]
where \(H_0=0\). For all real \(x>0\),
\[
 H_{\lfloor x\rfloor}=\log x+\gamma+
   \frac{1/2-\{x\}}{x}+O(x^{-2}).
\]
For \(x\ge2\) this follows by Taylor expansion of \(H_m=\log m+\gamma+1/(2m)+O(m^{-2})\) with \(m=\lfloor x\rfloor\); for \(0<x<2\) the error multiplied by \(x^2\) is bounded. Consequently termwise substitution costs \(O(n^{-2}\sum |b_q|q^2)\). The constant is \(-\sum b_q\log q=C\) by telescoping. The \(1/n\) coefficient is \(\sum b_q(q/2-r_q(n))=F(n)\), since \(\sum q b_q=-(e-1)\). Likewise \(\sum b_q/q=K\) by telescoping; writing each floor exactly as \((n-r_q(n))/q\) gives the second identity, including its infinite, convergent tail.

For the third sum write
\[
 n\delta_n=\sum_{q\le n}\frac1{(q-1)!}
    \left(1+\frac{r_q(n)}n+
           \frac{r_q(n)^2}{n(n-r_q(n))}\right).
\]
For \(q\le n\) the denominator term \(n-r_q(n)=q\lfloor n/q\rfloor\) exceeds \(n/2\). Since \(r_q(n)<q\) and the factorial tails decay faster than any inverse power of \(n\), the third estimate follows.

## Limit law, extrema, and dimension

Let \(X\) be Haar-uniform on the profinite integers: modulo every \(L\) it is uniform, with compatible residues. The three series extend continuously to all such \(X\), their tails being uniformly bounded by factorial tails. Truncating at \(q\le Q\) gives a periodic triple of period dividing \(L_Q=\operatorname{lcm}(1,\ldots,Q)\). Integers from 1 to \(N\) become equidistributed modulo each fixed \(L_Q\). Taking \(N\to\infty\) and then \(Q\to\infty\) proves the limit law, since the errors in the theorem tend to zero and continuous functions are uniformly continuous on compact sets. Every profinite open cylinder has positive measure, so the joint support is precisely the compact image.

All residue weights are positive. Simultaneously minimal residues are \(r_q=0\), and maximal residues \(r_q=q-1\); the map \(X\mapsto-1-X\) interchanges them and preserves uniform measure. The total residue ranges are
\[
 \sum_{q\ge2}(q-1)^2/q!=e-1,\quad
 \sum_{q\ge2}(q-1)w_q/q=K,\quad
 \sum_{q\ge2}(q-1)/(q-1)!=e.
\]
For the middle identity, \(\sum_{q\ge2}w_q=1\) and \(\sum_{q\ge2}w_q/q=1-K\). The factorial subsequences stated in the theorem converge to \(0,-1\) in the compatible-residue sense.

For the joint dimension bound, once the residues up to \(Q\) are fixed the vector varies in a box of diameter \(O(1/(Q-1)!)\). There are at most \(L_Q\) such boxes. To see \(L_Q\le e^{O(Q)}\) elementarily, \(L_{2t}/L_t\) divides \(\binom{2t}t\): each prime whose exponent increases has exactly one power in \((t,2t]\), contributing 1 to Legendre’s valuation sum for that binomial. Iterating over powers of two gives \(L_Q\le4^{2Q}\). For each fixed \(s>0\) the sum of \(s\)-th powers of the diameters tends to zero. This also gives dimension zero for the coordinate projections.

## Separation of the residue points

For a first differing modulus \(k\), the modulus must be a prime power: otherwise the proper prime-power factors determine the residue modulo \(k\) by CRT. Within a fixed residue class modulo four, \(k\ge3\). For \(k=p^a,\ a\ge2\), two different residues at \(k\) differ in absolute value by at least \(p^{a-1}\ge2\); all earlier terms agree. For \(k\ge4\) their first difference in each coordinate dominates its remaining range, because
\[
\begin{aligned}
 T_F(k):=\sum_{q>k}(q-1)w_q
   &=\frac1{(k-1)!}+\sum_{q>k}\frac1{q!}
    <\frac{k+1}{k!}<2w_k,\\
 T_G(k):=\sum_{q>k}(q-1)w_q/q
   &<\frac1{k!}<2w_k/k,\\
 T_J(k):=\sum_{q>k}\frac{q-1}{(q-1)!}
   &=\sum_{q>k}\frac1{(q-2)!}<\frac2{(k-1)!}.
\end{aligned}
\]

Now suppose the first difference occurs at an odd prime \(k\ge5\). Every prime-power factor of \(k+1\) is smaller than \(k\), except when \(k+1\) itself is a power of two. In the latter case its half-modulus is already known. In either case the two \((k+1)\)-residues differ by at most \((k+1)/2\). Hence the \(F\) difference after the first term, multiplied by \(k!\), is bounded above by
\[
 k/2 + k! T_F(k+1)< k/2+(k+2)/(k+1)< k-1=k!w_k .
\]
Since all the \(G\) weights after \(k\) are the \(F\) weights divided by at least \(k+1\), the same strict domination holds for \(G\). For \(J\) the corresponding upper bound, after multiplication by \(k!\), is \((k+1)/2+2\le k\), with strict bound from \(T_J(k+1)\). If \(k=3\), the two residues modulo four already agree. Here \(T_F(4)<5/24< w_3\), \(T_G(4)<1/24<w_3/3\), and \(T_J(4)<2/3!<1/(3-1)!\). Thus in every case, within a given class modulo four the sign of the first residue difference gives the strict order in **all three** coordinates. In particular each coordinate globally has at most four preimages per value.

For \(G\) we can separate the four classes as well. Put \(G_6(n)=\sum_{q=2}^6 w_qr_q(n)/q\). There are only 60 inputs modulo \(\operatorname{lcm}(1,\ldots,6)\). The least distance between \(G_6\) values from different classes modulo four is \(1/432\) (attained at \(n=9,14\)). This finite rational calculation is replayed in the checker: sort all 60 pairs \((G_6(n),n\bmod4)\) and take the minimum adjacent gap across distinct labels. The entire possible difference from later terms is at most \(T_G(6)<1/720\). Therefore values in different classes stay distinct. Combined with within-class separation, \(G\) is a continuous injection from a compact space into the real line, hence a homeomorphism onto its image. In particular the joint support is homeomorphic to the profinite integers, and the other two coordinates factor continuously through \(G\) on that support. Since a single compatible-residue point has Haar measure zero, the four-to-one bound for each coordinate proves that no marginal has an atom. Their support dimensions then give singular continuity.

Finally, for \(g=\gcd(i,j)\) condition on the common residue modulo \(g\). The two residual quotients are independent uniform residues modulo \(i/g\) and \(j/g\) by CRT. The conditional expected residues equal the fixed common residue plus constants. Their covariance is thus the variance of the uniform residue modulo \(g\), namely \((g^2-1)/12\). Absolute convergence justifies summing the weighted covariances.

## Contrast with the other two coordinates

The exterior coordinates need not determine the residue input. For example \(F(1)=F(2)\): increasing an input by one changes each residue by \(1\), except that a modulus dividing the new input subtracts its modulus. Thus
\[
F(X)-F(X-1)=1-\sum_{\substack{q\ge2\\q\mid X}}\frac1{(q-2)!}.
\]
At \(X=2\) the only divisor in this sum is \(2\). For \(J\) take the profinite input \(X\) with 2-adic component \(1\) and every odd-prime component \(0\). Here \(q\mid X\) exactly for odd \(q\), and
\[
J(X)-J(X-1)=e-1-\sum_{\substack{q\ge3\\q\text{ odd}}}\frac q{(q-1)!}=0.
\]
Indeed \(q/(q-1)!=1/(q-2)!+1/(q-1)!\), and these pairs exhaust all positive factorial reciprocals. Thus \(G\)'s global injection is a distinct feature of the middle error.

## Replay

Run `python3 verify-floor-fluctuations.py` with standard Python 3.9 or later. The finite tests check the residue expansions against the defining sums, enclose both constants using rational arithmetic, verify the finite cross-class separation for the middle coordinate, and check period symmetries and covariances. Asymptotic and topological conclusions use the proofs above, not a finite extrapolation.

## Sharp maximum inverse multiplicities

The maximum fiber sizes in the three coordinates are respectively 3, 1, and 2. It suffices to refine the upper bounds for F and J, since G is already injective. Truncate at modulus four, dropping the common constant of F. These prefixes are integer multiples of 1/24 and 1/6 respectively. The estimates T_F(4)<5/24 and T_J(4)<2/6 imply that prefixes of inputs in a common fiber differ by at most 4 and 1 in these integer units. Each prefix and its residue class modulo four is determined by the input modulo twelve. For F the scaled prefix list, in order n=0,...,11, is
`0,23,22,21,8,31,6,29,16,15,14,37`.
For J it is
`0,10,8,9,3,13,2,12,6,7,5,15`.
No interval of width 4 in the first list meets four residue classes modulo four, and no interval of width 1 in the second meets three. These finite checks are included in the verifier. The first-difference order within each class makes the upper bounds 3 and 2 global. They are attained: the same difference formula used above also gives F(2)=F(3), and the displayed profinite pair attains two for J.
