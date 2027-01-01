# The sharp second-order normal law for the Chalk–Moser coprime-rectangle function

Blake Stone — January 1, 2027

## Abstract

Let \(f(x)\) be the least positive side length such that every square of integer pairs starting at \((x,y)\), \(y\ge x\), contains a relatively prime pair. Erdős introduced this question in 1958, following Chalk and Moser, and obtained worst-case bounds while printing a density-one assertion with an erroneous normalization limit. Our companion paper established the actual normal order \(\log\log x\). We sharpen it to the exact second-order term
\[
 f(x)=\log\log x-(\sqrt2+o(1))
 \sqrt{\log\log x\,\log\log\log x}
 \quad\text{in natural density}.
\]
The proof is unconditional. It derives a uniform prime-occupancy comparison for one or two growing-block shifts with superpolynomial precision in \(\log\log x\), using only finite CRT and truncated inclusion–exclusion. A moderate-deviation tilt locates the minimum prime-factor count, and negative association of two mutually exclusive prime occupancies allows the minimum to be witnessed by a row having no small prime factor. No independence of the actual integer shifts is assumed.

## 1. Statement and deterministic bracket

Write
\[
 f(x)=\min\{k\ge1:\ \forall y\ge x,\ y\in\mathbb Z,\
 \exists i,j\in\{0,\ldots,k-1\},\
 \gcd(x+i,y+j)=1\}.
\tag{1}
\]
The historical source is P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin **1** (1958), 5–8, [DOI](https://doi.org/10.4153/CMB-1958-002-9), actual [printed p.5](https://www.renyi.hu/~p_erdos/1958-06.pdf). Its density statement, as printed, has limit zero for \(f(x)/\log\log x\). The possibility of a typographical error is left open. The companion [1] proves the true limit one in density and an \(O(\sqrt{L\log L})\) concentration window. Here we identify the direction and exact constant within that window. The worst-case sharp bound over all \(x\), separately raised in 1958, is not claimed.

**Theorem 1.** Let \(x\) be uniform among the integers in \((X,2X]\), \(L=\log\log X\), and \(D=\sqrt{L\log L}\). For each fixed \(0<\varepsilon<1\), there is \(c_\varepsilon>0\) such that
\[
 \Pr\left(\left|\frac{L-f(x)}D-\sqrt2\right|>\varepsilon\right)
 = O_\varepsilon(L^{-c_\varepsilon}).
\tag{2}
\]
In particular, for all fixed \(\varepsilon>0\), the integers \(x\ge 16\) for which
\[
 \left|\frac{\log\log x-f(x)}
 {\sqrt{\log\log x\,\log\log\log x}}-\sqrt2\right|>\varepsilon
\tag{3}
\]
have natural density zero.

The proof uses two deterministic observations from [1], which we recall in full. Let \(\omega(n)\) be the number of distinct prime divisors of \(n\), and \(\omega_{>k}(n)\) the number exceeding \(k\).

* If every one of \(x,\ldots,x+k-1\) has at least \(k\) distinct prime divisors exceeding \(k\), then \(f(x)>k\). Indeed such a prime divides at most one of the \(k\) row values. Select \(k\) distinct primes \(p_{ij}>k\) dividing row \(x+i\), one for each column \(j\). All \(k^2\) primes are different. CRT gives an arbitrarily large \(y\) satisfying \(y+j\equiv0\pmod{p_{ij}}\) simultaneously, so the entire square has gcd greater than one at every entry.
* If some row \(z=x+i\), \(0\le i<k\), has no prime divisor at most \(k\) and \(\omega(z)<k\), then \(f(x)\le k\). Each prime divisor of \(z\) can divide at most one of the \(k\) consecutive column values, so fewer than \(k\) primes cannot cover the row.

The first is of the same CRT type used by Erdős for the historical worst-case lower bound; the second is a single-row obstruction. Our task is to locate both deterministic thresholds to accuracy \(o(D)\) in probability.

## 2. An elementary superpolynomial occupancy comparison

We first prove a uniform replacement statement strong enough for the rare-event probabilities needed here, rather than using a joint Erdős–Kac theorem. Let
\[
 Y=X^{1/L^4},\qquad N=\lceil L^2\rceil,\qquad
 \mathcal P=\{p:k<p\le Y\},\qquad
 P_k=\prod_{p\le k}p,
\tag{4}
\]
where \(k\) is any integer with \(k\sim L\). The estimates below are uniform for \(L/2\le k\le2L\). Write
\[
 \mu=\sum_{p\in\mathcal P}\frac1p=L+O(\log L).
\tag{5}
\]
In fact Mertens's estimate gives \(\log\log Y=L-4\log L\), and the omitted sum over \(p\le k\) is \(O(\log\log L+1)\).

Consider \(r=1\) or \(r=2\) distinct shifts \(i_1,\ldots,i_r\) in \(\{0,\ldots,k-1\}\). For each \(p\in\mathcal P\), define the label \(H_p\in\{0,1,\ldots,r\}\) to be \(a\) if \(p\mid x+i_a\), and zero otherwise. The label is well-defined: \(p>k\), and the shifts are pairwise distinct with differences smaller than \(k\). Let \(U\) be uniform modulo \(P_k\), independently of a family \(H_p^\ast\) with independent coordinates and
\[
 \Pr(H_p^\ast=a)=1/p\quad(1\le a\le r),\qquad
 \Pr(H_p^\ast=0)=1-r/p.
\tag{6}
\]
Let \(E\subseteq\mathbb Z/P_k\mathbb Z\) be any set of residues (which may depend on all shifts and on \(k\)), and let \(\mathcal H\) be any event on the finite label array over \(\mathcal P\).

**Lemma 2.** For all fixed \(A>0\), uniformly over these choices,
\[
 \big|\Pr(x\bmod P_k\in E,\ H\in\mathcal H)
       -\Pr(U\in E,\ H^\ast\in\mathcal H)\big|
 = O_A(L^{-A}).
\tag{7}
\]
Indeed the proof gives a bound \(O(\exp(-cL^2\log L)+X^{-1+o(1)})\), with an absolute \(c>0\).

*Proof.* For disjoint subsets \(S,T\) of \(\mathcal P\), and a prescribed nonzero label \(\ell_p\) for each \(p\in S\), consider the conjunction of \(x\bmod P_k\in E\), \(H_p=\ell_p\) on \(S\), and \(H_q\ne0\) on \(T\). For every \(q\in T\), expand the last condition into its \(r\) disjoint nonzero labels. Each resulting specified array on \(S\cup T\) is one progression modulo \(\prod_{p\in S\cup T}p\). By CRT, combining it with the residue set \(E\) gives \(|E|\) distinct progressions modulo \(P_k\prod_{p\in S\cup T}p\). Counts of each progression in an interval of \(M=\#((X,2X]\cap\mathbb Z)\) consecutive integers differ from \(M\) divided by the modulus by at most one. Thus the probability of the conjunction differs from its independent-model probability by at most
\[
 P_k r^{|T|}/M.
\tag{8}
\]
The exact model probability is
\[
 \frac{|E|}{P_k}\prod_{p\in S}p^{-1}
 \prod_{q\in T}(r/q).
\tag{9}
\]
Here (8) is valid even when the combined modulus exceeds the interval length.

We compare atom probabilities, summing the errors only over arrays having at most \(N\) nonzero labels. Fix the support \(S\), \(|S|\le N\), and prescribed labels on it. The event that these are the complete nonzero labels is the conjunction with zero labels at all \(q\notin S\). Apply inclusion–exclusion over the conditions \(H_q\ne0\), \(q\notin S\), taking both Bonferroni truncations at consecutive orders \(N\) and \(N+1\). Their difference in the independent model is at most
\[
 \left(\prod_{p\in S}p^{-1}\right)
 \sum_{\substack{T\subseteq\mathcal P\setminus S\\|T|=N+1}}
                  \prod_{q\in T}\frac rq
 \ \le\
 \left(\prod_{p\in S}p^{-1}\right)
 \frac{(r\mu)^{N+1}}{(N+1)!}.
\tag{10}
\]
This uses \(|E|/P_k\le1\). Each true atom probability is between its true two truncated sums. Each model atom probability lies between the corresponding model sums. Therefore their absolute difference is bounded by (10) plus the discrepancy bounds (8) summed over the truncated terms. Summing (10) over all \(|S|\le N\) and all \(r^{|S|}\) labelings gives at most
\[
 e^{r\mu}\frac{(r\mu)^{N+1}}{(N+1)!}
 = \exp(-\Omega(L^2\log L)).
\tag{11}
\]
For the total discrepancy term it suffices to bound the number of support assignments and truncation terms crudely. There are at most \(Y\) primes; with the labels, the total number is at most \((1+rY)^{2N+3}\) times an absolute constant (sum over the assignments on \(S\) and \(T\), excluding overlaps only decreases this bound). The total discrepancy is then
\[
 O\big(P_k(1+rY)^{2N+3}/M\big)=X^{-1+o(1)}.
\tag{12}
\]
Indeed \(\log P_k=O(k)=O(L)\) by the Chebyshev prime bound, while \((2N+3)\log(1+rY)=O(\log X/L^2)\).

To account for the remaining atoms, let \(J=\sum_{p\in\mathcal P}1_{\{H_p\ne0\}}\). The probability \(J>N\) is at most \(\mathbf E\binom{J}{N+1}\), whose expectation is compared term by term to the independent model by (8), now with \(E\) the whole residue set, \(S=\varnothing\). The model expectation is at most \((r\mu)^{N+1}/(N+1)!\); the total rounding error is bounded by (12). The model itself has the same factorial moment bound. Thus both excluded masses are at most (11) plus (12). Summing over any requested collection of the retained atoms and adding the excluded masses proves (7). \(\square\)

The condition \(r\le2\) is only needed by the application; the argument also works with any fixed \(r\) at distinct shifts inside a block of length \(k\). It is important not to assume independence of the entire growing block from this statement. One- and two-shift estimates suffice for the proof.

## 3. Moderate deviations and the ignored primes

For one shift put \(Z^\ast=\sum_{p\in\mathcal P}1_{\{H_p^\ast=1\}}\). It is a sum of independent Bernoulli variables of means \(1/p\), with variance \(\mu-\sum_{p\in\mathcal P}p^{-2}=L+O(\log L)\). For any fixed \(a>0\),
\[
 p_a:=\Pr(Z^\ast\le\lfloor L-aD\rfloor)
      =L^{-a^2/2+o(1)},
\tag{13}
\]
uniformly for \(L/2\le k\le2L\).

Here is a direct proof, including the lower bound. Define the logarithmic moment generating function
\[
 K(t)=\sum_{p\in\mathcal P}\log(1+p^{-1}(e^t-1)).
\]
For \(|t|\le1/2\), differentiation gives \(K'(0)=\mu\), \(K''(0)=\mu-\sum p^{-2}\), and \(|K'''(t)|\le C\mu\): the individual terms are Bernoulli logarithmic mgfs, with third derivative \(u(1-u)(1-2u)\), where \(u=e^t/(p-1+e^t)\le C/p\). Consequently
\[
 K(t)=\mu t+\tfrac12(L+O(\log L))t^2+O(L|t|^3),\qquad
 K'(t)=\mu+(L+O(\log L))t+O(Lt^2).
\tag{14}
\]
Take \(t=-a\sqrt{\log L/L}\) in the exponential Markov inequality for the lower-tail event. For \(b=\lfloor L-aD\rfloor\), it gives \(p_a\le \exp(K(t)-tb)\). Formula (14) yields \(\log p_a\le-\frac12a^2\log L+o(\log L)\).

For the lower bound take instead \(t=-a\sqrt{\log L/L}-4/\sqrt L\). Under the tilted probability measure \(d\Pr_t=e^{tZ^\ast-K(t)}d\Pr\), the mean is
\[
 K'(t)= L-aD-4\sqrt L+O(\log L),
\]
and the variance is \(K''(t)\le 2L\) for all large \(X\). By Chebyshev, the tilted interval
\[
 |Z^\ast-K'(t)|\le 3\sqrt L
\]
has probability at least \(7/9\), and for large \(X\) is contained in \([b-8\sqrt L,b]\). In this interval the change-of-measure factor \(e^{K(t)-tZ^\ast}\) is bounded below by \(\exp(K(t)-tb-O(|t|\sqrt L))\). By (14) its logarithm equals \(-\frac12a^2\log L+o(\log L)\). Multiplication by the fixed tilted probability gives the reverse inequality in (13).

Next we show that primes larger than \(Y\) have negligible contribution simultaneously across the block. Let
\[
 V_i=\#\{p>Y:p\mid x+i\}.
\]
For each fixed \(\delta>0\) and every \(A>0\),
\[
 \Pr(\max_{0\le i<k}V_i\ge\delta D)=O_{\delta,A}(L^{-A}).
\tag{15}
\]
To see this, let \(s=\lceil\delta D\rceil\). For each \(i<k\), all its divisors are at most \(3X\) when \(X\) is large. For any set of \(s\) distinct primes \(p>Y\) with product \(d\le3X\), the single divisibility event \(d\mid x+i\) has probability at most \(C/d\), by the elementary progression count \(M/d+1\) and \(d\le3X\). A product exceeding \(3X\) cannot divide \(x+i\). Therefore
\[
 \mathbf E\binom{V_i}s
 \le C\frac1{s!}\left(\sum_{Y<p\le3X}\frac1p\right)^s
 \le C\left(\frac{C'\log L}{s}\right)^s,
\tag{16}
\]
using Mertens and \(s!\ge(s/e)^s\). The last expression is smaller than any fixed inverse power of \(L\). Multiply by \(k=O(L)\) and apply Markov to prove (15). The constant factor in the divisibility bound is independent of \(s\); no uniform additive CRT rounding error has been summed over these much larger primes. Formula (15) in particular controls their contribution on the exceptional moderate-deviation rows, without making any conditional independence assertion.

## 4. Two-shift negative association

For two distinct shifts in the independent model, let \(A_p=1_{\{H_p^\ast=1\}}\), \(B_p=1_{\{H_p^\ast=2\}}\). These are mutually exclusive for each \(p\) and independent as pairs across different primes.

**Lemma 3.** For any integer \(b\), with \(p_b=\Pr(\sum A_p\le b)=\Pr(\sum B_p\le b)\),
\[
 \Pr\left(\sum A_p\le b,\sum B_p\le b\right)\le p_b^2.
\tag{17}
\]

*Proof.* Conditional on the full \(A\) array, the \(B_p\) are independent; a coordinate \(B_p\) is zero when \(A_p=1\), and otherwise has Bernoulli probability \(1/(p-1)\). Hence
\[
 g(A):=\Pr\left(\sum B_p\le b\mid A\right)
\]
is nondecreasing in every \(A_p\): use independent uniforms for the conditional \(B_p\) and set any switched coordinate to zero. The indicator of \(\sum A_p\le b\) is nonincreasing. For independent Bernoulli coordinates, the expectation of a product of a nondecreasing and a nonincreasing function is at most the product of their expectations. For completeness the claim follows by induction on coordinates: condition on the last coordinate, apply the induction hypothesis to the conditional functions, then note their conditional expectations are respectively increasing and decreasing as functions of the last coordinate; for a Bernoulli of mean \(u\) their covariance is \(u(1-u)(f(1)-f(0))(g(1)-g(0))\le0\). Applying this to \(g\) and the indicator proves (17). \(\square\)

This is a model calculation. By Lemma 2 it can be transferred with absolute errors \(O_A(L^{-A})\), even when small-prime roughness conditions on the same one or two shifts are also imposed.

## 5. Rough-row pair average

Let
\[
 q_k=\prod_{p\le k}(1-1/p)\asymp 1/\log k.
\tag{18}
\]
For a uniform residue modulo \(P_k\), a single shift is \(k\)-rough with probability \(q_k\), meaning it is coprime to \(P_k\). Two distinct shifts with difference \(1\le d<k\) are both rough with probability \(q_k^2 S_k(d)\). Here
\[
 S_k(d)=\prod_{p\le k}\frac{1-\nu_p(d)/p}{(1-1/p)^2},
 \qquad \nu_p(d)=1\text{ if }p\mid d,\quad 2\text{ otherwise}.
\tag{19}
\]
The companion [1] proves the weighted pair average
\[
 \sum_{d=1}^{k-1}(k-d)S_k(d)
 =\tfrac12 k^2+O(k\log k).
\tag{20}
\]
We recall the calculation for clarity. For odd \(d\) the product vanishes, and for even \(d\)
\[
 S_k(d)=2C_k\prod_{p\mid d,\ p>2}(1+(p-2)^{-1}),
 \quad C_k=\prod_{3\le p\le k}(1-(p-1)^{-2}).
\]
Set \(g(r)=\prod_{p\mid r}(p-2)^{-1}\) for odd squarefree \(r\), and zero otherwise, with \(g(1)=1\). Expanding the positive products gives the left side of (20) as
\[
 2C_k\sum_{r<k/2}g(r)\sum_{j\ge1}(k-2rj)_+
 =2C_k\sum_{r<k/2}g(r)\left(\frac{k^2}{4r}+O(k)\right).
\]
The monotone integral comparison gives the displayed inner estimate. Moreover \(\sum_{r\le u}g(r)\ll\log(3u)\) by expanding the Euler product and comparing it to Mertens, whose local ratio \(1+1/(p(p-2))\) is absolutely convergent. Dyadic summation gives \(\sum_{r>u}g(r)/r\ll\log(3u)/u\), and
\[
 \sum_{r\ge1}g(r)/r
 =\prod_{p>2}(1+1/(p(p-2)))=C_\infty^{-1},
 \qquad C_k/C_\infty=1+O(k^{-1}).
\]
These yield (20). Nothing about primes occurring together in pairs of integers is used: (19) concerns only finite CRT residue probabilities.

## 6. Sharp second-order bracket

Fix \(0<\eta<1\), independently of \(X\), and let
\[
 k_-=\lfloor L-(\sqrt2+\eta)D\rfloor,\qquad
 k_+=\lceil L-(\sqrt2-\eta)D\rceil .
\tag{21}
\]
Both are positive and asymptotic to \(L\).

For \(k=k_-\), define \(Z_i=\#\{k<p\le Y:p\mid x+i\}\). By (7) for one shift and (13) with \(a=\sqrt2+\eta\), uniformly in \(0\le i<k\),
\[
 \Pr(Z_i<k)\ll L^{-(\sqrt2+\eta)^2/2+o(1)}.
\]
(Using \(\le k\) only weakens the upper bound.) The \(O_A(L^{-A})\) error is negligible by choosing \(A\) large. A union bound gives
\[
 \Pr(\exists i<k: Z_i<k)
 \ll L^{1-(\sqrt2+\eta)^2/2+o(1)}=o(1).
\tag{22}
\]
Outside this event, all rows have at least \(k\) prime divisors exceeding \(k\). The first deterministic observation gives \(f(x)>k_-\).

For \(k=k_+\), put \(a=\sqrt2-\eta/2\), \(b=\lfloor L-aD\rfloor\), and \(p=p_a\) from (13) for this \(k\). Count rows that are rough and have a low truncated prime-factor count:
\[
 R=\sum_{i=0}^{k-1}
 1_{\{\gcd(x+i,P_k)=1,\ Z_i\le b\}}.
\tag{23}
\]
In the independent model of Lemma 2, the small-prime residue and large-prime labels are independent. Uniformly for every \(A>0\), (7) with \(r=1\) gives
\[
 \mathbf E R=kq_kp+O_A(k L^{-A})=:\Lambda+O_A(kL^{-A}).
\]
By (13), \(q_k\asymp1/\log L\), and \(a<\sqrt2\), we have
\[
 \Lambda=L^{1-a^2/2+o(1)}\longrightarrow\infty.
\tag{24}
\]
Use Lemma 2 with \(r=2\), (17), and (19) to bound the probability that both rows are counted:
\[
 \Pr(i,j\text{ counted})\le q_k^2S_k(|i-j|)\,p^2+O_A(L^{-A}).
\]
Summing and using (20),
\[
 \mathbf E R^2\le \mathbf E R+
      2q_k^2p^2\left(\tfrac12k^2+O(k\log k)\right)
      +O_A(k^2L^{-A}).
\]
After subtracting \((\mathbf E R)^2\), and taking a sufficiently large fixed \(A\), this gives
\[
 \Pr(R=0)
 \le\frac{\operatorname{Var}(R)}{(\mathbf E R)^2}
 \ll \Lambda^{-1}+\frac{\log k}{k}+L^{-2}
 =L^{-(1-a^2/2)+o(1)}.
\tag{25}
\]
In particular a rough row satisfying \(Z_i\le b\) exists with probability tending to one.

Apply (15) with \(\delta=\eta/4\). Outside its exceptional event, every row has fewer than \(\delta D+1\) prime factors above \(Y\). Any row counted by \(R\) has none at most \(k\), so
\[
 \omega(x+i)=Z_i+V_i
 \le L-aD+\tfrac{\eta}{4}D+1
 < L-(\sqrt2-\eta)D\le k
\]
for all sufficiently large \(X\); the strict margin is \(\eta D/4-1>0\). The second deterministic observation now implies \(f(x)\le k_+\).

Thus, except with probability bounded by (22), (25), and (15),
\[
 k_-<f(x)\le k_+ .
\tag{26}
\]
Given \(\varepsilon\) in (2), take \(\eta=\varepsilon/2\) to absorb integer rounding. Both \((\sqrt2+\eta)^2/2-1\) and \(1-(\sqrt2-\eta/2)^2/2\) are strictly positive; half their minimum, further capped by \(1/2\), is one admissible \(c_\varepsilon\). This proves (2).

Finally \(\log\log x=L+O(1/\log X)\) on \((X,2X]\), so changing \(L,D\) to the corresponding functions of \(x\) changes (2) negligibly. Use descending dyadic intervals to pass to natural density, absorbing the bounded intervals below any fixed threshold and letting the common exceptional proportion tend to zero. This proves (3) and completes Theorem 1.

## 7. A general short-block consequence

The same proof, without the deterministic gcd bracket, yields a useful extreme-value fact. Uniformly for any integer \(k\sim L\), define
\[
 M_X=\min_{0\le i<k}\omega(x+i),\qquad
 M_X^{\rm rough}
 =\min_{\substack{0\le i<k\\(x+i,P_k)=1}}\omega(x+i),
\]
with the second minimum \(+\infty\) if the set is empty. Then jointly
\[
 \frac{L-M_X}{D}\ \longrightarrow\sqrt2,\qquad
 \frac{L-M_X^{\rm rough}}D\ \longrightarrow\sqrt2
\tag{27}
\]
in probability. Indeed the uniform lower-tail union bound (13),(7) gives \(Z_i\ge L-(\sqrt2+\eta)D+O(1)\) simultaneously for all rows, hence also the lower bound on both minima. The rough-row count (23)–(25), which only requires \(k\sim L\), and ignored-prime estimate (15) give a matching upper bound for \(M_X^{\rm rough}\); \(M_X\le M_X^{\rm rough}\). This proves (27). It is the mechanism underlying the square-function second order; it does not assert a finer extreme-value or Gumbel distribution. The small-prime roughness requirement can have a finer-scale effect, which is not quantified here.

## References and scope

[1] Blake Stone, *The exact normal order of the Chalk–Moser coprime-rectangle function*, companion manuscript, January 1, 2027. [Immutable companion text](https://github.com/blakestone-x/math/blob/1a2d83afd979a2fa6e1d37e4fafeaf7ea01f6809/Number-Theory/ErdosChalkMoser-CoprimeRectangle-ExactNormalOrder-Correction1958-20270101/paper.md). We explicitly credit its deterministic bracket and weighted rough-pair computation.

[2] P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin **1** (1958), 5–8. [DOI](https://doi.org/10.4153/CMB-1958-002-9), [author archive](https://www.renyi.hu/~p_erdos/1958-06.pdf), and [publisher rendered primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf#page=1). Printed p.5 identifies the literal question, density statement, and worst-case bounds; subsequent pages discuss the CRT construction and matched-offset distinction.

[3] Classical Mertens prime harmonic/product estimates, Chebyshev prime bound, Chinese remainder theorem, Bonferroni inequalities, exponential tilting and elementary independent-variable correlation inequalities are used. They are credited as standard inputs, not claimed as new results.

The exact Chalk–Moser historical question and correction were checked in [1], including the publisher's rendered text. Fresh direct queries for the author names, exact historical title, coprime squares/rectangles and sharp normal-order terms retrieved the original primary paper and unrelated divisor/coprime-window results, not a matching second-order law. Four broad own-repository searches (Chalk Moser, coprime rectangle, coprime grid, coprime square normal order) returned no relevant antecedent. The companion's raw WRS 14,045-entry and AIRR 5,181-entry screen found only a distinct noncoprime window problem for a fixed squarefree modulus. No claim of a first CRT or moderate-deviation method is made. The present scope is the sharp second-order value for (1) and the paired ordinary/rough short-block extreme (27). Independent mathematical cold reviews by the root and two peer lanes completed without finding a gap. Fresh raw WRS (14,045) and AIRR (5,212) searches, native LeftToSolve semantic queries and broad own-repository checks by the prior lane found no matching second-order theorem. The fixed-modulus noncoprime-window result WRS-P002676 is distinct.
