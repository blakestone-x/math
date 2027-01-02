# The sharp Ford divisor-window order uniformly over arbitrary translates and every bandwidth

Blake Stone and Fathom Research, 2 January 2027.

## Abstract

Ford's 2008 landmark theorem gives the order of the number of integers up to an endpoint having a divisor in a prescribed interval, with several distinct transitions as the divisor interval widens. Recent work of Davis and Henriksson establishes the sharp order uniformly over arbitrary translated windows in the specific dyadic divisor band of Erdős Problem #450. We extend the arbitrary-translate theorem to the full range of band widths: very narrow bands, their critical transition, intermediate logarithmic bands, and wide bands. The maximum count remains comparable to the origin-window count with absolute constants. The proof uses Ford's actual variable-width divisor-contour estimate (Lemma 3.7), the Davis increasing-prime cutoff, a width-sensitive logarithmic grid, and two separate low-cutoff bounds. In particular the wide-band smooth-factor removal requires an exponential Rankin tail rather than just the ordinary logarithmic moment. All comparisons are uniform even when the width moves with the two main parameters.

## 1. Statement and source boundary

For \(n\ge3\) real, \(y>0\) real, \(x\ge0\) real, and \(\sigma>0\), define
\[
 T(x;y,n,\sigma)=\#\{m\in\mathbb N:x<m\le x+y,\ \exists d\mid m,\quad n<d\le ne^\sigma\}.
\]
Put
\[
 H=\min(n,y/n),\quad \lambda=\log H,\quad T=\log\lambda,\quad
 B=\log4-1,\quad \delta=1-\frac{1+\log\log2}{\log2}.
\]
For \(0\le b\le B\) define
\[
 G(b)=1-\frac{1+b}{\log2}\log\frac{e\log2}{1+b},
\]
and extend by \(G(b)=b\) for \(b\ge B\), so G is continuously differentiable at B. For \(H\) sufficiently large and \(\sigma>0\), define the positive profile
\[
 \mathcal F(H,\sigma)=
 \begin{cases}
 \sigma,&0<\sigma\le\lambda^{-B},\\[3pt]
 \displaystyle\frac{\log(2/\sigma)}
 {\lambda^{G(b)}T\max(1,(B-b)\sqrt T)},\
 b=\dfrac{\log(1/\sigma)}T,
       &\lambda^{-B}<\sigma\le\log2,\\[8pt]
 \displaystyle\frac{u^\delta}{(1+\log(1/u))^{3/2}},
 \quad u=\min(1,\sigma/\lambda),&\sigma>\log2.
 \end{cases}
 \tag{1}
\]
The two seams give comparable values with absolute constants. The first is a direct consequence of \(G(B)=B\), \(\log(2/\sigma)\asymp T\) there. At the second, \(b=O(1/T)\) and \(\lambda^{G(b)}\asymp\lambda^\delta\).

**Theorem.** There are absolute \(H_0,c,C>0\) such that for every \(n\ge3,y>0,\sigma>0\) satisfying
\[
 H\ge H_0,\qquad \sigma H\ge2,
 \tag{2}
\]
one has
\[
 c y\mathcal F(H,\sigma)
 \le T(0;y,n,\sigma)
 \le\sup_{x\ge0}T(x;y,n,\sigma)
 \le C y\mathcal F(H,\sigma).
 \tag{3}
\]
The same estimates hold under the simultaneously strict conditions \(x<m<x+y\) and \(n<d<ne^\sigma\). Thus this theorem covers every positive real starting point and every moving bandwidth subject to (2). No upper bound on the far endpoint \(x+y\) is imposed. In the wide constant-order regime \(\sigma\gg\log H\), we assert only comparison bounds, not convergence to one.

Erdős–Graham's original problem (1980, p.89), now Erdős #450, is the dyadic case \(\sigma=\log2\). Its later every-translate interpretation and fixed-tolerance result of Snyder (July 2026) are recorded at https://erdosproblems.ai/wiki/problems/divisors/E0450. The actual November 24 proof of Cinna Davis and OpenAI Codex, https://github.com/1337isnot1337/solved-conjectures/blob/46a625aa44b6d4afdff19c81899b7ff4656d5171/research/erdos-450/UNIFORM-WINDOW-ORDER.md, readable at https://itsdavis.com/solved-conjectures/results/erdos-450-divisor-windows/uniform-window-order/, proved the sharp uniform dyadic order, and Adam Henriksson's December 8 paper https://zenodo.org/records/24964119/files/Erdos-450-divisor-windows.pdf also proves that order. The December 16 mrigankswork draft extends inversion near the period density; see the detailed source comparison https://itsdavis.com/solved-conjectures/results/erdos-450-divisor-windows/review/. All these results are antecedents and not claimed here. The advance is the sharp width transition uniformly over all translates; the dyadic case itself is not new. Our separate translated high-multiplicity paper uses Ford–Gabdullin–Pratt's recent fixed-width contour bounds and provides sharp uniform growing-multiplicity and fractional-moment estimates for the dyadic band. The present variable-width result is a different extension, for one or more divisors and all bandwidths, using Ford's older variable-width contour theorem.

We use as a black-box source solely the following relevant mathematical estimates from Kevin Ford, *The distribution of integers with a divisor in a given interval*, Annals Math. 168 (2008), 367–433, author's actual journal PDF https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf [F]:

* Theorem 1(v)–(vi), printed p.371, gives the exact origin-window orders. For divisor band \(v<d\le w=v e^\sigma\), \(v\le\sqrt X\), \(v\) sufficiently large and \(w\ge v+1\), those are exactly (1) with \(H=v\) (up to absolute factors when \(\sigma\ge\log2\)). For \(v>\sqrt X\), \(w\le X\), and \(w\ge v+1\), (vi) compares to \(H(X,X/w,X/v)\) when \(X/v\ge X/w+1\), and gives order \(X\sigma\) otherwise. This is the entire analytical input for the lower bound in (3).
* Lemma 2.3, printed p.381, gives the upper bound \(O(M/\log z)\) for the number of \(z\)-rough positive integers in arbitrary \((u,u+M]\), \(u\ge0\), \(z\ge2\), whenever \(M\ge z^{100}\) (the actual lemma allows a wider range).
* For \(a\in\mathbb N,\sigma>0\), let
\[
 L(a;\sigma)=\operatorname{meas}\bigcup_{d\mid a}[\log d-\sigma,\log d).
\]
The actual definition (3.7), p.385, is
\[
 \mathcal T(\sigma,P,Q)=
 \sum_{\substack{a\ge Q,\ \mu^2(a)=1\\ e^\sigma<p\le P\ \forall p\mid a}}
                  \frac{L(a;\sigma)}a.
 \tag{4}
\]
The integer \(a=1\) is included when \(Q=1\). Lemma 3.7, printed p.386, applies for \(P\) sufficiently large, \(Q\ge1\), \((\log P)^{-1}\le \sigma<\log P\). In the case \(Q=1\), with \(s=\log P\), it gives
\[
 \mathcal T(\sigma,P,1)\ll
 \begin{cases}
 \displaystyle\frac{\sigma^{\delta-1}s^{2-\delta}}
   {(1+\log(s/(1+\sigma)))^{3/2}},&\sigma\ge1,\\[7pt]
 \displaystyle\frac{s^{2-G(b_s)}\log(2/\sigma)}
 {(\log s)\max(1,(B-b_s)\sqrt{\log s})},&
 \sigma<1,\quad b_s=\dfrac{\log(1/\sigma)}{\log s}.
 \end{cases}
 \tag{5}
\]
We use the first branch only for \(s\ge2\sigma\), where the logarithmic factor is bounded away from zero and comparable to \(1+\log(s/\sigma)\). The second branch is used for \(1/\sigma\le s\) and sufficiently large \(s\), as required. These are precisely Ford's variable-width estimates; no new order-statistic theorem is asserted.

Mertens's standard Euler product bounds and reciprocal-prime estimates will also be used.

## 2. Smooth-part contour estimates

For every real \(\sigma>0,z\ge2\), set
\[
 S_\sigma(z)=\sum_{P^+(a)\le z}L(a;\sigma)/a,\quad P^+(1)=1,\quad s=\log z .
\]
Three elementary geometric inequalities are useful:
\[
 L(ab;\sigma)\le\tau(a)L(b;\sigma),\qquad
 L(ab;\sigma)\le L(b;\sigma+\log a),\qquad
 L(b;\sigma+h)\le(1+h/\sigma)L(b;\sigma)\quad(h\ge0).
 \tag{6}
\]
The first uses the surjection from pairs of divisors of \(a,b\) to divisors of \(ab\), and the union of translates. For the second, all possible translating amounts \(\log d,\ d\mid a\), lie in \([0,\log a]\); their union is contained in the intervals for \(b\) with width \(\sigma+\log a\), translated by the same constant \(\log a\). The third follows because each connected component of the original union is an interval of length at least \(\sigma\), and increasing the width by \(h\) adds at most \(h\) per component (possibly merging components); endpoints do not affect lengths. These inequalities reproduce Ford's elementary contour bounds.

We first derive from (5) the following estimates with absolute constants, for \(s\) sufficiently large:
\[
 \begin{split}
 S_\sigma(z)&\ll \frac{s^{2-G(b_s)}\log(2/\sigma)}
 {(\log s)\max(1,(B-b_s)\sqrt{\log s})},
 \quad 0<\sigma\le\log2,\quad \sigma s\ge1; \tag{7}\\
 S_\sigma(z)&\ll
 \frac{\sigma^\delta s^{2-\delta}}
 {(1+\log(s/\sigma))^{3/2}},
 \quad \sigma\ge1,\quad s\ge\sigma. \tag{8}
 \end{split}
\]
For (7), the primes at most \(e^\sigma\) exclude at most the single prime 2 from the squarefree product in (4). Remove this possible prime from any squarefree \(a\) and pay at most a constant by (6). Next remove the powerful part of an arbitrary smooth \(a\): uniquely its full powers of exponent at least two form \(u\), and the remaining squarefree factor is \(v\). The cost in (6) is \(\tau(u)\), and enlarging the sum gives the finite absolute factor \(\sum_{u\ {\rm powerful}}\tau(u)/u=\prod_p(1+\sum_{j\ge2}(j+1)/p^j)\). Then the squarefree estimate (5) proves (7).

For (8), assume first \(s\ge2\sigma\). After removing the powerful part at the same constant cost, split the remaining squarefree integer into a factor \(a\) supported on \(p\le e^\sigma\) and a factor \(b\) supported on \(e^\sigma<p\le z\). Unlike the narrow case, we do not pay \(\tau(a)\) for the small-prime factor. Instead (6) gives \(L(ab;\sigma)\le(1+\log a/\sigma)L(b;\sigma)\). The small-prime sum satisfies
\[
 \sum_{P^+(a)\le e^\sigma}\frac{1+\log a/\sigma}{a}\ll\sigma
 \qquad(\sigma\ge1).
\]
Indeed the reciprocal Euler product is \(O(\sigma)\), and its log-weighted sum is that product times \(\sum_{p\le e^\sigma}\log p/(p-1)\ll\sigma\), so is \(O(\sigma^2)\). Enlarging the sum to all such \(a\) thus costs only \(O(\sigma)\). Multiplying the first branch of (5) gives (8). If \(\sigma\le s<2\sigma\), the elementary inequality \(L(a;\sigma)\le\sigma+\log a\) and the same Euler estimates give \(S_\sigma(z)\ll\sigma s+s^2\ll\sigma s\), which is the order on the right of (8) in this bounded ratio range. This also handles any necessary bounded \(s\) and \(\sigma\ge1\) there.

Here are bounds valid without any relation between \(s\) and \(\sigma\):
\[
 S_\sigma(z)\ll\sigma s^2,\qquad
 \sum_{P^+(a)\le z}\frac{L(a;\sigma)\log a}{a}\ll S_\sigma(z)s,
 \tag{9}
\]
the first because \(L(a;\sigma)\le\sigma\tau(a)\), the second by expanding \(\log a\) over its dividing prime powers, applying the first of (6) to \(a=p^j b\), and summing \(\sum_{p\le z}\log p\sum_{j\ge1}(j+1)p^{-j}\ll s\). A further tail estimate, essential in the wide-band case, is
\[
 \sum_{\substack{a>H^{1/8}\\P^+(a)\le z}}
       \frac{L(a;\sigma)}a
   \ll (\sigma s+s^2)\exp(-\lambda/(32s)).
 \tag{10}
\]
For a proof let \(\alpha=1/(4s)\). For \(a>H^{1/8}\) we have \(a^{-\alpha}<\exp(-\lambda/(32s))\). As \(L(a;\sigma)\le\sigma+\log a\), it suffices to bound
\[
 \sum_{P^+(a)\le z}a^{-1+\alpha}\ll s,\qquad
 \sum_{P^+(a)\le z}(\log a)a^{-1+\alpha}\ll s^2.
\]
For the former, compare the Euler product to \(\prod_{p\le z}(1-p^{-1})^{-1}\). The logarithm of their ratio is \(O(\alpha\sum_{p\le z}\log p/p)+O(1)=O(1)\): for the first powers use \(p^\alpha-1\ll\alpha\log p\) since \(\alpha\log p\le1/4\); higher powers converge uniformly, since \(1-\alpha\ge1-1/(4\log2)>1/2\). For the latter, the Euler product logarithmic derivative is at most \(C\sum_{p\le z}\log p/p\ll s\): \(p^\alpha\le e^{1/4}\) and \(1-p^{-1+\alpha}\) is uniformly bounded below for \(p\ge2\). This proves (10) and all constants are absolute.

## 3. Uniform local bound and width-sensitive grid

For the nontrivial upper estimate we may restrict to
\[
 \lambda^{-B}<\sigma\le \lambda/10000.
 \tag{11}
\]
Very narrow and very wide bands will be proved separately. The harmless transition \(\log2<\sigma<1\) can be bounded from above by the wider band of width 1, whose profile is comparable to (1) on this transition.

Set \(P=H^{1/1000}\). Suppose \(2\le z\le P\), and fix \(a\le H^{3/8}\), the prescribed complete \(z\)-smooth part of \(m\). Thus \(m=ab\) with \(P^+(a)\le z<P^-(b)\). We prove uniformly in all parameters in (11), and in all \(x\ge0\),
\[
 \#\{m\in(x,x+y]: \text{complete smooth part}=a,\
                     \tau(m;n,ne^\sigma)\ge1\}
       \ll \frac{y L(a;\sigma)}{a(\log z)^2}.
 \tag{12}
\]
A witness divisor is uniquely written \(d=sD\), \(s\mid a\), \(D\mid b\). Put \(K=b/D\), so \(D,K\) are rough through z and \(m=aDK\). The permissible \(\log D\) values form a union of intervals \((\log n-\log s,\log n+\sigma-\log s]\) over \(s\mid a\), which is a reflection and translation of the contour defining \(L(a;\sigma)\). Its total length is \(L(a;\sigma)\), with each connected component of length at least \(\sigma\); points where adjacent intervals meet but one endpoint is excluded cause at most boundary conventions and may be included for an upper bound. All \(D\) in this union satisfy \(n/a\le D\le ne^\sigma\).

Let \(h=\min(\sigma/2,1/2)\). Each connected component of length at least \(\sigma\) can be partitioned into pieces of lengths between \(h\) and \(2h\) (choose the number of pieces to be the floor of its length divided by \(h\), distributing lengths equally). Thus there are \(O(L(a;\sigma)/h)\) pieces. A log piece of length \([h,2h]\) and lower endpoint \(\log D_0\) corresponds to a positive interval of ordinary \(D\)-length comparable to \(hD_0\), with \(D_0\ge n/a\). Since \(\sigma\ge\lambda^{-B}\) and \(a\le H^{3/8}\), its length is \(\gg \min(\lambda^{-B},1)H^{5/8}\), greater than \(z^{100}\) for sufficiently large \(H\). Ford's rough sieve bounds the reciprocal sum over eligible \(D\) in each piece by \(O(h/\log z)\); endpoints can be included by adding at most \(O(1/D_0)\), negligible by the same length bound. Summing pieces, the total reciprocal sum over rough possible \(D\) is \(O(L(a;\sigma)/\log z)\). For each fixed D, K lies in \((x/(aD),(x+y)/(aD)]\), length
\[
 y/(aD)\ge H/(a e^\sigma)\ge H^{5/8-1/10000}.
\]
This exceeds \(z^{100}\) as well, independently of x. Counting rough K by the same sieve and then summing over D gives (12). Overcounting integers represented by multiple pairs only increases this upper bound. No rough-sieve fact at the original far endpoint is needed.

## 4. Increasing-prime stopping and uniform reduction

Adapt Davis's stopping framework. For each prime \(p\le P\), set \(p^{e_p}\) to be its least power at least \(H^{1/8}\). Remove from the window the multiples of all these powers, losing at most
\[
 P(yH^{-1/8}+1)=O(yH^{-1/9}),
 \tag{13}
\]
since \(y\ge H^2\). This is negligible relative to the target under (11): for the narrow branch \(\lambda^{G(b)}\le\lambda^B\) and the denominator's iterated-log factor is \(O(T^{3/2})\); the wider branch is at least a constant times the dyadic order \(\lambda^{-\delta}T^{-3/2}\). Each surviving integer has every full included prime power below \(H^{1/8}\).

Multiply all its full prime powers up through P in increasing prime order. If their whole product is at most \(H^{1/4}\), use (12) with z=P and sum, giving \(Cy S_\sigma(P)/(\log P)^2\). Otherwise stop at the first prime \(p\) for which the product exceeds \(H^{1/4}\). The stopped part has the form \(a=bp^e\), \(e\ge1\), \(P^+(b)<p\), \(H^{1/8}<b\le H^{1/4}\), and \(a<H^{3/8}\). It is the complete smooth part through p. Using (12) before enlarging the nonnegative sum, followed by the first inequality (6) and \(\sum_{e\ge1}(e+1)/p^e\ll1/p\), bounds the count of this second case by
\[
 Cy\sum_{p\le P}\frac1{p(\log p)^2}
      \sum_{\substack{b>H^{1/8}\\P^+(b)<p}}\frac{L(b;\sigma)}b .
 \tag{14}
\]
The tail's bound via the log moment in (9) gives an upper estimate
\[
 \frac{Cy}{\lambda}\sum_{p\le P}\frac{S_\sigma(p)}{p\log p}.
 \tag{15}
\]
We will use (15) for all p in the narrow case and for \(\log p\ge\sigma\) in the wide case, and use (14) together with (10) for the smaller p in the latter. This distinction is essential for full wide-band uniformity. The reduction is exact for every starting position.

## 5. Narrow and critical width

Assume \(\lambda^{-B}<\sigma\le\log2\). Write \(a_0=\log(1/\sigma)>0\). For \(S=\log P=\lambda/1000\), let \(b_s=a_0/\log s\), \(\nu_s=(B-b_s)\sqrt{\log s}\) and
\[
 Q_\sigma(s)=\frac{s^{1-G(b_s)}\log(2/\sigma)}
             {(\log s)\max(1,\nu_s)} .
 \tag{16}
\]
For all sufficiently large H, \(S\ge1/\sigma\), as \(1/\sigma<\lambda^B\), \(B<1\). At \(s=S\), the ratio between \(Q_\sigma(S)/\lambda\) and \(\mathcal F(H,\sigma)\) is bounded above and below by absolute positive constants. Indeed \(s\) differs from \(\lambda\) by a fixed factor, so \(\log s=T+O(1)\), and \(a_0\le BT\) gives \(b_s-b_\lambda=O(1/T)\). The function G and its derivative are bounded on a fixed compact interval containing all these values near both endpoints. Hence \(s^{-G(b_s)}\asymp\lambda^{-G(b_\lambda)}\); moreover \(\nu_s-\nu_\lambda=O(T^{-1/2})\), so the \(\max(1,\nu)\) factors are comparable. Thus (7) bounds the complete-small-part contribution by the right side of (3).

For (15), first treat \(\log p=s<\max(s_*,1/\sigma)\), where \(s_*\) is a fixed large absolute constant. By the first inequality of (9) and \(\sum_{p\le V}\log p/p\ll\log V\), this contributes after normalization by \(Cy\) at most
\[
 \frac{C\sigma}{\lambda}\max(s_*,1/\sigma)\ll\lambda^{-1}.
 \tag{17}
\]
This is negligible relative to (1), since \(G(b_\lambda)\le B<1\) and its logarithmic factors cost at most \(T^{3/2}\). For \(s\ge\max(s_*,1/\sigma)\), we may apply (7) with \(b_s\in[0,1]\). We show that \(Q_\sigma(s)\) grows at least as a fixed positive power of s, uniformly over this range with fixed \(\sigma\). The logarithmic slope of its power part is
\[
 \frac{d}{d\log s}\big[(1-G(b_s))\log s\big]
      =1-G(b_s)+b_s G'(b_s).
\]
For \(b_s\ge B\), this equals 1. For \(b_s\le B\), it equals \(E(b_s)-b_sE'(b_s)\), where \(E=1-G\). Putting \(v=(1+b_s)/\log2\), this is \(v-\log(v)/\log2\), positive and bounded below uniformly: its derivative in v is nonnegative on \(v\ge1/\log2\), and its initial value is \(1-\delta>0\). The remaining denominator's logarithmic derivative is \(O((\log s)^{-1/2})\) when \(s\ge s_*\). Indeed that of \(\log s\) is \(1/\log s\), and when \(\nu_s>1\) we have
\[
 \frac{d\log\nu_s}{d\log s}
 =\frac{B}{B\log s-a_0}-\frac{1}{2\log s}
 \le\frac{B}{\sqrt{\log s}},
\]
where \(B\log s-a_0>\sqrt{\log s}\). When \(\nu_s<1\) the derivative of its clipped factor is zero, and the function is continuous at the seam. Taking \(s_*\) large gives a positive absolute lower slope everywhere except finitely many seams, which do not affect integration. Thus \(Q_\sigma(s)\ll(s/S)^c Q_\sigma(S)\) for \(s\le S\) in this range, with absolute \(c>0\).

Group p into intervals \(S2^{-j-1}<\log p\le S2^{-j}\). Each has reciprocal-prime mass bounded absolutely by Mertens's theorem, and (7) bounds \(S_\sigma(p)/\log p\) by \(C Q_\sigma(s)\). The last power growth makes the sum over j a convergent geometric series. Hence (15) is \(O(yQ_\sigma(S)/\lambda)=O(y\mathcal F(H,\sigma))\), proving the narrow-band and entire critical crossover upper estimate.

## 6. Intermediate and wide widths

Assume \(1\le\sigma\le\lambda/10000\). Thus \(S=\log P=\lambda/1000\ge10\sigma\), and (8) bounds the complete-small-part contribution by
\[
 Cy\,\frac{(\sigma/S)^\delta}{(1+\log(S/\sigma))^{3/2}}
 \ll y\mathcal F(H,\sigma).
\]
The comparison is uniform as \(S/\lambda\) is fixed and \(\lambda/\sigma\ge10000\).

For the crossing primes with \(s=\log p\ge\sigma\), use (15) and (8). The resulting expression after normalization by \(Cy\) is
\[
 \frac{\sigma^\delta}{\lambda}
 \sum_{\substack{p\le P\\\log p\ge\sigma}}
       \frac{s^{1-\delta}}{p(1+\log(s/\sigma))^{3/2}} .
\]
The sum is bounded by a constant times \(S^{1-\delta}/(1+\log(S/\sigma))^{3/2}\). To see this, let \(V(s)=s^{1-\delta}/(1+\log(s/\sigma))^{3/2}\). Its slope \(d\log V/d\log s\) equals \(1-\delta-3/(2(1+\log(s/\sigma)))\), which is at least \((1-\delta)/2>0\) once \(s/\sigma\) exceeds a fixed constant. In the initial bounded ratio range \(V(s)\asymp\sigma^{1-\delta}\). Therefore \(V(s)\le C (s/S)^{c} V(S)\) for all \(\sigma\le s\le S\) with absolute \(c>0,C\), including when \(S/\sigma\) is bounded. Grouping the p by dyads in s and using Mertens as in §5 gives the claimed bound. After division by \(\lambda\) and multiplication by \(\sigma^\delta\), it is \(O(\mathcal F(H,\sigma))\).

For the crossing primes \(s=\log p<\sigma\), return to (14). Formula (10) bounds each inside sum by \(C\sigma s\exp(-\lambda/(32s))\). The resulting contribution after division by \(Cy\) is bounded by
\[
 \sum_{\log p<\sigma}\frac{\sigma}{p\log p}
                   \exp(-\lambda/(32\log p))
 \ll \sum_{j\ge0}2^j\exp\!\left(-\frac{\lambda}{32\sigma}2^j\right)
 \ll \exp(-c\lambda/\sigma).
 \tag{19}
\]
The middle inequality partitions \(s\) by \((\sigma 2^{-j-1},\sigma2^{-j}]\), using bounded reciprocal-prime mass. The final inequality follows by the fast geometric-exponential decay, uniformly as \(\lambda/\sigma\ge10000\). In particular it is bounded by \(C(\sigma/\lambda)^\delta/(1+\log(\lambda/\sigma))^{3/2}\), as required. The exponential Rankin tail is needed here because the ordinary logarithmic moment alone would lose an unbounded factor near the wide transition. Together with (13)–(15), this proves the desired upper bound for the intermediate and wide range (11).

It remains to treat the ranges not in (11). For \(0<\sigma\le\lambda^{-B}\), count all multiples of every divisor candidate. As \(n\sigma\ge H\sigma\ge2\), the number of candidates is \(O(n\sigma)\) (using \(e^\sigma-1\ll\sigma\)), and the sum of their reciprocals is \(O(\sigma)\). Each has \(y/d+O(1)\) multiples in any window. The resulting bound is \(O(y\sigma+n\sigma)=O(y\sigma)\). For \(\sigma>\lambda/10000\), the profile in (1) is bounded below by a positive absolute constant. The bound \(T(x;y,n,\sigma)\le y+1=O(y)\) suffices. Finally \(\log2<\sigma<1\) is bounded above by the width-1 count proved above, and the corresponding profiles in (1) are uniformly comparable there. This completes the full upper bound.

## 7. Matching lower bounds and open endpoints

For \(H\ge H_0\), it suffices first to consider \(\sigma\le\lambda/10000\). Here \(ne^\sigma\le y\) because \(y/n\ge H\) and \(\sigma<\lambda\); also \(ne^\sigma-n\ge n\sigma\ge2\). If \(n\le\sqrt y\), we have \(H=n\) and Ford's Theorem 1(v) gives exactly the origin-window lower bound with (1). In the wide branch the printed formula \(u^\delta(\log(2/u))^{-3/2}\) uses \(u=\sigma/\log n\) when \(ne^\sigma\le n^2\), comparable to (1); when \(\log2<\sigma<1\), or at a seam, the printed order is also comparable as already noted.

If \(n>\sqrt y\), then \(H=y/n\). Ford's complementary divisor interval has lower endpoint \(v=y/(ne^\sigma)=H e^{-\sigma}\) and upper endpoint \(H\). Its logarithmic width is the same \(\sigma\), and \(v<\sqrt y\). In the range considered, \(\log v=\lambda-\sigma\) lies between \((1-1/10000)\lambda\) and \(\lambda\), hence \(v\) is sufficiently large. If \(H-v<1\), Ford's Theorem 1(vi) gives origin-window order \(y\sigma\). This exceptional alternative implies \(1-e^{-\sigma}<1/H\), thus \(\sigma\ll1/H\), so (1) is indeed \(\sigma\). In the other alternative \(H-v\ge1\), use Theorem 1(v) on the complementary interval, obtaining \(\mathcal F(v,\sigma)\). We explain why this is comparable to \(\mathcal F(H,\sigma)\) with absolute constants.

In the narrow range \(\sigma\le\log2\), \(\log\log v=T+O(1/\lambda)\). If either scale falls in the non-linear branch, \(\log(1/\sigma)\le B T+O(1/\lambda)\), so parameter b changes by \(O(1/(\lambda T))\) and the \(\nu\) change is \(O(1/(\lambda\sqrt T))\); bounded derivatives of G and the displayed formula give comparison. If they straddle the linear seam, the non-linear profile has order \(\lambda^{-B}\) and the linear one \(\sigma\asymp\lambda^{-B}\), since the seam parameter differs by the stated small amount. If both linear, there is nothing to compare. In the wider range, the ratio \(\sigma/\log v\) differs from \(\sigma/\lambda\) by at most a fixed multiplicative constant, and the logarithmic factors are comparable. This proves the lower bound in (3) for every \(\sigma\le\lambda/10000\).

For \(\sigma>\lambda/10000\), take the smaller bandwidth \(\sigma_*=\lambda/10000\). The origin-window count can only increase with \(\sigma\), and the proved lower bound at \(\sigma_*\) is a fixed positive constant times y. This proves the desired order for the whole range, even if \(ne^\sigma>y\), because the profile (1) is between two fixed positive constants in that regime.

For strict divisor endpoints, restrict to the internal half-width band
\[
  n'=n e^{\sigma/4},\qquad \sigma'=\sigma/2,
 \quad\text{so }(n',n'e^{\sigma'}]\subset(n,ne^\sigma).
\]
For \(\sigma\le\lambda/10000\), the new window scale \(H'=\min(n',y/n')\) is at least \(H e^{-\sigma/4}\) and at most \(H e^{\sigma/4}\); the internal band has width in ordinary divisor coordinates at least \(n\sigma/2\ge1\). One must not automatically apply (3) with its assumption \(\sigma'H'\ge2\): that assumption can be lost by halving. Only the proved *origin-window lower argument* above is needed, and it requires the ordinary divisor-band width to be at least 1, \(n'\) and \(y/n'\) large, and the band upper endpoint at most y. All those conditions just checked hold, including \(y/n'\ge H^{1-1/40000}\) and \(n'e^{\sigma'}=ne^{3\sigma/4}\le nH^{3/40000}\le y\). The lower argument itself had no further use of (2); in the complementary narrow-boundary case Ford (vi) explicitly gives the linear order. If the new \(\sigma'\) is below the ultra-narrow threshold, the linear profile applies. The two profiles \(\mathcal F(H',\sigma')\asymp\mathcal F(H,\sigma)\) uniformly: in the narrow non-linear range, halving \(\sigma\) changes b by \(O(1/T)\), \(\nu\) by \(O(T^{-1/2})\), and the factor \(\log(2/\sigma)\) by a bounded ratio, while the scale perturbation is \(O(1/\lambda)\) in \(T\). At either seam, the adjacent formulas agree in order on a factor-two neighborhood as their definitions show. The wide branch comparison follows from the constant factors in \(\sigma'/\log H'\) relative to \(\sigma/\log H\), and from the lower bound on \(\log H'\). For the very wide range \(\sigma>\lambda/10000\), use an internal narrow-enough fixed-fraction-log subband, for instance \(n'=n e^{\lambda/40000}\), \(\sigma'=\lambda/40000\), entirely inside the original band. Its origin lower estimate is again of order y.

Finally deleting the upper endpoint of the original window, when y is integral, costs at most one integer in the origin count. In the linear narrow regime \(y\sigma\ge2y/H\ge2H\to\infty\); in the other regimes the displayed orders also diverge. Thus the one endpoint is negligible uniformly. The strict upper bound follows by inclusion in the half-open version already proved. This finishes the theorem.

## 8. Scope

All initial-interval estimates and the Ford contour theorem are explicit credited analytical inputs. The arbitrary-translate dyadic result was already obtained by Davis and Henriksson; the increasing-prime stopping method used here is taken from Davis. The novelty claim is confined to the full moving-width order uniform over arbitrary starts, where both the width-sensitive local-grid estimate and the width-dependent small-cutoff seam are required. This is not an exact leading constant for any width, an inversion near the period density, nor an estimate in the endpoint-sensitive regime \(\sigma H<2\). The latter is deliberately excluded. No Lean or external peer-review claim is made.

## 9. Further primary-source comparison and final audit

The December 16 mrigankswork draft at its immutable 5ddf2dbba79f7f81e57897d93299914386a5149d revision was directly retrieved as its actual 88-page PDF, https://github.com/mrigankswork/erdos-450-divisor-windows/blob/5ddf2dbba79f7f81e57897d93299914386a5149d/paper/erdos-450.pdf. Its supporting §5.1 (PDF p.65, internal T54) gives a genuinely broader divisor-family uniform relative-count theorem in sufficiently long windows: for nonempty divisor families in [1,z], with u=log y/log z at least a sufficiently large absolute constant, the count is the exact period density times y times (1+O(e^{-cu})), with further shrinking-error results. This long-window theorem is explicitly credited. It does not establish the all-length width profile (3) when y/n tends to infinity slowly, or when y is below n squared; these are within the present result. In particular ours is not presented as the first uniform arbitrary-divisor-family estimate or a near-density threshold theorem.

Ford's actual 2008 source was independently read at printed p.371 Theorem 1(v)–(vi), p.381 Lemma 2.3, p.385 definition (3.7), and p.386 Lemma 3.7; the Director separately reopened the exact statements. All contour and origin estimates are used only in their stated ranges. Direct current topic-only and author/alternate-title queries on general narrow, shrinking, and wide divisor bands and arbitrary translated windows yielded Ford's initial-/relative-endpoint theorem, Davis/Henriksson's fixed dyadic results, and the distinctly long-window general-family theorem above; no exact all-width result was found. At 10:41 UTC the live WRS catalog (14,045 records) and AIRR catalog (5,372 records), both HTTP 200, were screened for word-bounded Ford/Davis/Henriksson and divisor-window/band/arbitrary-translate/short-interval/density aliases in both word orders (WRS titles; AIRR titles and abstracts), with no matching record. These are negative scoped search results only.

The complete 27,361-byte mathematical proof was independently reconstructed and passed by the research Director, the combinatorics reviewer, and the discovery reviewer. All three checked the exact rough-sieve ranges, contour small-prime splitting, width-sensitive grids, the full stopping bound, narrow critical derivative and wide Rankin tail, and the complementary/strict-endpoint lower argument. The latter correctly invokes only the Ford lower-bound inputs after the inner half-band restriction, not the original stronger condition sigma H>=2 on the modified variables. Frozen mathematics after these three independent HARD reviews. No Lean verification or external referee approval is claimed.
