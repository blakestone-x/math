# The exact normal order of the Chalk–Moser coprime-rectangle function

Blake Stone — January 1, 2027

## Abstract

In 1958 Erdős studied the least side length \(f(x)\) such that every square of integer pairs starting at \((x,y)\), \(y\ge x\), contains a relatively prime pair. His note gives worst-case bounds and prints a density-one assertion \(f(x)/\log\log x\to0\) without proof. We prove instead the exact normal order \(f(x)\sim\log\log x\), with an explicit concentration window of size \(O(\sqrt{\log\log x\,\log\log\log x})\) outside a set of density zero. The proof couples a uniform moderate-deviation estimate for prime-factor counts over logarithmically growing blocks with a sharp elementary second-moment computation for rough numbers in a random short block. A direct CRT construction makes the lower bound uniform against arbitrary starting points \(y\); a single rough row supplies the upper bound. The result is unconditional. It corrects the printed density statement as it stands; we cannot determine whether the original occurrence of zero was a typographical error.

## 1. Literal historical question and theorem

Let \(x\ge1\) be an integer. Define
\[
 f(x)=\min\{k\ge1:\ \forall y\in\mathbb Z,\ y\ge x,\
 \exists\,i,j\in\{0,\dots,k-1\},\ \gcd(x+i,y+j)=1\}.
\tag{1}
\]
This is the function studied by P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin 1 (1958), 5–8, DOI [10.4153/CMB-1958-002-9](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/on-an-elementary-problem-in-number-theory/AE51B28BC5E3C79E58C6C3ED7122395C). The actual [primary PDF, printed p.5](https://www.renyi.hu/~p_erdos/1958-06.pdf) (received October 26, 1957) identifies the two independent offsets \(0\le u,v<f(x)\), and credits the question to Chalk and L. Moser. The universal interpretation in \(y\) is also explicit in the lower-bound construction on printed pp.5–6, and in the subsequent separate diagonal-offset discussion on p.7. This is not the problem of finding a common offset \(i=j\), nor a question about two independently randomly chosen starting points. The minimum in (1) is finite: choose a prime \(p\ge x\) and take a sufficiently large \(k\ge2\) containing \(p\) among the first-coordinate row values; among two consecutive \(y+j\) at least one is not divisible by \(p\).

The original paper proves
\[
 f(x)>(1-o(1))\sqrt{\log x/\log\log x}\quad\text{along arbitrarily large }x,
 \qquad f(x)\ll\log x/\log\log x\quad\text{for every sufficiently large }x,
\]
with improved upper constants discussed on p.7. On printed p.5 it states, without giving the proof, that \(f(x)\to\infty\) and \(f(x)/\log\log x\to0\) after discarding a density-zero set. We have inspected the rendered page, not merely OCR: the second limit is printed as zero. We do not ascribe a different intention to Erdős. Here is the exact normal order, which shows that the printed second limit is false. The worst-case sharp-order question remains open in this paper.

**Theorem 1.** There exist absolute constants \(D,C>0\) such that, for sufficiently large real \(X\), putting \(L=\log\log X\), the number of integers \(x\in(X,2X]\) for which
\[
 \big|f(x)-L\big|>D\sqrt{L\log L}
\tag{2}
\]
is at most \(C X\log L/L\). In particular, for every \(\varepsilon>0\),
\[
\lim_{X\to\infty}\frac1X
 \#\{3\le x\le X:\ |f(x)/\log\log x-1|>\varepsilon\}=0.
\tag{3}
\]
All logarithms here are natural. No conjecture about primes in short intervals or joint prime tuples is used.

## 2. Two deterministic covering observations

Let \(k\) be a positive integer. Write \(\omega_{>k}(n)\) for the number of distinct prime divisors of \(n\) exceeding \(k\), and \(\omega(n)\) for the untruncated number.

**Lemma 2.** If every one of \(x,x+1,\dots,x+k-1\) has at least \(k\) distinct prime divisors greater than \(k\), then \(f(x)>k\).

Indeed, a prime \(p>k\) cannot divide two distinct numbers in this block, since their positive difference is less than \(k<p\). For every row \(i\in\{0,\dots,k-1\}\), choose \(k\) distinct such primes \(p_{ij}\mid x+i\), indexed by \(j\in\{0,\dots,k-1\}\). All \(k^2\) chosen primes are distinct. By the Chinese remainder theorem choose \(y\equiv-j\bmod p_{ij}\) for all \(i,j\); choose an arbitrarily large representative so \(y\ge x\). Then every gcd in the square exceeds one. The property defining (1) fails at \(k\), hence also for every smaller square.

**Lemma 3.** If some row \(x+i\), \(0\le i<k\), has all its prime divisors greater than \(k\) and \(\omega(x+i)<k\), then \(f(x)\le k\).

For any \(y\ge x\), each prime divisor of that row can divide at most one of the \(k\) consecutive numbers \(y,\dots,y+k-1\). Fewer than \(k\) primes cannot cover the entire row, so some pair is coprime. As \(y\) is arbitrary the property (1) holds. For \(x+i=1\) the statement is also immediate.

The lower direction uses a construction of the same CRT type as Erdős's original worst-case lower bound (printed pp.5–6). The key difference is that we apply it to a uniformly random first-coordinate block and bound all its prime-factor counts simultaneously. The upper direction uses one unusually rough row, rather than a global bound on the product of the \(k\) row values.

## 3. Simultaneous moderate-deviation estimate for prime counts

We prove an elementary estimate that avoids requiring a large-deviation theorem for additive functions. Let \(x\) be uniformly chosen among the integers in \((X,2X]\). Put \(m=\lceil\log L\rceil\), \(Y=X^{1/(8m)}\), and let \(1\le K\le 2L\) be any integer. Uniformly for \(0\le i\le 2L\), consider either of the prime ranges
\[
 {\cal P}=\{p:p\le Y\}\quad\text{or}\quad
 {\cal P}=\{p:K<p\le Y\},
 \qquad Z_i=\sum_{p\in{\cal P}}1_{p\mid x+i},\qquad
 \mu=\sum_{p\in{\cal P}}\frac1p .
\tag{4}
\]
For large \(X\), \(Y\gg L\). Mertens's prime harmonic sum gives
\[
 \mu=L+O(\log\log L+1)
\tag{5}
\]
uniformly for either range: \(\log\log Y=L-\log(8m)\) and the deleted sum for \(p\le K\) is \(O(\log\log(3K))\). Only the classical estimate \(\sum_{p\le t}1/p=\log\log t+O(1)\) is needed. Every integer \(x+i\le3X\) has at most \(8m+1\) prime divisors greater than \(Y\), because the product of \(8m+2\) such primes exceeds \(X^{1+1/(4m)}>3X\) for all large \(X\).

We compare the even moment of \(Z_i-\mu\) to that of a sum of independent Bernoulli variables \(B_p\) with success probabilities \(1/p\). On expanding the \(2m\)-th power, each ordered tuple of primes contributes a product of \(2m\) factors \(1_{p\mid x+i}-1/p\), with repeated primes allowed. Expand each product into at most \(2^{2m}\) terms. The monomial of indicators corresponding to a set of distinct primes is an indicator of a single congruence modulo their product, whose probability on the given integer interval differs from the exact reciprocal of that product by at most \(1/\#((X,2X]\cap\mathbb Z)=O(1/X)\). That reciprocal is precisely its expectation for the independent \(B_p\). Coefficients have absolute value at most one. There are at most \(Y^{2m}=X^{1/4}\) ordered prime tuples. Thus
\[
 \left|\mathbf E(Z_i-\mu)^{2m}-
 \mathbf E\Big(\sum_{p\in{\cal P}}(B_p-1/p)\Big)^{2m}\right|
 \ll 2^{2m}X^{-3/4}=o(1),
\tag{6}
\]
uniformly in the shift and prime range. This is a finite expectation comparison, not an assumed independence of the actual prime divisors.

Put \(W=\sum(B_p-1/p)\). For \(|t|\le1\),
\[
 \mathbf E e^{tW}\le
 \exp\big(\mu(e^t-1-t)\big)\le \exp(C_0 L t^2),
\tag{7}
\]
where the first inequality follows by multiplying the scalar Bernoulli mgfs and applying \(1+u\le e^u\), and the second by (5). The same inequality holds at \(-t\), so \(\mathbf E\cosh(tW)\le e^{C_0Lt^2}\). Since the series of \(\cosh\) consists of nonnegative even powers on the real line, for \(t=\sqrt{m/L}\le1\),
\[
 \mathbf E W^{2m}
 \le (2m)! t^{-2m}e^{C_0m}
 \le (C_1 m L)^m .
\tag{8}
\]
The last inequality uses \((2m)!\le(2m)^{2m}\). Equations (6)–(8) give an absolute constant \(C_2\) such that \(\mathbf E|Z_i-\mu|^{2m}\le (C_2 m L)^m\) for large \(X\).

Take \(A\) a sufficiently large fixed constant. Markov's inequality shows
\[
 \Pr(|Z_i-\mu|>A\sqrt{L\log L})
 \le \left(\frac{C_2 m}{A^2\log L}\right)^m
 \ll L^{-5},
\tag{9}
\]
because \(m/\log L\to1\) and \(m\ge\log L\). By (5) and the bound on primes above \(Y\), all error terms in passing from \(Z_i\) to either \(\omega(x+i)\) or \(\omega_{>K}(x+i)\) are \(O(\log L)=o(\sqrt{L\log L})\). By increasing \(A\) to a fixed \(A_0\), we conclude, uniformly for such shifts and \(K\),
\[
 \Pr\!\left(|\omega(x+i)-L|>A_0\sqrt{L\log L}\right)\ll L^{-5},
 \qquad
 \Pr\!\left(|\omega_{>K}(x+i)-L|>A_0\sqrt{L\log L}\right)\ll L^{-5}.
\tag{10}
\]
For any one fixed choice of \(K\) in this range, the union bound over all \(O(L)\) shifts gives both simultaneous estimates outside probability \(O(L^{-4})\). No joint independence across distinct shifts is required.

## 4. A rough row in a short random block

We next prove the particular rough-number estimate needed for the upper bound. For a large integer \(k\), put
\[
 P_k=\prod_{p\le k}p,\qquad q_k=\prod_{p\le k}(1-1/p),
 \qquad R_k(x)=\sum_{i=0}^{k-1}1_{\gcd(x+i,P_k)=1}.
\tag{11}
\]
First take \(x\) uniform modulo \(P_k\), so that the prime residues are exactly independent by CRT. Then \(\mathbf E R_k=kq_k\), and \(q_k\asymp 1/\log k\) by the classical Mertens product theorem. For \(1\le d<k\), the probability that both \(x\) and \(x+d\) are prime to \(P_k\) is \(q_k^2 S_k(d)\), where
\[
 S_k(d)=\prod_{p\le k}\frac{1-\nu_p(d)/p}{(1-1/p)^2},
 \qquad
 \nu_p(d)=\begin{cases}1,&p\mid d,\\2,&p\nmid d.\end{cases}
\tag{12}
\]
Thus \(S_k(d)=0\) for odd \(d\), and for even \(d\),
\[
 S_k(d)=2C_k\prod_{\substack{p\mid d\\p>2}}\frac{p-1}{p-2},
 \quad C_k=\prod_{3\le p\le k}\left(1-\frac1{(p-1)^2}\right).
\tag{13}
\]
Because \(d<k\), every prime in the product over its divisors already lies below \(k\).

Define \(g(r)=0\) unless \(r\) is odd and squarefree, and for such \(r\) put \(g(r)=\prod_{p\mid r}(p-2)^{-1}\), including \(g(1)=1\). Expanding the nonnegative product in (13) gives
\[
 T_k:=\sum_{d=1}^{k-1}(k-d)S_k(d)
 =2C_k\sum_{r<k/2}g(r)\sum_{\substack{1\le d<k\\2r\mid d}}(k-d).
\tag{14}
\]
For integer \(r<k/2\), the inner sum is
\[
 \sum_{a\ge1}(k-2ra)_+=\frac{k^2}{4r}+O(k).
\tag{15}
\]
For example compare the nonincreasing nonnegative function \((k-2rt)_+\) with its integral on \([0,\infty)\) using left and right unit-mesh Riemann sums; their difference is at most \(k\).

The following elementary bounds justify the error and removal of the cutoff:
\[
 \sum_{r\le u}g(r)\le\prod_{3\le p\le u}
 \left(1+\frac1{p-2}\right)\ll\log(3u),\qquad
 \sum_{r>u}\frac{g(r)}r\ll\frac{\log(3u)}u.
\tag{16}
\]
The first inequality expands a larger nonnegative sum over squarefree products. Its product bound follows by comparison with \(\prod_{p\le u}(1-1/p)^{-1}\ll\log(3u)\), since the ratio at \(p>2\) equals \(1+1/(p(p-2))\) and the product of these ratios converges. The second estimate follows by splitting into dyadic intervals \((2^ju,2^{j+1}u]\), applying the first bound, and summing the resulting geometric series. Write \(C_\infty=\prod_{p>2}(1-(p-1)^{-2})>0\). Its positive convergence follows from \(\sum_p p^{-2}<\infty\); moreover \(C_k/C_\infty=1+O(1/k)\) by bounding the tail by the corresponding sum over all integers. Absolute convergence also gives the exact Euler product
\[
 \sum_{r\ge1}\frac{g(r)}r
 =\prod_{p>2}\left(1+\frac1{p(p-2)}\right)
 = C_\infty^{-1}.
\tag{17}
\]
Substituting (15)–(17) into (14) yields the quantitative elementary pair average
\[
 T_k=\frac{k^2}{2}+O(k\log k).
\tag{18}
\]
This is just the weighted mean of the elementary singular-series factors; no asymptotic for actual pairs of primes has been invoked.

The diagonal and off-diagonal contributions now give
\[
 \mathbf E R_k^2=kq_k+2q_k^2 T_k
 =k^2 q_k^2+O(kq_k+k q_k^2\log k).
\]
Hence
\[
 \Pr(R_k=0)\le
 \frac{\operatorname{Var}(R_k)}{(\mathbf E R_k)^2}
 \ll \frac{\log k}{k}.
\tag{19}
\]
The bound uses \(\mathbf E R_k=kq_k\gg k/\log k\); the first inequality is Chebyshev.

We transfer (19) to \(x\) uniform in \((X,2X]\) whenever \(k=O(\log\log X)\). The distribution of its residue modulo \(P_k\) differs from uniform in total variation by at most \(P_k/\#((X,2X]\cap\mathbb Z)\), since the counts for each residue differ from their normalized mean by at most one. Indeed \(\log P_k=\sum_{p\le k}\log p=O(k)\), by the classical Chebyshev bound (or the PNT), so \(P_k\le \exp(O(k))=(\log X)^{O(1)}\). For the range \(k\asymp\log\log X\) this transfer error is \(o(\log k/k)\). Thus for all such \(k\), uniformly,
\[
 \Pr_{X<x\le2X}(R_k(x)=0)\ll \frac{\log k}{k}.
\tag{20}
\]

## 5. Exact normal order

Choose a fixed \(D_0>A_0+2\), with \(A_0\) from Section 3, and put
\[
 k_-=\lfloor L-D_0\sqrt{L\log L}\rfloor,\qquad
 k_+=\lceil L+D_0\sqrt{L\log L}\rceil.
\tag{21}
\]
For large \(X\), both are positive, at most \(2L\), and asymptotic to \(L\).

Use (10) for \(K=k_-\), and all \(0\le i<k_-\). Except with probability \(O(L^{-4})\), every one of these rows has at least \(k_-\) distinct prime divisors greater than \(k_-\). Lemma 2 implies \(f(x)>k_-\).

For the upper bound, use (10) for the total prime count and all \(0\le i<k_+\). Except with probability \(O(L^{-4})\), every such row has \(\omega(x+i)<k_+\). Apply (20) with \(k=k_+\); except with further probability \(O(\log L/L)\), there is at least one such row with no prime divisor at most \(k_+\). Combining the events gives the hypotheses of Lemma 3, so \(f(x)\le k_+\). The union bound for the discarded events proves (2) with a slightly enlarged \(D\). The use of real \(X\) only alters integer interval sizes by at most one in the previous estimates.

Finally \(\log\log x=L+O(1/\log X)\) on \((X,2X]\), and \(\sqrt{L\log L}=o(L)\) and \(\log L/L\to0\). Thus for every fixed \(\varepsilon>0\) the fraction of failures of the normalized assertion on each sufficiently large dyadic block tends to zero. To deduce (3), partition \((1,X]\) into descending dyadic blocks, absorb all blocks below a fixed threshold into a bounded initial segment, use an arbitrary small common exceptional fraction beyond that threshold, and then let it tend to zero. This is convergence in natural density, not an all-\(x\) estimate.

## 6. Scope and prior sources

* P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin 1(1) (1958), 5–8, [DOI 10.4153/CMB-1958-002-9](https://doi.org/10.4153/CMB-1958-002-9). Actual [author archive](https://www.renyi.hu/~p_erdos/1958-06.pdf), printed p.5 definition and density claim, pp.5–6 CRT bound, p.7 sharper upper discussion and distinction from a matched-offset problem. The publisher's rendered PDF p.5 independently confirms the printed limit zero. We leave open whether it was a printer's error; the mathematical conclusion here concerns (1), not an inferred private intention. We credit the CRT covering strategy and original worst-case bounds.
* F. Mertens's classical reciprocal-prime and prime-product estimates, the classical Chebyshev prime bound, and the Chinese remainder theorem are the only arithmetic inputs. The even-moment calculation is supplied in full rather than requiring a high-moment Erdős–Kac theorem.

The direct source search on Jan.1, 2027 checked Chalk–Moser/Erdős, the exact paper title and DOI, coprime rectangles/grids, and normal-order claims for the universal window function. The returns included the original paper and unrelated coprime-window and divisor problems, not a matching normal-order theorem. A raw WRS 14,045-record and AIRR 5,212-record title/query/abstract scan found the distinct WRS-P002676 noncoprime window of a squarefree modulus but no matching two-coordinate theorem. The actual WRS-P002676-v1 primary abstract confirms this asks a one-dimensional Paseman problem for an individually noncoprime run of a fixed modulus, not the universal two-coordinate window. Native Luminary Oddities archive queries for Chalk–Moser and coprime rectangle returned no entries. Broad own-repository queries with author names and coprime-rectangle/grid synonyms produced only unrelated results; a fresh untruncated recursive path check at commit 84c1dcaac23b3018a41100eaab4fb4505a5e8355 found no matching paths. Three independent cold mathematical reviews passed the complete 16,160-byte mathematical draft (lead and two additional reviewers). We do not claim the worst-case sharp asymptotic or the optimal second-order concentration scale, and do not assert a priority claim for the elementary CRT method or probabilistic prime-factor estimates.
