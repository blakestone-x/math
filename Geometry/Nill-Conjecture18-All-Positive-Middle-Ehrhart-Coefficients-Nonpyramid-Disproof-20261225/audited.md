# Only the end coefficients control pyramid dimension: counterexamples to all middle-index cases of Nill's Conjecture 1.8

Blake Stone (AI-assisted mathematical candidate), December 25, 2026.

## Statement and source

For a full-dimensional lattice polytope \(P\) of dimension \(n\), write
\[
\sum_{m\ge0}|mP\cap\mathbf Z^n|t^m=\frac{h_P^*(t)}{(1-t)^{n+1}},
\qquad h_P^*(t)=\sum_j h_j^*(P)t^j.
\]
Its Ehrhart degree is \(D=\deg h_P^*\). A lattice pyramid is a polytope affinely lattice-equivalent to \(\operatorname{conv}((B,0),(0,1))\), where \(B\) is a lattice polytope of dimension one smaller. This is strictly more restrictive than being an ordinary geometric pyramid.

Benjamin Nill, *Lattice polytopes having \(h^*\)-polynomials with given degree and linear coefficient*, European Journal of Combinatorics 29 (2008), DOI 10.1016/j.ejc.2007.11.002, arXiv:0705.1082v2, p.4 Conjecture 1.8, proposed that for fixed \(c,D,i\), \(1\le i\le D\), a lattice polytope of degree \(D\) with \(h_i^*=c\) must be a lattice pyramid once its dimension is sufficiently large. The first index \(i=1\) is covered by Nill's theorem; the final index \(i=D\) is covered by Haase–Nill–Payne's 2009 proof of Batyrev's leading-coefficient conjecture, combined with Nill's pyramid bound.

We give counterexample families for every middle index, even fixing its coefficient equal to any prescribed positive integer.

**Theorem 1.** For every \(D\ge3\) and every \(i\) with \(2\le i\le D-1\), there exist lattice polytopes of arbitrarily large dimension, all of degree \(D\) and with \(h_i^*=c\) for any prescribed integer \(c\ge1\), none of which is a lattice pyramid. Consequently, among the possible coefficient positions, Nill's claimed dimension-bounding property (for every fixed coefficient) holds exactly for \(i=1\) and \(i=D\). When \(D\le2\) there are no middle positions.

**Theorem 2.** For every \(D\ge3\), even fixing the whole middle coefficient vector need not bound the dimension of non-lattice-pyramids. Specifically, there are non-lattice-pyramids of arbitrarily large dimension having
\[
 h_P^*(t)=1+a t+t^{D-1}+a t^D,
\]
where \(a\) ranges over all positive integers. The two endpoints grow, but every middle coefficient is independent of \(a\).

## Preliminary facts and precise prior art

Henk and Tagami, *Lower bounds on the coefficients of Ehrhart polynomials*, European Journal of Combinatorics (2009), DOI 10.1016/j.ejc.2008.02.009, arXiv:0710.2665v2, Lemma 1.3, established the exact Ehrhart-series product for a free join (and credited the Beck–Robins textbook exercise and Kevin Woods). Their Example 1.4 produces \(1+mt+\ell t^r+m\ell t^{r+1}\) by joining two simplices, disproving the proposed Hibi coefficient lower bounds for polytopes without interior lattice points. This is explicitly credited by Nill in the footnote to Remark 1.9. But their degree-one simplex \(S_p^{(m+1)}=\operatorname{conv}(0,e_1,\ldots,e_{p-1},(m+1)e_p)\) is a lattice pyramid for \(p>1\), so this does not on its own refute the dimension bound for non-lattice-pyramids. Similarly their Example 1.7 supplies the general prism coefficient formula. Our use of an unbounded-dimensional non-pyramid degree-one factor, and the gap simplices covering all middle positions with arbitrary fixed positive coefficient, gives the claimed distinction. The known endpoint bounds are not new.

### Lattice-pyramid apex test

A lattice pyramid has a vertex \(v\) and an affine functional integral on the affine-span lattice, taking value one at \(v\) and zero at every other vertex. This follows immediately from the last coordinate in the canonical lattice pyramid description. We only need this necessary condition.

### Free joins

For lattice polytopes \(P\subset\mathbf R^p\), \(Q\subset\mathbf R^q\) in their respective standard lattices, their free join is
\[
 P*Q=\operatorname{conv}\{(x,0,0):x\in P;\ (0,y,1):y\in Q\}
 \subset\mathbf R^{p+q+1}.
\]
It has dimension \(p+q+1\). For every integral dilate \(m\), the points in the slice of last coordinate \(r\), an integer \(0\le r\le m\), are exactly \(((m-r)P)\times(rQ)\times\{r\}\). This follows by splitting a convex combination into its total weights on the two factors, with the \(r=0,m\) cases interpreted as singleton zero in the collapsed factor. Therefore the lattice count in the join is the convolution of the two individual counts. Multiplying generating functions gives the known formula
\[
h^*_{P*Q}(t)=h^*_P(t)h^*_Q(t).
\]
The same statement applies to abstract affine lattices after choosing affine lattice coordinates for each factor.

If both factors fail the apex test, their free join also fails the test. Indeed every vertex of the join is precisely an embedded vertex of one factor: the two factors are exposed faces and the join is their convex hull. An integral affine functional witnessing any pyramid apex would restrict to an integral affine functional on that factor's lattice, taking value one at its candidate apex and zero at its other vertices. The embedded lattice of each factor is exactly its own affine lattice in the product. This contradicts failure of the test. In particular, our examples may be geometric pyramids because one factor is a simplex; their failure to be lattice pyramids is the crucial condition.

## A high-dimensional non-pyramid factor of degree one

Let \(R_n=\Delta_{n-1}\times[0,1]\), where \(\Delta_{n-1}\) is the standard unimodular simplex, \(n\ge2\). This is a full-dimensional lattice polytope of dimension \(n\). Its Ehrhart count is
\[
 |m R_n\cap\mathbf Z^n|=(m+1)\binom{m+n-1}{n-1}.
\]
Thus
\[
 \sum_{m\ge0}|m R_n\cap\mathbf Z^n| t^m
 =\left(1+t\frac{d}{dt}\right)\frac1{(1-t)^n}
 =\frac{1+(n-1)t}{(1-t)^{n+1}}.
\]
Every vertex \(v=(u,\varepsilon)\) of \(R_n\), with \(\varepsilon=0\) or 1 and \(u\) a simplex vertex, belongs to a parallelogram of four vertices obtained using another simplex vertex \(u'\ne u\). The equality
\[
 (u,0)+(u',1)=(u,1)+(u',0)
\]
shows that no affine functional can be one on \(v\) and zero on all other vertices. Thus the apex test fails for every vertex; \(R_n\) is not even a geometric pyramid.

## Low-volume non-pyramid gap simplices

For a positive integer \(k\ge2\), consider the coordinate simplex
\[
S=\operatorname{conv}(e_1,\dots,e_N)\subset\{x\in\mathbf R^N:\sum_j x_j=1\}.
\]
Equip its ambient cone space with the lattice \(L=\mathbf Z^N+\mathbf Z(v/k)\), where \(v\in\mathbf Z^N\) has all coordinates in \(\{1,\dots,k-1\}\), the coset \(v/k\) has order exactly \(k\) modulo \(\mathbf Z^N\), and \(k\mid\sum_j v_j\). Hence the sum-of-coordinates functional has integer values throughout \(L\), maps onto \(\mathbf Z\), and its kernel lattice has rank \(N-1\). The affine-span lattice for \(S\) is \(e_1+(L\cap \{\sum x_j=0\})\). Choosing a basis of this rank-\((N-1)\) lattice identifies \(S\) with an ordinary full-dimensional lattice simplex of dimension \(N-1\). Under this identification, the integral dilate \(mS\) corresponds to its original slice in \(\{x:\sum x_j=m\}\) by subtracting \(m e_1\) before taking lattice coordinates.

The coordinate cone over \(S\) is the nonnegative orthant. Each lattice point there has a unique decomposition into a nonnegative integer vector plus a fractional lattice point in \([0,1)^N\), by taking coordinatewise floor and fractional parts. There are exactly \(k\) such fractional points, one per coset of \(L/\mathbf Z^N\), namely the coordinatewise fractional parts of \(jv/k\), \(j=0,\ldots,k-1\). Their coordinate sums are nonnegative integers, and geometric series for the integer vectors give directly
\[
 h_S^*(t)=\sum_{j=0}^{k-1} t^{\sum_\ell \{ jv_\ell/k\}} .
\]
There is no possible lattice-pyramid apex: an affine functional on the layer \(\sum x=1\) with value one at \(e_j\) and zero at other coordinate vertices is the \(j\)-th coordinate. Yet if \(h=\sum v_j/k\in\mathbf Z\), the point \(v/k+(1-h)e_1\) belongs to the affine-span lattice and its \(j\)-th coordinate is noninteger for every \(j\). Thus every such functional fails integrality.

**Complementary-pair gap simplex.** For integers \(r,c\ge1\), set \(k=c+1,\ N=2r\), and take \(v\) to consist of \(r\) pairs of entries \((1,k-1)\). Each nonzero fractional representative, indexed by \(1\le j\le c\), has for each pair the two complementary fractions \(j/k\) and \(1-j/k\), whose sum is one. Thus
\[
 h^*_{A_{r,c}}(t)=1+c t^r.
\]
The sum of the generator coordinates divided by \(k\) equals \(r\), and the coset has exact order \(k\) since a coordinate is one. Every coordinate is nonzero modulo \(k\), so the apex obstruction applies. The simplex has dimension \(2r-1\). In particular the volume-two case \(c=1\) is classical (see Nill's example following his first finiteness result and Henk–Tagami's simplex formulas). The explicit lattice model here directly checks the needed non-pyramid property for every \(c\).

**Pair-and-triple gap simplex.** Let \(1\le i<s\le2i\), and let \(c\ge1\). Choose odd modulus \(k=2c+1\). Put \(p=2i-s\ge0\) and \(q=s-i>0\). Form the generator vector \(v\) by concatenating \(p\) pairs of entries \((1,k-1)\) and \(q\) triples \((1,1,k-2)\). There are \(N=2p+3q=i+s\) coordinates. Each pair or triple sums to \(k\), so \(\sum v_j/k=p+q=i\); the coset has exact order \(k\) since at least one coordinate is one. All coordinates are between 1 and \(k-1\), including when \(k=3\) or \(p=0\).

For \(1\le j\le 2c\), each pair of fractional entries contributes one to the height. Each triple contributes
\[
 2j/k+\{-2j/k\}=
 \begin{cases}1,&1\le j\le c,\\2,&c+1\le j\le2c.\end{cases}
\]
Indeed \(2j/k\) belongs to \((0,1)\) in the first range and \((1,2)\) in the second, never an integer because \(k\) is odd. The resulting heights are \(p+q=i\) and \(p+2q=s\), each occurring exactly \(c\) times. Therefore the \((i+s-1)\)-dimensional simplex has
\[
 h^*_{B_{i,s,c}}(t)=1+c t^i+c t^s.
\]
Again every possible lattice-pyramid apex is excluded by the fractional generator.

## Proof of Theorem 1

Fix \(D\ge3\) and \(2\le i\le D-1\), and a positive integer \(c\), and put \(s=D-1\). Construct a single fixed factor \(Q\) as follows:
- If \(s=i\), take \(Q=A_{i,c}\), so \(h_Q^*=1+c t^i\).
- If \(i<s\le2i\), take \(Q=B_{i,s,c}\), so \(h_Q^*=1+c t^i+c t^s\).
- If \(s>2i\), take \(Q=A_{i,c}*A_{s-i,1}\). The preceding join formula gives \(h_Q^*=(1+c t^i)(1+t^{s-i})\), and \(s-i>i\). The apex test fails by the join argument.

In all cases \(Q\) is a non-lattice-pyramid of degree \(s\), \(h_i^*(Q)=c\), and \(h_{i-1}^*(Q)=0\), since \(i\ge2\) and the smallest positive exponent is \(i\).

Now take \(P_n=R_n*Q\), letting \(n\ge2\) grow. Its dimension \(n+\dim Q+1\) tends to infinity; it is not a lattice pyramid by the apex test; and
\[
h^*_{P_n}(t)=(1+(n-1)t)h_Q^*(t).
\]
The polynomial has degree \(s+1=D\) since both top coefficients are positive and \(n-1>0\). Its \(i\)-th coefficient is \(h_i^*(Q)+(n-1)h_{i-1}^*(Q)=c\) independently of \(n\). This proves the counterexamples for every middle index. The endpoint cases were already proved as noted: Nill bounds non-pyramid dimension in terms of \(D,h_1^*\), and Haase–Nill–Payne bounds normalized volume, hence \(h_1^*\), in terms of \(D,h_D^*\), allowing Nill's bound again. This classifies the index-wise property indeed for every positive fixed numerical coefficient.

## Proof of Theorem 2

For any \(D\ge3\) take \(Q=A_{D-1,1}\) and \(P_n=R_n*Q\). Then
\[
h^*_{P_n}(t)=(1+(n-1)t)(1+t^{D-1})
 =1+(n-1)t+t^{D-1}+(n-1)t^D.
\]
All claims follow from the same non-pyramid and dimensional checks, with \(a=n-1\). The normalized volume \(h^*(1)=2+2a\) also grows without bound, so fixing the entire middle coefficient vector bounds neither dimension modulo lattice pyramids nor normalized volume.

## Literature gate and status

Indexed searches on December 25, 2026 for exact source ID 0705.1082, Nill Conjecture 1.8, fixed middle coefficient lattice pyramid, Henk–Tagami counterexample, and Lawrence prism join returned the Nill source including the footnote, Henk–Tagami join example, Haase–Nill–Payne leading-coefficient theorem, and modern textbook background, but no exact prior disproof of the dimension claim at every middle coefficient position. Direct WRS source ID 0705.1082, title Nill lattice pyramid and fulltext Nill lattice pyramid intermediate coefficient returned zero matches. Direct LTS check requested; confirm before publication. Priority provisional.

References:
- B. Nill, *Lattice polytopes having \(h^*\)-polynomials with given degree and linear coefficient*, European J. Combin. (2008), DOI 10.1016/j.ejc.2007.11.002, arXiv:0705.1082v2, Conjecture 1.8.
- M. Henk and M. Tagami, *Lower bounds on the coefficients of Ehrhart polynomials*, European J. Combin. (2009), DOI 10.1016/j.ejc.2008.02.009, arXiv:0710.2665v2, Lemma 1.3 and Examples 1.4, 1.7.
- C. Haase, B. Nill and S. Payne, *Cayley decompositions of lattice polytopes and upper bounds for \(h^*\)-polynomials*, J. Reine Angew. Math. 637 (2009), 207–216, DOI 10.1515/CRELLE.2009.096, Theorem 1.1.
- C. Haase, B. Nill and A. Paffenholz, *A Course on Lattice Polytopes*, draft March 27, 2026, Sec.7.2.2 apex criterion and Sec.7.1.2 Lawrence prisms.

Private mathematical candidate pending independent proof audits and external priority confirmation; no Lean claim.
