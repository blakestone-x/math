# Joint row and column counts in a random packed matrix

Let $Z_n(u,v)$ count ordered-row, ordered-column matrices of nonnegative integers, of total weight $n$, with no empty row or column, marking rows by $u$ and columns by $v$. At $u=v=1$ this is [OEIS A120733](https://oeis.org/A120733), the sum of row $n$ of [A261781](https://oeis.org/A261781). For the uniform matrix write $K_n,M_n$ for its row and column counts. Put
$$
a(u)=\log(1+1/u),\qquad a=\log2,\qquad \lambda=\tfrac12 a(u)a(v).
$$
All branches below are the continuations from $u=v=1$.

**Theorem.** Uniformly in a fixed sufficiently small complex bidisc around $(1,1)$,
$$
Z_n(u,v)=\frac{n!\exp(\lambda)}
 {(1+u)(1+v)[a(u)a(v)]^{n+1}}
 \left(1+\frac{\lambda^2/3-\lambda}{n}+O(n^{-2})\right).
$$
In particular
$$
\operatorname{Cov}(K_n,M_n)=\frac18+
 \frac{a^2/12-1/8}{n}+O(n^{-2}).
$$
For each pair of positive integers $p,q$, the corresponding mixed cumulant tends to
$\tfrac12 (D^p a)(1)(D^q a)(1)$, where $D=u\partial_u$ acts on one variable. Both means are $n/(2a)+O(1)$ and both variances are $n(1-a)/(4a^2)+O(1)$. After centering and scaling by their standard deviations, the two coordinates converge jointly to independent standard normals. The dependence at order one is real; the independence is only a normalized limit.

## Proof

Let $F_j(u)=\sum_{k\ge0}k!\left\{\begin{smallmatrix}j\\k\end{smallmatrix}\right\}u^k$. For a permutation of the $n$ labeled units with $n-r$ cycles, a fixed configuration independently assigns its cycles surjectively to ordered row labels and ordered column labels. The orbits of these configurations forget the labels of the units, making nonnegative integer matrices. Burnside therefore gives
$$
Z_n(u,v)=\frac1{n!}\sum_{r=0}^{n-1}
  e_r(1,2,\ldots,n-1) F_{n-r}(u)F_{n-r}(v).
$$
Here $e_r$ is the elementary symmetric polynomial; the unsigned Stirling cycle counts follow by successively inserting the largest unit (make it a singleton cycle or insert it after one of the other units).

The exponential generating function of $F_j(u)$ is $1/(1-u(e^z-1))$. The simple pole $a(u)$ has residue $-1/(1+u)$. All other poles are at $a(u)+2\pi i\ell$ for nonzero integers $\ell$. In a sufficiently small fixed disc, subtract the first pole and bound the analytic rest on a fixed circle, for example $|z|=2$. Uniformly,
$$
F_j(u)=\frac{j!}{(1+u)a(u)^{j+1}}\left(1+O(\eta^j)\right)
\quad(0<\eta<1).
$$
This also gives a uniform constant-times upper bound even at small $j$.

Factor the term with two pure pole expressions at $r=0$ out of the sum. For domination use $e_r\le(n^2/2)^r/r!$ and $(n-r)!/n!\le(e/n)^r$: the geometric mean of the largest $r$ numbers in $1,\ldots,n$ is at least the geometric mean of all $n$, which is at least $n/e$ by integrating $\log x$. Thus absolute tail terms are bounded by $C_0 C_1^r/r!$, with constants uniform on the bidisc. The contribution from $r>n^{1/8}$ is smaller than any fixed power of $n^{-1}$, and on the rest the pole error is exponentially small.

For $r\le n^{1/8}$, write $S=\sum_{j=1}^{n-1}j=n(n-1)/2$ and sample $r$ independent positions with probabilities $p_j=j/S$. Then $r! e_r/S^r$ is the probability that all samples are distinct. The sum of pair collision probabilities is $\binom r2\sum p_j^2=\binom r2(4/(3n)+O(n^{-2}))$. Intersections of two different pair collision events have probability $O(n^{-2})$, including overlapping pairs since $\sum p_j^3\le(\max p_j)^2=O(n^{-2})$. The two Bonferroni bounds therefore give
$$
e_r=\frac{(n^2/2)^r}{r!}
 \left(1-\frac{r+(2/3)r(r-1)}n+O((1+r)^4/n^2)\right).
$$
Also
$$
n^{2r}[(n-r)!/n!]^2
=1+\frac{r(r-1)}n+O((1+r)^4/n^2)
$$
by expanding the product of $(1-j/n)^{-2}$, $0\le j<r$. Multiply and sum the absolute-error bounds using the factorial domination. The generating identity $\sum_{r\ge0}\lambda^r[r(r-1)/3-r]/r!=e^\lambda(\lambda^2/3-\lambda)$ now proves the marked equivalent and its correction.

The logarithm of its analytic relative error can be differentiated on smaller fixed discs by Cauchy's estimate. The only terms depending jointly on $u,v$ are $\lambda+(\lambda^2/3-\lambda)/n+O(n^{-2})$. Since $D a(1)=-1/2$, differentiation gives the stated covariance and mixed cumulants. The univariate linear-in-$n$ term is $-(n+1)\log a(u)$, which gives the means and variances. Uniformity in two complex variables permits Taylor expansion near $(u,v)=(e^{s/\sqrt n},e^{t/\sqrt n})$; the two separate quadratic terms and vanishing scaled mixed term give the joint normal limit.

## Binary companion: opposite dependence

If entries are restricted to zero or one, let $Z_n^-(u,v)$ have the same meaning. Its unmarked value is [A101370](https://oeis.org/A101370). The signed Stirling identity of Cameron, Prellberg and Stark, Proposition 8, replaces $e_r$ by $(-1)^r e_r$ in the Burnside sum. Indeed inclusion-exclusion on rows and columns restricts the number of occupied cells to $n$; expanding the falling factorial that counts distinct cells yields precisely that sign. The proof above is absolutely dominated even with signed terms. It yields
$$
Z_n^-(u,v)=\frac{n!\exp(-\lambda)}
 {(1+u)(1+v)[a(u)a(v)]^{n+1}}
 \left(1+\frac{\lambda^2/3+\lambda}{n}+O(n^{-2})\right).
$$
Thus in the zero-one model
$$
\operatorname{Cov}(K_n,M_n)=-\frac18+
 \frac{a^2/12+1/8}{n}+O(n^{-2}).
$$
The signs differ even though both models have the same leading means, variances and independent bivariate Gaussian limit after normalization. This marked calculation does not assert a binary analogue of the uniform fixed-shape theorem: its proof for the nonnegative-entry model uses positive sums.

## Provenance

[Kotěšovec's May 2015 proof](https://oeis.org/A120733/a120733.pdf) uses the unmarked Stirling/Fubini sum, the pole and the exponential correction at $u=v=1$. Those unmarked discoveries are prior work. Here both dimensions are marked, and the relative $1/n$ term and dependence consequences are established from the positive Stirling sum with an explicit tail bound. [Cameron, Prellberg and Stark](https://arxiv.org/abs/math/0511008) give the binary unmarked asymptotic, the fixed-proportion shape theorem and the signed Stirling identity (Proposition 8); the new scope here is the marked correction and mixed cumulants. No exhaustive priority claim is made.
