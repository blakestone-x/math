# Signed zero sums of reciprocal powers: exact threshold for every integer power

## Abstract

Erdős and Graham asked whether every nonconstant sign assignment to the reciprocal squares \(1/n^2\), \(n\ge2\), admits a finite nonempty zero sum. Larsen's February 2026 preprint proves this, using a divisor-product circle method. We prove the full tail classification for every integer power \(r\ge2\): the set of powers \({n^r:n\ge M}\) has the signed zero-sum property if and only if
\[
 M^{-r}<\sum_{n>M}n^{-r}.
\]
The necessary inequality is strict. If \(M_r\) is the least qualifying integer, then \(M_r=\lfloor x_r\rfloor+1\), where \(x_r\) is the unique positive real solution of \(\sum_{j\ge1}\(x_r/(x_r+j)\)^r=1\). In particular \(x_r=r/\log2-3/2+O(r^{-1})\) as \(r\to\infty\). The square case is not claimed anew. The contribution is the general sharp criterion and the higher-power Fourier estimate, including all fixed \(r\) for which the intermediate exponent in Larsen's statement cannot be used unchanged.

## 1. Exact statement, prior scope, and elementary necessity

For a fixed integer \(r\ge2\) and integer \(M\ge1\), write \(w(n)=n^{-r}\). The property is that for every nonconstant \(f:\{M,M+1,\dots\}\to\{-1,1\}\) there exist distinct finitely many \(n_i\ge M\), not an empty set, with
\[
 \sum_i f(n_i)n_i^{-r}=0. \tag{1}
\]
Equivalently, every partition of the tail into two nonempty sets admits two nonempty finite subsets, one from each part, with equal reciprocal-power sums.

**Theorem 1.** Property (1) holds if and only if
\[
 M^{-r}<\sum_{j=1}^\infty(M+j)^{-r}. \tag{2}
\]

Erdős and Graham, *Old and new problems and results in combinatorial number theory* (1980), p.42 (actual author scan https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf#page=38), explicitly pose the square version for \(M=2\), as part of Erdős Problem 318. The arithmetic-progression and positive-density questions are distinct. Daniel Larsen, *Sufficiently abundant numbers are pseudoperfect*, Theorem 6, pp.8–9, gives the affirmative square answer using his Theorem 4. We have directly read the actual author TeX at https://raw.githubusercontent.com/Larsen-Daniel/Erdos-318/main/318.tex and the immutable PDF source https://github.com/Larsen-Daniel/Erdos-318/blob/39139e2b16b65b478da842365196fa3cc68539dd/318.pdf. The circle-method product design and greedy reduction below are adaptations of that work, not first claims for the square case or its analytic mechanism. Graham's 1964 rational representation theorem for reciprocal powers is also an essential historical antecedent, distinct from this two-color classification.

Necessity of (2) follows by giving \(M\) the positive sign and all others negative. Every finite negative sum is strictly less than the total negative tail; hence it cannot balance \(M^{-r}\) when (2) fails, even in the equality case.

For sufficiency, fix \(r,M\) satisfying (2) and a partition into two nonempty colors \(X,Y\). The function
\[
 R_r(x)=\sum_{j\ge1}(1+j/x)^{-r}
\]
is strictly increasing in \(x>0\), since each summand is. Thus (2) gives a fixed \(\delta>0\) such that for every integer \(d\ge M\),
\[
 \sum_{j>d} j^{-r}\ge(1+\delta)d^{-r}. \tag{3}
\]
Only this uniform strict-tail margin is used in the greedy reduction.

## 2. Finite divisor-product reservoir

Use a large integer \(H\to\infty\), eventually exceeding both least colored integers, and set
\[
 L=H2^H,\qquad y_0=H^r,\qquad C=2^r,\qquad y_i=(H2^i)^r\quad(0\le i<H).
\]
Let \(\mathcal B\) be the finite set of all \(r\)-th powers of \(H\)-smooth positive integers at most \(L\) (thus 1 is included). For every \(0\le i<H\) let
\[
 \mathcal Q_i=\{p^r:H2^i<p\le H2^{i+1},\ p\text{ prime}\},\qquad
 \mathcal Q=\bigcup_i\mathcal Q_i.
\]
Its elements are pairwise coprime, and coprime to every \(b\in\mathcal B\). By the ordinary prime number theorem, uniformly as \(H\to\infty\),
\[
 c_r \frac{y_i^{1/r}}{\log y_i}\le |\mathcal Q_i|\le C_r\frac{y_i^{1/r}}{\log y_i},
 \qquad q\in[y_i,Cy_i]\ (q\in\mathcal Q_i). \tag{4}
\]
This uses no primes in shrinking relative intervals. Let \(\mathcal D_0\) consist of numbers
\[
 b\prod_{q\in S}q\quad(b\in\mathcal B,\ S\subseteq\mathcal Q),
\]
whose positive \(r\)-th root is at least \(M\). All such representations are unique because of the separated prime supports. Write \(W(E)=\sum_{d\in E}1/d\) for a finite set of denominators, and identify a color with its image among the \(r\)-th powers.

Every integer \(n\) with \(M\le n\le L\) belongs through its power to \(\mathcal D_0\), except possibly if \(p^2\mid n\) for some prime \(p>H\). Consequently, putting \(T=\sum_{n\ge M}n^{-r}\), we have
\[
 0\le T-W(\mathcal D_0)\le
 \zeta(r)\sum_{p>H}p^{-2r}+\sum_{n>L}n^{-r}
 =O_r(H^{1-2r})+O_r(L^{1-r}). \tag{5}
\]
This is \(o(H^{-2(r-1)})\).

Let \(E\) be the \(r\)-th powers in \(\mathcal B\) whose roots belong to \([M,H^2]\), and \(D=\mathcal D_0\setminus E\). Importantly, every product containing at least one \(\mathcal Q\)-factor belongs to \(D\). Every element of \(\mathcal B\), even 1 or an excluded small power, divides some element of \(D\) by multiplying by any \(q\in\mathcal Q\). In particular the lcm \(m\) of \(D\) is exactly
\[
 m=\operatorname{lcm}(\mathcal B)\prod_{q\in\mathcal Q} q. \tag{6}
\]
All elements of \(\mathcal B\) are \(r\)-th powers and its prime-power factors \(p^{rj}\) (where \(p^j\le L\)) themselves belong to \(\mathcal B\). These are used explicitly in the Fourier estimate below.

The total \(W(D)\to0\): its pure smooth elements have roots \(>H^2\), except for roots \(<M\) which were excluded altogether, and its mixed elements have at least one prime \(>H\) to exactly one root power. The reciprocal mass is bounded by
\[
 \sum_{n>H^2}n^{-r}+\zeta(r)\left(\prod_{q\in\mathcal Q}(1+q^{-1})-1\right)\to0.
 \tag{7}
\]
We also need the uniform third moment:
\[
 \sum_{d\in D}d^{-3}\le \sum_{n>H^2}n^{-3r}
 +\zeta(3r)\left(\prod_{q\in\mathcal Q}(1+q^{-3})-1\right)
 =O_r(H^{1-3r})=O_r(y_0^{\beta-3}),\quad \beta=1/r.
 \tag{8}
\]
Here the sum \(\sum_{p>H}p^{-3r}\) can be bounded by the corresponding sum over all integers, so no delicate PNT estimate is used.

## 3. Greedy reduction at the strict-tail margin

Let \(a_0=W(\mathcal D_0)\) and \(b_0=W(Y\cap\mathcal D_0)\). For all sufficiently large \(H\) both the least elements of the colors occur in \(\mathcal D_0\). Hence \(b_0>0\), \(a_0/b_0\) is bounded above, and \(a_0\ge(1+\epsilon)b_0\) for some \(\epsilon>0\) independent of \(H\). Take a smaller fixed \(\epsilon\in(0,1/10)\) such that
\[
 \frac{1+\delta/2}{1+\epsilon}>1+\epsilon,\qquad a_0>(1+\epsilon)b_0.
 \tag{9}
\]
The strict initial gap follows since the mass of the least element of \(X\) is a fixed positive number and \(a_0\le T\).

Process the elements \(d_i^r\in E\) in increasing roots \(d_i\in[M,H^2]\). At each step subtract \(w_i=d_i^{-r}\) from \(a\), producing \(a_i=a_{i-1}-w_i\). Subtract the same \(w_i\) from \(b\) if \(b_{i-1}\ge a_i/(1+\epsilon)\); otherwise leave \(b_i=b_{i-1}\). Call \(S\subseteq E\) the set whose weight was subtracted from \(b\). The residual \(a_i\) contains all eligible powers beyond \(d_i\) from \(\mathcal D_0\), possibly additional smaller ones (non-smooth removed powers are not processed). By (3),(5), uniformly for \(M\le d_i\le H^2\),
\[
 a_i\ge\sum_{n>d_i}n^{-r}-o(H^{-2(r-1)})
 \ge(1-o(1))\sum_{n>d_i}n^{-r}
 \ge (1+\delta/2)w_i.
 \tag{10}
\]
The uniform relative error uses the elementary integral lower bound on the tail at \(H^2\).

We verify
\[
 b_i>0,\qquad a_i>(1+\epsilon)b_i,\qquad a_i/b_i\le C_{X,Y,r,M}. \tag{11}
\]
The first two hold initially. If no subtraction from \(b\) is made, the strict second inequality is exactly the test, and the ratio does not increase. Otherwise \(b_{i-1}\ge a_i/(1+\epsilon)>(1+\epsilon)w_i\) by (9)–(10); hence \(b_i=b_{i-1}-w_i\ge [\epsilon/(1+\epsilon)]b_{i-1}>0\). Also
\[
 a_i-(1+\epsilon)b_i=a_{i-1}-(1+\epsilon)b_{i-1}+\epsilon w_i>0,
\]
and \(a_i/b_i\le(1+\epsilon)^2/\epsilon\) by the same test. This proves (11) inductively, with no accumulating ratio loss.

At the end,
\[
 a=W(D),\qquad b=W(Y\cap\mathcal D_0)-W(S),\qquad
 1+\epsilon<\alpha=a/b\le C_*. \tag{12}
\]
In particular \(0<b<a<1\) for large \(H\), by (7). The rational number \(b\) has denominator dividing \(m\), because every denominator of the two finite sums divides (6). The set \(S\) need not be contained in the color \(Y\). We will find at least two different subsets of \(D\) with reciprocal sum exactly \(b\). Among them at most one can complete \(S\) to \(Y\cap\mathcal D_0\). The other gives a different reciprocal sum representation of that color's finite total and hence a signed zero sum.

## 4. Exact Fourier lemma on all fixed higher powers

We prove the required estimate directly. This is the higher-power version of Larsen's finite product circle argument, with an explicit treatment of the smooth lcm component at high frequencies.

Let \(P=1/\alpha\in[c_*,1-c_*]\) for a fixed \(c_*>0\), by (12). Independently retain every \(d\in D\) with probability \(P\); write \(V\) for the random subset. Define \(e(t)=\exp(2\pi i t)\). Its expected reciprocal sum is \(P a=b\). The centered characteristic product is
\[
 F(h)=\prod_{d\in D}\{(1-P)e(-Ph/d)+P e((1-P)h/d)\}. \tag{13}
\]
Since \(b m\in\mathbb Z\) and each \(d\mid m\), Fourier inversion on \(\mathbb Z/m\mathbb Z\) gives
\[
 \Pr(W(V)\equiv b\pmod1)=m^{-1}\sum_{-m/2<h\le m/2} F(h). \tag{14}
\]
We will show
\[
 \sum_{-m/2<h\le m/2}F(h)\ge 1-o(1). \tag{15}
\]
The sum is real, as is clear from (14), and we may lower-bound each real part. Uniformly for \(P\in[c_*,1-c_*]\) the elementary identities for Bernoulli characteristic functions give
\[
 |F(h)|\le \exp\left(-c\sum_{d\in D}\|h/d\|_{\mathbb R/\mathbb Z}^2\right). \tag{16}
\]
Indeed the squared modulus of a factor is \(1-4P(1-P)\sin^2(\pi h/d)\); use \(\sin^2(\pi t)\ge4\|t\|^2\) and \(1-x\le e^{-x}\). For each centered factor at \(|h/d|\) sufficiently small, Taylor expansion gives real part \(1+O((h/d)^2)\) and imaginary part \(O((h/d)^3)\), since the linear coefficient cancels. Thus its continuous small argument is \(O(|h/d|^3)\), with constants independent of \(P\).

### 4.1 Low and intermediate frequencies

For \(|h|\le y_0^{1-5\beta/12}\), all ratios \(|h/d|\) are small since \(d\ge y_0\) for mixed elements and \(d>y_0^2\) for pure ones. The sum of absolute arguments is by (8) at most
\[
 C |h|^3 y_0^{\beta-3}\le C y_0^{-\beta/4}\to0.
\]
Hence every such \(F(h)\) has nonnegative real part, and \(F(0)=1\).

For \(y_0^{1-5\beta/12}<|h|\le y_0/2\), use the denominators \(q\in\mathcal Q_0\subset D\). Their ratios satisfy \(\|h/q\|=|h|/q\ge C^{-1}y_0^{-5\beta/12}\). The sum in (16) is therefore \(\gg_r y_0^{\beta/6}/\log y_0\) by (4). The total contribution of this range tends to zero absolutely.

For \(y_0/2\le |h|\le 3y_0^{t-2}\), where \(t=\lceil10/\beta\rceil\) is fixed, choose all prime powers \(q=p^r\in[3|h|,4|h|]\). They are in \(\mathcal Q\) because \(p>H\) and their largest size is polynomial in \(H\), far below \(L^r\). The PNT on a fixed relative interval gives \(\gg_r |h|^\beta/\log(2|h|)\) such powers. Each is a denominator in \(D\) with ratio between \(1/4\) and \(1/3\). Thus (16) bounds the modulus by \(\exp(-c_r y_0^\beta/\log y_0)\), uniformly here; even summed over the polynomially many frequencies the contribution tends to zero. This is why no specific lower intermediate exponent \(1/4\) is necessary for high integer powers.

### 4.2 High-frequency rigidity and the smooth lcm

Fix \(i\) and abbreviate \(y=y_i\), \(Q=\mathcal Q_i\), \(N=|Q|\), \(E_y=y^{t-2}\). For any integer \(h\) consider the distinct denominators which are products of \(t\) distinct elements of \(Q\), all in \(D\). For such a product \(d\), let \(|h|_d=\min_{z\in\mathbb Z}|h-zd|\).

If at least \(1/100\) of these products have \(|h|_d>E_y\), then since \(d\le(Cy)^t\), the sum in (16) is at least
\[
 c_r\binom Nt y^{-4}\gg_r y^{\beta t-4}/(\log y)^t.
\]
As \(\beta t\ge10\), this is larger than \(y^5\) for all sufficiently large \(H\), uniformly in \(i,h\). Consequently \(|F(h)|\le e^{-c y^5}\).

Otherwise more than \(99/100\) of the \(t\)-subsets are good, where good means \(|h|_d\le E_y\). Double count their \((t-1)\)-subsets: there exists a fixed \((t-1)\)-subset \(I\subset Q\) with more than \(99/100\) of the completions \(q\in Q\setminus I\) good. For each completion, select an integer multiple \(M_q\) of \(d=q\prod_{u\in I}u\) within \(E_y\) of \(h\). Every \(M_q\) is a multiple of the common product \(\prod_{u\in I}u\ge y^{t-1}>2E_y\); thus all \(M_q\) are the same integer \(M_0\). We have \(|h-M_0|\le E_y\), and \(M_0\) is divisible by at least \(0.9N\) elements of \(Q\) for large \(H\).

Suppose some \(q_0\in\bigcup_{j\le i}\mathcal Q_j\) does not divide \(M_0\). Choose any \(t-1\) distinct members of \(Q\) dividing \(M_0\), with product \(U\), so the selection automatically excludes \(q_0\). Then \(U\mid M_0\), \((U,q_0)=1\), and \(q_0U\nmid M_0\). The closest multiple of \(q_0U\) to \(M_0\) has distance at least \(U\ge y^{t-1}\). It follows that
\[
 |h|_{q_0U}\ge U-E_y\ge U/2,qquad
 \|h/(q_0U)\|\ge(2q_0)^{-1}\ge(2Cy)^{-1}.
\]
There are \(\gg_r N^{t-1}\) distinct such denominators in \(D\), so their contribution to (16) is
\[
 \gg_r y^{\beta(t-1)-2}/(\log y)^{t-1}\gg_r y^5.
\]
This again gives \(|F(h)|\le e^{-c y^5}\).

The same reasoning applies to every pure \(r\)-power prime power \(b=p^{rj}\in\mathcal B\) with \(p\le H\) and \(b\le Cy\). If \(b\nmid M_0\), the denominators \(bU\in D\) are distinct and at distance at least \(U/2\) from \(h\) modulo \(bU\), since \((b,U)=1\), \(U\mid M_0\), and \(bU\nmid M_0\). Their normalized residues are at least \((2b)^{-1}\ge(2Cy)^{-1}\), giving the identical exponential bound. This step ensures that the lcm of the smooth factor is not inadvertently omitted.

Define \(R_i\) to be the product of all \(q\in\mathcal Q_j\) with \(j\le i\), times the lcm of all pure smooth prime powers \(b=p^{rj}\in\mathcal B\) at most \(Cy_i\) (empty lcm one). We have proved the following precise dichotomy:
\[
 \text{either }|F(h)|\le e^{-c y_i^5}
 \quad\text{or}\quad
 |h-M_0|\le y_i^{t-2}\text{ for an integer }M_0\equiv0\pmod{R_i}.
 \tag{17}
\]
All constants may depend on the fixed \(r,P\)-compactness bound, but are uniform in \(H,i,h\). The lower bounds in the exponent are valid because \(\beta(t-1)-2\ge8-\beta>7\) for \(r\ge2\).

### 4.3 Summing high frequencies

The parameters satisfy
\[
 \log R_i\gg_r y_i^\beta,qquad
 \log R_i\ll_r y_i^2,qquad R_{H-1}=m.
 \tag{18}
\]
The lower bound follows using the last prime interval alone and (4). The upper bound uses all \(q\le Cy_i\), so their total log product is \(O(y_i\log y_i)\), and all smooth prime powers at most \(Cy_i\), whose lcm log is likewise \(O(y_i\log y_i)\); the weaker \(O(y_i^2)\) suffices. For the final equality \(Cy_{H-1}=L^r\), so all smooth prime powers in \(\mathcal B\) are included, and all \(\mathcal Q\) factors are included. The lcm is exactly (6).

For \(3y_i^{t-2}\le |h|\le R_i/2\), \(h\) lies at distance strictly greater than \(y_i^{t-2}\) from every multiple of \(R_i\), so only the first case in (17) is possible. There are at most \(R_i+1\) such integers. Their total modulus contribution is at most \(e^{-c' y_i^5}\) for large \(H\), by (18). These consecutive ranges cover the entire region from \(3y_0^{t-2}\) to \(m/2\): \(y_{i+1}=Cy_i\), and (18) implies \(R_i/2>3(Cy_i)^{t-2}\) for all \(i<H-1\) once \(H\) is large. The sum of the per-scale upper bounds is \(o(1)\) because \(y_i=C^i y_0\). Combined with §4.1, all intermediate and high frequencies have total modulus \(o(1)\), while the low frequencies have nonnegative real part and include the unit term at \(h=0\). This proves (15).

## 5. Completion of the two-color proof

By (14)–(15), the probability of a subset \(V\subseteq D\) with reciprocal sum congruent to \(b\pmod1\) is at least \(1/(2m)\) for large \(H\). Since \(0<b<W(D)<1\), the congruence is exactly equality. Every individual subset has probability at most \(p_*^{|D|}\) where \(p_*<1\) is independent of \(H\) by the compactness in (12). Hence the number of solutions is at least
\[
 (2m p_*^{|D|})^{-1}.
\]
This quantity tends to infinity. Indeed \(|D|\ge2^{|\mathcal Q|}-1\) from the products of all nonempty subsets of \(\mathcal Q\) with smooth factor 1. Moreover
\[
 \log m\le \log\operatorname{lcm}(\mathcal B)+|\mathcal Q|\log(L^r)
 \le O_r(H\log L)+|\mathcal Q|\log(L^r),
\]
since each prime \(p\le H\) has exponent at most \(r\log L/\log p\) in the smooth lcm. As \(|\mathcal Q|\gg L/\log L\), the logarithm is negligible relative to (|D|). Thus at least two distinct solutions \(V\subseteq D\) exist.

Choose one with \(S\cup V\ne Y\cap\mathcal D_0\), noting \(S\cap V=\varnothing\), and use (12) to get exactly
\[
 W(S\cup V)=W(Y\cap\mathcal D_0).
\]
The two sets are finite and contained in \(\mathcal D_0\). Removing their common elements gives two disjoint finite sets with equal sum. Because both sums are positive termwise, neither difference can be empty unless both were empty, contrary to the different sets. The difference \((S\cup V)\setminus Y\) lies in \(X\); the other difference lies in \(Y\). Their equal sums give exactly (1). Theorem 1 follows.

## 6. Exact integer cutoff and correction to a printed 1964 constant

For every integer \(r\ge2\), \(R_r(x)=\sum_{j\ge1}(1+j/x)^{-r}\) is continuous on \((0,\infty)\) by local uniform convergence (bounded by a fixed multiple of \(j^{-r}\) on a compact \(x\)-interval). It increases strictly, tends to zero as \(x\downarrow0\) by domination \(R_r(x)\le x^r\zeta(r)\), and tends to infinity since the first \(\lfloor x\rfloor\) terms are at least \(2^{-r}\). Therefore it equals 1 at a unique positive \(x_r\). Theorem 1 says exactly \(M>x_r\), so \(M_r=\lfloor x_r\rfloor+1\), with equality excluded even if \(x_r\) is an integer.

Graham's 1964 paper, *On finite sums of reciprocals of distinct nth powers*, actually defines this same real root in the proof of Theorem 3, printed pp.89–90, and credits L. Shepp for the proof of its first-order asymptotic \(x_r/r\to1/\log2\). His Theorem 4, printed p.91, uses this threshold to characterize rational numbers representable by unrestricted finite subsums. This does not concern arbitrary two-color partitions. We directly examined the primary author PDF https://mathweb.ucsd.edu/~ronspubs/64_07_reciprocals.pdf and the actual scanned p.91 footnote 2, which prints a constant term of \(-1/2\) in the expansion of this same root. The following proof shows that the correct constant for his defined root is \(-3/2\). We treat the one-unit discrepancy as an apparent printed error, not as a challenge to Graham's main theorem. The leading asymptotic is strictly prior to this work.

Put \(\lambda=\log2\). We prove
\[
 x_r=\frac r\lambda-\frac32+O(r^{-1}). \tag{19}
\]
For \(x=r/\lambda+b\) with \(b\) in a fixed bounded interval,
\[
 -r\log(1+j/x)
 =-\lambda j+\frac{\lambda^2}{r}(bj+j^2/2)+O\left(\frac{j+j^2+j^3}{r^2}\right)
 \tag{20}
\]
uniformly for \(1\le j\le r^{1/4}\), by Taylor expansion and the geometric expansion for \(r/x\). Exponentiating, the error after the displayed linear-in-\(1/r\) correction is bounded by \(C2^{-j}(j+j^2+j^3+j^4)/r^2\) on that range. Its sum is \(O(r^{-2})\). For \(r^{1/4}<j\le x\), the inequality \(\log(1+j/x)\ge j/(2x)\) gives exponential decay \(O(e^{-c r^{1/4}})\) for the summed terms. For \(j>x\), monotonicity and the integral bound give at most \(O(2^{-r}+x 2^{1-r}/(r-1))=O(2^{-r})\), uniformly for bounded \(b\). The tails of the corresponding polynomially weighted series \(2^{-j}\) are exponentially small as well. Thus summing (20),
\[
 R_r(r/\lambda+b)
 =\sum_{j\ge1}2^{-j}+\frac{\lambda^2}{r}\sum_{j\ge1}2^{-j}(bj+j^2/2)+O(r^{-2})
 =1+\frac{\lambda^2}{r}(2b+3)+O(r^{-2}),
 \tag{21}
\]
using the elementary geometric power sums. The error is uniform for, say, \(|b|\le3\). Substituting \(b=-3/2\pm K/r\) with fixed sufficiently large \(K\), the sign of the main correction dominates the uniform error. By strict monotonicity, \(x_r\) lies between these values of \(x\), proving (19). In particular \(M_r/r\to1/\log2\), as already present for the corresponding scalar threshold in Graham's Theorem 3. As an informal arithmetic check, direct summation at \(r=1000\) gives \(x_r\approx1441.19504359\), while \(1000/\log2\approx1442.69504089\). The rigorous correction is (20)–(21), not this decimal check.

The exact criterion includes \(r=2,M=2\), Larsen's previously solved case, and also every \(r\ge2\) beyond its precise threshold. It gives a necessary and sufficient arithmetic test for each tail; it does not assert analogous identities for noninteger real exponents. No first claim for the original square question is made.

## Sources and review scope

* P. Erdős and R. L. Graham, *Old and new problems and results in combinatorial number theory*, 1980, p.42, actual author scan PDF page 38 directly inspected. The original question explicitly concerns square reciprocals starting at 2; modern Problem 318 additionally records separate arithmetic progression and positive-density parts. The new scope here is all integer powers and every tail.
* D. Larsen, *Sufficiently abundant numbers are pseudoperfect*, Feb.1, 2026 manuscript, Theorems 4 and 6. Author TeX and immutable PDF directly inspected (links in §1). The finite product reservoir, greedy residual, centered Bernoulli Fourier expansion and high-frequency near-common-multiple idea are entirely credited. We prove the specific modified lemma rather than assume the earlier hypothesis with exponent \(1/4\) applies for every power; the smooth lcm also receives its own explicit argument in (17).
* R. L. Graham, *On finite sums of reciprocals of distinct \(n\)th powers*, Pacific J. Math. 14 (1964), 85–92, DOI 10.2140/PJM.1964.14.85, actual author PDF https://mathweb.ucsd.edu/~ronspubs/64_07_reciprocals.pdf. Theorem 3, printed pp.89–91 (including Shepp's leading scalar asymptotic), Theorem 4, p.91 (unrestricted rational representation), and p.91 footnote 2 directly inspected. The threshold itself and its leading term are historical prior; the exact signed partition characterization and the corrected second term refer to the stronger scope herein. The present statement concerns arbitrary two-color partitions of the entire integer tail, not merely representation of a given rational by some unrestricted subset.
* PNT in ordinary fixed-ratio intervals, elementary integrals and finite Fourier inversion are the external analytic inputs.

Fresh scoped external receipt at 00:28 UTC, January 2: WRS research index 14,045 and AIRR search index 5,302 full-record scans of signed reciprocal, reciprocal powers, Larsen pseudoperfect, Sattler and Erdős 318 aliases returned no exact all-power arbitrary-tail classification (two unrelated lexical hits discarded). Direct current queries recovered Graham’s scalar threshold and Larsen’s exact square result, both explicitly credited. Independent mathematical cold reviews by comb and discovery were HARD for the 20,574-byte mathematical core, including the full Fourier and greedy argument and the −3/2 expansion; root independently reconstructed these arguments and confirmed HARD as well. Fresh complete canonical own tree d5537a3ff914ba07e943458b2e7c3820b0704288, independently checked by root: broad reciprocal powers, Larsen and Erdős 318 aliases found no prior packet, excluding irrelevant #132 numbered batches. The proof does not rely on Larsen's numerical computations or assert novelty for his square theorem, and no general noninteger exponent or arbitrary subset classification is claimed.
