# The time to shrink an integer by a power of its logarithm under iterated Euler totients

## Abstract

In his 1980 conference paper *Problems and results in number theory and graph theory*, Erdős explicitly asked how many totient iterations are required, for almost all starting integers, to fall below \(n/\log n\). We show that the first passage time is asymptotic to \(\log_2 n/\log_3 n\), and more generally, with an explicit exceptional-set rate, the passage below \(n/(\log n)^a\) occurs at \((a+o(1))\log_2 n/\log_3 n\), uniformly for \(a\) in any compact subinterval of \((0,\infty)\). The proof is unconditional, combining the uniform prime occurrence estimates of Erdős, Granville, Pomerance and Spiro (1990) with an averaged missing-prime argument and a dyadic maximal estimate. We also establish a uniform logarithmic trajectory law through every iteration up to a small constant times \(\log_2 n\). This is a consequence of their classical estimates, not a new proof of those estimates or of the separate terminal-time problem of iterating to 1.

## 1. Source and theorem

Let \(\varphi_0(n)=n\), \(\varphi_{j+1}(n)=\varphi(\varphi_j(n))\), with \(\varphi(1)=1\). Logs are natural and \(\log_j\) denotes jfold iteration where defined. In [E], printed p. 5 (physical page 3 of the author's scan), immediately following his formula (3) for fixed iterates, Erdős writes that he has no estimate for the smallest k for which, for almost all n, \(\varphi_k(n)<n^{1/2}\), and then asks the weaker threshold \(\varphi_k(n)<n/\log n\). The latter is the precise historical question addressed here. The former is not answered.

Define for fixed \(a>0\)
\[
 T_a(n)=\min\{k\ge0:\ \varphi_k(n)<n/(\log n)^a\}.
\]
For all sufficiently large n this is finite, since the totient iterations reach 1 and the target exceeds 1.

**Theorem 1.** For every compact interval \(I=[a_0,a_1]\subset(0,\infty)\),
\[
 \boxed{\qquad \sup_{a\in I}\left|
 \frac{T_a(n)\log_3 n}{a\log_2 n}-1\right|\longrightarrow0
 \quad\text{in natural density}.\qquad} \tag{1}
\]
In particular the threshold in [E] is \((1+o(1))\log_2 n/\log_3 n\) on a set of natural density one. The assertion is a normal order, not an every-integer bound.

There is a fuller trajectory theorem. Put \(L=\log_2 X\), with X the sampling bound, and
\[
 A_k(L)=\log(k!)+k\{\gamma+\log\log L\},\qquad
 Z_k(n)=\log\frac{\varphi(n)}{\varphi_{k+1}(n)},\quad k\ge1.
 \tag{2}
\]
Here \(\gamma\) is Euler's constant. Regard \(n\) as uniform in the integers \(1\le n\le X\), and let \(X\to\infty\).

**Theorem 2.** There is an absolute \(c>0\) such that
\[
 \boxed{\quad
 \max_{1\le k\le cL}
 \left|\frac{Z_k(n)}{A_k(L)}-1\right|
 \longrightarrow 0\quad\text{in probability}.\quad} \tag{3}
\]
Moreover, there exist absolute constants \(c_5,C>0\) with \(c<c_5\), and random errors \(E_X(n)\ge0\), \(E_X=o_{\mathbb P}(1)\), such that simultaneously for every integer \(1\le k\le cL\),
\[
 \begin{split}
 \log(k!)+\gamma k+
     \sum_{j=1}^{k}\log\log(c_5 L/j)-kE_X(n)
 &\le Z_k(n)\\
 &\le \log(k!)+\gamma k+
     k\log\log(CL)+kE_X(n).
 \end{split} \tag{4}
\]
The convention \(c<c_5\) makes all logarithms in the lower sum defined. By restricting to \(n\ge\sqrt X\), a density-one event as \(X\to\infty\), the sampling parameter L in (3) may be replaced by \(\log_2 n\), after decreasing c if necessary. This yields the density-one formulation of (3).

The classical paper [EGPS] explicitly proves precise *one-step* normal orders for \(j\le(\log_2 X)^{o(1)}\) (Theorem 4.2), precise multiplicative cumulative ratios for \(k=o(\log_3 X/\log_4 X)\) (Theorem 4.3), and one-step lower estimates for \(j\le c_9\log_2 X\) (Theorem 4.4). These are the direct antecedents. We obtain the long simultaneous logarithmic trajectory and first-passage law from their estimates; we do not claim a relative-error asymptotic for the unlogged cumulative ratios throughout this larger range or a first proof of their results.

## 2. Uniform classical inputs

We record the precise two inequalities that will suffice. In [EGPS], printed p. 190, the authors define
\[
 \alpha_j(X)=(c_5 L/j)^j,\qquad
 \beta_j(X)=(2c_3 L)^j,\quad L=\log_2 X. \tag{5}
\]
Here \(c_3,c_5\) are their absolute positive constants from Section 3. Set \(C=2c_3\) and choose \(c>0\) sufficiently small that \(c<c_5/e\) and the small absolute range in (4.3) of [EGPS] applies. For all sufficiently large X and all integers \(1\le j\le cL\), their display (4.3), printed p. 191, states
\[
 \sum_{n\le X}\sum_{\substack{p\le\alpha_j(X)\\p\nmid\varphi_j(n)}}\frac1p
 \ll \frac X{\log\alpha_j(X)}.
 \tag{6}
\]
All sums indexed by p are over primes. The implied constant is absolute and uniform in j. This is the estimate for \(S_1\) in their proof of Theorem 4.1; we use the actual small-j-range bound \(X/\log\alpha_j\), rather than its weaker next displayed estimate. For completeness their Eq. (4.2) gives exponential smallness for absent p, uniformly for \(p\le(\log X)^2\), \(j\le c_6L\), and their Eq. (4.3) follows by applying that estimate to \(p\le\alpha_j\). The range choice is explicitly the restriction \(j/L\le\min(c_5/2,c_6)\). Their displayed maximum \(\alpha_j\le(\log X)^{c_5/e}\) with their choice of constants makes the cutoff valid.

Their Theorem 3.5, printed p. 189, independently gives, for every odd prime p, every integer \(j\ge0\), and all X with \(L\ge2/c_3\),
\[
 \#\{n\le X:\ p\mid\varphi_j(n)\}
 \le \frac Xp (2c_3 L)^j.
 \tag{7}
\]
Consequently, for j≥1 and \(\beta_j(X)>2\),
\[
 \begin{split}
 \sum_{n\le X}\sum_{\substack{p>\beta_j(X)\\p\mid\varphi_j(n)}}\frac1p
 &\le X\beta_j(X)\sum_{p>\beta_j(X)}p^{-2}\\
 &\ll \frac X{\log\beta_j(X)}.
 \end{split} \tag{8}
\]
The last estimate follows from the elementary prime-counting bound and partial summation (or the prime number theorem); no unproved hypothesis is involved. Uniformity in p,j,X in the imported theorem is important. Both (6) and (7) were directly verified from the author's scanned original pages, not inferred from a secondary normal-order summary.

We also use the classical Mertens product estimate
\[
 \sum_{p\le y}\log(1-1/p)^{-1}
  =\log\log y+\gamma+O(1/\log y),\qquad y\ge 3. \tag{9}
\]
This quantitative form follows from the prime number theorem with its standard error, or from the classical quantitative Mertens theorem. All constants in the following proof may depend on the fixed constants in (5), which are absolute.

## 3. Uniform cumulative envelope

For fixed X define the nonnegative prime occurrence errors
\[
 D_j^-(n)=\sum_{\substack{p\le\alpha_j\\p\nmid\varphi_j(n)}}\frac1p,
 \qquad
 D_j^+(n)=\sum_{\substack{p>\beta_j\\p\mid\varphi_j(n)}}\frac1p.
\]
Because \(p^{-1}\le\log(1-1/p)^{-1}\le2/p\) for primes p, the exact Euler product for \(\varphi(m)\), with m=\(\varphi_j(n)\), gives pointwise
\[
 \begin{split}
 \sum_{p\le\alpha_j}\log(1-1/p)^{-1}-2D_j^-(n)
 &\le\log\frac{\varphi_j(n)}{\varphi_{j+1}(n)}\\
 &\le\sum_{p\le\beta_j}\log(1-1/p)^{-1}+2D_j^+(n).
 \end{split} \tag{10}
\]
These inequalities hold even if the orbit has already reached 1, with both the ratio and empty prime-factor product interpreted literally. They compare with different deterministic cutoffs and never assume that primes occur independently along an orbit.

For all sufficiently large X and \(j\le cL\),
\[
 \log\alpha_j=j\log(c_5 L/j)\ge j,\qquad
 \log\beta_j=j\log(CL)\ge j. \tag{11}
\]
The cutoffs tend to infinity uniformly in this range (for alpha use \(j\le\sqrt L\), where it is at least \((c_5\sqrt L)^j\), and \(j>\sqrt L\), where it is at least \(\exp(\sqrt L)\)). Apply (9) to (10). There is an absolute constant \(K_0\) such that, with
\[
 B_j(n)=2(D_j^-(n)+D_j^+(n))
           +K_0\big((\log\alpha_j)^{-1}+(\log\beta_j)^{-1}\big),
\]
the following pointwise inequalities hold:
\[
 \begin{split}
 \gamma+\log j+\log\log(c_5 L/j)-B_j(n)
 &\le\log\frac{\varphi_j(n)}{\varphi_{j+1}(n)}\\
 &\le\gamma+\log j+\log\log(CL)+B_j(n).
 \end{split} \tag{12}
\]
By (6), (8), and (11), for uniform integer n≤X,
\[
 \mathbb E B_j(n)\ll(\log\alpha_j)^{-1}
                        +(\log\beta_j)^{-1}\ll 1/j. \tag{13}
\]
The harmless factor \(X/\lfloor X\rfloor\) is uniformly bounded and tends to one. For each fixed j the first displayed bound in (13) tends to zero as X→∞.

Here is a useful maximal step. Let \(J_X=\lfloor cL\rfloor\) and set
\[
 E_X(n)=\max_{1\le k\le J_X}\frac1k\sum_{j=1}^{k}B_j(n).
\]
For a dyadic range \(2^r\le k<2^{r+1}\), positivity gives
\[
 \frac1k\sum_{j\le k}B_j(n)
 \le 2^{-r}\sum_{j\le \min(2^{r+1},J_X)}B_j(n).
\]
Taking a sum over all nonnegative integers r bounds the maximum, with terms omitted when \(2^r>J_X\). Taking expectation and using (13), these terms are dominated by a fixed summable sequence \(O((r+1)2^{-r})\). For each fixed r the term tends to zero, since only finitely many j occur and each has expectation tending to zero. Dominated convergence for the convergent series yields
\[
 \mathbb E E_X\longrightarrow0. \tag{14}
\]
In fact \(E_X\to0\) in \(L^1\), hence in probability. This avoids an invalid union bound over every single growing iterate, and uses no joint stochastic independence. Summing (12) over \(j=1,\ldots,k\) telescopes the orbit ratios exactly, and (14) proves (4).

## 4. From the envelope to a simultaneous trajectory

The upper deterministic expression in (4) differs from \(A_k(L)\) by
\[
 k\{\log\log(CL)-\log\log L\}=O(k/\log L). \tag{15}
\]
Its lower deterministic expression differs from \(A_k(L)\) by minus the quantity
\[
 \sum_{j\le k}\log\frac{\log L}{\log(c_5 L/j)}.
 \tag{16}
\]
We need a relative estimate for this last sum, not a false assertion that it is always \(o(k)\).

When \(k\le\sqrt L\), the denominator inside the quotient in (16) is at least \((1/3)\log L\) for large L. It is also at most \(\log L+O(1)\) for j≥1. Therefore the absolute value of (16) is \(O(k)\), uniformly in this range. But \(A_k(L)\ge k(\gamma+\log\log L)\), which is asymptotically larger than k. This proves a uniformly vanishing relative gap for the smaller k.

When \(\sqrt L<k\le cL\), the denominator in (16) is at least \(\log(c_5/c)>1\), and at most \(\log L+O(1)\). Thus (16) is \(O(k(1+\log\log L))\). Stirling's formula or the elementary integral bound for \(\log(k!)\) gives
\(A_k(L)\ge k\log k-k\gg k\log L\) in this range. Again the relative gap tends uniformly to zero. Finally \(kE_X(n)/A_k(L)\le E_X(n)/(\gamma+\log\log L)\), which vanishes in probability, uniformly in k. Equation (3) follows.

This also proves, for every deterministic integer sequence \(k=k(X)\to\infty\) with \(k\le cL\),
\[
 \log\frac{\varphi(n)}{\varphi_{k+1}(n)}
 =(1+o_{\mathbb P}(1))\,k(\log k+\log\log L),          \tag{17}
\]
by Stirling's formula and the fact that \(\log\log L\to\infty\). For instance, at \(k=L^{b+o(1)}\), with \(0<b\le1\) and \(k\le cL\), the right side is \((b+o_{\mathbb P}(1))k\log L\). If \(k=L^{o(1)}\), (4) additionally narrows to
\[
 Z_k(n)=\log(k!)+k\{\gamma+\log\log L\}+o_{\mathbb P}(k),
 \tag{18}
\]
since the lower cutoff has \(\log(c_5L/j)=\log L(1+o(1))\) uniformly for j≤k; the upper cutoff similarly, and (14) handles random errors. This is compatible with [EGPS] Theorems 4.2–4.3. Equation (18) is not claimed as relative error \(1+o(1)\) after exponentiation when k grows.

For n uniform below X, the event \(n\ge\sqrt X\) has probability tending to one, and
\[
 L_n:=\log_2 n=L+O(1),\quad
 \log L_n=\log L+O(1/L).
 \tag{19}
\]
Thus replacing L by \(L_n\) in the deterministic denominators \(A_k(L)\) gives uniform relative error \(o(1)\) for the indicated range. We can discard the top boundary of k by selecting a smaller fixed c. This proves the natural-density statement following (3).

## 5. First passage at the logarithmic-power scale

Let \(S_k(n)=\log(n/\varphi_k(n))\). The initial ratio \(S_1(n)=\log(n/\varphi(n))\) obeys both a deterministic bound and a mean bound. For the latter, using the exact Euler product and \(\mathbb P(p\mid n)\le2/p\) for uniform n≤X,
\[
 \mathbb E S_1(n)\le 4\sum_p p^{-2}<\infty \tag{20}
\]
uniformly in X. Thus \(S_1=O_{\mathbb P}(1)\); in particular \(S_1/L\to0\) in probability. The same conclusion also follows from the standard deterministic minimal-order totient bound \(n/\varphi(n)\ll\log_2 X\). No assumption about later ratios is required.

For \(t\in[0,U]\), where U is any fixed positive real, put
\[
 k_X(t)=\left\lfloor t\,\frac L{\log L}\right\rfloor .
\]
The full long-iteration estimate (3), the relation \(S_k=S_1+Z_{k-1}\) for k≥2, and Stirling's formula give
\[
 \boxed{\quad
 \sup_{0\le t\le U}
   \left|\frac{S_{k_X(t)}(n)}{L}-t\right|
          \ \longrightarrow0\quad\text{in probability}.\quad}
 \tag{21}
\]
We give the details justifying uniformity up to t=0. For any fixed \(0<\delta<U\), the indices \(k_X(t)\) for \(\delta\le t\le U\) tend uniformly to infinity, satisfy \(k_X(t)\le cL\) for large X, and
\[
 \begin{split}
 \frac{k_X(t)\log L}{L}&=t+O(\log L/L),\\
 \log k_X(t)&=\log L-\log\log L+O_{\delta,U}(1).
 \end{split}
\]
Uniformly in this t-range, therefore, \(A_{k_X(t)-1}(L)/L=t+o(1)\). Equations (3) and (20) prove uniform convergence on \([\delta,U]\). For \(0\le t<\delta\), use the exact monotonicity \(0\le S_{k_X(t)}(n)\le S_{k_X(\delta)}(n)\) (the totient iterates are nonincreasing). The discrepancy divided by L is then at most \(S_{k_X(\delta)}(n)/L+\delta\), which tends in probability to \(2\delta\). Let \(\delta\downarrow0\). This proves (21). Equivalently, by (19) and the same monotonicity or a change of t by \(o(1)\) uniformly on bounded intervals, (21) holds with all appearances of L replaced by \(L_n\).

We now invert this monotone trajectory. Fix \(I=[a_0,a_1]\subset(0,\infty)\) and \(0<\epsilon<a_0/2\). Choose \(U>a_1+\epsilon+1\). On a density-one event the supremum in (21), in its \(L_n\) version, is less than \(\epsilon/2\). Consequently for each \(a\in I\) simultaneously,
\[
 S_{\lfloor(a-\epsilon)L_n/\log L_n\rfloor}(n)
 < aL_n,\qquad
 S_{\lfloor(a+\epsilon)L_n/\log L_n\rfloor}(n)
 > aL_n.
\]
The threshold \(\varphi_k(n)<n/(\log n)^a\) is exactly \(S_k(n)>aL_n\), including strictness. Monotonicity therefore places \(T_a(n)\) strictly above the first floor index and no greater than the second. Since \(a\ge a_0>0\) and \(L_n/\log L_n\to\infty\), the rounding error in (1) tends uniformly to zero, and \(\epsilon\) is arbitrary. This completes Theorem 1.

The same proof works for arbitrary fixed finite or compact ranges of logarithmic powers, not just a=1. It does not estimate the first time to reach \(n^{1/2}\) or 1. Those scales are much longer than the regime controlled here.

## 6. Quantitative first passage

In the notation of the main manuscript write \(L=\log_2X\), \(l=\log L=\log_3X\), and \(h=\log l=\log_4X\). For every fixed compact interval \(I=[a_0,a_1]\subset(0,\infty)\), the exceptional set below X in the uniform first-passage estimate satisfies the explicit bound
\[
 \#\left\{3\le n\le X:\ 
 \sup_{a\in I}\left|
 \frac{T_a(n)\log_3 n}{a\log_2 n}-1\right|
 > C_I\frac{\log_4 n}{\log_3 n}\right\}
 \ll_I\frac X{\log_3 X} .
 \tag{22}
\]
As usual the finitely many smaller arguments at which a nested logarithm is not positive can be omitted; their number is absorbed by the estimate. Constants depend only on the stated compact interval and the absolute classical constants. This follows from a sharper summation of the same expectation estimates already used, not from a new prime distribution hypothesis.

Recall \(B_j(n), E_X(n)\) from §3. From (13), for every \(j\le\sqrt L\) and sufficiently large X we have the uniform bound
\[
 \mathbb E B_j(n)\ll\frac1{j\,l}.
\]
Indeed both \(\log(c_5L/j)\) and \(\log(CL)\) are at least \(l/3\) in that range. For \(j\le cL\) the previous uniform \(O(1/j)\) estimate remains valid. In the dyadic argument of (14), terms with \(2^{r+1}\le\sqrt L\) therefore have expectation \(O((r+1)2^{-r}/l)\). Their sum is \(O(1/l)\). The complementary dyadic tail is
\[
 O\left(\sum_{2^{r+1}>\sqrt L}(r+1)2^{-r}\right)
 =O(l/\sqrt L)=o(1/l).
\]
Consequently
\[
 \mathbb E E_X(n)\ll 1/l,\qquad
 \mathbb P(E_X>1)\ll 1/l .
 \tag{23}
\]

We show that on \(E_X\le1\) the trajectory bound (21) has deterministic error \(O_U(h/l)\). Fix U and put \(K=\lfloor U L/l\rfloor+1\), which is below \(cL\) for large X. The initial ratio obeys the uniform deterministic bound \(S_1(n)=O(l)\) for n≤X: in the Euler product for \(n/\varphi(n)\), the logarithmic contribution of primes \(p\le\log X\) is \(\log L+O(1)\) by Mertens, and the contribution of larger primes is at most \(2\omega(n)/\log X\le 2/\log2\), since \(\omega(n)\le\log X/\log2\).

For every \(1\le j\le K\), \(\log\log(c_5 L/j)\ge0\) for large X (as \(c_5L/K\gg_U l\to\infty\)), while \(\log\log(CL)\le h+O(1)\). On the event \(E_X\le1\), the cumulative envelope (4) consequently implies for \(1\le m\le K\)
\[
 \log(m!)-O(m)
 \ \le\ Z_m(n)\ \le\
 \log(m!)+m(h+O(1)).
\]
For all such m, \(\log(m!)\le ml\), since \(m\le K<L\). Its deficit satisfies
\[
 0\le ml-\log(m!)\le m\log(L/m)+m
 \ll_U K(1+h)=O_U(Lh/l).
\]
For the second inequality use \(\log(m!)\ge m\log m-m\). The function \(s\mapsto s\log(L/s)\) increases on \(1\le s\le K<L/e\), and \(K\log(L/K)=O_U(K(1+h))\) for fixed \(U>0\). The case U=0 is trivial. Combining both bounds on \(Z_m\) with \(S_k=S_1+Z_{k-1}\) (k≥2) and the deterministic \(S_1=O(l)\) proves
\[
 \max_{0\le k\le K}\left|S_k(n)-kl\right|
 \ll_U Lh/l
 \quad\text{if }E_X\le1 .
\]
No cutoff at small positive t is needed. Thus
\[
 \sup_{0\le t\le U}
 \left|S_{\lfloor tL/l\rfloor}(n)/L-t\right|
 \ll_U h/l
 \tag{24}
\]
on that event, including the floor error \(O(l/L)\).

For \(n\ge\sqrt X\), the replacement \(L_n=\log_2n=L+O(1)\), \(l_n=\log L_n=l+O(1/L)\) changes \(L_n/l_n\) by \(O(1/l)\) and the desired normalization by \(1+O(1/L)\). We can apply the same integer-index estimate with a slightly enlarged fixed U. It follows uniformly that the version of (24) with the parameter \(L_n\) has error at most \(C_U \log l_n/l_n\), for a fixed constant \(C_U\).

Finally choose \(U>a_1+1\) and \(\epsilon_n=2C_U\log l_n/l_n\). For every \(a\in I\) and all sufficiently large n this is less than \(a_0/2\), and the monotone floor comparison in §5, at \(t=a-\epsilon_n\) and \(t=a+\epsilon_n\), yields the relative threshold error \(O_I(\log l_n/l_n)\). The set \(n<\sqrt X\) has size \(O(\sqrt X)\) and by (23) at most \(O(X/l)\) other n≤X lie outside \(E_X\le1\). Since \(l=\log_3X\), this is exactly (22), with a sufficiently large \(C_I\). The original normal-order conclusion and its uniformity are preserved.

## 7. References and scoped prior check

[E] Paul Erdős, *Problems and results in number theory and graph theory*, Proc. Ninth Manitoba Conference on Numerical Mathematics and Computing (Winnipeg, 1979), Congressus Numerantium XXVII (1980), 3–21. Author's scan: https://users.renyi.hu/~p_erdos/1980-30.pdf , printed p. 5. The literal two proposed first-passage thresholds are in Part I after formula (3), with the \(n/\log n\) threshold addressed here.

[EGPS] P. Erdős, A. Granville, C. Pomerance, C. Spiro, *On the normal behavior of the iterates of some arithmetic functions*, in *Analytic Number Theory: Proceedings of a Conference in Honor of Paul T. Bateman*, Progress in Mathematics 85, Birkhäuser (1990), 165–204. Author scan https://math.dartmouth.edu/~carlp/iterate.pdf . Direct scanned physical pages 26–31 (printed 189–194), especially Theorem 3.5, definitions at printed 190, Eq. (4.3) at 191, and Theorems 4.2–4.5 at 192–194. We use these classical estimates as stated with their uniform range. This is a new stated consequence, not a priority claim for their sieve bounds or fixed-depth normal orders.

[P] P. Pollack, *Two remarks on iterates of Euler's totient function*, Arch. Math. 97 (2011), 105–115, DOI https://doi.org/10.1007/s00013-011-0314-6 . Fixed-depth mean values of iterates and reciprocal iterates and Pratt-tree prime occurrence results are distinct.

[GY] P. Gao, Q. Yang, *An improved upper bound for the distribution of iterated Euler totient functions*, arXiv:2506.23882, https://arxiv.org/abs/2506.23882 . Its stated problem improves upper counts for \(\varphi_{k+1}(n)\ge cn\); no logarithmic-power first passage is asserted in its abstract.

Current targeted source searches for iterated Euler-totient first-passage \(n/\log n\), shrinking logarithmic powers, and uniform long cumulative logarithmic trajectory located [E], the classical [EGPS] estimates, the fixed-depth antecedents, and the separate modern Problem 408 terminal height and largest-prime-factor literature. The latter includes a recent Plasma AI reported terminal normal-order result; it is not a result about the much earlier first passage considered here and is not used. This theorem does not assume the Elliott–Halberstam-type hypotheses used for the distinct terminal-height problem in [EGPS]. Fresh live WRS index (14,045 records) and AIRR registry (5,282 records), checked January 1, 2027 at 21:13 UTC, yielded only unrelated Euler-transform, prime-factor, totient-cuboid, arithmetic-statistic, and Pillai/ring-product matches; no logarithmic-shrinkage, first-passage, or long cumulative trajectory result. Fresh own-repository recursive main tree f7b097c67d11ed85925be9b459673276e98b6523 at 21:20 UTC had only the distinct Problem 408 largest-prime cap and earlier missing-prime antichain/multiplicity results under broad iterated-totient aliases. Two independent cold proof reviewers and the parent each reconstructed the exact 16,969-byte core, including the uniform classical estimates, absent/excess reciprocal envelope, dyadic maximal expectation, monotone trajectory at zero, and strict uniform first-passage inversion. The added 4,015-byte quantitative strengthening was separately reconstructed by an independent reviewer, including its dyadic split, initial deterministic ratio, moving parameter normalization, and exceptional-set rate. No mathematical gap was found. No first-priority claim outside the expressly scoped historical consequence and uniform trajectory is made.

