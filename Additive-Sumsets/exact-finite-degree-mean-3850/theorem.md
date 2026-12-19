# The exact finite-degree mean for four-mark monomial curves

December 19, 2026 UTC. Independently cold-audited. For each integer degree \(b\), choose \(0<p<q<b\) uniformly subject to \(\gcd(p,q,b)=1\). Let \(G_b\) count the minimal homogeneous equations of the curve with marks \(0,p,q,b\). Then
\[
                \mathbb E[G_b]\ \sim\ \frac{12}{\pi^2}\log b
                 \quad (b\to\infty\text{ through all integers}).
\]
This proves the growth prediction in [Leslie Roberts's 2015 seminar abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf), with an explicit leading coefficient. The natural log is used. The constant is proved for actual finite-degree expectations, not inferred from weak convergence or from the sharp large-count tail of the limiting model. We give an error bound for the complementary generators only, not a rate for the whole equivalent.

## Companion vector from two failed rounding coordinates

Let \(\Gamma=\{(X,Y)\in\mathbb Z^2:pX+qY=0\bmod b\}\). It has determinant \(b\); its integral lift has coordinates
\[
 F_1=X,\quad F_2=Y,\quad F_3=-(pX+qY)/b,\quad F_0=-X-Y-F_3 .
\]
Choose a reduced oriented basis \(v,w\) of \(\Gamma\) with \(v\) shortest. In unscaled units \(\|v\|\ll\sqrt b\) and the transverse length of \(w\) is \(b/\|v\|\). All constants below are absolute.

[The strict split estimate](../finite-degree-logarithmic-mean-3844/theorem.md) gives \(\mathbb E[B_b]\sim (12/\pi^2)\log b\) for the specified transverse-one subclass. It uses component-tree edges for the complementary count, including nongeneric fibers: each edge corresponds to a primitive difference up to sign; at most four of these differences have a zero lift coordinate. Transverse zero and nonsplit transverse one together have bounded expectation, including the axis exceptions. For a remaining full-support primitive edge take \(u=mw+nv\) with \(m\ge2\) by orientation. The complementary modular-inverse rounding from that same proof supplies distinct forms \(F_i,F_j\) and \(1\le a\le m/2\) so that \(an\equiv\pm1\bmod m\) and
\[
 |F_i(u)|\le |F_i(v)|/a,\qquad |F_j(u)|\le |F_j(v)|/a .
\]
For each fixed \(m\) and curve there are at most twelve candidate \(n\)'s: some failed form has \(F_i(v)\ne0\), and dropping \(a\ge1\) leaves one of four intervals in \(n\) of length at most two.

Take the sign \(\sigma\in\{1,-1\}\) of the congruence, and define a lattice witness
\[
 z=(a u-\sigma v)/m=a w+\bigl((a n-\sigma)/m\bigr)v\in\Gamma\setminus\{0\}.
\]
The transverse coefficient \(a\ge1\) proves nonzeroness, including the tie for \(m=2\) where either signed congruence can be used. In both failed coordinates
\[
          |F_i(z)|\le 2|F_i(v)|/m\ll\sqrt b/m .
\]
The same holds for \(j\). This is a necessary witness condition; we count all such witnesses as an upper bound.

## Five integer charts

The pair \((1,2)\) has determinant one. Applied to \(u\), the two small-coordinate bounds then give \(m\ll1\) by comparing its transverse length \(mb/\|v\|\) to its norm. Include that pair with the low-\(m\) cases. For the other pairs use the following coordinates for \(z=(X,Y)\):

| Pair | \(A\) | \(B\) | \(s\) | \(t\) |
|:---|:---|:---|:---|:---|
| \(2,3\) | \(X\) | \(Y\) | \(p\) | \(q\) |
| \(1,3\) | \(Y\) | \(X\) | \(q\) | \(p\) |
| \(2,0\) | \(X\) | \(Y\) | \(b-p\) | \(b-q\) |
| \(1,0\) | \(Y\) | \(X\) | \(b-q\) | \(b-p\) |
| \(0,3\) | \(Y\) | \(X+Y\) | \(q-p\) | \(p\) |

The last row uses \(F_0+F_3=-X-Y\); all coordinate changes are unimodular, and each parameter map is injective on sorted pairs. In each chart \(1\le s\le b,\ |t|\le b\), the necessary conditions are
\[
 |B|\ll\sqrt b/m,\qquad |sA+tB|\ll b^{3/2}/m,\qquad
 sA+tB=0\bmod b,\qquad (A,B)\ne(0,0).
\]
In the original plane the actual failing pair has absolute determinant \(s/b\). Inverting those two rows for \(u\) gives \(\|u\|\ll b\sqrt b/(a s)\); comparison to the transverse length \(mb/\|v\|\) yields \(s\ll b/(a m)\le Cb/m\). Also absorbing \(|tB|\) in the bound on the linear form gives \(|A|\ll b^{3/2}/(ms)\).

## Witness bound in the high-transverse range

Use \(U=C\sqrt b/m,\ L_s=Cb^{3/2}/(m s)\) and \(S=\min(b,Cb/m)\), with \(C\) large enough for all five charts. If \(0<|B|\le U\), put \(d=\gcd(B,b)\). For given \(s,A,B\) the congruence has no solutions \(t\) unless \(d\mid sA\); then the solutions are one class modulo \(b/d\), with at most \(3d\) in \([-b,b]\). The number of \(A\) in the range satisfying that divisibility is at most \(1+2L_s\gcd(s,d)/d\). Now
\[
 \sum_{s\le b}\frac{\gcd(s,d)}s\le(1+\log b)\tau(b),
 \qquad
 \sum_{1\le B\le U}\gcd(B,b)\le U\tau(b).
\]
Here \(\tau\) is the divisor-counting function. Both follow from \(\gcd(c,d)=\sum_{h\mid\gcd(c,d)}\varphi(h)\); in the first sum each \(h\) contributes at most \(\varphi(h)(1+\log b)/h\), and in the second at most \(U\varphi(h)/h\). Negative \(B\) doubles the bound. Thus the total nonzero-\(B\) witness count is
\[
 O\bigl(Ub^{3/2}\tau(b)(1+\log b)/m+SU\tau(b)\bigr).
\]

When \(B=0\), one must have \(A\ne0\). The least allowed absolute \(A\) under \(b\mid sA\) is \(b/\gcd(s,b)\). Therefore necessarily \(s/\gcd(s,b)\le U\). There are at most \(U\tau(b)\) such \(s\), by first choosing \(\gcd(s,b)\) and then the positive quotient. **Count parameter pairs** rather than all witnesses here: for each \(s\) there are \(O(b)\) possible \(t\). This is \(O(b U\tau(b))\).

Each chart can overcount any curve; this is safe. Division by the total \(\gg b^2\) primitive sorted pairs bounds the probability of an eligible witness at fixed \(m\), once \(m\) exceeds an absolute constant, by
\[
 O\left(\frac{\tau(b)(1+\log b)}{m^2}
         +\frac{\tau(b)}{\sqrt b\,m}\right).
\]
Because \(s\ge1\), only \(m\le Cb\) occur. The uniform twelve-label bound gives an expected count at \(m>M\) of
\[
 O\left(\frac{\tau(b)(1+\log b)}M+
           \frac{\tau(b)(1+\log b)}{\sqrt b}\right).
\]

## Low transverse range and conclusion

Let \(\delta=\min(p,q-p,b-q)/b\). From the two failed rows or the argument in 3844, \(m\ll1/\delta\), uniformly. The deterministic count of candidates for \(2\le m\le M\) is at most \(O(\min(M,1/\delta))\). At any smallest unnormalized gap \(s\) there are at most \(3b\) sorted pairs before imposing primitivity, so the expectation is \(O(1+\log M)\) by splitting the harmonic bound at \(s\) of order \(b/M\).

Take \(M=\lceil\tau(b)(1+\log b)^2\rceil\) for all sufficiently large \(b\); the elementary \(\tau(b)=b^{o(1)}\) makes \(M<b\) eventually. The high-range contribution is bounded. Including the other exceptional classes from 3844 gives
\[
   \mathbb E[G_b-B_b]
       =O\bigl(1+\log\tau(b)+\log\log(b+2)\bigr)=o(\log b).
\]
Adding the exact strict-split coefficient proves the full equivalent, uniformly along the single sequence of all integer degrees. No new result about the median, the individual atom probabilities above three, or growing-threshold finite-degree tails is claimed.

## Reproduction and audits

Run **node check-companion-count.cjs**. Exact root replay checked 61,070 integer chart identities, 115,440 nonzero-B congruence counts, and 740 zero-B divisibility families, as well as the companion-vector lift bound for 17 higher-transverse edges among 613 small-degree curves. These 17 edges happen to use the interior pair; all five other charts were tested independently on integral congruence vectors. Two independent auditors separately reconstructed the proof and replayed additional arithmetic ranges, including endpoint-pair coordinate changes and zero-B cases. The solver does not use sampling or fit slopes. This is internal proof review, not formal verification or external refereeing.
