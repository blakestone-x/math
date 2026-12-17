# Weighted difference correlations, affine slices and the small-sumset exponent

**Abstract.** We characterize the unrestricted integer two-set and one-set sum–difference exponents by weighted inequalities comparing a difference correlation with a maximum over each sum fiber. A common random affine slice converts the conditional entropy of the representations of a difference into a saving in the number of sums. An integer certificate gives \(C_{3e}>1855/1457\). A converse to Kleinwaks' transfer bound gives \(C_{3a}=2-1/\lambda_*\) for the unrestricted **two-set** exponent \(\lambda_*\), and hence \(C_{3a}>2253/1855\).

## 1. Statements

All sets in the definitions are nonempty finite subsets of \(\mathbb Z\). Write
\[
 \lambda_*=\inf\{\rho: |A-B|\le |A+B|^\rho\ \text{for every } A,B\},
\]
and let \(C_{3e}\) be the same exponent restricted to \(A=B\). These infima are attained as bounds, by continuity for each fixed pair. In particular \(C_{3e}\le\lambda_*\).

For \(C_{3a}\) we use the formulation of [Kleinwaks, (2.2)][K]: the supremum of those \(t>1\) such that for every \(K>1\) there is a \(c(K)>0\) and pairs \(A,B\) with \(|A|\) arbitrarily large satisfying
\[
 |A+B|\le K|A|,\qquad |A-B|\ge c(K)|A+B|^t .
\]

**Theorem 1 (weighted characterization).** Fix \(\rho>1\). Put \(h=\rho-1\). Then \(\lambda_*\le\rho\) if and only if for all finite nonempty alphabets \(M,N\subset\mathbb Z\) and positive weights \(u_i\) on \(M\), \(v_j\) on \(N\),
\[
 \boxed{\displaystyle
 \sum_{d\in M-N}\left(\sum_{i-j=d}u_i v_j\right)^h
 \ \le\
 \left(\sum_{s\in M+N}\max_{i+j=s}(u_i v_j)^{h/\rho}\right)^\rho .}
 \tag{1}
\]
The pairs in the sums and maxima belong to \(M\times N\). The same equivalence holds for \(C_{3e}\le\rho\) on restricting (1) to \(M=N,\ u=v\).

**Theorem 2 (transfer and bounds).**
\[
 \boxed{\displaystyle C_{3a}=2-\frac1{\lambda_*}},\qquad
 C_{3e}>\frac{1855}{1457}=1.2731640356\ldots,\qquad
 C_{3a}>\frac{2253}{1855}=1.2145552560\ldots .
 \tag{2}
\]
The identity concerns the two-set exponent, not an asserted equality of the two-set and one-set exponents.

**Context.** The [3e][E] and [3a][A] optimization catalogues, checked December 17, 2026, list lower bounds reaching \(1.27255836389733\ldots\) and \(1.214181425095\ldots\), respectively. The numerical semigroup \(\langle4,5\rangle\) and two-temperature counting method are from Olafson's work listed there; cyclic compression also appears there. The affine-slice method on type classes has a related application to quasi-Sidon sets in [Mergen, §III][M]. Our criterion uses a possibly dependent joint type and counts many representations of each targeted difference, rather than choosing a single least-cost representation. The upper direction of the transfer identity is [Kleinwaks, Theorem 2.2][K]. We prove the lower direction directly. No exact numerical optimum or priority over unlisted work is asserted.

## 2. The weighted criterion

Taking all weights equal to one in (1) proves the cardinality inequality: every nonempty difference fiber contributes at least one. We prove the converse by starting from a strict violation of (1) and constructing a strict violation of the cardinality bound.

Set
\[
 F_d=\sum_{i-j=d}u_i v_j,\quad
 L=\sum_d F_d^h,\quad
 Q_s=\max_{i+j=s}(u_i v_j)^{h/\rho},\quad
 W=\sum_s Q_s .
\]
Suppose \(L>W^\rho\). The case of two singleton alphabets gives equality, so there are at least two possible differences. Choose a pair of random digits \(X,Y\) by
\[
 \Pr(D=d)=F_d^h/L,\qquad
 \Pr(X=i,Y=j\mid D=d)=u_i v_j/F_d\quad(i-j=d),
\]
where \(D=X-Y\). This law has full support. With natural logarithms, let
\[
 T=H(D),\quad R=H(X,Y\mid D),\quad
 S=\log W-\frac{h}{\rho}\,\mathbb E\log(u_X v_Y).
\]
Here \(H\) denotes Shannon entropy. Directly,
\[
 T=\log L-h\,\mathbb E\log F_D,\quad
 R=\mathbb E\log F_D-\mathbb E\log(u_X v_Y),
\]
so
\[
 (T-R)-\rho(S-R)=\log L-\rho\log W>0 . \tag{3}
\]

We also have \(S>R\). Indeed \(S\ge H(X+Y)\) by the cross-entropy inequality with probability weights \(Q_s/W\), since \(Q_{X+Y}\ge(u_Xv_Y)^{h/\rho}\). The cross-entropy inequality follows from \(\log t\le t-1\). Also \(R=H(X+Y\mid D)\) since the sum and difference determine both digits. The sum and difference are not independent: at the maximum possible sum the pair is unique, whereas \(D\) is nonconstant.

By continuity, replace the joint law by a full-support rational law sufficiently close that the strict inequalities \(T-R>\rho(S-R)\) and \(S>R\) persist, recomputing \(T,R,S\) from their definitions. In the one-set case the original law is symmetric under exchanging the digits, and we keep it symmetric by averaging a rational approximation with its transpose.

### Words and representations

Let \(m\) tend to infinity through multiples of the rational law's common denominator. Write \(\mathcal X,\mathcal Y\) for the length-\(m\) words with exactly the respective marginal digit counts, and \(\mathcal D\) for the words with the induced difference counts. Coordinatewise vector operations are used. Multinomial counting gives
\[
 |\mathcal D|=\exp(mT+o(m)),\qquad
 |\mathcal X+\mathcal Y|\le \exp(mS).
 \tag{4}
\]
For the second assertion, the product of the \(Q\)-weights of each sum word is at least \(\exp((mh/\rho)\mathbb E\log(u_Xv_Y))\) because the two marginal counts are fixed, regardless of the pairing. The sum of such products over all words on the sum alphabet is \(W^m\).

For each \(d\in\mathcal D\) there are
\[
 J_m=\prod_e\frac{(m\Pr(D=e))!}
              {\prod_{i-j=e}(m\Pr(X=i,Y=j))!}
     =\exp(mR+o(m))
\]
representations \(d=x-y\) with the prescribed **joint** digit counts. Indeed the pairs are arranged independently among the positions with each fixed difference digit \(e\). The entropy estimates here and in (4) follow from \(\log k!=k\log k-k+O(\log(k+2))\) with the alphabets fixed.

### One common affine slice

Choose a prime \(p\) strictly between \(J_m+m+C\) and \(2(J_m+m+C)\) by Bertrand's postulate, where \(C\ge2\) is an integer larger than twice the maximum absolute digit in either alphabet. Then \(\log p=mR+o(m)\), even if \(R=0\). Choose a uniform linear form \(\ell:\mathbb F_p^m\to\mathbb F_p\), including zero, and an independent uniform \(a\in\mathbb F_p\). Reduction modulo \(p\) is implicit in evaluations of \(\ell\). Take
\[
 A=\{x\in\mathcal X:\ell x=a\},\qquad
 B=\{y\in\mathcal Y:\ell y=a\}.
\]
In the symmetric case \(\mathcal X=\mathcal Y\), so \(A=B\).

Fix \(d\in\mathcal D\). The event \(\ell d=0\) has probability \(1/p\), since some nonzero difference digit occurs and is nonzero modulo \(p\). Conditional on this event, the \(J_m\) witness events \(\ell x=a\) are pairwise independent, each with probability \(1/p\); a hit gives both \(x\in A\) and \(y=x-d\in B\). To check independence, two different witnesses \(x,x'\) have
\[
 x-x'\notin\mathbb F_p d\quad\text{modulo }p .
\]
Otherwise write \(x-x'=\alpha d\) modulo \(p\). Take any nonzero digit \(e\) of \(d\) and sum over all positions with \(d_i=e\). The left side sums to zero because the conditional digit counts agree. The right side is \(\alpha e\) times a positive integer at most \(m<p\), forcing \(\alpha=0\). Equality modulo \(p\) of the words would give actual equality by the digit bound. Thus conditional on \(\ell d=0\), the probability of \(\ell(x-x')=0\) is \(1/p\) by linear independence; the independent \(a\) gives the other factor \(1/p\).

The number of hits has conditional mean \(\mu=J_m/p\le1\) and second moment at most \(\mu+\mu^2\). By Cauchy–Schwarz the conditional probability of at least one hit is at least
\[
 \frac{\mu}{1+\mu}\ge \frac1{4(m+C+1)} .
\]
Every sum in \(A+B\) belongs to \(\mathcal X+\mathcal Y\) and has label \(2a\). Even conditional on \(\ell d=0\), the independent \(2a\) remains uniform since \(p\) is odd. Hence the conditional expected size of \(A+B\) is at most \(\exp(mS)/p\). Reject the entire sampled pair of sets if
\[
 |A+B|>8(m+C+1)\exp(mS)/p .
\]
By Markov's inequality this rejection costs at most \(1/(8(m+C+1))\) in conditional probability for each \(d\). Thus the expected number of differences from \(\mathcal D\) realized on nonrejected samples, counting zero for rejected samples, is at least
\[
 \frac{|\mathcal D|}{8(m+C+1)p}.
\]
For some nonrejected choice we therefore have
\[
 |A-B|\ge \exp(m(T-R)+o(m)),\qquad
 |A+B|\le \exp(m(S-R)+o(m)).
\]
By (3) with its preserved strict margin, \(|A-B|>|A+B|^\rho\) for large \(m\). A common additive encoding \(w\mapsto\sum_i w_i b^{i-1}\) for sufficiently large integer \(b\) preserves the difference count and cannot increase the sum count: take \(b\) larger than twice the largest absolute coordinate of the differences and recover their coordinates by successive reduction and division. This proves Theorem 1. \(\square\)

## 3. Integer certificate for the one-set bound

Use the symmetric data
\[
 \rho=m_0/n_0=1855/1457,\quad k=m_0-n_0=398,\quad
 M=N=\{4i+5j\le80:i,j\in\mathbb Z_{\ge0}\},\quad
 u_a=v_a=z^a,\quad z=483/1000 .
\]
Thus \(h=k/n_0\). For \(0\le d\le80\) put
\[
 G_d=\sum_{\substack{a\in M\\a+d\in M}}z^{2a}.
\]
In (1), \(F_d=F_{-d}=z^d G_d\), and \(Q_s=z^{ks/m_0}\). The attached [integer checker](check.py) gives the following outward bounds with \(P=10^{12}\):
\[
 L\ \ge\ 5467993169962/P,\qquad W\ \le\ 3797716734643/P.
\]
In particular \(5467993169962^{n_0}P^k>3797716734643^{m_0}\), so \(L>W^\rho\).

To reproduce, run **python3 check.py** with the standard library. Every root is bounded by integer bisection: for rational \(v\ge0\) and positive integers \(r,s\), the floor of \(Pv^{r/s}\) is the largest integer \(j\) with \(j^s\le\lfloor P^s v^r\rfloor\). Round \(z^{k/n_0}\) down and \(z^{k/m_0}\) up on this grid. Round each \(z^{2a}\) down before summing for \(G_d\), then round the resulting \(h\)-power down. Multiply by the lower bound for \(z^{dh}\) and by two for \(d>0\), rounding the scaled term down. For the other side use the upper bound for \(z^{k/m_0}\) raised to each distinct sum label, rounding the scaled terms up. The checker enumerates exactly 75 alphabet digits and 155 sum labels. No numerical estimates of logarithms or entropies enter the certificate.

Theorem 1 gives \(C_{3e}>1855/1457\). This step proves existence by a limiting argument with a strict finite inequality, not by explicitly listing a large extremal set.

## 4. Converse transfer

The upper bound \(C_{3a}\le 2-1/\lambda_*\) is [Kleinwaks, Theorem 2.2][K], with the same integer-pair definition of \(\lambda_*\) and the same every-\(K\) convention used here.

For the reverse, take any fixed finite nonempty integer sets \(X,Y\) with
\[
 D_0=|X-Y|>S_0=|X+Y|>1.
\]
Take Cartesian powers \(X^j,Y^j\), and abbreviate \(D=D_0^j,\ S=S_0^j\). Choose a prime \(D<p<2D\) by Bertrand's postulate for large \(j\). For a uniform linear form on \(\mathbb F_p^j\), two distinct words of the difference alphabet collide with probability \(1/p\), because the fixed integer digits of \(X-Y\) are distinct modulo \(p\) for large \(j\). The expected number of unordered colliding pairs among the \(D\) difference words is \(\binom D2/p<D/2\). Since a fiber of size \(r\ge1\) loses at most \(\binom r2\) distinct images, some form retains at least \(D/2\) distinct difference residues.

Lift the images of \(X^j,Y^j\) under this form to \(U,V\subset\{0,\ldots,p-1\}\). Then \(|U-V|\ge D/2\), while \(|U+V|\le2S\), since each of at most \(S\) sum residues has at most two lifts in the possible sum range.

Given \(K>1\) choose an integer \(L_0\ge3/(K-1)\) with \(L_0\ge1\), and set \(r=\lfloor p/S\rfloor\). Let \(A\) consist of the interval \(\{0,\ldots,L_0p-1\}\) together with \(r\) translates of \(U\), at shifts \((L_0+3i)p\) for \(1\le i\le r\), and take \(B=V\). We have
\[
 |A+B|\le(L_0+1)p+2rS\le(L_0+3)p\le K|A|.
\]
The translated copies of \(U-V\) are disjoint by their spacing. As \(p/S\to\infty\),
\[
 |A-B|\ge rD/2\ge pD/(4S)\gg D^{\,2-\log S_0/\log D_0}
 \gg_K |A+B|^{\,2-\log S_0/\log D_0}.
\]
In particular \(|A|\to\infty\); even \(|B|\to\infty\), since \(|U|\le S\) and \(|U||V|\ge D/2\). Taking the supremum over fixed pairs proves \(C_{3a}\ge2-1/\lambda_*\): the supremum of \(\log D_0/\log S_0\) over these pairs is \(\lambda_*\), which exceeds one by §3. Finally \(\lambda_*\ge C_{3e}>1855/1457\) gives \(C_{3a}>2-1457/1855=2253/1855\). \(\square\)

[A]: https://teorth.github.io/optimizationproblems/constants/3a.html
[E]: https://teorth.github.io/optimizationproblems/constants/3e.html
[K]: https://hexagonmath.org/pdf/2610.00135v1#page=3
[M]: https://www.gokhanmergen.com/agentic-information-theory/papers/sum-difference-entropy-extremals.pdf#page=7
