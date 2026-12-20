# Sharp classification of frozen fourth-order transfer moment laws

**Theorem.** Let \(t>0\) and \(p,q\in\mathbb R\) be constants. Solve
\[
Y''=pY+W,\qquad W''=qW+wY,\qquad
Y(0)=W(0)=W'(0)=0,\quad Y'(0)=1
\]
and put \(M_n=(4n+1)![w^n]Y(w,t)\). Then \((M_n)_{n\ge0}\) is a Stieltjes moment sequence **if and only if \(p\ge |q|\)**. When it exists, its finite representing measure is supported on \([0,t^4]\) and has an atom of mass \(t\) at \(t^4\). There is no restriction on \(t\) besides positivity. In particular the whole physical-sign constant cone \(p\ge3|q|,\ q<0\) works, not just small \(t\).

Throughout, \((x)_j\) denotes a rising factorial. It is convenient to normalize \(R_n=M_n/t^{4n+1}\).

## 1. Direct expansion and signed representation for every real parameter pair

Taking a time Laplace transform with variable \(\zeta\) gives
\[
 [w^n]\widehat Y=(\zeta^2-p)^{-n-1}(\zeta^2-q)^{-n}.
\]
Expand in \(\zeta^{-2}\) and invert powers:
\[
 R_n=1+\sum_{m\ge1}\frac{t^{2m}}{(4n+2)_{2m}}
 \sum_{j+k=m}\frac{p^j q^k}{j!k!}(n+1)_j(n)_k. \tag{1}
\]
Time coefficients here are Taylor coefficients of the constant linear ODE, and the absolutely convergent expansions also follow from the convergent series in \(\zeta^{-2}\) for fixed \(n\), then division by the time Taylor factorial.

For each summand with \(m\ge1\), reserve the factor \((4n+2)^{-1}\). Pair the \(m\) numerator factors individually with denominators \(4n+2+\ell\), \(\ell=1,\ldots,m\) in any order. A paired factor with numerator \(n+a\), \(0\le a\le m\), is
\[
 \frac14+\frac{a-(2+\ell)/4}{4n+2+\ell}.
\]
In the Laplace variable \(y\ge0\), it is a signed atom plus an exponential density. With weighted total variation \(\|\rho\|_{1/2}=\int e^{y/2}|d\rho(y)|\), its norm is at most \(1/4+|a-(2+\ell)/4|/\ell\le 3m/\ell\). Every leftover reciprocal with \(\ell=m+1,\ldots,2m-1\) has this norm \(1/\ell\). Thus the product after reserving \((4n+2)^{-1}\) is a signed Laplace transform with norm at most \((3m)^m/(2m-1)!\). The norm is submultiplicative under convolution; summing the absolute scalar factors for fixed \(m\) gives \(t^{2m}(|p|+|q|)^m/m!\). The resulting weighted variation series converges, for example using \(m^m/m!\le e^m\) followed by the remaining \((2m-1)!\).

Consequently (1) is represented in the \(y\) variable by the unit atom at 0 plus a continuous part, absolutely continuous with density on \(y\ge0\)
\[
 f(y)=\tfrac14 e^{-y/2}\int_{[0,y]}e^{u/2}\,d\nu(u), \tag{2}
\]
where \(\nu\) is the sum of the signed measures with the reserved pole removed and \(\|\nu\|_{1/2}<\infty\). All the series operations are justified by the preceding norm bound. Each factor is an atom at zero and/or an exponential density; hence \(\nu\) has no atom at any \(y>0\). Formula (2) is therefore continuous on \(y>0\) and right-continuous at zero. Under \(y\mapsto t^4e^{-y}\) and multiplication by \(t\), this is a finite signed representation of \((M_n)\) on \([0,t^4]\), with an atom of mass \(t\) at \(t^4\).

This is the **unique** possible finite positive representation if one exists. Indeed every positive representation is supported on \([0,t^4]\) by \(|M_n|\le C t^{4n}\): any strictly larger support point would contribute mass on \([a,\infty)\) for some \(a>t^4\), contradicting the bound at large \(n\). Polynomials are dense in continuous functions on the compact interval, so the signed representation there is unique.

## 2. Sufficiency

The case \(p\ge q\ge0\) was proved in [batch 4190](../frozen-fourth-order-4190/theorem.md) by expanding at \(\Delta=p-q\), with positive factors after cancellation. Consider \(q=-s<0,\ p\ge s\), and set \(\Delta=p-s\ge0\). Expanding the time Laplace transform first in \(\Delta\) gives
\[
 [w^n]\widehat Y=\sum_{j\ge0}\frac{\Delta^j(n+1)_j}{j!}
 (\zeta^2-s)^{-j-1}(\zeta^4-s^2)^{-n}.
\]
The expansion in \(s\) then gives
\[
 R_n=\sum_{j,m\ge0}\frac{\Delta^js^m t^{2j+2m}}{j!}
 \frac{(n+1)_j}{(4n+2)_{2j+2m}}
 \sum_{r=0}^{\lfloor m/2\rfloor}\frac{(n)_r}{r!}
                  \binom{j+m-2r}{j}. \tag{3}
\]
Use summation by parts: the weights \(b_r=\binom{j+m-2r}{j}\) are nonnegative and nonincreasing, with \(b_{\lfloor m/2\rfloor+1}=0\) by definition for this summation. Also \(\sum_{v=0}^r (n)_v/v!=(n+1)_r/r!\). Therefore the inner sum is a nonnegative combination of \((n+1)_r/r!\), with coefficients \(b_r-b_{r+1}\).

Each resulting term has quotient
\[
 \frac{(n+1)_j(n+1)_r}{(4n+2)_{2(j+m)}}.
\]
For an integer \(a\ge0\), each numerator factor \(n+1+a\) occurs at most twice. Pair its occurrences with the denominators of indices \(2a\) and \(2a+1\), using only the first index if it occurs once. These indices are in range because \(a<\max(j,r)\le j+m\). The corresponding denominator constants \(2+2a,3+2a\) are at most \(4(1+a)\), so the paired ratio is \(1/4\) plus a nonnegative multiple of a reciprocal \(4n+c\). Every unused reciprocal is also positive as a Laplace transform. Products preserve positivity by convolution, so (3) is a sum of positive Laplace transforms. Its mass at \(n=0\) is finite by (3) and the convergent ODE expansion; alternatively, at \(n=0\) the inner sum is just \(\binom{j+m}{j}\) and the scalar factorial denominator makes the sum converge. The same pushforward as above establishes the law. This includes \(\Delta=0\).

## 3. Necessity

If \(p<0\), then \(M_0=Y(0,t)=\sin(\sqrt{-p}\,t)/\sqrt{-p}<t\). It cannot be the total mass of the positive representation whose endpoint atom has mass \(t\).

Suppose \(p\ge0,\ q<-p\). In (2), all terms with \(m\ge2\) give no atom of \(\nu\) at 0, because there remain \(m-1\) unpaired reciprocals after the reserved pole and the \(m\) pairings. The \(m=1\) atom of \(\nu\) is \((p+q)t^2/4\). Thus \(f(0+)=(p+q)t^2/16<0\), contradicting positivity by continuity.

Finally suppose \(q>p\ge0\). By (2) and the absolute weighted variation bound,
\[
 \lim_{y\to\infty}e^{y/2}f(y)
 =\tfrac14\int e^{u/2}d\nu(u)
 =\tfrac14\sum_{m\ge1}\frac{t^{2m}}{(2m-1)!}
       [x^m]\sqrt{\frac{1-qx}{1-px}}.
\]
Indeed evaluate each remaining factor at \(n=-1/2\) in (1), after removing \(4n+2\). The remaining \(2m-1\) denominator factors multiply to \((2m-1)!\), and the sum over \(j,k\) is the displayed coefficient. Write the series as \(\sqrt{1-(q-p)x/(1-px)}\). All nonconstant coefficients are strictly negative: the input of the square-root series has nonnegative coefficients and positive linear term, and \(\sqrt{1-z}\) has strictly negative coefficients at all positive powers. The limit is strictly negative, so the signed law has a negative density on a nonempty interval, excluding any positive representation. Together the cases prove necessity.

## Scope and prior art

[Batch 4190](../frozen-fourth-order-4190/theorem.md) contains the fourth-order reduction, positivity for ordered nonnegative potentials, a short-length sufficient bound in the signed regime, and a near-endpoint obstruction when \(0\le p<-q\). This theorem removes the short-length restriction, adds its boundary \(p=-q\), and classifies the entire frozen plane through the opposite endpoint and mass tests. For the physical beta weights of [Blitvić–Kammoun–Steingrímsson Part II, Conjecture 10.6](https://arxiv.org/html/2611.12829v1), the potentials are variable and satisfy \(q<0,p+3q\ge0\); freezing alone gives no positive law for variable coefficients. [Davis's transfer result](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/transfer/) concerns the third-order system, not this classification. No raw gap-four packing is proved here.


**Independent internal audit.** A distinct referee reconstructed the signed representation, weighted variation, both endpoint obstructions, mass test and Abel expansion, and independently replayed 3,945 exact checks. No external peer review.
